#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include "world_files.hpp"
#include <atomic>
#include <charconv>
#include <mutex>
#include <stdexcept>
#include <system_error>

namespace trollheim::world_files {
namespace fs = std::filesystem;
namespace {
std::mutex writers;
std::atomic<unsigned long long> serial{};

[[noreturn]] void fail(const char* what, DWORD error = GetLastError()) {
    throw std::system_error(static_cast<int>(error), std::system_category(), what);
}
struct Handle {
    HANDLE value;
    explicit Handle(HANDLE h) : value(h) {}
    ~Handle() { if (value != INVALID_HANDLE_VALUE) CloseHandle(value); }
    Handle(const Handle&) = delete;
    void close() {
        if (!CloseHandle(value)) fail("Close world data file");
        value = INVALID_HANDLE_VALUE;
    }
};

// Missing directories are permitted only below an existing native Staging folder.
bool directory(const fs::path& path, bool optional = false) {
    auto flags = GetFileAttributesW(path.c_str());
    if (flags == INVALID_FILE_ATTRIBUTES) {
        const auto error = GetLastError();
        if (optional && error == ERROR_FILE_NOT_FOUND) return false;
        fail("Open world data directory", error);
    }
    if (!(flags & FILE_ATTRIBUTE_DIRECTORY) || (flags & FILE_ATTRIBUTE_REPARSE_POINT))
        throw std::runtime_error("World data directory is a link or is not a directory");
    return true;
}
void ensure_directory(const fs::path& path) {
    if (!CreateDirectoryW(path.c_str(), nullptr)) {
        auto error = GetLastError();
        if (error != ERROR_ALREADY_EXISTS) fail("Create world data directory", error);
    }
    directory(path);
}
fs::path resolve_root(const fs::path& root) {
    if (!root.is_absolute() || root.filename() != L"SaveGames")
        throw std::invalid_argument("Expected the game's absolute SaveGames directory");
    // The native save root may be a user-selected junction on a different volume.
    const auto resolved = fs::canonical(root);
    directory(resolved);
    directory(resolved / L"Staging");
    return resolved;
}
fs::path data_path(const fs::path& root, std::string_view id) {
    constexpr std::string_view letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    if (id.empty() || id.size() > 64 || letters.find(id.front()) == letters.npos ||
        id.find_first_not_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-") != id.npos)
        throw std::invalid_argument("Invalid world data mod ID");
    auto canonical = [](std::wstring name) {
        for (auto& c : name) if (c >= L'A' && c <= L'Z') c += L'a' - L'A';
        return name;
    };
    const auto parent = root / L"Staging" / L"TrollheimModData";
    const auto name = canonical(L"m-" + std::wstring(id.begin(), id.end()) + L".json");
    const auto path = parent / name;
    if (!directory(parent, true)) return path;
    Handle dir(CreateFileW(parent.c_str(), FILE_READ_ATTRIBUTES, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                          nullptr, OPEN_EXISTING, FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OPEN_REPARSE_POINT, nullptr));
    if (dir.value == INVALID_HANDLE_VALUE) fail("Inspect world data directory");
    FILE_CASE_SENSITIVE_INFO flags{};
    if (GetFileInformationByHandleEx(dir.value, FileCaseSensitiveInfo, &flags, sizeof(flags))
        && !(flags.Flags & FILE_CS_FLAG_CASE_SENSITIVE_DIR)) return path;
    // Older files used the casing supplied by the mod. Reuse the one matching file.
    std::optional<fs::path> existing;
    for (const auto& entry : fs::directory_iterator(parent)) {
        if (canonical(entry.path().filename().native()) != name) continue;
        if (existing) throw std::runtime_error("Multiple world data files match this mod ID");
        existing = entry.path();
    }
    return existing.value_or(path);
}
void validate_bytes(std::string_view text) {
    if (text.empty() || text.size() > max_bytes) throw std::runtime_error("World data exceeds size limit or is empty");
    if (text.find('\0') != text.npos ||
        !MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, text.data(), static_cast<int>(text.size()), nullptr, 0))
        throw std::runtime_error("World data must be UTF-8 JSON");
}
std::optional<std::string> read_file(const fs::path& path) {
    if (!directory(path.parent_path(), true)) return {};
    Handle file(CreateFileW(path.c_str(), GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_DELETE,
                            nullptr, OPEN_EXISTING, FILE_FLAG_OPEN_REPARSE_POINT, nullptr));
    if (file.value == INVALID_HANDLE_VALUE) {
        const auto error = GetLastError();
        if (error == ERROR_FILE_NOT_FOUND) return {};
        fail("Open world data file", error);
    }
    BY_HANDLE_FILE_INFORMATION info{};
    if (!GetFileInformationByHandle(file.value, &info)) fail("Inspect world data file");
    if (info.dwFileAttributes & (FILE_ATTRIBUTE_REPARSE_POINT | FILE_ATTRIBUTE_DIRECTORY))
        throw std::runtime_error("World data file is a link or a directory");
    if (info.nFileSizeHigh || info.nFileSizeLow > max_bytes)
        throw std::runtime_error("World data exceeds the 256 KiB limit");
    std::string data(info.nFileSizeLow, '\0');
    DWORD done{};
    if (!ReadFile(file.value, data.data(), info.nFileSizeLow, &done, nullptr) || done != info.nFileSizeLow)
        throw std::runtime_error("Incomplete world data read");
    validate_bytes(data);
    return data;
}
}

std::optional<std::string> read(const fs::path& root, std::string_view id) {
    return read_file(data_path(resolve_root(root), id));
}

static bool owner_exited(DWORD pid) {
    HANDLE process = OpenProcess(SYNCHRONIZE, FALSE, pid);
    if (!process) return GetLastError() == ERROR_INVALID_PARAMETER;
    const auto status = WaitForSingleObject(process, 0);
    CloseHandle(process);
    return status == WAIT_OBJECT_0;
}

void sweep_orphans(const fs::path& root) {
    if (!root.is_absolute() || root.filename() != L"SaveGames")
        throw std::invalid_argument("Expected the game's absolute SaveGames directory");
    if (!fs::exists(root)) return;
    const auto resolved = fs::canonical(root);
    directory(resolved);
    for (const auto& entry : fs::directory_iterator(resolved)) {
        const auto filename = entry.path().filename().native();
        constexpr std::wstring_view prefix = L".trollheim-write-";
        std::wstring_view name(filename);
        if (name.size() <= prefix.size() + 4 || name.substr(0, prefix.size()) != prefix ||
            name.substr(name.size() - 4) != L".tmp") continue;
        name.remove_prefix(prefix.size());
        name.remove_suffix(4);
        if (name.find_first_not_of(L"0123456789-") != name.npos) continue;
        const std::string digits(name.begin(), name.end());
        const auto dash = digits.find('-');
        if (dash == digits.npos || dash == 0 || dash + 1 == digits.size() ||
            digits.front() == '0' || digits[dash + 1] == '0') continue;
        const auto begin = digits.data(), end = begin + digits.size();
        DWORD pid{};
        unsigned long long sequence{};
        const auto owner = std::from_chars(begin, begin + dash, pid);
        const auto suffix = std::from_chars(begin + dash + 1, end, sequence);
        if (owner.ec != std::errc{} || owner.ptr != begin + dash ||
            suffix.ec != std::errc{} || suffix.ptr != end) continue;

        if (!owner_exited(pid)) continue;
        // Pin the entry and recheck in case Windows recycled the PID between checks.
        Handle file(CreateFileW(entry.path().c_str(), DELETE | FILE_READ_ATTRIBUTES, FILE_SHARE_READ,
            nullptr, OPEN_EXISTING, FILE_FLAG_OPEN_REPARSE_POINT, nullptr));
        if (file.value == INVALID_HANDLE_VALUE) continue;
        BY_HANDLE_FILE_INFORMATION info{};
        if (!GetFileInformationByHandle(file.value, &info) ||
            (info.dwFileAttributes & (FILE_ATTRIBUTE_REPARSE_POINT | FILE_ATTRIBUTE_DIRECTORY))) continue;
        if (!owner_exited(pid)) continue;
        FILE_DISPOSITION_INFO disposition{TRUE};
        if (!SetFileInformationByHandle(file.value, FileDispositionInfo, &disposition, sizeof(disposition)))
            fail("Remove orphaned world data temporary file");
    }
}

Prepared::Prepared(fs::path file) : path(std::move(file)) {}
Prepared::~Prepared() { if (!path.empty()) DeleteFileW(path.c_str()); }

std::unique_ptr<Prepared> prepare(const fs::path& root, std::string_view document) {
    validate_bytes(document);
    const auto resolved = resolve_root(root);
    // Native world slots are directories. A temporary file beside those slots
    // stays on their volume without entering the tree copied by a save.
    fs::path temp;
    HANDLE new_file = INVALID_HANDLE_VALUE;
    do {
        temp = resolved / (L".trollheim-write-" + std::to_wstring(GetCurrentProcessId()) + L"-" + std::to_wstring(++serial) + L".tmp");
        new_file = CreateFileW(temp.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_NEW, FILE_ATTRIBUTE_NORMAL, nullptr);
        if (new_file == INVALID_HANDLE_VALUE && GetLastError() != ERROR_FILE_EXISTS) fail("Create world data temporary file");
    } while (new_file == INVALID_HANDLE_VALUE);
    try {
        Handle handle(new_file);
        DWORD done{};
        if (!WriteFile(handle.value, document.data(), static_cast<DWORD>(document.size()), &done, nullptr)
            || done != document.size()) throw std::runtime_error("Incomplete world data write");
        if (!FlushFileBuffers(handle.value)) fail("Flush world data file");
        handle.close();
        return std::make_unique<Prepared>(temp);
    } catch (...) {
        DeleteFileW(temp.c_str());
        throw;
    }
}

void publish(const fs::path& root, std::string_view id, const std::optional<std::string>& expected,
             Prepared& pending) {
    std::lock_guard lock(writers);
    const auto resolved = resolve_root(root);
    if (resolved != pending.path.parent_path()) throw std::runtime_error("World data save directory changed");
    const auto destination = data_path(resolved, id);
    if (read_file(destination) != expected) throw std::runtime_error("World data changed during the update");
    ensure_directory(destination.parent_path());
    if (!MoveFileExW(pending.path.c_str(), destination.c_str(), MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH))
        fail("Commit world data file");
    pending.path.clear();
}

void commit(const fs::path& root, std::string_view id, const std::optional<std::string>& expected,
            std::string_view document) {
    if (expected && *expected == document) {
        validate_bytes(document);
        if (read(root, id) != expected) throw std::runtime_error("World data changed during the update");
        return;
    }
    auto staged = prepare(root, document);
    publish(root, id, expected, *staged);
}
}
