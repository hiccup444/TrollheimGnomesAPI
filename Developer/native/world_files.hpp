#pragma once

#include <filesystem>
#include <optional>
#include <string>
#include <string_view>

namespace trollheim::world_files {
inline constexpr size_t max_bytes = 256 * 1024;
std::optional<std::string> read(const std::filesystem::path& root, std::string_view id);
void commit(const std::filesystem::path& root, std::string_view id,
            const std::optional<std::string>& expected, std::string_view document);
}
