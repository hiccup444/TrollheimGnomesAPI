#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include "world_files.hpp"
#include <atomic>
#include <map>
#include <mutex>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <stdexcept>

namespace {
using Lua = RC::LuaMadeSimple::Lua;
namespace files = trollheim::world_files;
struct Job {
    HMODULE module{};
    HANDLE retirement{};
    ~Job() { if (retirement) CloseHandle(retirement); }
    bool retired() const { return retirement && WaitForSingleObject(retirement, 0) != WAIT_TIMEOUT; }
    std::filesystem::path root;
    std::string id, document;
    std::optional<std::string> expected;
    std::unique_ptr<files::Prepared> prepared;
    std::string error;
    std::atomic<bool> done{};
};
std::mutex jobs_mutex;
std::map<std::int64_t, std::shared_ptr<Job>> jobs;
std::int64_t next_job{};
std::atomic<unsigned> workers{};

void CALLBACK prepare_on_worker(PTP_CALLBACK_INSTANCE instance, void* argument) {
    std::unique_ptr<std::shared_ptr<Job>> owner(static_cast<std::shared_ptr<Job>*>(argument));
    auto& job = **owner;
    FreeLibraryWhenCallbackReturns(instance, job.module);
    try { job.prepared = files::prepare(job.root, job.document); }
    catch (const std::exception& e) { job.error = e.what(); }
    catch (...) { job.error = "World data preparation failed"; }
    job.done.store(true, std::memory_order_release);
    --workers;
}

template<class Fn>
int run(lua_State* state, Fn fn) {
    Lua lua(state);
    try {
        if (!lua.is_string()) throw std::invalid_argument("Missing save directory");
        const auto root = std::filesystem::u8path(lua.get_string());
        if (!lua.is_string()) throw std::invalid_argument("Missing mod ID");
        const std::string id(lua.get_string());
        fn(lua, root, id);
        return 1;
    } catch (const std::exception& error) {
        lua.set_nil(); lua.set_string(error.what());
        return 2;
    }
}
}

extern "C" __declspec(dllexport) int SweepWorldDataV1(lua_State* state) {
    Lua lua(state);
    try {
        if (!lua.is_string()) throw std::invalid_argument("Missing save directory");
        files::sweep_orphans(std::filesystem::u8path(lua.get_string()));
        lua.set_bool(true);
        return 1;
    } catch (const std::exception& error) {
        lua.set_nil(); lua.set_string(error.what()); return 2;
    }
}

extern "C" __declspec(dllexport) int ReadWorldDataV1(lua_State* state) {
    return run(state, [](Lua& lua, const auto& root, const auto& id) {
        const auto bytes = trollheim::world_files::read(root, id);
        if (bytes) lua.set_string(*bytes); else lua.set_nil();
    });
}
extern "C" __declspec(dllexport) int CommitWorldDataV1(lua_State* state) {
    return run(state, [](Lua& lua, const auto& root, const auto& id) {
        std::optional<std::string> expected;
        if (lua.is_string()) expected = std::string(lua.get_string());
        else if (lua.is_nil()) lua.discard_value();
        else throw std::invalid_argument("Invalid prior world data");
        if (!lua.is_string()) throw std::invalid_argument("Missing world data");
        const std::string bytes(lua.get_string());
        trollheim::world_files::commit(root, id, expected, bytes);
        lua.set_bool(true);
    });
}

extern "C" __declspec(dllexport) int PrepareWorldDataV1(lua_State* state) {
    return run(state, [](Lua& lua, const auto& root, const auto& id) {
        auto job = std::make_shared<Job>();
        job->root = root;
        job->id = id;
        if (lua.is_string()) job->expected = std::string(lua.get_string());
        else if (lua.is_nil()) lua.discard_value();
        else throw std::invalid_argument("Invalid prior world data");
        if (!lua.is_string()) throw std::invalid_argument("Missing world data");
        job->document = lua.get_string();
        if (lua.get_stack_size() > 0 && lua.is_integer()) {
            const auto handle = reinterpret_cast<HANDLE>(static_cast<std::intptr_t>(lua.get_integer()));
            if (!DuplicateHandle(GetCurrentProcess(), handle, GetCurrentProcess(), &job->retirement, SYNCHRONIZE, FALSE, 0))
                throw std::runtime_error("World data owner is unavailable");
        }
        if (job->document.size() > files::max_bytes) throw std::length_error("World data exceeds 256 KiB");
        auto argument = std::make_unique<std::shared_ptr<Job>>(job);
        std::lock_guard lock(jobs_mutex);
        if (jobs.size() >= 8 || workers.load() >= 8) throw std::runtime_error("World data write queue is full");
        const auto ticket = ++next_job;
        jobs.emplace(ticket, job);
        if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS,
            reinterpret_cast<LPCWSTR>(&prepare_on_worker), &job->module)) {
            jobs.erase(ticket);
            throw std::runtime_error("Cannot retain world data worker module");
        }
        auto raw = argument.release();
        ++workers;
        if (!TrySubmitThreadpoolCallback(prepare_on_worker, raw, nullptr)) {
            --workers;
            delete raw;
            FreeLibrary(job->module);
            jobs.erase(ticket);
            throw std::runtime_error("Cannot start world data worker");
        }
        lua.set_integer(ticket);
    });
}

extern "C" __declspec(dllexport) int FinishWorldDataV1(lua_State* state) {
    Lua lua(state);
    try {
        if (!lua.is_integer()) throw std::invalid_argument("Expected world data ticket");
        const auto ticket = lua.get_integer();
        if (!lua.is_bool()) throw std::invalid_argument("Expected publication decision");
        const bool publish = lua.get_bool();
        std::shared_ptr<Job> job;
        {
            std::lock_guard lock(jobs_mutex);
            auto it = jobs.find(ticket);
            if (it == jobs.end()) throw std::runtime_error("World data ticket expired");
            if (publish && !it->second->retired() && !it->second->done.load(std::memory_order_acquire)) { lua.set_bool(false); return 1; }
            job = std::move(it->second);
            jobs.erase(it);
        }
        if (publish) {
            if (job->retired()) throw std::runtime_error("World data write owner has stopped");
            if (!job->error.empty()) throw std::runtime_error(job->error);
            files::publish(job->root, job->id, job->expected, *job->prepared);
        }
        lua.set_bool(true); return 1;
    } catch (const std::exception& e) {
        lua.set_nil(); lua.set_string(e.what()); return 2;
    }
}
