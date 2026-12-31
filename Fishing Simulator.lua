local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local seacreaturetable = {}
local seacreature = false
local seacreatureconnect
local fish = ""
local size = 3
local mutation = "commonglow"
local auto = false
local autocatch = false
local status = false
local fishnamestable = {}
local hitesprange = false
local hitdistance = 100

if game.ReplicatedStorage:FindFirstChild("Assets") then
    for _, fishname in pairs(game.ReplicatedStorage.Assets.Fish:GetChildren()) do
        table.insert(fishnamestable, fishname.Name)
    end
    table.sort(fishnamestable)
end

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Fishing Simulator", Duration = 4,})

local Window = library:AddWindow("Crystalline [Fishing Simulator]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 200})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 200})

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

local Experimental = Window:AddTab("Experimental")

local fishdropdown = Experimental:AddDropdown("Fish Name", function(currentOption)
    fish = currentOption
end)

for _, v in pairs(fishnamestable) do
    fishdropdown:Add(v)
end

local fishsizes = Experimental:AddDropdown("Fish Size", function(currentOption)
    if currentOption == "Baby" then
        size = 1
    elseif currentOption == "Small" then
        size = 2
    elseif currentOption == "Normal" then
        size = 3
    elseif currentOption == "Large" then
        size = 4
    elseif currentOption == "Huge" then
        size = 5
    end
end)

for _, v in pairs({"Baby", "Small", "Normal", "Large", "Huge"}) do
    fishsizes:Add(v)
end

local fishmutations = Experimental:AddDropdown("Fish Mutation", function(currentOption)
    if currentOption == "Common" then
        mutation = "commonglow"
    elseif currentOption == "Uncommon" then
        mutation = "uncommonglow"
    elseif currentOption == "Rare" then
        mutation = "rareglow"
    elseif currentOption == "Epic" then
        mutation = "epicglow"
    elseif currentOption == "Legendary" then
        mutation = "legendaryglow"
    elseif currentOption == "Mythic" then
        mutation = "mythicglow"
    end
end)

for _, v in pairs({"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic"}) do
    fishmutations:Add(v)
end

Experimental:AddSwitch("Auto Catch After 2sec", function(state)
    if state then
        autocatch = true
    else
        autocatch = false
    end
end)

Experimental:AddButton("Catch Desired Fish", function()
    local hooked
    local count = 0
    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
        if v:IsA("ObjectValue") then
            hooked = v
        end
    end
    auto = true
    local stopped = false
    local hookevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishBiting
    local catchevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishCaught
    while auto and not stopped do
        task.wait(0.15)
        local currentFish = tostring(hooked.Value)
        if currentFish == fish then
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
            stopped = true
            game.StarterGui:SetCore("SendNotification", {Title = currentFish .. " Hooked", Text = "Attempt Number: " .. tostring(count), Duration = 4,})
            if autocatch then
                task.wait(2)
                catchevent:FireServer()
            end
            break
        end
        if not stopped and tostring(hooked.Value) ~= fish then
            task.spawn(function()
                count = count + 1
                hookevent:InvokeServer()
            end)
        end
    end
end)

Experimental:AddButton("Catch Desired Fish With Specific Size", function()
    local hooked
    local count = 0
    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
        if v:IsA("ObjectValue") then
            hooked = v
        end
    end
    auto = true
    local stopped = false
    local hookevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishBiting
    local catchevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishCaught
    while auto and not stopped do
        task.wait(0.15)
        local currentFish = tostring(hooked.Value)
        if currentFish == fish then
            if hooked.Value:GetAttribute("size") == size then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
                stopped = true
                game.StarterGui:SetCore("SendNotification", {Title = currentFish .. " Hooked " .. tostring(hooked.Value:GetAttribute("size")), Text = "Attempt Number: " .. tostring(count), Duration = 4,})
                if autocatch then
                    task.wait(2)
                    catchevent:FireServer()
                end
                break
            end
        end
        if not stopped and tostring(hooked.Value) ~= fish then
            task.spawn(function()
                count = count + 1
                hookevent:InvokeServer()
            end)
        end
    end
end)

Experimental:AddButton("Catch Desired Fish With Specific Mutation", function()
    local hooked
    local count = 0
    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
        if v:IsA("ObjectValue") then
            hooked = v
        end
    end
    auto = true
    local stopped = false
    local hookevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishBiting
    local catchevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishCaught
    while auto and not stopped do
        task.wait(0.15)
        local currentFish = tostring(hooked.Value)
        if currentFish == fish then
            if hooked.Value:GetAttribute("mutation") == mutation then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
                stopped = true
                game.StarterGui:SetCore("SendNotification", {Title = currentFish .. " Hooked " .. tostring(hooked.Value:GetAttribute("mutation")), Text = "Attempt Number: " .. tostring(count), Duration = 4,})
                if autocatch then
                    task.wait(2)
                    catchevent:FireServer()
                end
                break
            end
        end
        if not stopped and tostring(hooked.Value) ~= fish then
            task.spawn(function()
                count = count + 1
                hookevent:InvokeServer()
            end)
        end
    end
end)

Experimental:AddButton("Catch Any Fish With Specific Size", function()
    local hooked
    local count = 0
    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
        if v:IsA("ObjectValue") then
            hooked = v
        end
    end
    auto = true
    local stopped = false
    local hookevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishBiting
    local catchevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishCaught
    while auto and not stopped do
        task.wait(0.15)
        local currentFish = tostring(hooked.Value)
        if hooked.Value then
            if hooked.Value:GetAttribute("size") == size then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
                stopped = true
                game.StarterGui:SetCore("SendNotification", {Title = currentFish .. " Hooked " .. tostring(hooked.Value:GetAttribute("size")), Text = "Attempt Number: " .. tostring(count), Duration = 4,})
                if autocatch then
                    task.wait(2)
                    catchevent:FireServer()
                end
                break
            end
            if not stopped then
                task.spawn(function()
                    count = count + 1
                    hookevent:InvokeServer()
                end)
            end
        end
    end
end)

Experimental:AddButton("Catch Any Fish With Specific Mutation", function()
    local hooked
    local count = 0
    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
        if v:IsA("ObjectValue") then
            hooked = v
        end
    end
    auto = true
    local stopped = false
    local hookevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishBiting
    local catchevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishCaught
    while auto and not stopped do
        task.wait(0.15)
        local currentFish = tostring(hooked.Value)
        if hooked.Value then
            if hooked.Value:GetAttribute("mutation") == mutation then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
                stopped = true
                game.StarterGui:SetCore("SendNotification", {Title = currentFish .. " Hooked " .. tostring(hooked.Value:GetAttribute("mutation")), Text = "Attempt Number: " .. tostring(count), Duration = 4,})
                if autocatch then
                    task.wait(2)
                    catchevent:FireServer()
                end
                break
            end
        end
        if not stopped then
            task.spawn(function()
                count = count + 1
                hookevent:InvokeServer()
            end)
        end
    end
end)

Experimental:AddButton("Catch Any Fish With A Mutation", function()
    local hooked
    local count = 0
    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
        if v:IsA("ObjectValue") then
            hooked = v
        end
    end
    auto = true
    local stopped = false
    local hookevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishBiting
    local catchevent = game:GetService("ReplicatedStorage").Shared.DataStreams.FishCaught
    while auto and not stopped do
        task.wait(0.15)
        local currentFish = tostring(hooked.Value)
        if hooked.Value then
            if hooked.Value:GetAttribute("mutation") then
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 0)
                game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 0)
                stopped = true
                game.StarterGui:SetCore("SendNotification", {Title = currentFish .. " Hooked " .. tostring(hooked.Value:GetAttribute("mutation")), Text = "Attempt Number: " .. tostring(count), Duration = 4,})
                if autocatch then
                    task.wait(2)
                    catchevent:FireServer()
                end
                break
            end
        end
        if not stopped then
            task.spawn(function()
                count = count + 1
                hookevent:InvokeServer()
            end)
        end
    end
end)

local Fish = Window:AddTab("Fish Stuff")

Fish:AddButton("Sell All Fish", function()
    game:GetService("ReplicatedStorage").Shared.DataStreams.processGameItemSold:InvokeServer("SellEverything")
end)

Fish:AddSwitch("Walk On Water (Jesus)", function(state)
    if state then
        for _, v in pairs(game.Workspace:GetChildren()) do
            if v.Name == "FlatPlane1" or v.Name == "FlatPlane2" or v.Name == "FlatPlane3" or v.Name == "FlatPlane4" then
                v.CanCollide = true
            end
        end
    else
        for _, v in pairs(game.Workspace:GetChildren()) do
            if v.Name == "FlatPlane1" or v.Name == "FlatPlane2" or v.Name == "FlatPlane3" or v.Name == "FlatPlane4" then
                v.CanCollide = false
            end
        end
    end
end)

Fish:AddSwitch("Fish Status", function(state)
    if state then
        status = true
        local sizename = ""
        local hooked
        local gui = Instance.new("ScreenGui")
        gui.Name = "FishStatus"
        gui.Parent = game.Players.LocalPlayer.PlayerGui
        local namelabel = Instance.new("TextLabel")
        namelabel.Name = "FishName"
        namelabel.Text = "FishName: nil"
        namelabel.TextScaled = true
        namelabel.Position = UDim2.new(0, 0, 0, 0)
        namelabel.Size = UDim2.new(0, 200, 0, 50)
        namelabel.Parent = gui
        local sizelabel = Instance.new("TextLabel")
        sizelabel.Name = "FishSize"
        sizelabel.Text = "FishSize: nil"
        sizelabel.TextScaled = true
        sizelabel.Position = UDim2.new(0, 0, 0, 50)
        sizelabel.Size = UDim2.new(0, 200, 0, 50)
        sizelabel.Parent = gui
        local mutationlabel = Instance.new("TextLabel")
        mutationlabel.Name = "FishMutation"
        mutationlabel.Text = "FishMutation: nil"
        mutationlabel.TextScaled = true
        mutationlabel.Position = UDim2.new(0, 0, 0, 100)
        mutationlabel.Size = UDim2.new(0, 200, 0, 50)
        mutationlabel.Parent = gui
        while task.wait(0.1) do
            if status then
                xpcall(function()
                    for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                        if v:IsA("ObjectValue") then
                            hooked = v
                        end
                    end
                    if hooked.Value then
                        if hooked.Value:GetAttribute("size") == 1 then
                            sizename = "Baby"
                        elseif hooked.Value:GetAttribute("size") == 2 then
                            sizename = "Small"
                        elseif hooked.Value:GetAttribute("size") == 3 then
                            sizename = "Regular"
                        elseif hooked.Value:GetAttribute("size") == 4 then
                            sizename = "Large"
                        elseif hooked.Value:GetAttribute("size") == 5 then
                            sizename = "Huge"
                        end
                        namelabel.Text = "FishName: " .. tostring(hooked.Value)
                        sizelabel.Text = "FishSize: " .. sizename
                        mutationlabel.Text = "FishMutation: " .. tostring(hooked.Value:GetAttribute("mutation"))
                    elseif hooked.Value == nil then
                        namelabel.Text = "FishName: nil"
                        sizelabel.Text = "FishSize: nil"
                        mutationlabel.Text = "FishMutation: nil"
                    end
                end, function(err)
                    warn("Fish Error")
                    warn(debug.traceback(err))
                end)
            elseif status == false then
                break
            end
        end
    else
        status = false
        game.Players.LocalPlayer.PlayerGui.FishStatus:Destroy()
    end
end)

local Keybinds = Window:AddTab("Keybinds")

Keybinds:AddKeybind("Sell All Fish", function()
    game:GetService("ReplicatedStorage").Shared.DataStreams.processGameItemSold:InvokeServer("SellEverything")
end, {standard = Enum.KeyCode.C})

local Teleport = Window:AddTab("Teleport")

Teleport:AddLabel("Port Jackson")

Teleport:AddButton("Port Jackson", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1.92533493, 54.7303085, -125.37075, 0.00349852955, -6.52402292e-08, 0.999993861, -1.13667307e-08, 1, 6.52803962e-08, -0.999993861, -1.15950467e-08, 0.00349852955)
end)

Teleport:AddButton("Monster's Borough", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3208.61475, 41.6322098, 2732.29199, 0.0118128713, -1.34102898e-08, -0.999930203, 9.39091738e-09, 1, -1.33002844e-08, 0.999930203, -9.23314758e-09, 0.0118128713)
end)

Teleport:AddButton("Eruption Island", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2917.44849, 46.6815796, 1487.82544, -0.478020757, 5.67471758e-08, 0.878348529, 4.9678178e-08, 1, -3.75704836e-08, -0.878348529, 2.56752823e-08, -0.478020757)
end)

Teleport:AddButton("Shadow Isles", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2238.30688, 160.352386, -2382.46436, -0.419304878, 8.87802898e-09, 0.907845497, 2.58804018e-08, 1, 2.1741029e-09, -0.907845497, 2.44070169e-08, -0.419304878)
end)

Teleport:AddButton("Ancient Shores", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2460.42261, 44.1133499, -1779.42993, -0.405590564, 4.25247748e-09, -0.914054871, -5.46513981e-08, 1, 2.89026083e-08, 0.914054871, 6.16769995e-08, -0.405590564)
end)

Teleport:AddButton("Pharaoh's Dunes", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4216.44189, 49.6530342, 361.791901, -0.0456423573, 0.000128529966, -0.998957932, -0.000632887997, 0.99999994, 0.000157590955, 0.998957753, 0.00063942105, -0.0456422642)
end)

Teleport:AddLabel("Timeless Tides")

Teleport:AddButton("Smuggler's Bay", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-233.537033, 49.8551636, -47.3619614, 0.0340561084, 5.96809926e-08, -0.999419928, -6.92355897e-08, 1, 5.73563703e-08, 0.999419928, 6.72420981e-08, 0.0340561084)
end)

Teleport:AddButton("Nidhogg's Reach", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2290.01367, 49.4241562, -84.4888077, -0.806656003, 2.40556055e-08, 0.59102124, -1.07170761e-08, 1, -5.53289752e-08, -0.59102124, -5.09654683e-08, -0.806656003)
end)

Teleport:AddButton("Cyber City", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(71.4431305, 43.619957, -2599.10864, -0.999874413, 5.42895862e-09, -0.0158462431, 4.29483649e-09, 1, 7.1604461e-08, 0.0158462431, 7.15274169e-08, -0.999874413)
end)

Teleport:AddButton("Sakura Cove", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(266.763214, 50.0802841, 3026.25269, 0.999255359, -2.53539483e-08, 0.0385845117, 2.21274998e-08, 1, 8.40473646e-08, -0.0385845117, -8.3130999e-08, 0.999255359)
end)

Teleport:AddLabel("Ocean Teleports")

Teleport:AddButton("Port Jackson", function()
    game.ReplicatedStorage.Shared.DataStreams.TeleportRequestEvent:FireServer({islandName = "PortJackson", oceanNum = 1})
end)

Teleport:AddButton("Timeless Tides", function()
    game.ReplicatedStorage.Shared.DataStreams.TeleportRequestEvent:FireServer({islandName = "SmugglersBay", oceanNum = 2})
end)

local Grinding = Window:AddTab("Grinding")

Grinding:AddButton("TP To Shipwreck", function()
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "ShipModel1" or v.Name == "ShipModel2" or v.Name == "ShipModel3" or v.Name == "ShipModel4" or v.Name == "ShipModel5"  or v.Name == "ShipModel6" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HitBox.CFrame
        end
    end
end)

Grinding:AddButton("TP To Treasure Chests", function()
    for _, v in pairs(game.workspace.RandomChests:GetChildren()) do
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame
    end
end)

Grinding:AddButton("TP To Container", function()
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "AbandonedContainers1" or v.Name == "AbandonedContainers2" or v.Name == "AbandonedContainers3" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Anchor.Part.CFrame
        end
    end
end)

Grinding:AddButton("TP To Shark Loot", function()
    local old = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
    for _, v in pairs(game.Workspace.DroppedItems:GetChildren()) do
        if v:FindFirstChild("Ring") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v:GetPivot()
            task.wait(0.1)
        end
    end
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = old
end)

local ESP = Window:AddTab("ESP")

ESP:AddSwitch("Sea Creature ESP", function(state)
    if state then
        seacreature = true
        for _, v in pairs(game.workspace:GetChildren()) do
            if v.Name == "GreatWhiteShark" or v.Name == "BigGreatWhiteShark" or v.Name == "NeonGreatWhiteShark" or v.Name == "KillerWhale" or v.Name == "NeonKillerWhale" or v.Name == "HammerheadShark" or v.Name == "VoidHammerheadShark" or v.Name == "ArmoredShark" or v.Name == "NeonArmoredShark" or v.Name == "CorruptedArmoredShark" or v.Name == "Piranha" or v.Name == "NeonPiranha" or v.Name == "ElephantSeal" or v.Name == "NeonElephantSeal" or v.Name == "CorruptedElephantSeal" or v.Name == "GinormousTrout" or v.Name == "UmbralSkimmer" or v.Name == "SweetTooth" or v.Name == "MobyWood" then
                table.insert(seacreaturetable, v)
            end
        end
        seacreatureconnect = game.workspace.ChildAdded:Connect(function(v)
            if v.Name == "GreatWhiteShark" or v.Name == "BigGreatWhiteShark" or v.Name == "NeonGreatWhiteShark" or v.Name == "KillerWhale" or v.Name == "NeonKillerWhale" or v.Name == "HammerheadShark" or v.Name == "VoidHammerheadShark" or v.Name == "ArmoredShark" or v.Name == "NeonArmoredShark" or v.Name == "CorruptedArmoredShark" or v.Name == "Piranha" or v.Name == "NeonPiranha" or v.Name == "ElephantSeal" or v.Name == "NeonElephantSeal" or v.Name == "CorruptedElephantSeal" or v.Name == "GinormousTrout" or v.Name == "UmbralSkimmer" or v.Name == "SweetTooth" or v.Name == "MobyWood" then
                table.insert(seacreaturetable, v)
            end
        end)
        while task.wait(0.1) do
            if seacreature then
                xpcall(function()
                    for i = #seacreaturetable, 1, -1 do
                        local v = seacreaturetable[i]
                        if not v or not v.Parent then
                            table.remove(seacreaturetable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 1, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.new(1, 0, 0)
                                label.TextScaled = true
                                label.Text = v.Name
                                label.Parent = billboard
                                local highlight = Instance.new("Highlight")
                                highlight.OutlineTransparency = 1
                                highlight.Name = "ESPHighlight"
                                highlight.Parent = v
                            elseif v:FindFirstChild("ESPBillboard") then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
                                local rounded = math.round(distance)
                                v.ESPBillboard.TextLabel.Text = v.Name .. "[" .. rounded .. "]"
                                if hitesprange then
                                    if distance < hitdistance then
                                        v.ESPHighlight.FillColor = Color3.new(0, 1, 0)
                                    elseif distance > hitdistance and v.ESPHighlight.FillColor == Color3.new(0, 1, 0) then
                                        v.ESPHighlight.FillColor = Color3.new(1, 0, 0)
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Sea Creature ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif seacreature == false then
                break
            end
        end
    else
        seacreature = false
        seacreatureconnect:Disconnect()
        seacreaturetable = {}
        for _, v in pairs(game.workspace:GetChildren()) do
            if v.Name == "GreatWhiteShark" or v.Name == "BigGreatWhiteShark" or v.Name == "NeonGreatWhiteShark" or v.Name == "KillerWhale" or v.Name == "NeonKillerWhale" or v.Name == "HammerheadShark" or v.Name == "VoidHammerheadShark" or v.Name == "ArmoredShark" or v.Name == "NeonArmoredShark" or v.Name == "CorruptedArmoredShark" or v.Name == "Piranha" or v.Name == "NeonPiranha" or v.Name == "ElephantSeal" or v.Name == "NeonElephantSeal" or v.Name == "CorruptedElephantSeal" or v.Name == "GinormousTrout" or v.Name == "UmbralSkimmer" or v.Name == "SweetTooth" or v.Name == "MobyWood" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                    v.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

local Damage = Window:AddTab("Damage")

Damage:AddSwitch("Change Color Of ESP Within Range", function(state)
    if state then
        hitesprange = true
    else
        hitesprange = false
    end
end)

Damage:AddSlider("Distance", function(s)
    hitdistance = s
end, {min = 100, max = 500})

Damage:AddKeybind("Hit Nearest Sea Creature", function()
    local closest = math.huge
    local closestobj = nil
    local tool = nil
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "GreatWhiteShark" or v.Name == "BigGreatWhiteShark" or v.Name == "NeonGreatWhiteShark" or v.Name == "KillerWhale" or v.Name == "NeonKillerWhale" or v.Name == "HammerheadShark" or v.Name == "VoidHammerheadShark" or v.Name == "ArmoredShark" or v.Name == "NeonArmoredShark" or v.Name == "CorruptedArmoredShark" or v.Name == "Piranha" or v.Name == "NeonPiranha" or v.Name == "ElephantSeal" or v.Name == "NeonElephantSeal" or v.Name == "CorruptedElephantSeal" or v.Name == "GinormousTrout" or v.Name == "UmbralSkimmer" or v.Name == "SweetTooth" or v.Name == "MobyWood" then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance < closest and distance < hitdistance then
                closest = distance
                closestobj = v
            end
        end
    end
    for _, v in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
        if v:IsA("Tool") then
            tool = v
        end
    end
    game.ReplicatedStorage.Shared.DataStreams.MonsterHit:FireServer(closestobj, tool.Name, true)
end, {standard = Enum.KeyCode.V})

Damage:AddKeybind("Hit All Nearby Sea Creature", function()
    local close = {}
    local tool = nil
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "GreatWhiteShark" or v.Name == "BigGreatWhiteShark" or v.Name == "NeonGreatWhiteShark" or v.Name == "KillerWhale" or v.Name == "NeonKillerWhale" or v.Name == "HammerheadShark" or v.Name == "VoidHammerheadShark" or v.Name == "ArmoredShark" or v.Name == "NeonArmoredShark" or v.Name == "CorruptedArmoredShark" or v.Name == "Piranha" or v.Name == "NeonPiranha" or v.Name == "ElephantSeal" or v.Name == "NeonElephantSeal" or v.Name == "CorruptedElephantSeal" or v.Name == "GinormousTrout" or v.Name == "UmbralSkimmer" or v.Name == "SweetTooth" or v.Name == "MobyWood" then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance < hitdistance then
                table.insert(close, v)
            end
        end
    end
    for _, v in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
        if v:IsA("Tool") then
            tool = v
        end
    end
    for _, v in pairs(close) do
        game.ReplicatedStorage.Shared.DataStreams.MonsterHit:FireServer(v, tool.Name, true)
    end
end, {standard = Enum.KeyCode.B})

local Visuals = Window:AddTab("Visuals")

Visuals:AddButton("Remove Clouds", function()
    game.workspace.Terrain.Clouds:Destroy()
end)

Visuals:AddButton("Remove Underwater And Other Visuals", function()
    for _, v in pairs(game.Lighting:GetChildren()) do
        v:Destroy()
    end
end)

Visuals:AddSwitch("FullBright", function(state)
    if state then
        local lighting = game:GetService("Lighting")
        lighting.GlobalShadows = false
        lighting.Ambient = Color3.fromRGB(255, 255, 255)
        lighting.Brightness = 5
        lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        local lighting = game:GetService("Lighting")
        lighting.GlobalShadows = true
        lighting.Ambient = Color3.fromRGB(128, 128, 128)
        lighting.Brightness = 1
        lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    end
end)

Visuals:AddButton("Delete Water (Loops So Only Click Once)", function()
    for _, v in pairs(game.Workspace:GetChildren()) do
        if v.Name == "FlatPlane1" or v.Name == "FlatPlane2" or v.Name == "FlatPlane3" or v.Name == "FlatPlane4" then
            v.Transparency = 0.5
            v.Material = "Air"
        end
    end
    while task.wait(0.2) do
        workspace.Terrain:Clear()
    end
end)
