#pragma once

#include <Mod/CppUserModBase.hpp>
#include <string>

namespace trollheim::settings {
class SettingsMod : public RC::CppUserModBase {
public:
    explicit SettingsMod(std::string mod_id);
    ~SettingsMod() override;
    static void uninstall(RC::CppUserModBase* mod);

private:
    std::string mod_id_;
};
}
