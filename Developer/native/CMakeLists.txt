cmake_minimum_required(VERSION 3.22)
project(TrollheimNative LANGUAGES CXX)

add_library(TrollheimNames INTERFACE)
target_compile_features(TrollheimNames INTERFACE cxx_std_17)
target_include_directories(TrollheimNames INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/include")

include(CTest)
if(BUILD_TESTING)
    add_executable(check_names tests/check_names.cpp)
    target_link_libraries(check_names PRIVATE TrollheimNames)
    add_test(NAME captured_names COMMAND check_names)
    add_executable(check_craft_queue tests/check_craft_queue.cpp)
    target_compile_features(check_craft_queue PRIVATE cxx_std_17)
    add_test(NAME craft_queue COMMAND check_craft_queue)
endif()

option(TROLLHEIM_BUILD_MOD "Build the example UE4SS mod" ON)
if(TROLLHEIM_BUILD_MOD)
    set(UE4SS_SOURCE_DIR "" CACHE PATH "Path to the recursive UE4SS v4.0.0 checkout")
    if(NOT EXISTS "${UE4SS_SOURCE_DIR}/deps/first/Unreal/CMakeLists.txt")
        message(FATAL_ERROR "Set UE4SS_SOURCE_DIR to a complete UE4SS v4.0.0 checkout with its Unreal submodule. See docs/developer-quickstart.md.")
    endif()
    add_subdirectory("${UE4SS_SOURCE_DIR}" ue4ss EXCLUDE_FROM_ALL)
    add_library(CraftEvents SHARED craft_events.cpp)
    target_link_libraries(CraftEvents PRIVATE UE4SS)
    install(TARGETS CraftEvents RUNTIME DESTINATION Binaries/Win64/ue4ss/Mods/TrollheimRuntime/dlls COMPONENT CraftEvents EXCLUDE_FROM_ALL)
    add_library(TrollheimNativeExample SHARED example.cpp)
    target_link_libraries(TrollheimNativeExample PRIVATE TrollheimNames UE4SS)
    set_target_properties(TrollheimNativeExample PROPERTIES OUTPUT_NAME main)
    add_library(NativeTrailMarkers SHARED trail_mod.cpp trail_settings.cpp settings_adapter.cpp)
    target_link_libraries(NativeTrailMarkers PRIVATE TrollheimNames UE4SS)
    set_target_properties(NativeTrailMarkers PROPERTIES
        OUTPUT_NAME main
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/trail"
        ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/trail")
    install(TARGETS NativeTrailMarkers RUNTIME DESTINATION Binaries/Win64/ue4ss/Mods/NativeTrailMarkers/dlls COMPONENT TrailMarkers EXCLUDE_FROM_ALL)
    install(FILES enabled.txt DESTINATION Binaries/Win64/ue4ss/Mods/NativeTrailMarkers COMPONENT TrailMarkers EXCLUDE_FROM_ALL)
    add_library(NativePartyReport SHARED party_report.cpp observe_adapter.cpp)
    target_link_libraries(NativePartyReport PRIVATE TrollheimNames UE4SS)
    set_target_properties(NativePartyReport PROPERTIES
        OUTPUT_NAME main
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/party"
        ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/party")
    install(TARGETS NativePartyReport RUNTIME DESTINATION Binaries/Win64/ue4ss/Mods/NativePartyReport/dlls COMPONENT PartyReport EXCLUDE_FROM_ALL)
    install(FILES enabled.txt DESTINATION Binaries/Win64/ue4ss/Mods/NativePartyReport COMPONENT PartyReport EXCLUDE_FROM_ALL)
    install(TARGETS TrollheimNativeExample RUNTIME DESTINATION Binaries/Win64/ue4ss/Mods/TrollheimNativeExample/dlls)
    install(FILES enabled.txt DESTINATION Binaries/Win64/ue4ss/Mods/TrollheimNativeExample)
endif()
