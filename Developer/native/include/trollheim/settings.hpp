#pragma once

#include <cstdint>
#include <map>
#include <string>
#include <string_view>
#include <variant>
#include <vector>

namespace trollheim::settings {
using Value = std::variant<bool, std::int64_t, double, std::string>;
struct Change { std::string key; Value value; };

// Game-thread access to this DLL's registered page.
Value get(std::string_view key);
void set(std::string_view key, const Value& value);
void set_many(const std::vector<Change>& changes);

struct Toggle { bool initial; };
struct Integer { std::int64_t initial, min, max, step = 1; };
struct Float { double initial, min, max, step; };
struct Choice {
    std::string initial;
    std::vector<std::string> options;
    std::map<std::string, std::string> labels{};
};

struct Row {
    std::string key, label;
    std::variant<Toggle, Integer, Float, Choice> control;
    std::string suffix;
};

struct Page {
    std::string title;
    std::vector<Row> rows;
    void (*apply)(const std::string& key, const Value& value);
    std::string file = "TrollheimSettings.ini";
};

// Define this in the mod. Its rows must keep the same order throughout the session.
const Page& page();
}
