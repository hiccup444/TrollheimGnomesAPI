#include <trollheim/settings.hpp>
#include <DynamicOutput/Output.hpp>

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
        {"Style", "Marker style", Choice{"Compass", {"Compass", "Dot", "Ring"}}},
        {"Scale", "Marker scale", Float{1.0, 0.5, 2.0, 0.05}, "x"},
        {"Distance", "Marker range", Integer{100, 25, 500, 25}, " m"}
    }, apply};
    return settings;
}
}
