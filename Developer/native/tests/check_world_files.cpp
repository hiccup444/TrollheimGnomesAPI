#define NOMINMAX
#include <windows.h>
#include <winioctl.h>
#include "../world_files.hpp"
#include <algorithm>
#include <atomic>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <thread>
#include <vector>

namespace fs = std::filesystem;
using trollheim::world_files::read;
using trollheim::world_files::commit;
namespace {
void check(bool valid, const char* message) {
    if (!valid) throw std::runtime_error(message);
}
template<class F> void rejects(F f, const char* message) {
    try { f(); } catch (const std::exception&) { return; }
    throw std::runtime_error(message);
}
void set_bytes(const fs::path& p, const std::string& bytes) {
    std::ofstream stream(p, std::ios::binary | std::ios::trunc);
    stream.exceptions(std::ios::badbit | std::ios::failbit);
    stream.write(bytes.data(), bytes.size());
}
void junction(const fs::path& link, const fs::path& target) {
    const std::wstring print = fs::absolute(target).native();
    const std::wstring substitute = L"\\??\\" + print;
    struct MountPoint {
        DWORD tag{IO_REPARSE_TAG_MOUNT_POINT};
        WORD length{}, reserved{}, substitute_offset{}, substitute_length{}, print_offset{}, print_length{};
        wchar_t chars[MAXIMUM_REPARSE_DATA_BUFFER_SIZE / sizeof(wchar_t)]{};
    } data;
    check(substitute.size() + print.size() + 2 < std::size(data.chars), "Junction fixture path too long");
    data.substitute_length = static_cast<WORD>(substitute.size() * sizeof(wchar_t));
    data.print_offset = data.substitute_length + sizeof(wchar_t);
    data.print_length = static_cast<WORD>(print.size() * sizeof(wchar_t));
    data.length = 8 + data.print_offset + data.print_length + sizeof(wchar_t);
    std::copy(substitute.begin(), substitute.end(), data.chars);
    std::copy(print.begin(), print.end(), data.chars + substitute.size() + 1);
    check(fs::create_directory(link), "Could not create junction fixture");
    auto handle = CreateFileW(link.c_str(), GENERIC_WRITE, 0, nullptr, OPEN_EXISTING,
                              FILE_FLAG_OPEN_REPARSE_POINT | FILE_FLAG_BACKUP_SEMANTICS, nullptr);
    check(handle != INVALID_HANDLE_VALUE, "Could not open junction fixture");
    DWORD used{};
    const auto ok = DeviceIoControl(handle, FSCTL_SET_REPARSE_POINT, &data, 8 + data.length, nullptr, 0, &used, nullptr);
    const auto error = GetLastError();
    CloseHandle(handle);
    if (!ok) throw std::system_error(static_cast<int>(error),std::system_category(),"Create fixture junction");
}
void test(const fs::path& temp) {
    const auto root = temp / L"\u00d8sterdal" / L"SaveGames";
    const auto stage = root / L"Staging";
    fs::create_directories(root);
    rejects([&] { read(root, "Example"); }, "Missing Staging was treated as empty data");
    fs::create_directory(stage);
    check(!read(root, "Example"), "Missing document must be absent");
    check(fs::is_empty(stage), "Read created a directory");
    for (std::string bad : {"", "../up", "/absolute", "9mod", "a:b", "a.b", "a\\b"})
        rejects([&] { commit(root,bad,{}, "{}"); }, "Invalid mod ID was accepted");
    commit(root,"CON",{}, "{}");
    check(read(root,"CON") == "{}", "Device names must round-trip as prefixed files");
    const auto file = stage / L"TrollheimModData" / L"m-example.json";
    const std::string a = R"({"label":"caf\u00e9"})", b = R"({"label":"B"})";
    commit(root,"Example",{},a);
    check(read(root,"Example") == a && read(root,"eXAMPLE") == a && !read(root,"Other"), "Mod namespaces leaked");
    rejects([&] { commit(root,"Example",{},b); }, "Stale writer overwrote another mod call");
    rejects([&] { commit(root,"Example",a,std::string(256*1024+1,'x')); }, "Size limit ignored");
    rejects([&] { commit(root,"Example",a,std::string("a\0b",3)); }, "Null byte accepted");
    rejects([&] { commit(root,"Example",a,std::string("\x80",1)); }, "Non-UTF8 accepted");
    check(read(root,"Example") == a, "Failed commit lost data");
    {
        HANDLE locked = CreateFileW(file.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, 0, nullptr);
        check(locked != INVALID_HANDLE_VALUE, "Cannot lock fixture");
        rejects([&] { commit(root,"Example",a,b); }, "Commit replaced a locked file");
        CloseHandle(locked);
    }
    check(read(root,"Example") == a, "Failed atomic replace lost the old data");
    check(std::none_of(fs::directory_iterator(root),fs::directory_iterator(),
          [](const auto& entry){ return entry.path().extension() == L".tmp"; }), "Failed atomic replace leaked a temporary file");
    {
        auto prepared = trollheim::world_files::prepare(root, b);
        check(prepared->path.parent_path() == fs::canonical(root) && read(root, "Example") == a,
              "Preparing bytes changed live data or wrote inside Staging");
        const auto orphan = root / L".trollheim-write-4294967295-2.tmp";
        const auto unrelated = root / L".trollheim-write-not-a-ticket.tmp";
        const auto nested = stage / orphan.filename();
        const auto folder = root / L".trollheim-write-4294967295-3.tmp";
        set_bytes(orphan, "unfinished"); set_bytes(unrelated, "keep"); set_bytes(nested, "keep");
        fs::create_directory(folder);
        trollheim::world_files::sweep_orphans(root);
        check(!fs::exists(orphan) && fs::exists(prepared->path) && fs::exists(unrelated) &&
              fs::exists(nested) && fs::is_directory(folder), "Startup sweep selected the wrong files");
        fs::remove(unrelated); fs::remove(nested); fs::remove(folder);
        commit(root, "Example", a, "other");
        rejects([&] { trollheim::world_files::publish(root, "Example", a, *prepared); },
                "A delayed write overwrote a newer checkpoint");
        const auto temp_path = prepared->path;
        prepared.reset();
        check(!fs::exists(temp_path) && read(root, "Example") == "other", "Abandoned write leaked bytes");
        prepared = trollheim::world_files::prepare(root, a);
        trollheim::world_files::publish(root, "Example", "other", *prepared);
        check(prepared->path.empty() && read(root, "Example") == a, "Publication did not replace the file");
    }
    {
        const auto csroot = root.parent_path() / L"case-fixture" / L"SaveGames";
        const auto csdir = csroot / L"Staging" / L"TrollheimModData";
        fs::create_directories(csdir);
        HANDLE dir = CreateFileW(csdir.c_str(), FILE_WRITE_ATTRIBUTES, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                                 nullptr, OPEN_EXISTING, FILE_FLAG_BACKUP_SEMANTICS, nullptr);
        check(dir != INVALID_HANDLE_VALUE, "Cannot open case-sensitivity fixture");
        FILE_CASE_SENSITIVE_INFO mode{FILE_CS_FLAG_CASE_SENSITIVE_DIR};
        const bool sensitive = SetFileInformationByHandle(dir, FileCaseSensitiveInfo, &mode, sizeof(mode)) != FALSE;
        CloseHandle(dir);
        set_bytes(csdir / L"m-MixedName.json", a);
        check(read(csroot, "mixedname") == a, "Legacy mixed-case file was lost");
        commit(csroot, "MIXEDNAME", a, b);
        check(read(csroot, "MixedName") == b && std::distance(fs::directory_iterator(csdir), fs::directory_iterator()) == 1,
              "Casing created a parallel world file");
        if (sensitive) {
            set_bytes(csdir / L"m-mixedname.json", a);
            rejects([&]{ read(csroot, "MixedName"); }, "Ambiguous world data names were accepted");
        }
    }
    auto before = read(root,"Example");
    std::atomic<unsigned> successes{}, conflicts{};
    std::vector<std::thread> threads;
    for (unsigned i = 0; i < 8; ++i) threads.emplace_back([&,i] {
        try { commit(root,"Example",before,std::to_string(i)); ++successes; }
        catch (const std::exception&) { ++conflicts; }
    });
    for (auto& t : threads) t.join();
    check(successes == 1 && conflicts == 7, "CAS allowed concurrent lost updates");
    set_bytes(file,std::string(256*1024+1,'x'));
    rejects([&] { read(root,"Example"); }, "Oversize file was accepted");
    rejects([&] { commit(root,"Example",{},b); }, "Unreadable data was overwritten");
    fs::remove(file);
    set_bytes(file,std::string("x\0x",3));
    rejects([&] { read(root,"Example"); }, "Raw NUL was silently truncated");
    fs::remove(file);
    const auto outside = temp / L"target.json";
    set_bytes(outside,"{}");
    if (CreateSymbolicLinkW(file.c_str(), outside.c_str(), SYMBOLIC_LINK_FLAG_ALLOW_UNPRIVILEGED_CREATE)) {
        rejects([&] { read(root,"Example"); }, "File symlink was followed");
        rejects([&] { commit(root,"Example",{},b); }, "File symlink was replaced");
    }
    const auto relocated = temp / "RelocatedProfile" / "SaveGames";
    fs::create_directories(relocated.parent_path());
    junction(relocated, root);
    {
        commit(relocated,"Relocated",{},a);
        const auto actual = stage / "TrollheimModData" / "m-Relocated.json";
        check(read(root,"Relocated") == a, "Redirected save was written to the wrong root");
        HANDLE locked = CreateFileW(actual.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, 0, nullptr);
        check(locked != INVALID_HANDLE_VALUE, "Cannot lock redirected save");
        rejects([&] { commit(relocated,"Relocated",a,b); }, "Replaced a locked redirected save");
        CloseHandle(locked);
        check(read(relocated,"Relocated") == a, "Failed redirected commit lost data");
        commit(relocated,"Relocated",a,b);
        check(read(root,"Relocated") == b, "Redirected save failed to commit atomically");
        fs::remove(relocated);
    }
    const auto nested = temp / "OtherProfile" / "SaveGames";
    fs::create_directories(nested / "Staging");
    junction(nested / "Staging" / "TrollheimModData", stage / "TrollheimModData");
    rejects([&] { commit(nested,"Relocated",b,a); }, "A junction in a mod-owned path was followed");
    check(read(root,"Relocated") == b, "Rejected linked namespace changed the target");
    fs::remove(nested / "Staging" / "TrollheimModData");
    check(std::none_of(fs::recursive_directory_iterator(stage),fs::recursive_directory_iterator(),
          [](const auto& entry){ return entry.path().extension() == L".tmp"; }), "Temp file entered Staging");
}
}
int main() {
    const auto temp = fs::temp_directory_path() / (L"TrollheimWorldFilesTest-" + std::to_wstring(GetCurrentProcessId())
        + L"-" + std::to_wstring(GetTickCount64()));
    try {
        check(fs::create_directory(temp), "Could not reserve a new fixture directory");
    } catch (const std::exception& e) { std::cerr << e.what() << '\n'; return 1; }
    int result = 0;
    try { test(temp); } catch (const std::exception& e) { std::cerr << e.what() << '\n'; result = 1; }
    fs::remove_all(temp);
    if (!result) std::cout << "World data file fixtures passed\n";
    return result;
}
