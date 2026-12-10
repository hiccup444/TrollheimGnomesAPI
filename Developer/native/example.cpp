#include <DynamicOutput/DynamicOutput.hpp>
#include <Mod/CppUserModBase.hpp>
#include <Unreal/CoreUObject/UObject/Class.hpp>
#include <Unreal/UObjectGlobals.hpp>
#include <trollheim/generated/OLWorldMap.hpp>
#include <trollheim/generated/VallhundGame.hpp>

namespace {
using namespace RC;

class TrollheimNativeExample final : public CppUserModBase {
public:
    TrollheimNativeExample() {
        ModName = STR("TrollheimNativeExample");
        ModVersion = STR("1.0.0");
        ModAuthors = STR("Sniccup");
        ModDescription = STR("Checks the inventory and world-map reflection paths on startup.");
    }

    void on_unreal_init() override {
        using Inventory = trollheim::VallhundGame::type_OL_InventoryComponent;
        using Map = trollheim::OLWorldMap::type_OL_MapManager;
        report(Inventory::fn_GetItemCountById);
        report(Map::fn_GetUVPositionFromWorldLocation);
    }

private:
    static void report(const wchar_t* path) {
        auto* function = Unreal::UObjectGlobals::StaticFindObject<Unreal::UFunction*>(nullptr, nullptr, path);
        if (function) {
            Output::send<LogLevel::Verbose>(STR("[TrollheimNativeExample] Found {}\n"), path);
        } else {
            Output::send<LogLevel::Warning>(STR("[TrollheimNativeExample] Could not resolve {}\n"), path);
        }
    }
};
}

extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() {
    return new TrollheimNativeExample();
}

extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    delete mod;
}
