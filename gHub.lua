--[[ 
gHUB
A bridge between my favorite hubs and things

dude why are you peeking this
man i wish i were popular enough to have people peek my scripts, but alas, i am not
jst go on and execute this bru
oh yea and about the warning
so um its possible logically to register the ui, and because this hub is not obfuscated 
(this is literal bare code that any anticheat can use, and because is open source anyone can patch it LITERALLY FROM ROOT),
it can be detected by simple anticheats, so use it at your own risk
or not
lowk
jst dont blame me if you get banned, i warned you
- G
(thats why its called gHUB, because its my hub, or at least one that i made to myself)



COPY MADE BY [here put your name]
                |- literally me btw
]]-- 
local Rayfield = (loadstring((game :: any):HttpGet("https://raw.githubusercontent.com/gwatchgg/rayfield-bannermod/refs/heads/main/siriusmod.luau")) :: () -> any)()


local window = Rayfield:CreateWindow({
    name = "g HUB",
    subtitle = "The bridge between executors",
    sidebarLayout = true,
    showName = "g HUB", -- Reemplaza la marca de agua "Rayfield" al minimizar
    showIcon = 1269786326, -- Usa tu propio ícono en lugar del logo de Rayfield
    showIconOnly = true, -- Descomenta esto si solo quieres ver el ícono al ocultar  
    bannerImage = 1234567890,
    bannerSize = UDim2.fromOffset(320, 80),
    showBanner = true,
    preventMultipleExecutions = true,
    configuration = {
		autoSave = true,
		autoLoad = true,
		fileName = "Config",
		customFolder = "gHUB",
	},
})

window:Popup({
    title = "BEFORE USING gHUB",
    subtitle = "",
    icon = nil,
    content = "This hub is not obsucated, it can be detected by simple anticheats, use it at your own risk. I am not responsible for any bans or issues that may arise from using this hub.",
    -- boxes = { -- shown instead of content
    -- 	{ title = "Box Title", description = "Box description", icon = nil },
    -- },
    dismissable = true,
    options = {
        { text = "Unload", style = "neutral", callback = function()
            Rayfield:Unload()
        end },
        { text = "I understand", style = "primary", callback = function()
            window:Notify({
                title = "gHub loaded",
                content = "",
                icon = nil,
                duration = 5,
            })
            
        end },
    },
})

--########################################### GAME LOADER TAB   #########################################


local BASE_URL = "https://raw.githubusercontent.com/gwatchgg/gHub/main/games/" --IF THIS GOT MODIFIED, DUDE YOU GOT HACKED
local placeId = tostring(game.PlaceId)
local fullUrl = BASE_URL .. placeId .. ".lua?t=" .. tostring(os.time())

local function toast(title: string, subtitle: string)
	window:Toast({
		title = title,
		subtitle = subtitle,
		subtitleAbove = false,
		icon = nil,
		avatar = nil,
		minWidth = nil,
		position = "Top",
		duration = 5,
	})
end

local httpOk, scriptContent = pcall(function()
	return (game :: any):HttpGet(fullUrl)
end)

if not httpOk or not scriptContent or string.find(scriptContent, "404: Not Found") then
	toast("Game Module Not Found", "PlaceId: " .. placeId)
else
	local runOk, runErr = pcall(function()
		local chunk, compileErr = loadstring(scriptContent)
		if not chunk then
			error(compileErr)
		end

		local gameModule = (chunk :: () -> any)()
		if type(gameModule) == "function" then
			gameModule(window, Rayfield)
			toast("Game Module Loaded", "PlaceId: " .. placeId)
		else
			toast("Invalid Module Format", "Expected function, got " .. type(gameModule))
		end
	end)

	if not runOk then
		toast("Game Module Error", tostring(runErr))
	end
end

window:Toast({
    title = "Loaded the game tab loader",
    subtitle = "and also the game load ig",
    subtitleAbove = false,
    icon = nil,
    avatar = nil,
    minWidth = nil,
    position = "Top",
    duration = 2,
})


--########################################## UTILITY TAB #########################################
local utilityTab = window:CreateTab({ name = "Utility", icon = 93364949241311 })
utilityTab:CreateDivider({ text = "Unload is on configuration.", line = "false"})

utilityTab:CreateButton({
    name = "Rejoin server",
    callback = function()
        local ts = game:GetService("TeleportService")
        local p = game:GetService("Players").LocalPlayer
        ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, p)
    end,
})

utilityTab:CreateButton({
    name = "Load morfOS",
    description = "",
    callback = function()
        window:Toast({
            title = "Running...",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
        
        loadstring(game:HttpGet("https://raw.githubusercontent.com/formidy/morfOS/refs/heads/main/main.lua"))()
        window:Toast({
            title = "Runned succesfully (i think).",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
    end,
})

utilityTab:CreateButton({
    name = "Load moondiety",
    description = "",
    callback = function()
        window:Toast({
            title = "Running...",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
        
        loadstring(game:HttpGet("https://moondiety.com/loader"))()
        window:Toast({
            title = "Runned succesfully (i think).",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
    end,
})


utilityTab:CreateButton({
    name = "Load simplespy",
    description = "NOT WORKING ON SOLARA",
    callback = function()
        window:Toast({
            title = "Running...",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
        
        loadstring(game:HttpGet("https://raw.githubusercontent.com/78n/SimpleSpy/main/SimpleSpySource.lua"))()
        window:Toast({
            title = "Runned succesfully (i think).",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
    end,
})

utilityTab:CreateButton({
    name = "Load Dex++",
    description = "",
    callback = function()
        window:Toast({
            title = "Running...",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
        
        loadstring(game:HttpGet("https://github.com/AZYsGithub/DexPlusPlus/releases/latest/download/out.lua"))()
        window:Toast({
            title = "Runned succesfully (i think).",
            subtitle = "",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 4,
        })
    end,
})

utilityTab:CreateText({
    name = "GAME ID",
    text = tostring(game.PlaceId),
})


utilityTab:CreateText({
    name = "Suggestions?",
    text = [[I mean i wont really check them, but you can try to send me some ideas on the issues tab on the github page.
    (https://github.com/gwatchgg/gHub/issues)
    I SWEAR I WILL CHECK THEM EVENTUALLY, I PROMISE.]],
})

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local uiHidden = false
local hiddenGuis = {}

local function setUIVisibility(hide)
	uiHidden = hide
	
	-- Toggle CoreGui (Chat, Backpack, Health, PlayerList, Emotes)
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, not hide)
	
	if hide then
		-- Hide currently enabled ScreenGuis and remember them
		for _, gui in ipairs(playerGui:GetChildren()) do
			if gui:IsA("ScreenGui") and gui.Enabled then
				gui.Enabled = false
				hiddenGuis[gui] = true
			end
		end
	else
		-- Restore only the ScreenGuis that were originally enabled
		for gui in pairs(hiddenGuis) do
			if gui and gui.Parent then
				gui.Enabled = true
			end
		end
		table.clear(hiddenGuis)
	end
end

-- Automatically hide any new GUIs that load while hidden mode is active
playerGui.ChildAdded:Connect(function(child)
	if uiHidden and child:IsA("ScreenGui") and child.Enabled then
		child.Enabled = false
		hiddenGuis[child] = true
	end
end)


utilityTab:CreateKeybind({
	name = "Toggle All UI",
	description = "Hides or shows all CoreGuis and ScreenGuis",
	icon = nil,
	flag = "ToggleUIFlag",
	forgetState = false,
	value = Enum.KeyCode.M,
	hold = false,
	holdThreshold = 0.2,
	callback = function(key)
		setUIVisibility(not uiHidden)
		
		-- Optional: Only notify when turning UI back ON so the notification doesn't show in hidden mode
		if not uiHidden then
			window:Notify({
				title = "UI Restored",
				content = "All interfaces are now visible.",
				duration = 3,
			})
		end
	end,
	onChanged = function(newKey)
		window:Notify({
			title = "Keybind",
			content = "Changed to: " .. newKey.Name,
			duration = 5,
		})
	end,
})


utilityTab:CreateInput({
    name = "Execute",
    description = "Insert ONLY THE LINK to the script",
    icon = 121060399555299,
    flag = "ExecuteFlag",
    numeric = false,
    clearOnFocus = true,
    forgetState = true,
    value = "",
    placeholder = "https://scriptblox.com/raw/...",
    callback = function(text: string)
         loadstring(game:HttpGet(text))()
    end,
})

--idk put smth here apart from utilities, like a joke tab or smth, idk
--aye autocomplete actually autocompletes my complains, lowk kinda cool ngl
--i dont know what to put here, so i guess ill just leave it empty for now, maybe ill add smth later, idk, but for now its just a blank tab, so yeah, enjoy the emptiness, or not, idk, but yeah, bye.
-- HHAHAHA IT ACTUALLY AUTOCOMPLETED THE COMMENT, I DIDNT EVEN TYPE IT ALL AND IT JUST POPPED UP, i mean, i guess it makes sense, but still, its kinda funny ngl.
-- oh god i love vs code

-- nvm im adding something

local joketab = window:CreateTab({ name = "Joke", icon = 6319951708 })

joketab:CreateButton({
    name = "Force death",
    description = "Resets your character.",
    callback = function()
        local character = player.Character
        if character then
            character:BreakJoints()
        end
    end,
})

joketab:CreateDivider({ text = "empty asf", line = "false", spacing = "20"})





-- ######################################### TESTING TAB #########################################
local testTab = window:CreateTab({ name = "Testing", icon = 560667851 })
testTab:CreateButton({
    name = "Button",
    description = "Description",
    callback = function()
        window:Notify({
            title = "Button",
            content = "Triggered",
            duration = 5,
        })
        
    end,
})

testTab:CreateButton({
    name = "Toast",
    description = "Toast test",
    callback = function()
        window:Toast({
            title = "Button",
            subtitle = "Triggered",
            position = "Top",
            duration = 4,
        })
    end,
})

testTab:CreateButton({
    name = "Scary popup",
    description = "Dont worry it does nothing",
    callback = function()
        window:Popup({
            title = "Popup",
            subtitle = "",
            icon = nil,
            content = "Popup message",
            -- boxes = { -- shown instead of content
            -- 	{ title = "Box Title", description = "Box description", icon = nil },
            -- },
            dismissable = true,
            options = {
                { text = "Cancel", style = "neutral" },
                { text = "See other popup type", style = "primary", callback = function()
                    window:Popup({
                        title = "What's new",
                        subtitle = "Placeholder",
                        boxes = {
                            { title = "Feature", description = "Description", icon = 93364949241311 },
                            { title = "Feature 2", description = "Description 2", icon = 93364949241311 },
                            { title = "Feature 3", description = "Description 3", icon = 93364949241311 },
                        },
                        options = {
                            { text = "Ight", style = "primary" },
                        },
                    })
                    
                end },
            },
        })
    end,
})




testTab:CreateToggle({
    name = "Toggle",
    flag = "ToggleFlag",
    value = false,
    callback = function(value: boolean)
        window:Notify({
            title = "Toggle",
            content = tostring(value),
            duration = 5,
        })
    end,
})

local sliderConsole = testTab:CreateConsole({
    name = "Slider Console",
    height = 150,
    follow = true,
    maxLines = 200,
})

testTab:CreateSlider({
    name = "Slider",
    flag = "SliderFlag",
    range = { 0, 100 },
    increment = 1,
    value = 50,
    suffix = "",
    callback = function(value: number)
        sliderConsole:Append("Slider value: " .. tostring(value))
    end,
})

testTab:CreateDropdown({
    name = "Dropdown",
    flag = "DropdownFlag",
    multiSelect = false,
    options = { "Option 1", "Option 2", "Option 3" ,"Option 4", "Option 5", "Option 6", "Option 7", "Option 8", "Option 9", "Option 10" },
    value = "",
    callback = function(selected)
        window:Notify({
            title = "Dropdown",
            content = selected,
            duration = 5,
        })
    end,
})

testTab:CreateDropdown({
    name = "Multi-select",
    flag = "DropdownFlag1",
    multiSelect = true,
    options = { "Option 1", "Option 2", "Option 3" ,"Option 4", "Option 5", "Option 6", "Option 7", "Option 8", "Option 9", "Option 10" },
    value = "",
    callback = function(selected)
		local items = {}

		if type(selected) == "table" then
			for key, val in selected do
				if type(key) == "number" then
					table.insert(items, tostring(val))
				elseif val == true then
					table.insert(items, tostring(key))
				end
			end
		elseif selected ~= nil then
			table.insert(items, tostring(selected))
		end

		local text = if #items > 0 then table.concat(items, ", ") else "None"

		window:Notify({
			title = "Dropdown",
			content = text,
			duration = 5,
		})
	end,
})

testTab:CreateInput({
    name = "Input",
    description = "",
    icon = nil,
    flag = "InputFlag",
    numeric = false,
    clearOnFocus = false,
    forgetState = false,
    value = "",
    placeholder = "Enter value",
    callback = function(text: string)
        window:Notify({
            title = "Input",
            content = text,
            duration = 5,
        })
    end,
})

testTab:CreateKeybind({
    name = "Keybind Name",
    description = "",
    icon = nil,
    flag = "KeybindFlag",
    forgetState = false,
    value = Enum.KeyCode.LeftShift,
    hold = false,
    holdThreshold = 0.2,
    callback = function(key)
        window:Notify({
            title = "Keybind",
            content = "Pressed: " .. key.Name,
            duration = 5,
        })
    end,
    onChanged = function(newKey)
        window:Notify({
            title = "Keybind",
            content = "Changed to: " .. newKey.Name,
            duration = 5,
        })
    end,
})


testTab:CreateColorPicker({
    name = "Color Picker",
    flag = "ColorFlag",
    color = Color3.fromRGB(255, 255, 255),
    alpha = 1,
    callback = function(color: Color3, alpha: number)
        window:Notify({
            title = "Color Picker",
            content = "Color: " .. tostring(color) .. ", Alpha: " .. tostring(alpha),
            duration = 5,
        })
    end,
})



local statTest = testTab:CreateStat({
	name = "Stat",
	prefix = "(prefix)",
	suffix = "(suffix)",
	value = 0,
})

testTab:CreateInput({
	name = "Input Name",
	description = "",
	icon = nil,
	flag = "InputFlag",
	numeric = true,
	clearOnFocus = true,
	forgetState = false,
	value = "",
	placeholder = "Enter value",
	callback = function(text: string)
		local amount = tonumber(text)
		if amount then
			statTest:Set(statTest.value + amount)
		end
	end,
})

local progressTest = testTab:CreateProgress({
    name = "Progress Name",
    range = { 0, 100 },
    value = 0,
})

testTab:CreateSlider({
    name = "Slider Name",
    flag = "SliderFlag",
    range = { 0, 100 },
    increment = 1,
    value = 50,
    suffix = "",
    callback = function(value: number)
        progressTest:Set(value)
    end,
})

testTab:CreateDivider()

testTab:CreateText({
    name = "Simple text",
    text = "This is a simple text element. It can be used to display information or instructions to the user.",
})

testTab:CreateDivider({ text = "Divider with text" })
testTab:CreateDivider({ line = "false", spacing = "20"})
testTab:CreateDivider({ text = "end", line = "true", spacing = "20" })

















-- local sprint = testTab:CreateToggle({
--     name = "Auto Sprint",
--     flag = "AutoSprint",
--     value = true,
--     callback = function(value)
--         print("Auto Sprint:", value)
--     end,
-- })

-- sprint:Set(false)

-- testTab:CreateSlider({
--     name = "Field of view",
--     range = { 70, 120 },
--     increment = 1,
--     value = 90,
--     suffix = "°",
--     callback = function(value)
--         workspace.CurrentCamera.FieldOfView = value
--     end,
-- })

-- testTab:CreateDropdown({
--     name = "Modules",
--     multiSelect = true,
--     options = { "Aimbot", "ESP", "Fly", "Noclip" },
--     value = { "ESP" },
--     callback = function(selected)
--         print(selected)  -- { "ESP" }
--     end,
-- })

-- testTab:CreateInput({
--     name = "Max players",
--     numeric = true,
--     value = "16",
--     placeholder = "Enter a number",
--     callback = function(text)
--         print("Committed:", text)
--     end,
-- })

-- testTab:CreateKeybind({
--     name = "Sprint",
--     value = Enum.KeyCode.LeftShift,
--     callback = function(key)
--         print("Pressed", key)
--     end,
-- })

-- testTab:CreateColorPicker({
--     name = "Highlight",
--     color = Color3.fromRGB(96, 205, 255),
--     callback = function(color, alpha)
--         print(color, alpha)
--     end,
-- })

-- local revenue = testTab:CreateStat({
--     name = "Revenue",
--     prefix = "$",
--     value = 12400,
-- })

-- revenue:Set(revenue.value + 500)

-- local download = testTab:CreateProgress({
--     name = "Download",
--     range = { 0, 100 },
--     value = 35,
-- })

-- download:Set(80)

-- local console = testTab:CreateConsole({
--     name = "Console",
--     height = 130,
--     follow = true,
--     maxLines = 200,
-- })

-- console:Append("player joined")

-- testTab:CreateText({
--     name = "Read this first",
--     text = "Either half can be left out, and the card closes up around what is left.",
-- })

-- testTab:CreateDivider()
-- testTab:CreateDivider({ text = "or" })
-- testTab:CreateDivider({ line = false, spacing = 20 })  -- room, no rule

-- window:Notify({
--     title = "Auto-saved",
--     content = "Your configuration was saved.",
--     duration = 5,
-- })

-- window:Popup({
--     title = "Reset everything?",
--     content = "This clears every saved value. You can't undo it.",
--     options = {
--         { text = "Cancel" },
--         { text = "Reset", style = "danger", callback = function() end },
--     },
-- })

-- window:Popup({
--     title = "What's new",
--     subtitle = "Version 2.1",
--     boxes = {
--         { title = "Modal popups", description = "A new centred dialog.", icon = 93364949241311 },
--         { title = "Faster reveals", description = "Pages open instantly." },
--     },
--     options = { { text = "Got it", style = "primary" } },
-- })

-- local tag = window:CreateTag({
--     text = "us-en",
--     color = Color3.fromRGB(255, 175, 15),
-- })

-- tag:Set({ text = "live", color = Color3.fromRGB(80, 200, 120) })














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
-- testTab:CreateButton({ name = "Alert", icon = getcustomasset("my-icons/alert.png") })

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