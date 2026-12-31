local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Prison Life", Duration = 4,})

local Window = library:AddWindow("Crystalline [Prison Life]", ui_options)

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

local Teams = Window:AddTab("Teams")

Teams:AddButton("Inmate", function()
    workspace.Remote.TeamEvent:FireServer("Bright orange")
end)

Teams:AddButton("Guard", function()
    workspace.Remote.TeamEvent:FireServer("Bright blue")
end)

Teams:AddButton("Go To Lobby", function()
    workspace.Remote.TeamEvent:FireServer("Medium stone grey")
end)

Teams:AddLabel("Must Be An Inmate To Become A Criminal")

Teams:AddButton("Criminal", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-917.975708, 95.1272888, 2132.09644, 0.0909767598, 0, -0.995853007, 0, 1, 0, 0.995853007, 0, 0.0909767598)
end)

local Teleport = Window:AddTab("Teleport")

Teleport:AddButton("Yard", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(772.434387, 97.9999237, 2471.65015, -0.997920394, 0, 0.0644585416, 0, 1, 0, -0.0644585416, 0, -0.997920394)
end)

Teleport:AddButton("Cafeteria", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(925.913452, 99.9899368, 2289.01318, 0.998939872, -6.4419325e-08, 0.0460340939, 6.73016274e-08, 1, -6.10625079e-08, -0.0460340939, 6.40959428e-08, 0.998939872)
end)

Teleport:AddButton("Kitchen", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(910.842834, 99.9899368, 2233.03052, -0.99012512, 0, -0.140186608, 0, 1, 0, 0.140186608, 0, -0.99012512)
end)

Teleport:AddButton("Armory", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(834.955139, 99.9899826, 2279.59814, -0.997715294, -1.10368056e-07, 0.0675586388, -1.092465e-07, 1, 2.0295742e-08, -0.0675586388, 1.28688278e-08, -0.997715294)
end)

Teleport:AddButton("Outside Prison", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(452.534454, 98.039917, 2217.00171, 0.0288565923, 0, -0.999583542, 0, 1, 0, 0.999583542, 0, 0.0288565923)
end)

Teleport:AddButton("Criminal Base", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-942.329956, 94.1287613, 2056.04321, -0.0294566453, 0, -0.999566078, 0, 1, 0, 0.999566078, 0, -0.0294566453)
end)

local Remover = Window:AddTab("Remover")

Remover:AddButton("Remove Doors", function()
    game.Workspace.Doors:Destroy()
end)

Remover:AddButton("Remove Gates", function()
    game.Workspace.Prison_Fences:Destroy()
end)

Remover:AddButton("Delete Boundary", function()
    game.Workspace.BOUNDARY:Destroy()
end)
