#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include "world_files.hpp"
#include <atomic>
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
    return root / L"Staging" / L"TrollheimModData" / ("m-" + std::string(id) + ".json");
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

void commit(const fs::path& root, std::string_view id, const std::optional<std::string>& expected,
            std::string_view document) {
    validate_bytes(document);
    std::lock_guard lock(writers);
    const auto resolved = resolve_root(root);
    const auto destination = data_path(resolved, id);
    if (read_file(destination) != expected)
        throw std::runtime_error("World data changed during the update");
    if (expected && *expected == document) return;
    ensure_directory(destination.parent_path());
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
        if (!MoveFileExW(temp.c_str(), destination.c_str(), MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH))
            fail("Commit world data file");
    } catch (...) {
        DeleteFileW(temp.c_str());
        throw;
    }
}
}
