#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <Xinput.h>
#include <cstdlib>

// Lua passes true to each query. A successful query returns that argument.
// This avoids linking against a particular UE4SS Lua build.
namespace {
    DWORD tick;
    ULONGLONG retry[XUSER_MAX_COUNT]{};
    WORD buttons;
    int x, y;
    void sample() {
        const DWORD now = GetTickCount();
        if (tick == now) return;
        tick = now;
        buttons = 0;
        x = y = 0;
        DWORD pid = 0;
        GetWindowThreadProcessId(GetForegroundWindow(), &pid);
        if (pid != GetCurrentProcessId()) return;
        const auto uptime = GetTickCount64();
        for (DWORD i = 0; i < XUSER_MAX_COUNT; ++i) {
            if (uptime < retry[i]) continue;
            XINPUT_STATE state{};
            if (XInputGetState(i, &state) != ERROR_SUCCESS) {
                retry[i] = uptime + 1000;
                continue;
            }
            const auto& pad = state.Gamepad;
            buttons |= pad.wButtons;
            if (std::abs(int(pad.sThumbLX)) > std::abs(x)) x = pad.sThumbLX;
            if (std::abs(int(pad.sThumbLY)) > std::abs(y)) y = pad.sThumbLY;
        }
    }
}
#define QUERY(name, condition) extern "C" __declspec(dllexport) int name(void*) { sample(); return (condition) ? 1 : 0; }
QUERY(Open, buttons & XINPUT_GAMEPAD_BACK)
QUERY(Back, buttons & XINPUT_GAMEPAD_B)
QUERY(Confirm, buttons & XINPUT_GAMEPAD_A)
QUERY(Up, (buttons & XINPUT_GAMEPAD_DPAD_UP) || y > 18000)
QUERY(Down, (buttons & XINPUT_GAMEPAD_DPAD_DOWN) || y < -18000)
QUERY(Left, (buttons & XINPUT_GAMEPAD_DPAD_LEFT) || x < -18000)
QUERY(Right, (buttons & XINPUT_GAMEPAD_DPAD_RIGHT) || x > 18000)
