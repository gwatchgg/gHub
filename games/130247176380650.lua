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
	local originalGravity = workspace.Gravity

    gametab:CreateToggle({
        name = "Space float",
        flag = "0 gravity and platformstand",
        value = false,

        callback = function(value: boolean)
            local player = game.Players.LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()
            local humanoid = character:WaitForChild("Humanoid")
            local root = character:WaitForChild("HumanoidRootPart")

            -- Remove old velocity constraint
            local oldVelocity = root:FindFirstChild("ZeroGravity")

            if oldVelocity then
                local attachment = oldVelocity.Attachment0
                oldVelocity:Destroy()

                if attachment then
                    attachment:Destroy()
                end
            end

            if value then
                workspace.Gravity = 0

                humanoid.PlatformStand = true
                humanoid:ChangeState(
                    Enum.HumanoidStateType.PlatformStanding
                )

                -- Stop initial movement
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero

                window:Toast({
                    title = "Enabled",
                    subtitle = "Space float",
                    position = "Top",
                    duration = 4,
                })
            else
                workspace.Gravity = originalGravity

                humanoid.PlatformStand = false
                humanoid:ChangeState(
                    Enum.HumanoidStateType.GettingUp
                )

                window:Toast({
                    title = "Disabled",
                    subtitle = "Space float",
                    position = "Top",
                    duration = 4,
                })
            end
        end,
    })
    gametab:CreateButton({
        name = "Kill velocity",
        description = "",
        callback = function()
            local player = game.Players.LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()
            local root = character:WaitForChild("HumanoidRootPart")

            -- Reset movement velocity
            root.AssemblyLinearVelocity = Vector3.zero

            -- Reset rotation velocity
            root.AssemblyAngularVelocity = Vector3.zero
        end,
    })
    gametab:CreateInput({
        name = "Push player",
        description = "ANGULAR",
        icon = nil,
        flag = "InputFlag",
        numeric = true,
        clearOnFocus = true,
        forgetState = false,
        value = "0",
        placeholder = "Enter value",
        callback = function(text: string)
            local player = game.Players.LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()
            local root = character:WaitForChild("HumanoidRootPart")
            
            print("tonumber:", type(tonumber))
            print("text:", text)
            print("text type:", type(text))
            -- debug shi
            local strength = tonumber(text) or 0.1

            root.AssemblyAngularVelocity = Vector3.new(
                (math.random() * 2 - 1) * strength,
                (math.random() * 2 - 1) * strength,
                (math.random() * 2 - 1) * strength
            )
        end,
    })
    gametab:CreateText({
        name = "Info",
        text = [[Value	Effect
0.1	Very slow rotation
0.3	Gentle floating spin
0.5	Noticeable rotation
1	Moderate rotation
3	Fast spinning
10	Very fast spinning]],
    })
    gametab:CreateInput({
        name = "Push Player",
        description = "DIRECTIONAL",
        icon = nil,
        flag = "InputFlag",
        numeric = true,
        clearOnFocus = true,
        forgetState = false,
        value = "0",
        placeholder = "Enter value",
        callback = function(text: string)
            local player = game.Players.LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()
            local root = character:WaitForChild("HumanoidRootPart")

            local strength = tonumber(text) or 3

            root.AssemblyLinearVelocity = Vector3.new(
                (math.random() * 2 - 1) * strength,
                (math.random() * 2 - 1) * strength,
                (math.random() * 2 - 1) * strength
            )
        end,
    })
    gametab:CreateText({
        name = "Info",
        text = [[Value	Effect
0.1	Almost no movement
0.5	Very gentle drift
1	Slow floating
3	Gentle push
5	Moderate push
10	Strong push
25	Very strong push]],
    })
    
end
