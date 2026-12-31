local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local speed = 16
local jump = 50
local speedtoggle = false
local jumptoggle = false
local once = false
local falldamagehook
local falldamage = false
local employeetable = {}
local employee = false
local employeeconnect
local itemtable = {}
local item = false
local itemconnect
local playerstable = {}
local players = false
local playersconnect
local selectedpoint = "Point1"
local pointcolor = Color3.new(1, 0, 0)
local itemnames = {}

if game.ReplicatedStorage:FindFirstChild("Modules") then
    if game.ReplicatedStorage.Modules:FindFirstChild("Item") then
        for _, v in pairs(game.ReplicatedStorage.Modules.Item._EDIBLE:GetDescendants()) do
            if v:IsA("ModuleScript") then
                table.insert(itemnames, v.Name)
            end
        end
    end
end

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "3008", Duration = 4,})

local Window = library:AddWindow("Crystalline [3008]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
    speed = s
end, {min = 16, max = 200})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
    jump = s
end, {min = 50, max = 200})

Main:AddSwitch("Loop Walkspeed", function(state)
    if state then
        speedtoggle = true
        while task.wait(0.1) do
            if speedtoggle then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
            elseif speedtoggle == false then
                break
            end
        end
    else
        speedtoggle = false
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

Main:AddSwitch("Loop JumpPower", function(state)
    if state then
        jumptoggle = true
        while task.wait(0.1) do
            if jumptoggle then
                game.Players.LocalPlayer.Character.Humanoid.JumpPower = jump
            elseif jumptoggle == false then
                break
            end
        end
    else
        jumptoggle = false
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
    end
end)

Main:AddSwitch("Disable Fall Damage", function(state)
    if state then
        falldamage = true
        if not once then
            once = true
            falldamagehook = hookmetamethod(game, "__namecall", function(self, ...)
                if falldamage then
                    if getnamecallmethod() == "FireServer" and self == game.Players.LocalPlayer.Character.System.Event then
                        local args = {...}
                        args[2].OriginalDamage = 0
                        args[2].Damage = 0
                        return falldamagehook(self, unpack(args))
                    end
                    return falldamagehook(self, ...)
                end
                return falldamagehook(self, ...)
            end)
        end
    else
        falldamage = false
    end
end)

Main:AddButton("Disable Fall Damage (Legacy)", function()
    game.Players.LocalPlayer.Character.FallDamage:Destroy()
end)

local ESP = Window:AddTab("ESP")

ESP:AddSwitch("Employee ESP", function(state)
    if state then
        employee = true
        for _, v in pairs(game.workspace.GameObjects.Physical.Employees:GetChildren()) do
            table.insert(employeetable, v)
        end
        employeeconnect = game.workspace.GameObjects.Physical.Employees.ChildAdded:Connect(function(v)
            table.insert(employeetable, v)
        end)
        while task.wait(0.1) do
            if employee then
                xpcall(function()
                    for i = #employeetable, 1, -1 do
                        local v = employeetable[i]
                        if not v or not v.Parent then
                            table.remove(employeetable, i)
                        else
                            if not v:FindFirstChild("ESPHighlight") then
                                if v:FindFirstChild("HumanoidRootPart") then
                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "ESPHighlight"
                                    highlight.FillColor = Color3.new(1, 0, 0)
                                    highlight.OutlineTransparency = 1
                                    highlight.Parent = v
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Employee ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif employee == false then
                break
            end
        end
    else
        employee = false
        employeeconnect:Disconnect()
        employeetable = {}
        for _, v in pairs(game.workspace.GameObjects.Physical.Employees:GetChildren()) do
            if v:FindFirstChild("ESPHighlight") then
                v.ESPHighlight:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Item ESP", function(state)
    if state then
        item = true
        for _, v in pairs(game.workspace.GameObjects.Physical:GetDescendants()) do
            for _, v2 in pairs(itemnames) do
                if v.Name == v2 then
                    table.insert(itemtable, v)
                end
            end
        end
        itemconnect = game.workspace.GameObjects.Physical.DescendantAdded:Connect(function(v)
            for _, v2 in pairs(itemnames) do
                if v.Name == v2 then
                    table.insert(itemtable, v)
                end
            end
        end)
        while task.wait(0.1) do
            if item then
                xpcall(function()
                    for i = #itemtable, 1, -1 do
                        local v = itemtable[i]
                        if not v or not v.Parent then
                            table.remove(itemtable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local textLabel = Instance.new("TextLabel")
                                textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                                textLabel.Position = UDim2.new(0, 0, 0, 0)
                                textLabel.BackgroundTransparency = 0
                                textLabel.TextColor3 = Color3.new(0, 1, 0)
                                textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                textLabel.AutomaticSize = "XY"
                                textLabel.BorderSizePixel = 0
                                textLabel.Text = v.Name
                                textLabel.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Item ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif item == false then
                break
            end
        end
    else
        item = false
        itemconnect:Disconnect()
        itemtable = {}
        for _, v in pairs(game.workspace.GameObjects.Physical:GetDescendants()) do
            for _, v2 in pairs(itemnames) do
                if v.Name == v2 then
                    if v:FindFirstChild("ESPBillboard") then
                        v.ESPBillboard:Destroy()
                    end
                end
            end
        end
    end
end)

ESP:AddSwitch("Player ESP", function(state)
    if state then
        for _, v in pairs(game.Players:GetPlayers()) do
            table.insert(playerstable, v)
        end
        playersconnect = game.Players.PlayerAdded:Connect(function(v)
            table.insert(playerstable, v)
        end)
        players = true
        while task.wait(0.1) do
            if players then
                xpcall(function()
                    for i = #playerstable, 1, -1 do
                        local v = playerstable[i]
                        if not v or not v.Parent then
                            table.remove(playerstable, i)
                        else
                            if v ~= game.Players.LocalPlayer then
                                local character = v.Character
                                if character then
                                    if not character:FindFirstChild("ESPHighlight") then
                                        if character:FindFirstChild("HumanoidRootPart") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "ESPHighlight"
                                            highlight.FillColor = Color3.new(0, 1, 0)
                                            highlight.Parent = character
                                        end
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Player ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif players == false then
                break
            end
        end
    else
        players = false
        playersconnect:Disconnect()
        playerstable = {}
        for _, Players in pairs(game.Players:GetPlayers()) do
            if Players ~= game.Players.LocalPlayer then
                local character = Players.Character
                if character and character:FindFirstChild("ESPHighlight") then
                    character.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

local Waypoints = Window:AddTab("Waypoints")

local points = Waypoints:AddDropdown("Waypoint", function(currentOption)
    selectedpoint = currentOption
end)

for _, v in pairs({"Point1", "Point2", "Point3", "Point4"}) do
    points:Add(v)
end

local PointRow = Waypoints:AddHorizontalAlignment()

PointRow:AddButton("Set Waypoints", function()
    local point = Instance.new("Part")
    point.Name = selectedpoint
    point.Size = Vector3.new(1, 1, 1)
    point.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    point.Anchored = true
    point.Color = Color3.new(1, 1, 1)
    point.CanCollide = false
    point.Parent = game.workspace

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESPBillboard"
    billboard.Size = UDim2.new(0, 50, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 0, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = point

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0.25, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = pointcolor
    label.TextScaled = true
    label.Text = selectedpoint
    label.Parent = billboard
end)

PointRow:AddButton("TP To Waypoint", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace[selectedpoint].CFrame
end)

PointRow:AddButton("Delete Waypoint", function()
    game.workspace[selectedpoint]:Destroy()
end)

Waypoints:AddColorPicker(function(color)
    pointcolor = color
end)

local Visuals = Window:AddTab("Visuals")

Visuals:AddSwitch("Disable Fog", function(state)
    if state then
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 100000
    else
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 1000
    end
end)

Visuals:AddSwitch("FullBright", function(state)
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

Visuals:AddSwitch("Show Time Left", function(state)
    if state then
        local gui = Instance.new("ScreenGui")
        gui.Name = "ShowTime"
        gui.Parent = game.Players.LocalPlayer.PlayerGui
        local namelabel = Instance.new("TextLabel")
        namelabel.Name = "Time"
        namelabel.Text = "Time: "
        namelabel.TextScaled = true
        namelabel.Position = UDim2.new(0, 0, 0, 0)
        namelabel.Size = UDim2.new(0, 200, 0, 50)
        namelabel.Parent = gui
        showtime = true
        while task.wait(0.1) do
            if showtime then
                game.Players.LocalPlayer.PlayerGui.ShowTime.Time.Text = game.ReplicatedStorage.ServerSettings.TimeSettings:GetAttribute("TimeState") .. " Time: " .. tostring(game.ReplicatedStorage.ServerSettings.TimeSettings.TimeLeft.Value)
            elseif showtime == false then
                break
            end
        end
    else
        showtime = false
        game.Players.LocalPlayer.PlayerGui.ShowTime:Destroy()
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
