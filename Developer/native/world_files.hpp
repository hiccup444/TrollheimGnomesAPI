#pragma once

#include <filesystem>
#include <optional>
#include <memory>
#include <string>
#include <string_view>

namespace trollheim::world_files {
inline constexpr size_t max_bytes = 256 * 1024;
std::optional<std::string> read(const std::filesystem::path& root, std::string_view id);
void sweep_orphans(const std::filesystem::path& root);
struct Prepared {
    explicit Prepared(std::filesystem::path path);
    ~Prepared();
    Prepared(const Prepared&) = delete;
    std::filesystem::path path;
};
std::unique_ptr<Prepared> prepare(const std::filesystem::path& root, std::string_view document);
void publish(const std::filesystem::path& root, std::string_view id,
             const std::optional<std::string>& expected, Prepared& pending);
void commit(const std::filesystem::path& root, std::string_view id,
            const std::optional<std::string>& expected, std::string_view document);
}
