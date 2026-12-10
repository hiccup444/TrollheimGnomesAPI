#include <string_view>
#include <trollheim/generated/all.hpp>

using namespace std::literals;
using Inventory = trollheim::VallhundGame::type_OL_InventoryComponent;
using Map = trollheim::OLWorldMap::type_OL_MapManager;
using Construction = trollheim::Angelscript::type_ConstructionComponent_AS;
static_assert(Inventory::path == L"/Script/VallhundGame.OL_InventoryComponent"sv);
static_assert(Inventory::fn_GetItemCountById == L"/Script/VallhundGame.OL_InventoryComponent:GetItemCountById"sv);
static_assert(Map::fn_GetUVPositionFromWorldLocation == L"/Script/OLWorldMap.OL_MapManager:GetUVPositionFromWorldLocation"sv);
static_assert(Construction::field_CurrentConstructionMode == L"CurrentConstructionMode"sv);

int main() {}
