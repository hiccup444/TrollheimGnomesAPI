#include <Mod/CppUserModBase.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <trollheim/world_data.hpp>
#include <mutex>
#include <stdexcept>
#include <thread>

namespace RC::Unreal {
// This is the same UE4SS thread identity used by Lua's IsInGameThread().
__declspec(dllimport) std::thread::id GetGameThreadId();
}

namespace trollheim::world_data {
using Lua = RC::LuaMadeSimple::Lua;
struct Binding {
    std::recursive_mutex mutex;
    Lua* main{};
};
struct Connection {
    std::mutex mutex;
    std::shared_ptr<Binding> binding;
    void reset() {
        if (binding) {
            std::lock_guard lock(binding->mutex);
            binding->main = nullptr;
        }
        binding.reset();
    }
};
namespace {
bool runtime(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime");
}
std::optional<std::string> call(const std::weak_ptr<Binding>& token, std::string_view operation,
                                const std::string& id, std::string_view store = {},
                                std::string_view key = {}, std::string_view json = {}) {
    if (std::this_thread::get_id() != RC::Unreal::GetGameThreadId())
        throw std::runtime_error("World data requires the game thread");
    auto binding = token.lock();
    if (!binding) throw std::runtime_error("TrollheimRuntime is unavailable or has reloaded");
    std::lock_guard lock(binding->mutex);
    if (!binding->main) throw std::runtime_error("TrollheimRuntime has stopped");
    auto& lua = *binding->main;
    const auto bottom = lua.get_stack_size();
    struct StackGuard {
        Lua& lua; int bottom;
        ~StackGuard() { while (lua.get_stack_size() > bottom) lua.discard_value(-1); }
    } stack{lua, bottom};
    lua.prepare_function_call("TrollheimWorldDataV1");
    lua.set_string(operation); lua.set_string(id); lua.set_string(store);
    lua.set_string(key); lua.set_string(json);
    lua.call_function(5, 2);
    if (lua.is_string(-1)) throw std::runtime_error(std::string(lua.get_string(-1)));
    if (!lua.is_nil(-1)) throw std::runtime_error("Unexpected world data error result");
    lua.discard_value(-1);
    if (lua.is_nil(-1)) return {};
    if (!lua.is_string(-1)) throw std::runtime_error("Unexpected world data result");
    return std::string(lua.get_string(-1));
}
}
Client::Client(std::string id) : id_(std::move(id)), connection_(std::make_unique<Connection>()) {
    if (id_.empty() || id_.size() > 64 || id_.find_first_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ") != 0 ||
        id_.find_first_not_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-") != id_.npos)
        throw std::invalid_argument("Expected a mod folder ID of 1 to 64 ASCII characters");
}
Client::~Client() {
    std::lock_guard lock(connection_->mutex);
    connection_->reset();
}
void Client::attach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    std::lock_guard lock(connection_->mutex);
    connection_->reset();
    connection_->binding = std::make_shared<Binding>();
    connection_->binding->main = &main;
}
void Client::detach(RC::CStringView name) {
    if (!runtime(name)) return;
    std::lock_guard lock(connection_->mutex);
    connection_->reset();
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
std::optional<std::string> Store::read_json(std::string_view key) const {
    return call(binding_, "readJson", id_, token_, key);
}
void Store::write_json(std::string_view key, std::string_view json) const {
    if (!call(binding_, "writeJson", id_, token_, key, json))
        throw std::runtime_error("World data write failed");
}
void Store::remove(std::string_view key) const {
    if (!call(binding_, "remove", id_, token_, key)) throw std::runtime_error("World data removal failed");
}
}
