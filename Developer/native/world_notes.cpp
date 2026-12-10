#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <trollheim/world_data.hpp>
#include <charconv>
#include <chrono>
#include <limits>
#include <stdexcept>

namespace {
void count_visit(const trollheim::world_data::Store& store) {
    const auto text = store.read_json("visits").value_or("0");
    unsigned visits{};
    const auto [next, error] = std::from_chars(text.data(), text.data() + text.size(), visits);
    if (error != std::errc{} || next != text.data() + text.size() ||
        visits == std::numeric_limits<unsigned>::max())
        throw std::runtime_error("Invalid saved visit count");
    const auto now = std::chrono::system_clock::now().time_since_epoch();
    const auto seconds = std::chrono::duration_cast<std::chrono::seconds>(now).count();
    store.update({{"visits", std::to_string(++visits)}, {"lastVisitUnix", std::to_string(seconds)}});
    RC::Output::send(std::wstring_view(L"[NativeWorldNotes] Host visit " + std::to_wstring(visits) + L"\n"));
}

class NativeWorldNotes final : public RC::CppUserModBase {
    trollheim::world_data::Client data{"NativeWorldNotes", count_visit};
public:
    NativeWorldNotes() {
        ModName = STR("NativeWorldNotes");
        ModAuthors = STR("Sniccup");
        ModVersion = STR("1.0.0");
        register_on_lua_start([](RC::CppUserModBase* self, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<NativeWorldNotes*>(self)->data.attach(name, main);
        });
        register_on_lua_stop([](RC::CppUserModBase* self, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<NativeWorldNotes*>(self)->data.detach(name, main);
        });
    }
};
}

extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new NativeWorldNotes(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) { delete mod; }
