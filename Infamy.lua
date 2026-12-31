local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local prompts = {}
local insta = false
local instaconnection

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Infamy", Duration = 4,})

local Window = library:AddWindow("Crystalline [Infamy]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 200})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 500})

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

local Teleport = Window:AddTab("Teleport")

Teleport:AddButton("Cop Hideout", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1068.93762, 208.956284, 206.439606, -0.983150065, 4.53912889e-08, 0.182800159, 5.60059199e-08, 1, 5.29044186e-08, -0.182800159, 6.22508765e-08, -0.983150065)
end)

Teleport:AddButton("Melee Shop", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-38.6743126, 3.25000024, -86.3188019, 0.999993145, 8.61502585e-08, -0.00370316999, -8.64133725e-08, 1, -7.08919927e-08, 0.00370316999, 7.12115096e-08, 0.999993145)
end)

Teleport:AddButton("Gun Shop", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-300.489349, 3.25132871, 93.9182281, -0.0146892006, -7.81641702e-08, 0.999892116, -3.21493471e-10, 1, 7.81678793e-08, -0.999892116, 8.26764879e-10, -0.0146892006)
end)

Teleport:AddButton("Bank 1", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(322.054932, 3.24999928, -221.470917, 0.0129926642, 4.31123617e-08, -0.9999156, 3.5575326e-10, 1, 4.31206217e-08, 0.9999156, -9.15975018e-10, 0.0129926642)
end)

Teleport:AddButton("Bank 2", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(65.4764099, 3.07645679, 317.858521, -0.0568094999, 1.40350869e-08, 0.998385012, 1.58105067e-08, 1, -1.31581492e-08, -0.998385012, 1.50374664e-08, -0.0568094999)
end)

Teleport:AddButton("Bank 3", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-336.625977, 3.21249938, -108.277557, 0.987495959, 1.58681353e-08, -0.157644436, -1.20606183e-08, 1, 2.51091929e-08, 0.157644436, -2.28939356e-08, 0.987495959)
end)

Teleport:AddButton("Bank 4", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-392.622681, 3.0763948, -756.278564, 0.998747349, 1.66560259e-08, 0.050037384, -1.70991044e-08, 1, 8.42688497e-09, -0.050037384, -9.27192367e-09, 0.998747349)
end)

Teleport:AddButton("Bank 5", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(376.614288, 3.25000334, 243.967148, -0.999991655, -5.40018474e-09, 0.00407819962, -5.40120348e-09, 1, -2.3879243e-10, -0.00407819962, -2.60817618e-10, -0.999991655)
end)

Teleport:AddButton("The Club", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(431.771576, 5.27954245, 40.5648079, -0.0317152292, -2.97744016e-08, -0.999496937, 4.10080965e-08, 1, -3.10906216e-08, 0.999496937, -4.19735144e-08, -0.0317152292)
end)

Teleport:AddButton("Bunker TP", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(230.431427, -65.9500275, 121.101776, -0.00585826486, 6.969473e-09, -0.999982834, 1.81619964e-08, 1, 6.86319312e-09, 0.999982834, -1.81214777e-08, -0.00585826486)
end)
