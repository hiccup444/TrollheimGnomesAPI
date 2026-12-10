#pragma once

#include <map>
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
class WriteBuffer;

struct JsonWrite {
    std::string key;
    std::string json;
};

class Store {
public:
    WriteBuffer buffer() const;
    std::optional<std::string> read_json(std::string_view key) const;
    std::vector<std::optional<std::string>> read_many(const std::vector<std::string>& keys) const;
    void write_json(std::string_view key, std::string_view json) const;
    void remove(std::string_view key) const;
    std::string update_async(const std::vector<JsonWrite>& values, const std::vector<std::string>& remove_keys = {}) const;
    bool cancel_write(std::string_view receipt) const;
    bool write_finished(std::string_view receipt) const;
    void update(const std::vector<JsonWrite>& values, const std::vector<std::string>& remove_keys = {}) const;
private:
    friend class Client;
    friend struct Watch;
    Store(std::weak_ptr<Binding> binding, std::string id, std::string token);
    std::weak_ptr<Binding> binding_;
    std::string id_, token_;
};

class WriteBuffer {
public:
    WriteBuffer(const WriteBuffer&) = delete;
    WriteBuffer& operator=(const WriteBuffer&) = delete;
    WriteBuffer(WriteBuffer&& other);
    WriteBuffer& operator=(WriteBuffer&&) = delete;
    void write_json(std::string key, std::string json);
    void remove(std::string key);
    void flush();
    void flush_async();
    bool finish();
    bool cancel();
    void clear();
private:
    friend class Store;
    explicit WriteBuffer(Store store);
    void stage(std::string key, std::optional<std::string> value);
    std::string submit(bool async);
    Store store_;
    std::map<std::string, std::optional<std::string>> pending_;
    std::size_t bytes_{};
    std::string receipt_;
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
