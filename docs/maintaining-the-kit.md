# Maintain the kit

## Run the API tests

From the kit root, use Python 3.10 or newer to run the Lua 5.4, settings menu and reference checks.

```shell
python -m pip install lupa
python tools/test_kit.py
```

To check editor completion and Go to Definition, pass the path to your local Lua Language Server. The fixture opens the current kit and a separate mod workspace. Add `--kit path\to\Developer-Kit.zip` to check a release archive.

```bat
python tools/test_lua_editor.py C:\Tools\LuaLS\bin\lua-language-server.exe
```

To run the native checks on Windows, open a Visual Studio developer prompt and use the commands below. These targets build without the Unreal submodule.

```bat
cmake -S Developer/native -B build/native-checks -DTROLLHEIM_BUILD_MOD=OFF
cmake --build build/native-checks --config Release
ctest --test-dir build/native-checks -C Release --output-on-failure
```

## Rebuild the settings input helper

The runtime ships its Windows controller reader. If you're changing [menu_input.cpp](../Developer/native/menu_input.cpp), run the following from `Developer/native` in an x64 developer prompt and copy the resulting DLL to `Mods/TrollheimModSettings/Scripts`.

```shell
cl /nologo /O2 /MT /LD menu_input.cpp /link Xinput9_1_0.lib User32.lib /OUT:MenuInput.dll
```

[Guide contents](../README.md)
