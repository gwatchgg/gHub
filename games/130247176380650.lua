local Rayfield = (loadstring((game :: any):HttpGet("https://raw.githubusercontent.com/gwatchgg/rayfield-bannermod/refs/heads/main/siriusmod.luau")) :: () -> any)()

-- 1. OUTSIDE: Services, variables, and helper functions
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function teleportTo(pos: Vector3)
	local character = player.Character or player.CharacterAdded:Wait()
	character:PivotTo(CFrame.new(pos))
end

-- 2. INSIDE: UI tabs and elements that need `window` and `Rayfield`
return function(window, Rayfield)
	local tab = window:CreateTab({ name = "Game here", icon = 93364949241311 })

	tab:CreateButton({
		name = "Teleport to Spawn",
		description = "",
		callback = function()
			teleportTo(Vector3.new(0, 10, 0))
		end,
	})
end
