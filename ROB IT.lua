local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "ROB IT", Duration = 4,})

local Window = library:AddWindow("Crystalline [ROB IT]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 200})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 200})

Main:AddButton("Tp To Van", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Map.CollectTruck.TouchPart.CFrame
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

ESP:AddButton("ATM ESP", "See All Hackable ATM's", function()
    for _, v in pairs(workspace.Map.Others.ATM:GetChildren()) do
        for _, v2 in pairs(v:GetDescendants()) do
            if v2:IsA("ProximityPrompt") then
                local highlight = Instance.new("Highlight")
                highlight.Parent = v
            end
        end
    end
end)

ESP:AddButton("Vault ESP", function()
    for _, v in pairs(workspace.Map.VaultsPositions:GetChildren()) do
        local highlight = Instance.new("Highlight")
        highlight.Parent = v
    end
end)

ESP:AddButton("Printer ESP", function()
    for _, v in pairs(workspace.Map.Others.Printer:GetChildren()) do
        if v.Name == "Printer" then
            local highlight = Instance.new("Highlight")
            highlight.Parent = v
        end
    end
end)

ESP:AddButton("Keycard Guard ESP", function()
    for _, v in pairs(workspace.Map.NPCS:GetChildren()) do
        if v:FindFirstChild("Keycard") then
            local highlight = Instance.new("Highlight")
            highlight.Parent = v
        end
    end
end)

local Manual = Window:AddTab("Manual")

Manual:AddButton("Complete Minigame", function()
    game.ReplicatedStorage.Remotes.MinigameEvent:FireServer("Finished", true)
end)

local Auto = Window:AddTab("Automation")

Auto:AddButton("Attack All NPC's", function()
    for _, v in pairs(game.Workspace.Map.NPCS:GetChildren()) do
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Tools"):WaitForChild("HitNPC"):FireServer(v, "Crowbar")
    end
end)

Auto:AddButton("Tp To Power Box", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.ElectricBox:GetPivot()
end)
