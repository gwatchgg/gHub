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
    local workspace = game:GetService("Workspace")
    local doomspires = workspace:WaitForChild("Doomspires")

    -- Highlight only each team's spawn points
    -- Use team names so ESP can follow folders recreated for a new round.
    local teamColors = {
        RED = Color3.fromRGB(255, 0, 0),
        BLUE = Color3.fromRGB(0, 0, 255),
        YELLOW = Color3.fromRGB(255, 255, 0),
        GREEN = Color3.fromRGB(0, 255, 0),
    }

    local highlights = {}

    local function enableHighlights()
        -- Create a new Highlight for each team's current Spawns model
        for teamName, color in pairs(teamColors) do
            local teamFolder = doomspires:FindFirstChild(teamName)
            local spawns = teamFolder and teamFolder:FindFirstChild("Spawns")
            if spawns then
                local highlight = Instance.new("Highlight")
                highlight.FillColor = color
                highlight.OutlineColor = color
                highlight.Enabled = true
                highlight.Parent = spawns
                table.insert(highlights, highlight)
            end
        end
    end

    local function disableHighlights()
        -- Destroy all highlights
        for _, highlight in pairs(highlights) do
            highlight:Destroy()
        end
        highlights = {}
    end

    local redprogress = gametab:CreateProgress({
        name = "Total Red Spawns ",
        steps = 11,
        value = 11,
    })

    local blueprogress = gametab:CreateProgress({
        name = "Total Blue Spawns ",
        steps = 11,
        value = 11,
    })

    local yellowprogress = gametab:CreateProgress({
        name = "Total Yellow Spawns ",
        steps = 11,
        value = 11,
    })

    local greenprogress = gametab:CreateProgress({
        name = "Total Green Spawns ",
        steps = 11,
        value = 11,
    })

    local progressByTeam = {
        RED = redprogress,
        BLUE = blueprogress,
        YELLOW = yellowprogress,
        GREEN = greenprogress,
    }


    -- Count the SpawnLocations that physically exist in a team's Spawns model
    local function countSpawns(teamFolder)
        local spawns = teamFolder:FindFirstChild("Spawns")
        if not spawns then
            return 0
        end
        local count = 0
        for _, child in pairs(spawns:GetChildren()) do
            if child:IsA("SpawnLocation") then
                count += 1
            end
        end
        return count
    end

    -- Update one team's progress bar from its real spawn count
    local function updateProgressBar(teamName)
        local progress = progressByTeam[teamName]
        local teamFolder = doomspires:FindFirstChild(teamName)
        if progress then
            progress:Set(teamFolder and countSpawns(teamFolder) or 0)
        end
    end

    -- Hook every team's Spawns model: whenever a child is removed, refresh the bar
    for teamName in pairs(progressByTeam) do
        local teamFolder = doomspires:FindFirstChild(teamName)
        local spawns = teamFolder and teamFolder:FindFirstChild("Spawns")
        if spawns then
            spawns.ChildRemoved:Connect(function(child)
                if child:IsA("SpawnLocation") then
                    updateProgressBar(teamName)
                    window:Notify({
                    title = tostring(countSpawns(teamFolder)),
                    content = tostring(teamName) .. " Spawns left",
                    icon = nil,
                    duration = 5,
                    })
                end
            end)
        end
        updateProgressBar(teamName) -- initial sync at startup
    end
    

    local espEnabled = false
    local spawnConnections = {}

    local function refreshSpawnData()
        -- Reconnect because the round may recreate the Doomspires/Spawns folders.
        for _, connection in ipairs(spawnConnections) do
            connection:Disconnect()
        end
        spawnConnections = {}

        for teamName in pairs(progressByTeam) do
            local teamFolder = doomspires:FindFirstChild(teamName)
            local spawns = teamFolder and teamFolder:FindFirstChild("Spawns")
            if spawns then
                table.insert(spawnConnections, spawns.ChildAdded:Connect(function(child)
                    if child:IsA("SpawnLocation") then
                        updateProgressBar(teamName)
                    end
                end))
                table.insert(spawnConnections, spawns.ChildRemoved:Connect(function(child)
                    if child:IsA("SpawnLocation") then
                        updateProgressBar(teamName)
                        window:Notify({
                            title = tostring(countSpawns(teamFolder)),
                            content = tostring(teamName) .. " Spawns left",
                            icon = nil,
                            duration = 5,
                        })
                    end
                end))
            end
            updateProgressBar(teamName)
        end

        if espEnabled then
            disableHighlights()
            enableHighlights()
        end

        window:Toast({
            title = "Spawn Fetch",
            subtitle = "Spawn counts refreshed",
            subtitleAbove = false,
            icon = nil,
            avatar = nil,
            minWidth = nil,
            position = "Top",
            duration = 5,
        })
    end

    gametab:CreateButton({
        name = "Fetch Spawns",
        description = "Click here every time round ends",
        callback = refreshSpawnData,
    })

    gametab:CreateToggle({
        name = "ESP spawns",
        flag = "ToggleFlagesp",
        value = false,
        callback = function(value: boolean)
            espEnabled = value
            if value then
                enableHighlights()
                window:Notify({
                    title = "Spawn ESP",
                    content = "Activated",
                    icon = nil,
                    duration = 5,
                })
                
            else
                disableHighlights()
                window:Notify({
                    title = "Spawn ESP",
                    content = "DeActivated",
                    icon = nil,
                    duration = 5,
                })
            end
        end,
    })
	
    gametab:CreateDivider({ text = "wanna player esp? theres one at reccomended hub", line = "false", spacing = "20"})
    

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
