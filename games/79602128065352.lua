-- no cooldown doomspire
-- 1. OUTSIDE: Services, variables, and helper functions
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function teleportTo(pos: Vector3)
	local character = player.Character or player.CharacterAdded:Wait()
	character:PivotTo(CFrame.new(pos))
end

-- 2. INSIDE: UI tabs and elements that receive `window` and `Rayfield` from your main hub
return function(window, Rayfield)
	local gametab = window:CreateTab({ name = "Doomspire", icon = 17455069782 })

	gametab:CreateDivider({ text = "BEST HUB FOR THIS GAME", line = "false", spacing = "20" })
	gametab:CreateButton({
		name = "Moondiety",
		description = "Troll/Utility based hub",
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

	gametab:CreateDivider({ text = "Actual Code made by me", line = "false", spacing = "20" })
	
	gametab:CreateButton({
		name = "Teleport to Blue Base",
		description = "",
		callback = function()
			teleportTo(Vector3.new(0, 25, 130))
		end,
	})

    gametab:CreateButton({
		name = "Teleport to Red Base",
		description = "",
		callback = function()
			teleportTo(Vector3.new(-130, 25, 0))
		end,
	})

    gametab:CreateButton({
		name = "Teleport to Green Base",
		description = "",
		callback = function()
			teleportTo(Vector3.new(0, 25, -130))
		end,
	})

    gametab:CreateButton({
		name = "Teleport to Yellow Base",
		description = "",
		callback = function()
			teleportTo(Vector3.new(130, 25, 0))
		end,
	})

end
