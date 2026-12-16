-- 1. OUTSIDE: Services, variables, and helper functions
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function teleportTo(pos: Vector3)
	local character = player.Character or player.CharacterAdded:Wait()
	character:PivotTo(CFrame.new(pos))
end

-- 2. INSIDE: UI tabs and elements that receive `window` and `Rayfield` from your main hub
return function(window, Rayfield)
	local gametab = window:CreateTab({ name = "Game here", icon = 93364949241311 })

	gametab:CreateButton({
		name = "Teleport to Spawn",
		description = "",
		callback = function()
			teleportTo(Vector3.new(0, 10, 0))
		end,
	})
end
