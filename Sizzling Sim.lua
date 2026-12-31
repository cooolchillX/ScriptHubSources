local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Sizzling Simulator", Duration = 4,})

local Window = library:AddWindow("Crystalline [Sizzling Simulator]", ui_options)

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

local Money = Window:AddTab("Collect and Dropoff")

Money:AddButton("Collect Cash", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Collect Grill Coins")
end)

Money:AddButton("Dropoff Meat", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Drop Off Meat")
end)

local Teleport = Window:AddTab("Teleport")

Teleport:AddButton("Zone 1", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 1)
end)

Teleport:AddButton("Zone 2", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 2)
end)

Teleport:AddButton("Zone 3", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 3)
end)

Teleport:AddButton("Zone 4", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 4)
end)

Teleport:AddButton("Zone 5", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 5)
end)

Teleport:AddButton("Zone 6", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 6)
end)

Teleport:AddButton("Zone 7", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 7)
end)

Teleport:AddButton("Zone 8", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 8)
end)

Teleport:AddButton("Zone 9", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 9)
end)

Teleport:AddButton("Zone 10", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 10)
end)

Teleport:AddButton("Boss Area", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 13)
end)

Teleport:AddButton("Black Forest", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 11)
end)

Teleport:AddButton("Winter Forest", function()
    game.ReplicatedStorage.RemoteFunction:InvokeServer("Teleport Area", 12)
end)

local Chest = Window:AddTab("Chest Opener")

Chest:AddButton("Zone 2 Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 2)
end)

Chest:AddButton("Zone 6 Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 3)
end)

Chest:AddButton("Zone 8 Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 4)
end)

Chest:AddButton("Zone 9 Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 5)
end)

Chest:AddButton("Zone 10 Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 6)
end)

Chest:AddButton("Zone 10 Rebirth Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 7)
end)

Chest:AddButton("VIP Chest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Open Chest", 1)
end)

local Grills = Window:AddTab("Grills")

Grills:AddButton("Buy 1 Grill", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Buy +1 Grill")
end)

Grills:AddButton("Upgrade Grill 1", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Upgrade Grill", 1)
end)

Grills:AddButton("Upgrade Grill 2", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Upgrade Grill", 2)
end)

Grills:AddButton("Upgrade Grill 3", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Upgrade Grill", 3)
end)

Grills:AddButton("Upgrade Grill 4", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Upgrade Grill", 4)
end)

Grills:AddButton("Upgrade Grill 5", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Upgrade Grill", 5)
end)

local Areas = Window:AddTab("Buy Areas")

Areas:AddButton("Buy Area 2", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 2)
end)

Areas:AddButton("Buy Area 3", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 3)
end)

Areas:AddButton("Buy Area 4", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 4)
end)

Areas:AddButton("Buy Area 5", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 5)
end)

Areas:AddButton("Buy Area 6", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 6)
end)

Areas:AddButton("Buy Area 7", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 7)
end)

Areas:AddButton("Buy Area 8", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 8)
end)

Areas:AddButton("Buy Area 9", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 9)
end)

Areas:AddButton("Buy Area 10", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 10)
end)

Areas:AddButton("Buy Black Forest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 11)
end)

Areas:AddButton("Buy Winter Forest", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Purchase Area", 12)
end)

local Rebirth = Window:AddTab("Auto Rebirth")

Rebirth:AddButton("Auto Rebirth x1", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Rebirth", 1)
end)

Rebirth:AddButton("Auto Rebirth x3", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Rebirth", 3)
end)

Rebirth:AddButton("Auto Rebirth x5", function()
    game.ReplicatedStorage.RemoteEvent:FireServer("Rebirth", 5)
end)
