#include "../craft_queue.hpp"
#include <array>

int main() {
    trollheim::craft::Stream stream;
    std::uint64_t slow = stream.produced(), fast = slow;
    if (stream.next(fast)) return 1;
    stream.publish({"/Game/Test.Station", 0});
    auto a = stream.next(fast);
    std::uint64_t other = 0;
    auto b = stream.next(other);
    if (!a || a != b || stream.produced() != 1) return 2;
    std::weak_ptr<const trollheim::craft::Event> oldest = a;
    a.reset(); b.reset();
    std::array<std::uint64_t, 128> cursors;
    cursors.fill(stream.produced());
    for (std::uintptr_t i = 1; i < 1025; ++i) {
        stream.publish({"/Game/Test.Station", i});
        auto record = stream.next(fast);
        if (!record || record->identity != i) return 3;
        for (auto& cursor : cursors) if (stream.next(cursor) != record) return 4;
    }
    if (!oldest.expired()) return 5;
    try { (void)stream.next(slow); return 6; } catch (const std::runtime_error&) {}
    if (slow != 0 || stream.next(fast)) return 7;
    // The subscriber at exactly 1024 pending completions can still read all of them.
    for (std::uintptr_t i=1; i<1025; ++i) if (stream.next(other)->identity != i) return 8;
    auto fresh = stream.produced();
    stream.publish({"/Game/Test.Next", 1025});
    if (stream.next(fresh) != stream.next(fast) || stream.next(fast)) return 9;
    stream.fail_capture();
    try { (void)stream.produced(); return 10; } catch (const std::runtime_error&) {}
    try { (void)stream.next(fresh); return 11; } catch (const std::runtime_error&) {}
    return 0;
}
