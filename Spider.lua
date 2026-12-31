local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local Window = library:AddWindow("Crystalline [Spider]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 200})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 200})

Main:AddButton("Enable Jumping", function()
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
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

local Game = Window:AddTab("Game Stuff")

Game:AddButton("Remove Cabin Planks", function()
    game.Workspace.Map01_Cabin.CABIN.BoardEvent:Destroy()
end)

Game:AddButton("Remove Bunker Planks", function()
    game.Workspace.Map01_Cabin.DockGate.BoardEvent:Destroy()
end)

Game:AddButton("Remove Fence", function()
    game.Workspace.Map01_Cabin.Fences:Destroy()
end)

Game:AddButton("Remove Cut Scene XD", function()
    game.Workspace.Map01_Cabin.Campground.Static:Destroy()
end)

Game:AddButton("Remove Main Trees", function()
    game.Workspace.Map01_Cabin.Trees:Destroy()
end)

Game:AddButton("Cabin Spider Climb Ladder", function()
    game.Workspace.Map01_Cabin.Shed.SpiderTruss:Destroy()
end)

local ESP = Window:AddTab("ESP")

ESP:AddButton("Player + Spider ESP", function()
    local Players = game:GetService("Players"):GetChildren()
    local RunService = game:GetService("RunService")
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"

    for i, v in pairs(Players) do
        repeat wait() until v.Character
        if not v.Character:FindFirstChild("HumanoidRootPart"):FindFirstChild("Highlight") then
            local highlightClone = highlight:Clone()
            highlightClone.Adornee = v.Character
            highlightClone.Parent = v.Character:FindFirstChild("HumanoidRootPart")
            highlightClone.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            highlightClone.Name = "Highlight"
        end
    end

    game.Players.PlayerAdded:Connect(function(player)
        repeat wait() until player.Character
        if not player.Character:FindFirstChild("HumanoidRootPart"):FindFirstChild("Highlight") then
            local highlightClone = highlight:Clone()
            highlightClone.Adornee = player.Character
            highlightClone.Parent = player.Character:FindFirstChild("HumanoidRootPart")
            highlightClone.Name = "Highlight"
        end
    end)

    game.Players.PlayerRemoving:Connect(function(playerRemoved)
        playerRemoved.Character:FindFirstChild("HumanoidRootPart").Highlight:Destroy()
    end)

    RunService.Heartbeat:Connect(function()
        for i, v in pairs(Players) do
            repeat wait() until v.Character
            if not v.Character:FindFirstChild("HumanoidRootPart"):FindFirstChild("Highlight") then
                local highlightClone = highlight:Clone()
                highlightClone.Adornee = v.Character
                highlightClone.Parent = v.Character:FindFirstChild("HumanoidRootPart")
                highlightClone.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                highlightClone.Name = "Highlight"
                task.wait()
            end
        end
    end)
end)

ESP:AddButton("Battery ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(48, 48, 48)
    highlight.Parent = workspace.Items.Battery
end)

ESP:AddButton("Blue Key ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(0, 0, 255)
    highlight.Parent = workspace.Items["Blue Key"]
end)

ESP:AddButton("Bug Spray ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(170, 255, 0)
    highlight.Parent = workspace.Items["Bug Spray"]
end)

ESP:AddButton("C4 ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(0, 102, 0)
    highlight.Parent = workspace.Items.C4
end)

ESP:AddButton("Crowbar ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(145, 145, 145)
    highlight.Parent = workspace.Items.Crowbar
end)

ESP:AddButton("Green Key ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(0, 255, 0)
    highlight.Parent = workspace.Items["Green Key"]
end)

ESP:AddButton("Ladder ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(77, 25, 0)
    highlight.Parent = workspace.Items.Ladder
end)

ESP:AddButton("Orange Key ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(230, 76, 0)
    highlight.Parent = workspace.Items["Orange Key"]
end)

ESP:AddButton("Purple Key ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(212, 0, 255)
    highlight.Parent = workspace.Items["Purple Key"]
end)

ESP:AddButton("Red Key ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(212, 0, 255)
    highlight.Parent = workspace.Items["Purple Key"]
end)

ESP:AddButton("Wrench ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(13, 13, 13)
    highlight.Parent = workspace.Items.Wrench
end)

ESP:AddButton("Yellow Key ESP", function()
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.FillColor = Color3.fromRGB(255, 255, 0)
    highlight.Parent = workspace.Items["Yellow Key"]
end)
