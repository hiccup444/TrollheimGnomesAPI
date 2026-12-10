#define NOMINMAX
#include <windows.h>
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
    const auto file = stage / L"TrollheimModData" / L"m-Example.json";
    const std::string a = R"({"label":"caf\u00e9"})", b = R"({"label":"B"})";
    commit(root,"Example",{},a);
    check(read(root,"Example") == a && !read(root,"Other"), "Mod namespaces leaked");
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
    check(read(root,"Example") == a && fs::is_empty(root.parent_path() / L"TrollheimModDataTemp"),
          "Failed atomic replace left partial data");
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
