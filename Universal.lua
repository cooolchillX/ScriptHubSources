local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local wp = false
local jp = false
local hh = false
local speed = 16
local jumppower = 50
local hipheight = 2
local prompts = {}
local insta = false
local instaconnection
local insta2 = false
local instaconnection2
local prompts2 = {}
local esp = false
local espcolor = Color3.fromRGB(255, 0, 0)
local lightingconnects = {}
local nofogconnect
local hitbox = false
local gradual = false
local mapcolor = Color3.fromRGB(255, 0, 0)
local materials = {"Air", "Asphalt", "Basalt", "Brick", "Cobblestone", "Concrete", "CorrodedMetal", "CrackedLava", "DiamondPlate", "Fabric", "Foil", "ForceField", "Glass", "Granite", "Grass", "Ground", "Ice", "LeafyGrass", "Limestone", "Marble", "Metal", "Mud", "Neon", "Pavement", "Pebble", "Plastic", "Rock", "Salt", "Sand", "Sandstone", "Slate", "SmoothPlastic", "Snow", "Water", "Wood", "WoodPlanks"}
local selectedmaterial = nil

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Universal", Duration = 4,})

local Window = library:AddWindow("Crystalline [Universal]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 400})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 400})

Main:AddSlider("HipHeight", function(s)
    game.Players.LocalPlayer.Character.Humanoid.HipHeight = s
end, {min = 0, max = 400})

Main:AddSlider("FOV", function(s)
    game.Workspace.Camera.FieldOfView = s
end, {min = 70, max = 120})

Main:AddLabel("")
Main:AddLabel("Loop System")

Main:AddSlider("WalkSpeed", function(s)
    speed = s
end, {min = 16, max = 400})

Main:AddSlider("JumpPower", function(s)
    jumppower = s
end, {min = 50, max = 400})

Main:AddSlider("HipHeight", function(s)
    hipheight = s
end, {min = 0, max = 400})

Main:AddSwitch("Loop WalkSpeed", function(state)
    if state then
        wp = true
        while task.wait(0.1) do
            if wp then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
            elseif wp == false then
                break
            end
        end
    else
        wp = false
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

Main:AddSwitch("Loop JumpPower", function(state)
    if state then
        jp = true
        while task.wait(0.1) do
            if jp then
                game.Players.LocalPlayer.Character.Humanoid.JumpPower = jumppower
            elseif jp == false then
                break
            end
        end
    else
        jp = false
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 16
    end
end)

Main:AddSwitch("Loop HipHeight", function(state)
    if state then
        hh = true
        while task.wait(0.1) do
            if hh then
                game.Players.LocalPlayer.Character.Humanoid.HipHeight = hipheight
            elseif hh == false then
                break
            end
        end
    else
        hh = false
        game.Players.LocalPlayer.Character.Humanoid.HipHeight = 16
    end
end)

Main:AddLabel("")
Main:AddLabel("Interaction")

Main:AddSwitch("Instant Interaction", function(state)
    if state then
        insta = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                table.insert(prompts, v)
            end
        end
        instaconnection = game.workspace.DescendantAdded:Connect(function(v)
            if v:IsA("ProximityPrompt") then
                table.insert(prompts, v)
            end
        end)
        while task.wait(0.1) do
            if insta then
                xpcall(function()
                    for i = #prompts, 1, -1 do
                        local v = prompts[i]
                        if not v or not v.Parent then
                            table.remove(prompts, i)
                        else
                            v.HoldDuration = 0
                        end
                    end
                end, function(err)
                    warn("Instant Interact Error")
                    warn(debug.traceback(err))
                end)
            elseif insta == false then
                break
            end
        end
    else
        insta = false
        instaconnection:Disconnect()
        prompts = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                v.HoldDuration = 1
            end
        end
    end
end)

Main:AddSwitch("Instant Interaction V2", function(state)
    if state then
        insta2 = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                v.HoldDuration = 0
                local promptconnect = v:GetPropertyChangedSignal("HoldDuration"):Connect(function()
                    if v.HoldDuration ~= 0 then
                        v.HoldDuration = 0
                    end
                end)
                table.insert(prompts2, promptconnect)
            end
        end
        instaconnection2 = game.workspace.DescendantAdded:Connect(function(v)
            if v:IsA("ProximityPrompt") then
                v.HoldDuration = 0
                local promptconnect = v:GetPropertyChangedSignal("HoldDuration"):Connect(function()
                    if v.HoldDuration ~= 0 then
                        v.HoldDuration = 0
                    end
                end)
                table.insert(prompts2, promptconnect)
            end
        end)
    else
        insta2 = false
        instaconnection2:Disconnect()
        for _, v in pairs(prompts2) do
            v:Disconnect()
        end
        prompts2 = {}
    end
end)

Main:AddLabel("")
Main:AddLabel("Menu Based Stuff")

Main:AddButton("Return To Script Hub", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/cooolchillX-HUB/main/HUB.lua"))()
end)

Main:AddButton("Close UI", function()
    game.CoreGui.imgui:Destroy()
end)

Main:AddKeybind("UI Toggle", function()
    game.CoreGui.imgui.Visible = not game.CoreGui.imgui.Visible
end, {standard = Enum.KeyCode.RightShift})

local ESP = Window:AddTab("ESP")

ESP:AddSwitch("Player ESP", function(state)
    if state then
        esp = true
        while task.wait(0.1) do
            if esp then
                for _, Players in ipairs(game.Players:GetPlayers()) do
                    if Players ~= game.Players.LocalPlayer then
                        local character = Players.Character
                        if character then
                            if not character:FindFirstChild("ESPHighlight") then
                                local highlight = Instance.new("Highlight")
                                highlight.Name = "ESPHighlight"
                                highlight.FillColor = espcolor
                                highlight.Parent = character
                            elseif character:FindFirstChild("ESPHighlight") then
                                character.ESPHighlight.FillColor = espcolor
                            end
                        end
                    end
                end
            elseif esp == false then
                break
            end
        end
    else
        esp = false
        for _, Players in ipairs(game.Players:GetPlayers()) do
            if Players ~= game.Players.LocalPlayer then
                local character = Players.Character
                if character and character:FindFirstChild("ESPHighlight") then
                    character.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

ESP:AddColorPicker(function(color)
    espcolor = color
end)

local Environment = Window:AddTab("Environment")

Environment:AddSwitch("Fullbright", function(state)
    if state then
        local lighting = game:GetService("Lighting")
        local properties = {ClockTime = 14, GlobalShadows = false, Ambient = Color3.fromRGB(255, 255, 255), Brightness = 5, OutdoorAmbient = Color3.fromRGB(255, 255, 255)}
        for i, v in pairs(properties) do
            lighting[i] = v
            lightingconnects[i] = lighting:GetPropertyChangedSignal(i):Connect(function()
                if lighting[i] ~= v then
                    lighting[i] = v
                end
            end)
        end
    else
        for _, v in pairs(lightingconnects) do
            v:Disconnect()
        end
        lightingconnects = {}
    end
end)

Environment:AddSwitch("No Fog", function(state)
    if state then
        nofogconnect = game.Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
            if game.Lighting.FogEnd ~= 10000 then
                game.Lighting.FogEnd = 10000
            end
        end)
        game.Lighting.FogEnd = 10000
    else
        nofogconnect:Disconnect()
    end
end)

local ID = Window:AddTab("ID")

ID:AddButton("Get The Game ID", function()
    setclipboard(game.GameId)
end)

ID:AddButton("Get The Place ID", function()
    setclipboard(game.PlaceId)
end)

local Hitbox = Window:AddTab("Hitbox")

Hitbox:AddSwitch("Large Head Hitbox", function(state)
    if state then
        hitbox = true
        while task.wait(0.1) do
            if hitbox then
                for _, player in pairs(game.Players:GetPlayers()) do
                    if player ~= game.Players.LocalPlayer then
                        local character = player.Character
                        if character then
                            local head = character:FindFirstChild("Head")
                            if head then
                                head.Size = Vector3.new(5, 5, 5)
                            end
                        end
                    end
                end
            elseif hitbox == false then
                break
            end
        end
    else
        hitbox = false
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer then
                local character = player.Character
                if character then
                    local head = character:FindFirstChild("Head")
                    if head then
                        head.Size = Vector3.new(2, 1, 1)
                    end
                end
            end
        end
    end
end)

local Marker = Window:AddTab("Marker")

local MarkerRow = Marker:AddHorizontalAlignment()

MarkerRow:AddButton("Set Waypoint", function()
    local point = Instance.new("Part")
    point.Name = "Marker"
    point.Size = Vector3.new(1, 1, 1)
    point.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    point.Anchored = true
    point.Color = Color3.new(1, 1, 1)
    point.CanCollide = false
    point.Parent = game.workspace
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(0, 0, 255)
    highlight.Parent = game.workspace.Marker
end)

MarkerRow:AddButton("TP To Waypoint", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace.Marker.CFrame
end)

MarkerRow:AddButton("Delete Waypoint", function()
    game.workspace.Marker:Destroy()
end)

local Map = Window:AddTab("Map")

Map:AddSwitch("Gradual Changes", function(state)
    if state then
        gradual = true
    else
        gradual = false
    end
end)

Map:AddButton("Change Map Colors", function()
    local things = game.workspace:GetDescendants()
    for i = #things, 2, -1 do
	    local j = math.random(i)
	    things[i], things[j] = things[j], things[i]
    end
    for _, v in pairs(things) do
        if v and v:IsA("Part") or v:IsA("MeshPart") then
            v.Color = mapcolor
            if gradual then
                task.wait(0.01)
            end
        end
    end
end)

Map:AddColorPicker(function(color)
    mapcolor = color
end)

Map:AddButton("Change Map Materials", function()
    local things = game.workspace:GetDescendants()
    for i = #things, 2, -1 do
	    local j = math.random(i)
	    things[i], things[j] = things[j], things[i]
    end
    for _, v in pairs(things) do
        if v and selectedmaterial ~= nil and v:IsA("Part") or v:IsA("MeshPart") then
            v.Material = selectedmaterial
            if gradual then
                task.wait(0.01)
            end
        end
    end
end)

local materialdropdown = Map:AddDropdown("Material", function(currentOption)
    selectedmaterial = currentOption
end)

for _, v in pairs(materials) do
    materialdropdown:Add(v)
end

Map:AddButton("Delete Map", function()
    local things = game.workspace:GetDescendants()
    for i = #things, 2, -1 do
	    local j = math.random(i)
	    things[i], things[j] = things[j], things[i]
    end
    for _, v in pairs(things) do
        if v and v.Name ~= "Camera" and v.Name ~= "Terrain" and v ~= game.Players.LocalPlayer.Character and not v:IsDescendantOf(game.Players.LocalPlayer.Character) then
            v:Destroy()
            if gradual then
                task.wait(0.01)
            end
        end
    end
end)

Map:AddButton("Devastate Map (Use Gradual For Best Experience)", function()
    game.StarterGui:SetCore("SendNotification", {Title = "Setup Started", Text = "Started Pre-Load", Duration = 4,})
    local things = game.workspace:GetDescendants()
    for i = #things, 2, -1 do
	    local j = math.random(i)
	    things[i], things[j] = things[j], things[i]
    end
    for _, v in pairs(game.ReplicatedStorage:GetChildren()) do
        v:Destroy()
    end
    local cc = game.Lighting:FindFirstChild("ColorCorrection")
    local num = 255
    for num = 255, 100, -1 do
        cc.TintColor = Color3.fromRGB(num, num, num)
        task.wait(0.1)
    end
    task.wait(1)
    game.StarterGui:SetCore("SendNotification", {Title = "Layer 1 Started", Text = "Started Load 1/3", Duration = 4,})
    for _, v in pairs(things) do
        if v and v:IsA("Part") or v:IsA("MeshPart") then
            v.Color = Color3.fromRGB(255, 0, 0)
            v.Material = "Neon"
            v.Transparency = 0
            if gradual then
                task.wait(0.01)
            end
        end
    end
    game.StarterGui:SetCore("SendNotification", {Title = "Layer 2 Started", Text = "Started Load 2/3", Duration = 4,})
    for _, v in pairs(things) do
        if v and v:IsA("Part") or v:IsA("MeshPart") then
            local fire = Instance.new("Fire")
            fire.Name = "BURN"
            fire.Size = 30
            fire.Heat = 25
            fire.Color = Color3.new(0, 0, 0)
            fire.SecondaryColor = Color3.new(0, 0, 0)
            fire.TimeScale = 10
            fire.Parent = v
            if gradual then
                task.wait(0.01)
            end
        end
    end
    game.StarterGui:SetCore("SendNotification", {Title = "Layer 3 Started", Text = "Started Load 3/3", Duration = 4,})
    for _, v in pairs(things) do
        if v and v.Name ~= "Camera" and v.Name ~= "Terrain" and v ~= game.Players.LocalPlayer.Character and not v:IsDescendantOf(game.Players.LocalPlayer.Character) then
            v:Destroy()
            if gradual then
                task.wait(0.01)
            end
        end
    end
    game.StarterGui:SetCore("SendNotification", {Title = "All Done", Text = "Now What Is Left?...", Duration = 4,})
end)
