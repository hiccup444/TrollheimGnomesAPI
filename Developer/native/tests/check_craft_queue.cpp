#include "../craft_queue.hpp"

int main() {
    trollheim::craft::Stream stream;
    auto& slow = stream.listeners[1];
    auto& fast = stream.listeners[2];
    for (std::uintptr_t i = 0; i < 1025; ++i) {
        stream.publish({"/Game/Test.Station", i});
        if (fast.overflow || fast.events.size() != 1 || fast.events.front()->identity != i) return 1;
        if (i == 0 && fast.events.front() != slow.events.front()) return 2;
        fast.events.pop_front();
    }
    if (!slow.overflow || !slow.events.empty()) return 3;
    stream.listeners.erase(1);
    auto& fresh = stream.listeners[3];
    stream.publish({"/Game/Test.NextStation", 1025});
    return fresh.events.size() == 1 && fast.events.size() == 1 ? 0 : 4;
}
