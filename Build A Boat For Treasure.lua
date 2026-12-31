local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Build A Boat For Treasure", Duration = 4,})

local Window = library:AddWindow("Crystalline [Build A Boat For Treasure]", ui_options)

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

local Farm = Window:AddTab("Farm")

Farm:AddButton("Build Farm Path", function()
    local floor = Instance.new("Part")
    floor.Position = Vector3.new(-50, 95, 1830)
    floor.Size = Vector3.new(20, 2, 2048)
    floor.Anchored = true
    floor.Name = "Floor1"
    floor.Parent = game.workspace

    local floor2 = Instance.new("Part")
    floor2.Position = Vector3.new(-50, 95, 3878)
    floor2.Size = Vector3.new(20, 2, 2048)
    floor2.Anchored = true
    floor2.Name = "Floor2"
    floor2.Parent = game.workspace

    local floor3 = Instance.new("Part")
    floor3.Position = Vector3.new(-50, 95, 5926)
    floor3.Size = Vector3.new(20, 2, 2048)
    floor3.Anchored = true
    floor3.Name = "Floor3"
    floor3.Parent = game.workspace

    local floor4 = Instance.new("Part")
    floor4.Position = Vector3.new(-50, 95, 7974)
    floor4.Size = Vector3.new(20, 2, 2048)
    floor4.Anchored = true
    floor4.Name = "Floor4"
    floor4.Parent = game.workspace
end)

Farm:AddButton("Start Farm", function()
    local humanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
    local runService = game:GetService("RunService")

    local startPoint = Vector3.new(-50, 95, 806)
    local endPoint = Vector3.new(-50, 95, 9500)
    local duration = 25

    local startTime = tick()

    local function lerp(start, endt, alpha)
        return start * (1 - alpha) + endt * alpha
    end

    runService.RenderStepped:Connect(function(deltaTime)
        local elapsedTime = tick() - startTime
        if elapsedTime >= duration then
            return
        end

        local alpha = math.min(elapsedTime / duration, 1)
        local newPosition = lerp(startPoint, endPoint, alpha)
        
        if humanoidRootPart then
            humanoidRootPart.CFrame = CFrame.new(newPosition)
        end
    end)
end)

Farm:AddButton("Delete Farm Path", function()
    game.workspace.Floor1:Destroy()
    game.workspace.Floor2:Destroy()
    game.workspace.Floor3:Destroy()
    game.workspace.Floor4:Destroy()
end)
