#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <trollheim/observe.hpp>
#include <trollheim/world_data.hpp>
#include <charconv>
#include <chrono>
#include <limits>

namespace {
using namespace trollheim::gameplay;
using trollheim::world_data::Client;
class NativeWorldNotes final : public RC::CppUserModBase {
    using Clock = std::chrono::steady_clock;
    inline static NativeWorldNotes* active{};
    Client data{"NativeWorldNotes"};
    bool counted{};
    Clock::time_point retry{};
    std::string last_error;
    void visit(const Frame& frame) {
        if (frame.world_changed) {
            counted = false;
            retry = {};
            last_error.clear();
        }
        if (counted || frame.phase != Phase::ready || frame.authority != true || Clock::now() < retry) return;
        try {
            auto store = data.open();
            const auto text = store.read_json("visits").value_or("0");
            unsigned visits{};
            const auto [next, error] = std::from_chars(text.data(), text.data() + text.size(), visits);
            if (error != std::errc{} || next != text.data() + text.size() ||
                visits == std::numeric_limits<unsigned>::max()) {
                counted = true;
                RC::Output::send(STR("[NativeWorldNotes] Invalid visit count; leaving this save untouched.\n"));
                return;
            }
            store.write_json("visits", std::to_string(++visits));
            counted = true;
            RC::Output::send(std::wstring_view(L"[NativeWorldNotes] Host visit " + std::to_wstring(visits) + L"\n"));
        } catch (const std::exception& e) {
            // The pawn can become ready while the save is still restoring.
            retry = Clock::now() + std::chrono::seconds(5);
            if (last_error != e.what()) {
                last_error = e.what();
                RC::Output::send(std::wstring_view(L"[NativeWorldNotes] " + std::wstring(last_error.begin(), last_error.end()) + L"\n"));
            }
        }
    }
public:
    Observer observer{"NativeWorldNotes", Options{1000}, [](const Context&, const Frame& frame) {
        if (active) active->visit(frame);
    }};
    NativeWorldNotes() {
        active = this;
        ModName = STR("NativeWorldNotes");
        ModAuthors = STR("Sniccup");
        ModVersion = STR("1.0.0");
        register_on_lua_start([](RC::CppUserModBase* self, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            auto& mod = *static_cast<NativeWorldNotes*>(self);
            mod.data.attach(name, main);
            mod.observer.attach(name, main);
        });
        register_on_lua_stop([](RC::CppUserModBase* self, RC::CStringView name, auto&, auto&, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<NativeWorldNotes*>(self)->data.detach(name);
        });
    }
    ~NativeWorldNotes() override { observer.stop(); active = nullptr; }
};
}
extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new NativeWorldNotes(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    delete mod;
}
