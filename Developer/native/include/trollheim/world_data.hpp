#pragma once

#include <memory>
#include <optional>
#include <string>
#include <string_view>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } }

namespace trollheim::world_data {
struct Binding;
struct Connection;

class Store {
public:
    std::optional<std::string> read_json(std::string_view key) const;
    void write_json(std::string_view key, std::string_view json) const;
    void remove(std::string_view key) const;
private:
    friend class Client;
    Store(std::weak_ptr<Binding> binding, std::string id, std::string token);
    std::weak_ptr<Binding> binding_;
    std::string id_, token_;
};

class Client {
public:
    explicit Client(std::string mod_id);
    ~Client();
    Client(const Client&) = delete;
    Client& operator=(const Client&) = delete;
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void detach(RC::CStringView name);
    Store open() const;
private:
    std::string id_;
    std::unique_ptr<Connection> connection_;
};
}
