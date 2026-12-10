#pragma once
#include <mutex>
#include <string>
#include <string_view>
#include <vector>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } }

namespace trollheim::requirements {
class Client {
public:
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    bool check(std::string_view minimum, const std::vector<std::string>& functions,
               const std::vector<std::string>& properties, std::string& error) const;
private:
    mutable std::recursive_mutex mutex_;
    RC::LuaMadeSimple::Lua* main_{};
};
}
