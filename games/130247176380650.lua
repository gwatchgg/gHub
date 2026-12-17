-- i lowk use this as a template for my game tabs, so you can use this as a template too ig
-- oh yea and it loads on my game testing place


-- 1. OUTSIDE: Services, variables, and helper functions
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function teleportTo(pos: Vector3)
	local character = player.Character or player.CharacterAdded:Wait()
	character:PivotTo(CFrame.new(pos))
end

-- 2. INSIDE: UI tabs and elements that receive `window` and `Rayfield` from your main hub
return function(window, Rayfield)
	local gametab = window:CreateTab({ name = "My test game", icon = 85335578235715 })

	gametab:CreateButton({
		name = "Teleport to Spawn",
		description = "",
		callback = function()
			teleportTo(Vector3.new(0, 5, 0))
		end,
	})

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
	gametab:CreateToggle({
		name = "Space float",
		flag = "0 gravity and platformstand",
		value = false,
		callback = function(value: boolean)
			if value then
				window:Toast({
					title = "Enabled",
					subtitle = "Space float",
					subtitleAbove = false,
					icon = nil,
					avatar = nil,
					minWidth = nil,
					position = "Top",
					duration = 4,
				})
				local player = game.Players.LocalPlayer
                local character = player.Character or player.CharacterAdded:Wait()
                local humanoid = character:WaitForChild("Humanoid")
                local root = character:WaitForChild("HumanoidRootPart")

                -- Disable gravity
                workspace.Gravity = 0

                -- Enable PlatformStanding
                humanoid.PlatformStand = true
                humanoid:ChangeState(Enum.HumanoidStateType.PlatformStanding)

                -- Cancel existing movement
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero

                -- Keep player floating
                local attachment = Instance.new("Attachment")
                attachment.Parent = root

                local velocity = Instance.new("LinearVelocity")
                velocity.Name = "ZeroGravity"
                velocity.Attachment0 = attachment
                velocity.MaxForce = math.huge
                velocity.ForceLimitsEnabled = false
                velocity.VectorVelocity = Vector3.zero
                velocity.RelativeTo = Enum.ActuatorRelativeTo.World
                velocity.Parent = root
			else
				window:Toast({
					title = "Disabled",
					subtitle = "Space float",
					subtitleAbove = false,
					icon = nil,
					avatar = nil,
					minWidth = nil,
					position = "Top",
					duration = 4,
				})
				local player = game.Players.LocalPlayer
                local character = player.Character or player.CharacterAdded:Wait()
                local humanoid = character:WaitForChild("Humanoid")
                local root = character:WaitForChild("HumanoidRootPart")

                workspace.Gravity = 196.2

                local velocity = root:FindFirstChild("ZeroGravity")

                if velocity then
                    local attachment = velocity.Attachment0
                    velocity:Destroy()

                    if attachment then
                        attachment:Destroy()
                    end
                end

                humanoid.PlatformStand = false
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
		end,
	})
end
