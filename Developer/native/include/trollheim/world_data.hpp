#pragma once

#include <memory>
#include <functional>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } }

namespace trollheim::world_data {
struct Binding;
struct Connection;
struct Watch;

struct JsonWrite {
    std::string key;
    std::string json;
};

class Store {
public:
    std::optional<std::string> read_json(std::string_view key) const;
    std::vector<std::optional<std::string>> read_many(const std::vector<std::string>& keys) const;
    void write_json(std::string_view key, std::string_view json) const;
    void remove(std::string_view key) const;
    void update(const std::vector<JsonWrite>& values, const std::vector<std::string>& remove_keys = {}) const;
private:
    friend class Client;
    friend struct Watch;
    Store(std::weak_ptr<Binding> binding, std::string id, std::string token);
    std::weak_ptr<Binding> binding_;
    std::string id_, token_;
};

class Client {
public:
    using Ready = std::function<void(const Store&)>;
    using Leave = std::function<void()>;
    explicit Client(std::string mod_id, Ready ready = {}, Leave leave = {});
    ~Client();
    Client(const Client&) = delete;
    Client& operator=(const Client&) = delete;
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void stop_watching();
    Store open() const;
private:
    std::string id_;
    std::unique_ptr<Connection> connection_;
};
}
