local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local hardragger = false
local largerange = false

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Lumber Tycoon 2", Duration = 4,})

local Window = library:AddWindow("Crystalline [Lumber Tycoon 2]", ui_options)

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

Main:AddSwitch("Hard Dragger", function(state)
    if state then
        hardragger = true
        while task.wait(0.1) do
            if hardragger then
                if game.workspace:FindFirstChild("Dragger") then
                    game.workspace.Dragger.BodyPosition.P = 80000
                    game.workspace.Dragger.BodyPosition.maxForce = Vector3.new(1000000, 1000000, 1000000)
                end
            elseif hardragger == false then
                break
            end
        end
    else
        hardragger = false
        if game.workspace:FindFirstChild("Dragger") then
            game.workspace.Dragger.BodyPosition.P = 10000
            game.workspace.Dragger.BodyPosition.maxForce = Vector3.new(17000, 17000, 17000)
        end
    end
end)

Main:AddSwitch("Increase Axe Range", function(state)
    if state then
        largerange = true
        while task.wait(0.1) do
            if largerange then
                for _, v in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
                    if v:IsA("Tool") and v:FindFirstChild("Range") then
                        v.Range.Value = 100
                    end
                end
            elseif largerange == false then
                break
            end
        end
    else
        largerange = false
        for _, v in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
            if v:IsA("Tool") and v:FindFirstChild("Range") then
                v.Range.Value = 10
            end
        end
    end
end)

local Teleport = Window:AddTab("Teleport")

Teleport:AddButton("Spawn", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(184.646378, 2.99999928, 61.8828697, 0.0136962961, -7.45498312e-08, -0.999906182, 1.9321908e-10, 1, -7.45541797e-08, 0.999906182, 8.27915181e-10, 0.0136962961)
end)

Teleport:AddButton("Cherry Meadows", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(216.855087, 59.8000755, 1284.26941, -0.859824836, 1.81274604e-08, -0.510589063, -5.02498931e-09, 1, 4.39650449e-08, 0.510589063, 4.03679437e-08, -0.859824836)
end)

Teleport:AddButton("Fancy Furnishings", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(491.159912, 2.99999928, -1700.0929, 0.999824464, -2.18043059e-08, -0.0187373925, 2.19528005e-08, 1, 7.71928477e-09, 0.0187373925, -8.12926793e-09, 0.999824464)
end)

Teleport:AddButton("Boxed Cars", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(509.775848, 2.99999928, -1476.91809, -0.998929262, 2.27208652e-08, -0.0462634228, 2.64229048e-08, 1, -7.9409368e-08, 0.0462634228, -8.0546755e-08, -0.998929262)
end)

Teleport:AddButton("Forest Shop", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(242.827972, 7.60371161, -2538.18091, 0.265091926, 2.19973906e-08, -0.964223146, -2.15195115e-08, 1, 1.68972729e-08, 0.964223146, 1.62702811e-08, 0.265091926)
end)

Teleport:AddButton("Swamp", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1253.63098, 142.942551, -674.996826, 0.999932826, 4.99972286e-10, -0.0115892468, 1.40671776e-13, 1, 4.31531859e-08, 0.0115892468, -4.31502905e-08, 0.999932826)
end)

Teleport:AddButton("Memorial Zone", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1127.11304, 1.10021734, -944.704224, 0.0496120006, -9.14538631e-08, -0.998768568, 7.12900095e-09, 1, -9.1212506e-08, 0.998768568, -2.59498734e-09, 0.0496120006)
end)

Teleport:AddButton("Plains", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(106.724022, 3.19999933, -1196.89893, 0.999932706, 1.37438616e-09, -0.0116002429, -2.91384278e-12, 1, 1.18227909e-07, 0.0116002429, -1.18219923e-07, 0.999932706)
end)

Teleport:AddButton("Volcano", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1567.18213, 622.999878, 1072.94531, 0.623577654, -1.85064035e-08, -0.781761408, -3.5630709e-08, 1, -5.20937924e-08, 0.781761408, 6.03392394e-08, 0.623577654)
end)

Teleport:AddButton("Mountain", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1240.42908, 295.001129, 938.092163, 0.45394665, -5.20040899e-08, -0.891028881, 6.94754609e-09, 1, -5.48245715e-08, 0.891028881, 1.86969658e-08, 0.45394665)
end)

Teleport:AddButton("Snowy", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(899.69342, 59.7999458, 1435.60876, -0.925687432, 3.4033981e-08, -0.378289282, 1.1031146e-09, 1, 8.72687735e-08, 0.378289282, 8.03663056e-08, -0.925687432)
end)

Teleport:AddButton("Snowy Peak", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1459.67578, 412.365753, 3234.12988, 0.993814945, -3.13080371e-08, 0.111048788, 3.12628643e-08, 1, 2.14802154e-09, -0.111048788, 1.33696731e-09, 0.993814945)
end)

Teleport:AddButton("Palm Island 1", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2583.59985, -5.89998674, 0.35540837, 0.0854702666, -1.00938458e-07, -0.996340692, 6.66282007e-09, 1, -1.00737608e-07, 0.996340692, 1.97163152e-09, 0.0854702666)
end)

Teleport:AddButton("Palm Island 2", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1928.13965, -5.90000296, -1499.23218, -0.0503100231, 1.01557539e-07, -0.99873364, -3.03107928e-14, 1, 1.01686311e-07, 0.99873364, 5.11587084e-09, -0.0503100231)
end)

Teleport:AddButton("Palm Island 3", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4297.91357, -5.90000296, -1805.5553, 0.0083310185, -9.14825549e-08, -0.99996531, 1.2761262e-14, 1, -9.1485731e-08, 0.99996531, 7.62156505e-10, 0.0083310185)
end)

Teleport:AddButton("Koa Island", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4606.27002, 3.00058985, 95.6058273, -0.00831273291, -5.71795233e-09, -0.999965429, -1.54041208e-14, 1, -5.71814995e-09, 0.999965429, -4.7518052e-11, -0.00831273291)
end)

Teleport:AddButton("Painting Shop", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(5238.24854, -166.000031, 720.017151, -3.23439526e-05, 6.740472e-08, -1, 5.63197347e-08, 1, 6.7402901e-08, 1, -5.63175533e-08, -3.23439526e-05)
end)

Teleport:AddButton("Cave Wood", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(3375.33911, -225.800171, 462.63269, 0.0426493883, 7.94325743e-08, 0.999090075, 4.06939771e-09, 1, -7.96786281e-08, -0.999090075, 7.46393969e-09, 0.0426493883)
end)

Teleport:AddButton("Links Logic", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4599.18018, 7.00084257, -761.895996, 0.937948644, 1.92265599e-08, -0.346774191, -1.58634901e-08, 1, 1.25367485e-08, 0.346774191, -6.25777696e-09, 0.937948644)
end)

Teleport:AddButton("Strange Man", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1070.82935, 16.7995968, 1134.95972, 0.233069465, 6.00492989e-10, 0.972460091, 1.08323572e-09, 1, -8.77117934e-10, -0.972460091, 1.25783295e-09, 0.233069465)
end)

local Misc = Window:AddTab("Misc")

Misc:AddButton("Remove Water", function()
    for _, v in pairs(game.workspace.Water:GetChildren()) do
        if v.Name == "Water" then
            v:Destroy()
        end
    end
    game.Players.LocalPlayer.PlayerGui.UnderwaterOverlay:Destroy()
end)

Misc:AddButton("Remove Boulders", function()
    for _, v in pairs(game.workspace.Region_Snow.PartSpawner:GetChildren()) do
        if v.Name == "Boulder" then
            v:Destroy()
        end
    end
end)

Misc:AddButton("No Furnace", function()
    workspace.Stores.WoodRUs.Furnace:Destroy()
    workspace.Stores.WoodRUs.Furnace:Destroy()
end)

Misc:AddButton("Push Swamp Rock Bridge Attempt", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1673.7417, 399.595428, 740.901001, 0.301555753, 0.0311838761, -0.952938497, 0, 0.999465108, 0.032706406, 0.953448594, -0.00986280479, 0.301394403)
end)

Misc:AddButton("Disable Volcano Boulder Spawn", function()
    game.workspace.Region_Volcano.PartSpawner:Destroy()
end)

Misc:AddButton("Teleport Green Box To You", function()
    game.workspace.Region_Volcano.VolcanoWin.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
end)

Misc:AddButton("Ferry Timer", function()
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Ferry Time",Text = "Departure In: " .. tostring(math.round(game.workspace.Ferry.TimeToDeparture.Value)),Duration = 5})
end)

Misc:AddButton("Bridge Timer", function()
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Bridge Time",Text = "Lifts In: " .. tostring(math.round(game.workspace.Bridge.DownTime.Value)),Duration = 5})
end)

Misc:AddButton("Delete Snow In Snowy", function()
    for _, v in pairs(game.workspace.Region_Snow:GetChildren()) do
        if v.Name == "Snow" then
            v:Destroy()
        end
    end
end)

Misc:AddButton("Clear WoodRUs Walls", function()
    game.workspace.Stores.WoodRUs.Parts:Destroy()

    local newBrick = Instance.new("Part")
    newBrick.Size = Vector3.new(80, 2, 60)
    newBrick.Position = Vector3.new(300, -4, 47)
    newBrick.Color = Color3.new(1, 1, 1)
    newBrick.Parent = game.workspace
    newBrick.Name = "FloorPart"
    newBrick.Anchored = true
    newBrick.Material = "Plaster"

    local newBrick2 = Instance.new("Part")
    newBrick2.Size = Vector3.new(30, 2, 12)
    newBrick2.Position = Vector3.new(325, -4, 83)
    newBrick2.Color = Color3.new(0, 1, 0)
    newBrick2.Parent = game.workspace
    newBrick2.Name = "SellPart"
    newBrick2.Anchored = true
    newBrick2.Material = "Plaster"
end)

if game.workspace:FindFirstChild("Stores") then
    if game.workspace.Stores:FindFirstChild("WoodRUs") then
        game.workspace.Stores.WoodRUs.Parts.PREMIUMSELECTION.SurfaceGui.TextLabel.Text = "COOOLCHILL_X HUB ON TOP!!!!"
        game.workspace.Stores.WoodRUs.Parts.PREMIUMSELECTION.SurfaceGui.TextLabel.TextColor3 = Color3.new(1, 0, 0)
        game.workspace.Stores.WoodRUs.Parts.PREMIUMSELECTION.Color = Color3.new(0, 0, 0)
        game.workspace.Stores.WoodRUs.Parts.PREMIUMSELECTION.Material = "Plaster"
    end
end
