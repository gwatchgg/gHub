# gHub

**gHub** is an open-source Roblox Lua hub built with a modified Rayfield interface. It detects the current game's `PlaceId`, loads the matching module from `games/`, and exposes shared utility tools in a single GUI.

> **Warning:** This project is not obfuscated and may be detected by anti-cheat systems. Using it can result in penalties or account bans. Use it only in environments where you are authorized and assume the risk yourself.

## Features

- Loads place-specific modules using the current Roblox `PlaceId`
- Built with a modified Rayfield UI from [`rayfield-bannermod`](https://github.com/gwatchgg/rayfield-bannermod)
- Automatically saves configuration through a custom `gHUB` folder
- Includes rejoin, script execution, UI toggling, and keybind utilities
- Built-in shortcuts for MorfOS, Moondiety, SimpleSpy, and Dex++
- Displays the active PlaceId in the Utility tab

## Supported Places

| PlaceId | Module |
| --- | --- |
| `189707` | Natural Disaster Survival |
| `79602128065352` | Doomspire |
| `130247176380650` | Testing place |
| `123974602339071` | Baseplate/template example |

## Usage

Run `gHub.lua` with a Roblox executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/gwatchgg/gHub/main/gHub.lua"))()
```

When gHub starts, it builds the main window and tries to fetch:

```text
games/<PlaceId>.lua
```

If a module exists, it is loaded into the same Rayfield window. Unsupported places show a **Game Module Not Found** notification.

## Utility Tools

The Utility tab includes:

- **Rejoin server** - reconnect to the current place instance
- **Toggle All UI** - hide or restore CoreGuis and ScreenGuis with `M` by default
- **Execute** - run a script directly from a URL
- **MorfOS** - load MorfOS
- **Moondiety** - load Moondiety
- **SimpleSpy** - load SimpleSpy
- **Dex++** - open the Dex++ explorer

## Adding a Game Module

Create a file in `games/` named after the game's PlaceId:

```text
games/<PlaceId>.lua
```

The module must return a function that receives the Rayfield window and library:

```lua
return function(window, Rayfield)
    local tab = window:CreateTab({
        name = "My Game",
        icon = 1234567890,
    })

    tab:CreateButton({
        name = "Example Button",
        callback = function()
            print("Button pressed")
        end,
    })
end
```

Use `games/templates/` and the existing PlaceId modules as examples.

## Project Structure

```text
gHub/
├── gHub.lua                 # Main loader and Utility tab
├── games/
│   ├── 189707.lua           # Natural Disaster Survival module
│   ├── 79602128065352.lua   # Doomspire module
│   ├── 130247176380650.lua  # Testing-place module
│   └── 123974602339071.lua  # Template/module example
└── README.md
```

## Disclaimer

gHub is provided for educational and authorized testing purposes. The author is not responsible for bans, moderation actions, misuse, or damage resulting from using this project. You are responsible for how scripts in this repository are used and where they are executed.
