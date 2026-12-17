-- this is actually the template code

-- 1. OUTSIDE: Services, variables, and helper functions
local function hello()
    print("hey")
end

-- 2. INSIDE: UI tabs and elements that receive `window` and `Rayfield` from your main hub
return function(window, Rayfield)
    local gametab = window:CreateTab({ name = "Natural Disaster", icon = 75756933857153 })
    gametab:CreateDivider({ text = "BEST HUB FOR THIS GAME", line = "false", spacing = "20" })
	gametab:CreateButton({
		name = "Moondiety",
		description = "Supported Hub",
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
    gametab:CreateButton({
            name = "Noxus Hub",
            description = "Supported PREMIUM Hub",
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
                local script_key = "PREMIUM-061919337EE49D6A"
                loadstring(game:HttpGet("https://cdn.luaprotect.dev/u/e1cbd1/No1kOdY_ce354XIK"))()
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
        name = "Nothing (😭)",
        description = "",
        callback = function()
            hello()
        end,
    })
end