#pragma once
#include <atomic>
#include <cstdint>
#include <deque>
#include <memory>
#include <mutex>
#include <stdexcept>
#include <string>
#include <utility>

namespace trollheim::craft {
struct Event {
    std::string component_path;
    std::uintptr_t identity;
    std::int32_t index{};
    std::int32_t serial{};
};

// Readers advance independently over the last 1024 completions of this function.
class Stream {
public:
    std::uint64_t hook{};
    std::size_t subscribers{}; // Protected by the subscription registry.
    void fail_capture() noexcept { failed_.store(true, std::memory_order_relaxed); }
    bool failed() const noexcept { return failed_.load(std::memory_order_relaxed); }
    void publish(Event event) {
        auto record = std::make_shared<const Event>(std::move(event));
        std::lock_guard lock(mutex_);
        history_.push_back(std::move(record));
        ++produced_;
        if (history_.size() > 1024) history_.pop_front();
    }
    std::uint64_t produced() const {
        check_capture();
        std::lock_guard lock(mutex_);
        return produced_;
    }
    std::shared_ptr<const Event> next(std::uint64_t& cursor) const {
        check_capture();
        std::lock_guard lock(mutex_);
        const auto oldest = produced_ - history_.size();
        if (cursor < oldest) throw std::runtime_error("Gameplay event subscriber exceeded 1024 pending events");
        if (cursor == produced_) return {};
        return history_.at(static_cast<std::size_t>(cursor++ - oldest));
    }
private:
    void check_capture() const {
        if (failed()) throw std::runtime_error("Could not capture a crafting event on this build");
    }
    std::atomic<bool> failed_{};
    mutable std::mutex mutex_;
    std::deque<std::shared_ptr<const Event>> history_;
    std::uint64_t produced_{};
};
}
