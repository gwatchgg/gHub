--[[ 
gHUB
A bridge between my favorite hubs and things
]]-- 
local Rayfield = (loadstring((game :: any):HttpGet("https://raw.githubusercontent.com/gwatchgg/rayfield-bannermod/refs/heads/main/siriusmod.luau")) :: () -> any)()


local window = Rayfield:CreateWindow({
    name = "g HUB",
    subtitle = "The bridge between executors",
    sidebarLayout = true,
    showName = "g HUB", -- Reemplaza la marca de agua "Rayfield" al minimizar
    showIcon = 93364949241311, -- Usa tu propio ícono en lugar del logo de Rayfield
    -- showIconOnly = true, -- Descomenta esto si solo quieres ver el ícono al ocultar
    bannerImage = 1234567890,
    bannerSize = UDim2.fromOffset(320, 80),
    showBanner = false,
    preventMultipleExecutions = true,
})

-- local Window = Rayfield:CreateWindow({
--     name = "My Window",
--     bannerImage = 1234567890,
--     bannerSize = UDim2.fromOffset(320, 80),
--     showBanner = true,
--     preventMultipleExecutions = true,
-- })

local tab = window:CreateTab({ name = "Home", icon = 93364949241311 })

tab:CreateButton({
    name = "Rejoin server",
    callback = function()
        local ts = game:GetService("TeleportService")
        local p = game:GetService("Players").LocalPlayer
        ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, p)
    end,
})

local sprint = tab:CreateToggle({
    name = "Auto Sprint",
    flag = "AutoSprint",
    value = true,
    callback = function(value)
        print("Auto Sprint:", value)
    end,
})

sprint:Set(false)

tab:CreateSlider({
    name = "Field of view",
    range = { 70, 120 },
    increment = 1,
    value = 90,
    suffix = "°",
    callback = function(value)
        workspace.CurrentCamera.FieldOfView = value
    end,
})

tab:CreateDropdown({
    name = "Modules",
    multiSelect = true,
    options = { "Aimbot", "ESP", "Fly", "Noclip" },
    value = { "ESP" },
    callback = function(selected)
        print(selected)  -- { "ESP" }
    end,
})

tab:CreateInput({
    name = "Max players",
    numeric = true,
    value = "16",
    placeholder = "Enter a number",
    callback = function(text)
        print("Committed:", text)
    end,
})

tab:CreateKeybind({
    name = "Sprint",
    value = Enum.KeyCode.LeftShift,
    callback = function(key)
        print("Pressed", key)
    end,
})

tab:CreateColorPicker({
    name = "Highlight",
    color = Color3.fromRGB(96, 205, 255),
    callback = function(color, alpha)
        print(color, alpha)
    end,
})

local revenue = tab:CreateStat({
    name = "Revenue",
    prefix = "$",
    value = 12400,
})

revenue:Set(revenue.value + 500)

local download = tab:CreateProgress({
    name = "Download",
    range = { 0, 100 },
    value = 35,
})

download:Set(80)

local console = tab:CreateConsole({
    name = "Console",
    height = 130,
    follow = true,
    maxLines = 200,
})

console:Append("player joined")

tab:CreateText({
    name = "Read this first",
    text = "Either half can be left out, and the card closes up around what is left.",
})

tab:CreateDivider()
tab:CreateDivider({ text = "or" })
tab:CreateDivider({ line = false, spacing = 20 })  -- room, no rule

window:Notify({
    title = "Auto-saved",
    content = "Your configuration was saved.",
    duration = 5,
})

window:Popup({
    title = "Reset everything?",
    content = "This clears every saved value. You can't undo it.",
    options = {
        { text = "Cancel" },
        { text = "Reset", style = "danger", callback = function() end },
    },
})

window:Popup({
    title = "What's new",
    subtitle = "Version 2.1",
    boxes = {
        { title = "Modal popups", description = "A new centred dialog.", icon = 93364949241311 },
        { title = "Faster reveals", description = "Pages open instantly." },
    },
    options = { { text = "Got it", style = "primary" } },
})

local tag = window:CreateTag({
    text = "us-en",
    color = Color3.fromRGB(255, 175, 15),
})

tag:Set({ text = "live", color = Color3.fromRGB(80, 200, 120) })














-- local window = Rayfield:CreateWindow({
--     name = "Example Hub",
--     configuration = {
--         autoSave = true,      -- save on change
--         autoLoad = true,      -- load on first open
--         fileName = "MyConfig",
--         customFolder = "MyGame", -- optional
--     },
-- })

-- window:Save()
-- window:Load()

-- if window.Flags.AutoSprint then ... end   -- read a live value
-- window.Flags.AutoSprint = false           -- set it, updates the UI and fires the callback

-- window:Get("FieldOfView")                 -- the same read, as a method
-- window:Set("FieldOfView", 100)            -- the same write, returns false if the flag is unknown

-- for flag, value in window.Flags do        -- iterate every saved value
--     print(flag, value)
-- end

-- window:Save("PvP Loadout")     -- write the current state to a named configuration
-- window:Load("PvP Loadout")     -- restore it later
-- window:ListConfigs()           -- { "PvP Loadout", ... }
-- window:DeleteConfig("PvP Loadout")

-- Rayfield:CreateWindow({ name = "Example", theme = "cobalt" })

-- window:ChangeTheme("ember")

-- Built-in themes
-- Default
-- Cobalt
-- Ember
-- Amethyst
-- Frost
-- Rose

-- Custom themes
-- A custom theme only sets the keys it needs. At CreateWindow the rest fall back to the default. Strokes are the exception: set a fill and leave its stroke keys unset (ElementStroke, ElementStrokeGradient, ElementStrokeHover, TabStroke) and they are derived from that fill, so a colours-only theme still reads coherently. A later ChangeTheme with a partial table overlays the current theme instead — pass a built-in name to reset omitted keys. Any ColorSequence key also accepts a single Color3, which is widened to a flat gradient for you.

-- -- Recolour just the tab selector. Everything else stays default.
-- Rayfield:CreateWindow({
--     theme = {
--         TabColor = Color3.fromRGB(255, 255, 255),
--         TabBackground = ColorSequence.new(Color3.fromRGB(24, 132, 246), Color3.fromRGB(12, 108, 230)),
--         TabStroke = ColorSequence.new(Color3.fromRGB(96, 176, 255), Color3.fromRGB(40, 132, 246)),
--     },
-- -- })
-- window:CreateTab({ name = "Files", icon = 93364949241311 })
-- window:CreateTab({ name = "Servers", icon = "rbxassetid://93364949241311" })
-- tab:CreateButton({ name = "Alert", icon = getcustomasset("my-icons/alert.png") })

-- Rayfield:CreateWindow({
--     name = "Example",
--     translations = {
--         fr = { ["Auto Sprint"] = "Sprint auto", ["Signed in as"] = "Connecté en tant que" },
--         es = { ["Auto Sprint"] = "Sprint automático" },
--     },
-- -- })
-- -- window:SetLocale("fr")
-- window:RegisterTranslations({ de = { ["Auto Sprint"] = "Auto-Sprint" } })
-- Rayfield:CreateWindow({
--     name = "Example",
--     translator = function(source, localeId)
--         return myTranslationService(source, localeId)  -- or nil to fall back
--     end,
-- -- })
-- getgenv().RAYFIELD_SECURE = true
-- local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()