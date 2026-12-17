-- this is actually the template code

-- 1. OUTSIDE: Services, variables, and helper functions
local function hello()
    print("hey")
end

-- 2. INSIDE: UI tabs and elements that receive `window` and `Rayfield` from your main hub
return function(window, Rayfield)
    local gametab = window:CreateTab({ name = "Template", icon = 93364949241311 })
    gametab:CreateDivider({ text = "BEST HUB FOR THIS GAME", line = "false", spacing = "20" })
	gametab:CreateButton({
		name = "MorfOS",
		description = "bcs its my favorite",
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

	gametab:CreateDivider({ text = "Actual Code made by me", line = "false", spacing = "20" })
    gametab:CreateButton({
        name = "Button Example",
        description = "",
        callback = function()
            hello()
        end,
    })
end