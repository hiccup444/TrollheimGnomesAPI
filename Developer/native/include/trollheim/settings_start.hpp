#pragma once

#include <Mod/CppUserModBase.hpp>
#include <string>

namespace trollheim::settings {
class Registration {
public:
    explicit Registration(std::string mod_id);
    ~Registration();
    Registration(const Registration&) = delete;
    Registration& operator=(const Registration&) = delete;
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main);
    void stop();
private:
    std::string id_;
};

class SettingsMod : public RC::CppUserModBase {
public:
    explicit SettingsMod(std::string mod_id);
    ~SettingsMod() override;
    static void uninstall(RC::CppUserModBase* mod);

private:
    Registration registration_;
};
}
