#include <Mod/CppUserModBase.hpp>
#include <windows.h>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <DynamicOutput/Output.hpp>
#include <trollheim/world_data.hpp>
#include "game_thread_lua.hpp"
#include <atomic>
#include <mutex>
#include <set>
#include <stdexcept>
#include <utility>

namespace trollheim::world_data {
using Lua = RC::LuaMadeSimple::Lua;
struct Binding {
    std::recursive_mutex mutex;
    Lua* main{};
    HANDLE retirement{};
    HANDLE write_owner() {
        if (!retirement) retirement = CreateEventW(nullptr, TRUE, FALSE, nullptr);
        if (!retirement) throw std::runtime_error("Cannot create world data owner");
        return retirement;
    }
    ~Binding() { if (retirement) CloseHandle(retirement); }
};
struct Watch {
    std::recursive_mutex mutex;
    std::weak_ptr<Binding> binding;
    std::string id;
    std::int64_t generation{};
    Client::Ready ready;
    Client::Leave leave;
    bool enabled{true}, entered{}, entering{}, leave_pending{};

    void leave_world() {
        if (!entered) return;
        if (entering) { leave_pending = true; return; }
        leave_pending = entered = false;
        if (leave) leave();
    }
    void release() noexcept {
        try { leave_world(); }
        catch (const std::exception& e) {
            const std::string message = "[TrollheimAPI] World data " + id + " cleanup: " + e.what() + "\n";
            RC::Output::send(std::wstring_view(std::wstring(message.begin(), message.end())));
        } catch (...) {
            RC::Output::send(STR("[TrollheimAPI] Native world data cleanup failed\n"));
        }
    }
    void disconnect() {
        binding.reset();
        release();
    }
    bool dispatch(std::int64_t source, std::string_view op, const std::string& token) {
        std::lock_guard lock(mutex);
        if (!enabled || binding.expired() || source != generation) return false;
        if (op == "active") return true;
        if (op == "leave") { leave_world(); return true; }
        if (op != "enter") throw std::invalid_argument("Unknown native world data callback");
        if (entered) return true;
        entered = entering = true;
        try { ready(Store(binding, id, token)); }
        catch (...) { entering = false; release(); throw; }
        entering = false;
        if (leave_pending) leave_world();
        return enabled && !binding.expired() && source == generation;
    }
};
struct Connection {
    std::mutex mutex;
    std::shared_ptr<Binding> binding;
    std::shared_ptr<Watch> watch;
    auto lock_watch() const {
        return watch ? std::unique_lock(watch->mutex) : std::unique_lock<std::recursive_mutex>{};
    }
    bool replace(std::shared_ptr<Binding> next, Lua* expected = nullptr) {
        std::shared_ptr<Binding> previous;
        {
            std::lock_guard lock(mutex);
            if (expected && (!binding || binding->main != expected)) return false;
            previous = std::exchange(binding, std::move(next));
        }
        if (previous) {
            std::lock_guard lock(previous->mutex);
            if (previous->retirement) SetEvent(previous->retirement);
            previous->main = nullptr;
        }
        return true;
    }
};
namespace {
std::mutex registry_mutex;
std::weak_ptr<Watch> registry;
std::atomic<std::int64_t> next_generation{};

std::shared_ptr<Watch> current_watch() {
    std::lock_guard lock(registry_mutex);
    return registry.lock();
}
void retire_watch(const std::shared_ptr<Watch>& watch) {
    watch->enabled = false;
    {
        std::lock_guard lock(registry_mutex);
        if (registry.lock() == watch) registry.reset();
    }
    watch->release();
}
bool runtime(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime");
}
std::optional<std::string> read_text(const Lua& lua) {
    if (lua.is_nil(-1)) return {};
    if (!lua.is_string(-1)) throw std::runtime_error("Unexpected world data result");
    return std::string(lua.get_string(-1));
}
void push_keys(const Lua& lua, const std::vector<std::string>& keys) {
    auto table = lua.prepare_new_table();
    std::int64_t index = 0;
    for (const auto& key : keys) {
        lua.set_integer(++index);
        lua.set_string(key);
        table.fuse_pair();
    }
    table.make_local();
}
template<class Arguments, class Result = decltype(&read_text)>
auto request(const std::weak_ptr<Binding>& token, std::string_view operation,
             const std::string& id, std::string_view store, Arguments arguments, Result result = read_text) {
    detail::require_game_thread("World data");
    auto binding = token.lock();
    if (!binding) throw std::runtime_error("TrollheimRuntime is unavailable or has reloaded");
    std::lock_guard lock(binding->mutex);
    if (!binding->main) throw std::runtime_error("TrollheimRuntime has stopped");
    auto& lua = *binding->main;
    const detail::LuaStack stack(lua);
    lua.prepare_function_call("TrollheimWorldDataV1");
    lua.set_string(operation); lua.set_string(id); lua.set_string(store);
    arguments(lua);
    if (operation == "updateAsyncJson") {
        lua.set_integer(reinterpret_cast<std::intptr_t>(binding->write_owner()));
        lua.call_function(6, 2);
    } else lua.call_function(5, 2);
    detail::check_lua_error(lua);
    return result(lua);
}
std::optional<std::string> call(const std::weak_ptr<Binding>& token, std::string_view operation,
                                const std::string& id, std::string_view store = {},
                                std::string_view key = {}, std::string_view json = {}) {
    return request(token, operation, id, store, [&](const Lua& lua) {
        lua.set_string(key);
        lua.set_string(json);
    });
}
}
Client::Client(std::string id, Ready ready, Leave leave) : id_(std::move(id)), connection_(std::make_unique<Connection>()) {
    if (id_.empty() || id_.size() > 64 || id_.find_first_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ") != 0 ||
        id_.find_first_not_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-") != id_.npos)
        throw std::invalid_argument("Expected a mod folder ID of 1 to 64 ASCII characters");
    if (!ready && leave) throw std::invalid_argument("World data cleanup requires a ready callback");
    if (ready) {
        auto watch = std::make_shared<Watch>();
        watch->id = id_;
        watch->ready = std::move(ready);
        watch->leave = std::move(leave);
        std::lock_guard lock(registry_mutex);
        if (!registry.expired()) throw std::logic_error("Only one world data watcher can register per mod DLL");
        registry = connection_->watch = std::move(watch);
    }
}
Client::~Client() {
    if (auto watch = connection_->watch) {
        std::lock_guard lock(watch->mutex);
        watch->entering = false;
        retire_watch(watch);
    }
    connection_->replace({});
}
void Client::attach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    auto binding = std::make_shared<Binding>();
    binding->main = &main;
    auto watch = connection_->watch;
    auto lock = connection_->lock_watch();
    connection_->replace(binding);
    if (watch) {
        watch->disconnect();
        // A leave callback can detach or attach another runtime.
        if (watch->enabled && connection_->binding == binding) {
            watch->binding = binding;
            watch->generation = ++next_generation;
            const auto generation = watch->generation;
            const auto number = std::to_string(generation);
            try {
                main.execute_string("if TrollheimRegisterWorldDataV1 then TrollheimRegisterWorldDataV1('"
                    + id_ + "'," + number + ") else TrollheimNativeWorldData = TrollheimNativeWorldData or {}; "
                    "TrollheimNativeWorldData['" + id_ + "']=" + number + " end");
            } catch (...) {
                if (watch->enabled && watch->generation == generation && connection_->replace({}, &main)) watch->disconnect();
                throw;
            }
        }
    }
}
void Client::detach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    auto watch = connection_->watch;
    auto lock = connection_->lock_watch();
    if (!connection_->replace({}, &main)) return;
    if (watch) watch->disconnect();
}
void Client::stop_watching() {
    if (auto watch = connection_->watch) {
        std::lock_guard lock(watch->mutex);
        retire_watch(watch);
    }
}
Store Client::open() const {
    std::weak_ptr<Binding> binding;
    {
        std::lock_guard lock(connection_->mutex);
        binding = connection_->binding;
    }
    auto token = call(binding, "open", id_);
    if (!token) throw std::runtime_error("No host world data is available");
    return Store(binding, id_, *token);
}
Store::Store(std::weak_ptr<Binding> binding, std::string id, std::string token)
    : binding_(std::move(binding)), id_(std::move(id)), token_(std::move(token)) {}
namespace {
class FinishedWriteError : public std::runtime_error { using std::runtime_error::runtime_error; };
}
WriteBuffer Store::buffer() const { return WriteBuffer(*this); }
WriteBuffer::WriteBuffer(Store store) : store_(std::move(store)) {}
WriteBuffer::WriteBuffer(WriteBuffer&& other) : store_(other.store_) {
    pending_.swap(other.pending_);
    receipt_.swap(other.receipt_);
    bytes_ = std::exchange(other.bytes_, 0);
}
void WriteBuffer::stage(std::string key, std::optional<std::string> value) {
    if (!receipt_.empty()) throw std::logic_error("World data buffer flush already in progress");
    if (key.empty() || key.size() > 128) throw std::invalid_argument("Invalid world data key length");
    const auto prior = pending_.find(key);
    const auto size = bytes_ + (prior == pending_.end() ? key.size() : 0)
        - (prior != pending_.end() && prior->second ? prior->second->size() : 0)
        + (value ? value->size() : 0);
    if (size > 256 * 1024) throw std::length_error("Buffered world data exceeds 256 KiB");
    pending_.insert_or_assign(std::move(key), std::move(value));
    bytes_ = size;
}
void WriteBuffer::write_json(std::string key, std::string json) {
    stage(std::move(key), std::move(json));
}
void WriteBuffer::remove(std::string key) { stage(std::move(key), std::nullopt); }
void WriteBuffer::clear() {
    if (!receipt_.empty()) throw std::logic_error("World data buffer flush already in progress");
    pending_.clear();
    bytes_ = 0;
}
void WriteBuffer::flush() { submit(false); }
void WriteBuffer::flush_async() { receipt_ = submit(true); }
bool WriteBuffer::cancel() {
    if (receipt_.empty()) return false;
    const bool stopped = store_.cancel_write(receipt_);
    if (stopped) receipt_.clear();
    return stopped;
}
bool WriteBuffer::finish() {
    if (receipt_.empty()) throw std::logic_error("No world data flush in progress");
    try {
        if (!store_.write_finished(receipt_)) return false;
    } catch (const FinishedWriteError&) {
        receipt_.clear();
        throw;
    }
    receipt_.clear();
    clear();
    return true;
}
std::string WriteBuffer::submit(bool async) {
    if (!receipt_.empty()) throw std::logic_error("World data buffer flush already in progress");
    std::vector<JsonWrite> writes;
    std::vector<std::string> removes;
    for (const auto& [key, value] : pending_) {
        if (value) writes.push_back({key, *value});
        else removes.push_back(key);
    }
    if (async) return store_.update_async(writes, removes);
    store_.update(writes, removes);
    clear();
    return {};
}
std::optional<std::string> Store::read_json(std::string_view key) const {
    return call(binding_, "readJson", id_, token_, key);
}
std::vector<std::optional<std::string>> Store::read_many(const std::vector<std::string>& keys) const {
    return request(binding_, "readManyJson", id_, token_, [&](const Lua& lua) {
        push_keys(lua, keys);
        lua.set_nil();
    }, [&](const Lua& lua) {
        if (!lua.is_table(-1)) throw std::runtime_error("Unexpected world data values");
        std::vector<std::optional<std::string>> values;
        values.reserve(keys.size());
        for (std::size_t i = 0; i < keys.size(); ++i) {
            lua.rawgeti(-1, static_cast<std::int64_t>(i + 1));
            if (lua.is_nil(-1)) {
                values.emplace_back();
                lua.discard_value(-1);
            } else {
                if (!lua.is_string(-1)) throw std::runtime_error("Unexpected world data value");
                values.emplace_back(lua.get_string(-1));
            }
        }
        return values;
    });
}
void Store::write_json(std::string_view key, std::string_view json) const {
    if (!call(binding_, "writeJson", id_, token_, key, json))
        throw std::runtime_error("World data write failed");
}
void Store::remove(std::string_view key) const {
    if (!call(binding_, "remove", id_, token_, key)) throw std::runtime_error("World data removal failed");
}
namespace {
void push_update(const Lua& lua, const std::vector<JsonWrite>& values, const std::vector<std::string>& remove_keys) {
    auto writes = lua.prepare_new_table();
    std::set<std::string_view> seen;
    for (const auto& value : values) {
        if (!seen.insert(value.key).second) throw std::invalid_argument("Duplicate key to write: " + value.key);
        lua.set_string(value.key);
        lua.set_string(value.json);
        writes.fuse_pair();
    }
    writes.make_local();
    push_keys(lua, remove_keys);
}
}
std::string Store::update_async(const std::vector<JsonWrite>& values, const std::vector<std::string>& remove_keys) const {
    auto receipt = request(binding_, "updateAsyncJson", id_, token_, [&](const Lua& lua) { push_update(lua, values, remove_keys); });
    if (!receipt) throw std::runtime_error("World data write was not scheduled");
    return *receipt;
}
bool Store::cancel_write(std::string_view receipt) const {
    auto result = call(binding_, "cancelWrite", id_, token_, receipt);
    return result && *result == "cancelled";
}
bool Store::write_finished(std::string_view receipt) const {
    auto value = call(binding_, "writeStatus", id_, token_, receipt);
    if (!value) throw std::runtime_error("World data write receipt unavailable");
    if (*value == "expired") throw FinishedWriteError("World data write receipt expired");
    if (value->starts_with("failed: ")) throw FinishedWriteError(value->substr(8));
    if (*value == "pending") return false;
    if (*value != "committed") throw std::runtime_error("Unexpected world data write status");
    return true;
}
void Store::update(const std::vector<JsonWrite>& values, const std::vector<std::string>& remove_keys) const {
    auto result = request(binding_, "updateJson", id_, token_, [&](const Lua& lua) { push_update(lua, values, remove_keys); });
    if (!result) throw std::runtime_error("World data update failed");
}
}

extern "C" __declspec(dllexport) int TrollheimWorldDataWatchV1(lua_State* state) {
    RC::LuaMadeSimple::Lua lua(state);
    try {
        const auto watch = trollheim::world_data::current_watch();
        if (!watch) { lua.set_bool(false); return 1; }
        if (!lua.is_integer()) throw std::invalid_argument("Missing world data callback generation");
        const auto generation = lua.get_integer();
        if (!lua.is_string()) throw std::invalid_argument("Missing world data callback operation");
        const std::string op(lua.get_string());
        std::string token;
        if (op == "enter") {
            if (!lua.is_string()) throw std::invalid_argument("Missing world data context token");
            token = lua.get_string();
        }
        lua.set_bool(watch->dispatch(generation, op, token));
        return 1;
    } catch (const std::exception& e) {
        lua.set_nil(); lua.set_string(e.what());
    } catch (...) {
        lua.set_nil(); lua.set_string("Native world data callback failed");
    }
    return 2;
}
