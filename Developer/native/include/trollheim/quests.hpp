#pragma once

#include <optional>
#include <string>
#include <tuple>

namespace trollheim::gameplay {
struct TrackedQuest {
    std::string tag;
    std::optional<std::string> title;
    std::optional<bool> active, completed, ready_for_turn_in;
    bool operator==(const TrackedQuest& other) const {
        return std::tie(tag, title, active, completed, ready_for_turn_in)
            == std::tie(other.tag, other.title, other.active, other.completed, other.ready_for_turn_in);
    }
};
struct QuestSnapshot {
    std::optional<TrackedQuest> tracked;
    bool operator==(const QuestSnapshot& other) const { return tracked == other.tracked; }
};
}
