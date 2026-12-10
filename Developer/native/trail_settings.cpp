#include <trollheim/settings.hpp>
#include <DynamicOutput/Output.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>

namespace trollheim::settings {
namespace {
struct MarkerOptions {
    bool visible = true;
    std::string style = "Compass";
    double scale = 1.0;
    std::int64_t distance = 100;
} markers;

void apply(const std::string& key, const Value& value) {
    if (key == "Visible") markers.visible = std::get<bool>(value);
    else if (key == "Style") markers.style = std::get<std::string>(value);
    else if (key == "Scale") markers.scale = std::get<double>(value);
    else if (key == "Distance") markers.distance = std::get<std::int64_t>(value);

    const auto message = "[NativeTrailMarkers] " + key + " applied; style=" + markers.style +
        " visible=" + (markers.visible ? "true" : "false") + " scale=" + std::to_string(markers.scale) +
        " distance=" + std::to_string(markers.distance) + "\n";
    const std::wstring line(message.begin(), message.end());
    RC::Output::send(std::wstring_view(line));
}
}

const Page& page() {
    static const Page settings{"Native Trail Markers", {
        {"Visible", "Show markers", Toggle{true}},
        {"Style", "Marker style", Choice{"Compass", {"Compass", "Dot", "Ring"},
            {{"Compass", "Compass pointer"}, {"Dot", "Small dot"}}}},
        {"Scale", "Marker scale", Float{1.0, 0.5, 2.0, 0.05}, "x"},
        {"Distance", "Marker range", Integer{100, 25, 500, 25}, " m"}
    }, apply};
    return settings;
}
}

extern "C" __declspec(dllexport) int TrollheimTrailPresetV1(lua_State* state) {
    namespace settings = trollheim::settings;
    RC::LuaMadeSimple::Lua lua(state);
    try {
        if (!lua.is_string()) throw std::invalid_argument("Expected show, compact or wide");
        const std::string action(lua.get_string());
        if (action == "compact" || action == "wide") {
            const bool compact = action == "compact";
            settings::set_many({
                {"Visible", true}, {"Style", std::string(compact ? "Dot" : "Compass")},
                {"Scale", compact ? 0.75 : 1.5}, {"Distance", std::int64_t(compact ? 50 : 250)}
            });
        } else if (action != "show") throw std::invalid_argument("Expected show, compact or wide");
        const auto message = std::string("Visible=") + (std::get<bool>(settings::get("Visible")) ? "true" : "false")
            + " Style=" + std::get<std::string>(settings::get("Style"))
            + " Scale=" + std::to_string(std::get<double>(settings::get("Scale")))
            + " Distance=" + std::to_string(std::get<std::int64_t>(settings::get("Distance")));
        lua.set_string(message);
        return 1;
    } catch (const std::exception& e) {
        lua.set_nil(); lua.set_string(e.what());
        return 2;
    }
}
