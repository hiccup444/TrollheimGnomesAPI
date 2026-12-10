# Sniccup's Trollheim Modding API 1.0.0

I made this kit for people writing mods for Trollheim: Gnomes. It gives Lua mods access to players, inventories, crafting events and the game's settings menu. C++ mods can follow the playable gnome, read inventory and party data, find player components and register settings in the same menu.

## Table of contents

| Guide | What you'll find |
| --- | --- |
| [Install the runtime](docs/installation.md) | Where to extract the runtime and how to use Settings > Mods. |
| [Developer Quickstart](docs/developer-quickstart.md) | Set up the game and editor for Lua or the C++ toolchain, private submodule and build. |
| [Write your first Lua mod](docs/first-mod.md) | Run PackReport, read a gnome's backpack and package your own mod. |
| [Add settings to the Mods tab](docs/settings.md) | Register checkboxes, choice selectors and sliders. Set labels, bounds, units and steps. |
| [Observe gameplay in Lua or C++](docs/observing-gameplay.md) | Follow travel and possession, update a HUD and sample inventory or party positions. |
| [API coverage by language](docs/capabilities.md) | Check which helpers exist and where each part of the runtime lives. |
| [Use the Lua API](docs/lua-api.md) | Find the player, follow world changes, work with other players and hook crafting events. |
| [Register settings from C++](docs/cpp-settings.md) | Install the working example, declare native settings and receive player edits in your DLL. |
| [Build a C++ mod](docs/cpp.md) | Compile and install a native DLL using the game's reflected names. |
| [Look up game types](docs/reference.md) | Browse the offline reference, set up editor completion and compare game builds. |
| [Planned features](#planned-features) | Future support for registering custom items, buildings and cosmetics. |

If you're installing someone else's mod, get the **Runtime** ZIP. If you're writing one, get the **Developer Kit** ZIP. It includes the runtime, the [example mods](Developer/examples) and the [C++ project](Developer/native).

## Planned features

Custom content is outside the scope of 1.0.0. I plan to support registering custom items, buildings and cosmetics from Lua and C++ in a future release.
