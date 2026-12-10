#pragma once
#include <cstdint>
#include <mutex>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } }

namespace trollheim::requirements {
struct Field {
    std::optional<std::string> type, name;
    std::uint64_t flags{}, without_flags{};
    std::optional<int> array_dim;
};
struct Property {
    std::string path;
    Field field;
};
struct Function {
    std::string path;
    std::optional<std::vector<Field>> parameters;
    std::optional<Field> returns;
    bool returns_void{};
    std::uint32_t flags{}, without_flags{};
};

class Client {
public:
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    bool check(std::string_view minimum, const std::vector<std::string>& functions,
               const std::vector<std::string>& properties, std::string& error) const;
    bool check_signatures(std::string_view minimum, const std::vector<Function>& functions,
                          const std::vector<Property>& properties, std::string& error) const;
private:
    mutable std::recursive_mutex mutex_;
    RC::LuaMadeSimple::Lua* main_{};
};
}
