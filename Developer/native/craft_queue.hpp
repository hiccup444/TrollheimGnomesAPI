#pragma once
#include <cstdint>
#include <deque>
#include <map>
#include <memory>
#include <mutex>
#include <string>
#include <utility>

namespace trollheim::craft {
struct Event {
    std::string component_path;
    std::uintptr_t identity;
};

struct Inbox {
    std::deque<std::shared_ptr<const Event>> events;
    bool overflow = false;
};

// One stream per reflected function. Only matching completions enter this lock.
struct Stream {
    std::mutex mutex;
    std::map<std::uint64_t, Inbox> listeners;
    std::uint64_t hook{};
    void publish(Event event) {
        auto shared = std::make_shared<const Event>(std::move(event));
        std::lock_guard lock(mutex);
        for (auto& [id, inbox] : listeners) {
            if (inbox.overflow) continue;
            if (inbox.events.size() >= 1024) {
                inbox.overflow = true;
                inbox.events.clear();
            } else {
                inbox.events.push_back(shared);
            }
        }
    }
};
}
