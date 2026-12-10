#pragma once

#include <mutex>
#include <string>
#include <string_view>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } }

namespace trollheim::hud {
class Client {
public:
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    bool notify(std::string_view title, std::string_view message, std::string& error) const;
private:
    mutable std::recursive_mutex mutex_;
    RC::LuaMadeSimple::Lua* main_{};
};
}
