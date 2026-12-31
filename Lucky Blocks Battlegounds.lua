local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Lucky Blocks Battlegrounds", Duration = 4,})

local Window = library:AddWindow("Crystalline [Lucky Blocks Battlegrounds]", ui_options)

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

local Lucky = Window:AddTab("Lucky Blocks")

Lucky:AddLabel("Give Yourself Rewards")

Lucky:AddButton("Common Block", function()
    game.ReplicatedStorage.SpawnLuckyBlock:FireServer()
end)

Lucky:AddButton("Super Block", function()
    game.ReplicatedStorage.SpawnSuperBlock:FireServer()
end)

Lucky:AddButton("Diamond Block", function()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
end)

Lucky:AddButton("Rainbow Block", function()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
end)

Lucky:AddButton("Galaxy Block", function()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
end)

Lucky:AddButton("Void Block", function()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
end)

Lucky:AddLabel("Limited Blocks")

Lucky:AddButton("Lava Block", function()
    game.ReplicatedStorage.SpawnLuckyBlock:FireServer()
    game.ReplicatedStorage.SpawnLuckyBlock:FireServer()
    game.ReplicatedStorage.SpawnSuperBlock:FireServer()
    game.ReplicatedStorage.SpawnSuperBlock:FireServer()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
end)

Lucky:AddButton("Hacker Block", function()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnDiamondBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnRainbowBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
    game.ReplicatedStorage.SpawnGalaxyBlock:FireServer()
end)
