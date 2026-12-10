#pragma once
#include <cstdint>
#include <deque>
#include <map>
#include <memory>
#include <mutex>
#include <set>
#include <string>
#include <tuple>
#include <utility>

namespace trollheim::craft {
struct Event {
    std::string component_path;
    std::uintptr_t identity;
};

struct Inbox {
    using Entry = std::shared_ptr<const Event>;
    struct SubjectOrder {
        bool operator()(const Entry& left, const Entry& right) const {
            return std::tie(left->identity, left->component_path) < std::tie(right->identity, right->component_path);
        }
    };
    std::deque<Entry> events;
    std::set<Entry, SubjectOrder> pending_subjects;
    bool overflow = false;
    void discard_front() {
        if (!pending_subjects.empty()) pending_subjects.erase(events.front());
        events.pop_front();
    }
};

// One stream per reflected function. Only matching completions enter this lock.
struct Stream {
    explicit Stream(bool coalesce = false) : coalesce_subjects(coalesce) {}
    const bool coalesce_subjects;
    std::mutex mutex;
    std::map<std::uint64_t, Inbox> listeners;
    std::uint64_t hook{};
    void publish(Event event) {
        auto shared = std::make_shared<const Event>(std::move(event));
        std::lock_guard lock(mutex);
        for (auto& [id, inbox] : listeners) {
            if (inbox.overflow) continue;
            if (coalesce_subjects && !inbox.pending_subjects.insert(shared).second) continue;
            if (inbox.events.size() >= 1024) {
                inbox.overflow = true;
                inbox.events.clear();
                inbox.pending_subjects.clear();
            } else {
                inbox.events.push_back(shared);
            }
        }
    }
};
}
