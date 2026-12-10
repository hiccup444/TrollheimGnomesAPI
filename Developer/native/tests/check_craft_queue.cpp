#include "../craft_queue.hpp"

int main() {
    trollheim::craft::Stream stream;
    auto& slow = stream.listeners[1];
    auto& fast = stream.listeners[2];
    for (std::uintptr_t i = 0; i < 1025; ++i) {
        stream.publish({"/Game/Test.Station", i});
        if (fast.overflow || fast.events.size() != 1 || fast.events.front()->identity != i) return 1;
        if (i == 0 && fast.events.front() != slow.events.front()) return 2;
        fast.discard_front();
    }
    if (!slow.overflow || !slow.events.empty()) return 3;
    stream.listeners.erase(1);
    auto& fresh = stream.listeners[3];
    stream.publish({"/Game/Test.NextStation", 1025});
    if (fresh.events.size() != 1 || fast.events.size() != 1) return 4;

    trollheim::craft::Stream inventories(true);
    auto& first = inventories.listeners[1];
    auto& second = inventories.listeners[2];
    for (int i=0; i<1500; ++i) {
        inventories.publish({"/Game/Test.Backpack", 20});
        if (first.events.size() != 1 || second.events.size() != 1) return 5;
        first.discard_front();
    }
    if (second.overflow || second.pending_subjects.size() != 1) return 6;
    inventories.publish({"/Game/Next.Backpack", 20});
    inventories.publish({"/Game/Test.Backpack", 21});
    if (first.events.size() != 2 || second.events.size() != 3) return 7;
    second.discard_front();
    inventories.publish({"/Game/Test.Backpack", 20});
    return second.events.size() == 3 && second.events.back()->identity == 20 ? 0 : 8;
}
