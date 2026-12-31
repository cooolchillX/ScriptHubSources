local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local t1esptable = {}
local t1esp = false
local t1espconnect
local t1espconnect2
local t2esptable = {}
local t2esp = false
local t2espconnect
local t2espconnect2
local t3esptable = {}
local t3esp = false
local t3espconnect
local t3espconnect2
local t4esptable = {}
local t4esp = false
local t4espconnect
local t4espconnect2
local t5esptable = {}
local t5esp = false
local t5espconnect
local t5espconnect2
local crystalglowtable = {}
local crystalglow = false
local crystalglowconnect
local crystalglowconnect2
local prompts = {}
local insta = false
local instaconnection
local dropdown = nil
local pickaxes = {"Drill"}
if game.ReplicatedStorage:FindFirstChild("Assets") then
    if game.ReplicatedStorage.Assets:FindFirstChild("Pickaxes") then
        for _, pick in pairs(game.ReplicatedStorage.Assets.Pickaxes:GetChildren()) do
            table.insert(pickaxes, pick.Name)
        end
    end
end
local gemgenabove = false
local antiragdoll = false
local kglimit = nil
local debrisclearer = false
local crystalglowtable = {}
local crystalglow = false
local crystalglowconnect
local crystalglowconnect2

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Mine A Mountain", Duration = 4,})

local Window = library:AddWindow("Crystalline [Mine A Mountain]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 50})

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

local ESP = Window:AddTab("ESP")

ESP:AddSwitch("Common ESP", function(state)
    if state then
        t1esp = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 1 then
                table.insert(t1esptable, v)
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 1 then
                table.insert(t1esptable, v)
            end
        end
        t1espconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 1 then
                table.insert(t1esptable, v)
            end
        end)
        t1espconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 1 then
                table.insert(t1esptable, v)
            end
        end)
        while task.wait(0.1) do
            if t1esp then
                xpcall(function()
                    for i = #t1esptable, 1, -1 do
                        local v = t1esptable[i]
                        if not v or not v.Parent then
                            table.remove(t1esptable, i)
                        else
                            local numdistance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                            local rounded = math.round(numdistance)
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 100)
                                billboard.StudsOffset = Vector3.new(0, 2, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local name = Instance.new("TextLabel")
                                name.Name = "name"
                                name.Size = UDim2.new(1, 0, 0.25, 0)
                                name.Position = UDim2.new(0, 0, 0, 0)
                                name.BackgroundTransparency = 1
                                name.TextColor3 = Color3.new(1, 1, 1)
                                name.TextScaled = true
                                name.Text = v:GetAttribute("CrystalName")
                                name.Parent = billboard

                                local size = Instance.new("TextLabel")
                                size.Name = "size"
                                size.Size = UDim2.new(0.5, 0, 0.25, 0)
                                size.Position = UDim2.new(0, 0, 0, 25)
                                size.BackgroundTransparency = 1
                                size.TextColor3 = Color3.fromRGB(200, 200, 200)
                                size.TextScaled = true
                                size.Text = v:GetAttribute("SizeClassName")
                                size.Parent = billboard

                                local tier = Instance.new("TextLabel")
                                tier.Name = "tier"
                                tier.Size = UDim2.new(0.5, 0, 0.25, 0)
                                tier.Position = UDim2.new(0.5, 0, 0, 25)
                                tier.BackgroundTransparency = 1
                                tier.TextColor3 = v.Color
                                tier.TextScaled = true
                                tier.Text = "Tier " .. v:GetAttribute("Tier")
                                tier.Parent = billboard

                                local value = Instance.new("TextLabel")
                                value.Name = "value"
                                value.Size = UDim2.new(0.5, 0, 0.25, 0)
                                value.Position = UDim2.new(0, 0, 0, 50)
                                value.BackgroundTransparency = 1
                                value.TextColor3 = Color3.new(1, 1, 0)
                                value.TextScaled = true
                                value.Text = "$" .. v:GetAttribute("Value")
                                value.Parent = billboard

                                local weight = Instance.new("TextLabel")
                                weight.Name = "weight"
                                weight.Size = UDim2.new(0.5, 0, 0.25, 0)
                                weight.Position = UDim2.new(0.5, 0, 0, 50)
                                weight.BackgroundTransparency = 1
                                weight.TextColor3 = Color3.new(0, 1, 1)
                                weight.TextScaled = true
                                weight.Text = v:GetAttribute("WeightKg") .. "kg"
                                weight.Parent = billboard

                                local distance = Instance.new("TextLabel")
                                distance.Name = "distance"
                                distance.Size = UDim2.new(1, 0, 0.25, 0)
                                distance.Position = UDim2.new(0, 0, 0, 75)
                                distance.BackgroundTransparency = 1
                                distance.TextColor3 = Color3.new(0, 0, 0)
                                distance.TextScaled = true
                                distance.Text = "[" .. rounded .. " studs]"
                                distance.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.distance.Text = "[" .. rounded .. " studs]"
                            end
                        end
                    end
                end, function(err)
                    warn("Tier 1 ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif t1esp == false then
                break
            end
        end
    else
        t1esp = false
        t1espconnect:Disconnect()
        t1espconnect2:Disconnect()
        t1esptable = {}
        for _, v in pairs(game.workspace.Things.Crystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 1 then
                v.ESPBillboard:Destroy()
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 1 then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Uncommon ESP", function(state)
    if state then
        t2esp = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 2 then
                table.insert(t2esptable, v)
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 2 then
                table.insert(t2esptable, v)
            end
        end
        t2espconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 2 then
                table.insert(t2esptable, v)
            end
        end)
        t2espconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 2 then
                table.insert(t2esptable, v)
            end
        end)
        while task.wait(0.1) do
            if t2esp then
                xpcall(function()
                    for i = #t2esptable, 1, -1 do
                        local v = t2esptable[i]
                        if not v or not v.Parent then
                            table.remove(t2esptable, i)
                        else
                            local numdistance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                            local rounded = math.round(numdistance)
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 100)
                                billboard.StudsOffset = Vector3.new(0, 2, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local name = Instance.new("TextLabel")
                                name.Name = "name"
                                name.Size = UDim2.new(1, 0, 0.25, 0)
                                name.Position = UDim2.new(0, 0, 0, 0)
                                name.BackgroundTransparency = 1
                                name.TextColor3 = Color3.new(1, 1, 1)
                                name.TextScaled = true
                                name.Text = v:GetAttribute("CrystalName")
                                name.Parent = billboard

                                local size = Instance.new("TextLabel")
                                size.Name = "size"
                                size.Size = UDim2.new(0.5, 0, 0.25, 0)
                                size.Position = UDim2.new(0, 0, 0, 25)
                                size.BackgroundTransparency = 1
                                size.TextColor3 = Color3.fromRGB(200, 200, 200)
                                size.TextScaled = true
                                size.Text = v:GetAttribute("SizeClassName")
                                size.Parent = billboard

                                local tier = Instance.new("TextLabel")
                                tier.Name = "tier"
                                tier.Size = UDim2.new(0.5, 0, 0.25, 0)
                                tier.Position = UDim2.new(0.5, 0, 0, 25)
                                tier.BackgroundTransparency = 1
                                tier.TextColor3 = v.Color
                                tier.TextScaled = true
                                tier.Text = "Tier " .. v:GetAttribute("Tier")
                                tier.Parent = billboard

                                local value = Instance.new("TextLabel")
                                value.Name = "value"
                                value.Size = UDim2.new(0.5, 0, 0.25, 0)
                                value.Position = UDim2.new(0, 0, 0, 50)
                                value.BackgroundTransparency = 1
                                value.TextColor3 = Color3.new(1, 1, 0)
                                value.TextScaled = true
                                value.Text = "$" .. v:GetAttribute("Value")
                                value.Parent = billboard

                                local weight = Instance.new("TextLabel")
                                weight.Name = "weight"
                                weight.Size = UDim2.new(0.5, 0, 0.25, 0)
                                weight.Position = UDim2.new(0.5, 0, 0, 50)
                                weight.BackgroundTransparency = 1
                                weight.TextColor3 = Color3.new(0, 1, 1)
                                weight.TextScaled = true
                                weight.Text = v:GetAttribute("WeightKg") .. "kg"
                                weight.Parent = billboard

                                local distance = Instance.new("TextLabel")
                                distance.Name = "distance"
                                distance.Size = UDim2.new(1, 0, 0.25, 0)
                                distance.Position = UDim2.new(0, 0, 0, 75)
                                distance.BackgroundTransparency = 1
                                distance.TextColor3 = Color3.new(0, 0, 0)
                                distance.TextScaled = true
                                distance.Text = "[" .. rounded .. " studs]"
                                distance.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.distance.Text = "[" .. rounded .. " studs]"
                            end
                        end
                    end
                end, function(err)
                    warn("Tier 2 ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif t2esp == false then
                break
            end
        end
    else
        t2esp = false
        t2espconnect:Disconnect()
        t2espconnect2:Disconnect()
        t2esptable = {}
        for _, v in pairs(game.workspace.Things.Crystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 2 then
                v.ESPBillboard:Destroy()
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 2 then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Rare ESP", function(state)
    if state then
        t3esp = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 3 then
                table.insert(t3esptable, v)
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 3 then
                table.insert(t3esptable, v)
            end
        end
        t3espconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 3 then
                table.insert(t3esptable, v)
            end
        end)
        t3espconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 3 then
                table.insert(t3esptable, v)
            end
        end)
        while task.wait(0.1) do
            if t3esp then
                xpcall(function()
                    for i = #t3esptable, 1, -1 do
                        local v = t3esptable[i]
                        if not v or not v.Parent then
                            table.remove(t3esptable, i)
                        else
                            local numdistance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                            local rounded = math.round(numdistance)
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 100)
                                billboard.StudsOffset = Vector3.new(0, 2, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local name = Instance.new("TextLabel")
                                name.Name = "name"
                                name.Size = UDim2.new(1, 0, 0.25, 0)
                                name.Position = UDim2.new(0, 0, 0, 0)
                                name.BackgroundTransparency = 1
                                name.TextColor3 = Color3.new(1, 1, 1)
                                name.TextScaled = true
                                name.Text = v:GetAttribute("CrystalName")
                                name.Parent = billboard

                                local size = Instance.new("TextLabel")
                                size.Name = "size"
                                size.Size = UDim2.new(0.5, 0, 0.25, 0)
                                size.Position = UDim2.new(0, 0, 0, 25)
                                size.BackgroundTransparency = 1
                                size.TextColor3 = Color3.fromRGB(200, 200, 200)
                                size.TextScaled = true
                                size.Text = v:GetAttribute("SizeClassName")
                                size.Parent = billboard

                                local tier = Instance.new("TextLabel")
                                tier.Name = "tier"
                                tier.Size = UDim2.new(0.5, 0, 0.25, 0)
                                tier.Position = UDim2.new(0.5, 0, 0, 25)
                                tier.BackgroundTransparency = 1
                                tier.TextColor3 = v.Color
                                tier.TextScaled = true
                                tier.Text = "Tier " .. v:GetAttribute("Tier")
                                tier.Parent = billboard

                                local value = Instance.new("TextLabel")
                                value.Name = "value"
                                value.Size = UDim2.new(0.5, 0, 0.25, 0)
                                value.Position = UDim2.new(0, 0, 0, 50)
                                value.BackgroundTransparency = 1
                                value.TextColor3 = Color3.new(1, 1, 0)
                                value.TextScaled = true
                                value.Text = "$" .. v:GetAttribute("Value")
                                value.Parent = billboard

                                local weight = Instance.new("TextLabel")
                                weight.Name = "weight"
                                weight.Size = UDim2.new(0.5, 0, 0.25, 0)
                                weight.Position = UDim2.new(0.5, 0, 0, 50)
                                weight.BackgroundTransparency = 1
                                weight.TextColor3 = Color3.new(0, 1, 1)
                                weight.TextScaled = true
                                weight.Text = v:GetAttribute("WeightKg") .. "kg"
                                weight.Parent = billboard

                                local distance = Instance.new("TextLabel")
                                distance.Name = "distance"
                                distance.Size = UDim2.new(1, 0, 0.25, 0)
                                distance.Position = UDim2.new(0, 0, 0, 75)
                                distance.BackgroundTransparency = 1
                                distance.TextColor3 = Color3.new(0, 0, 0)
                                distance.TextScaled = true
                                distance.Text = "[" .. rounded .. " studs]"
                                distance.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.distance.Text = "[" .. rounded .. " studs]"
                            end
                        end
                    end
                end, function(err)
                    warn("Tier 3 ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif t3esp == false then
                break
            end
        end
    else
        t3esp = false
        t3espconnect:Disconnect()
        t3espconnect2:Disconnect()
        t3esptable = {}
        for _, v in pairs(game.workspace.Things.Crystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 3 then
                v.ESPBillboard:Destroy()
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 3 then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Epic ESP", function(state)
    if state then
        t4esp = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 4 then
                table.insert(t4esptable, v)
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 4 then
                table.insert(t4esptable, v)
            end
        end
        t4espconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 4 then
                table.insert(t4esptable, v)
            end
        end)
        t4espconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 4 then
                table.insert(t4esptable, v)
            end
        end)
        while task.wait(0.1) do
            if t4esp then
                xpcall(function()
                    for i = #t4esptable, 1, -1 do
                        local v = t4esptable[i]
                        if not v or not v.Parent then
                            table.remove(t4esptable, i)
                        else
                            local numdistance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                            local rounded = math.round(numdistance)
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 100)
                                billboard.StudsOffset = Vector3.new(0, 2, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local name = Instance.new("TextLabel")
                                name.Name = "name"
                                name.Size = UDim2.new(1, 0, 0.25, 0)
                                name.Position = UDim2.new(0, 0, 0, 0)
                                name.BackgroundTransparency = 1
                                name.TextColor3 = Color3.new(1, 1, 1)
                                name.TextScaled = true
                                name.Text = v:GetAttribute("CrystalName")
                                name.Parent = billboard

                                local size = Instance.new("TextLabel")
                                size.Name = "size"
                                size.Size = UDim2.new(0.5, 0, 0.25, 0)
                                size.Position = UDim2.new(0, 0, 0, 25)
                                size.BackgroundTransparency = 1
                                size.TextColor3 = Color3.fromRGB(200, 200, 200)
                                size.TextScaled = true
                                size.Text = v:GetAttribute("SizeClassName")
                                size.Parent = billboard

                                local tier = Instance.new("TextLabel")
                                tier.Name = "tier"
                                tier.Size = UDim2.new(0.5, 0, 0.25, 0)
                                tier.Position = UDim2.new(0.5, 0, 0, 25)
                                tier.BackgroundTransparency = 1
                                tier.TextColor3 = v.Color
                                tier.TextScaled = true
                                tier.Text = "Tier " .. v:GetAttribute("Tier")
                                tier.Parent = billboard

                                local value = Instance.new("TextLabel")
                                value.Name = "value"
                                value.Size = UDim2.new(0.5, 0, 0.25, 0)
                                value.Position = UDim2.new(0, 0, 0, 50)
                                value.BackgroundTransparency = 1
                                value.TextColor3 = Color3.new(1, 1, 0)
                                value.TextScaled = true
                                value.Text = "$" .. v:GetAttribute("Value")
                                value.Parent = billboard

                                local weight = Instance.new("TextLabel")
                                weight.Name = "weight"
                                weight.Size = UDim2.new(0.5, 0, 0.25, 0)
                                weight.Position = UDim2.new(0.5, 0, 0, 50)
                                weight.BackgroundTransparency = 1
                                weight.TextColor3 = Color3.new(0, 1, 1)
                                weight.TextScaled = true
                                weight.Text = v:GetAttribute("WeightKg") .. "kg"
                                weight.Parent = billboard

                                local distance = Instance.new("TextLabel")
                                distance.Name = "distance"
                                distance.Size = UDim2.new(1, 0, 0.25, 0)
                                distance.Position = UDim2.new(0, 0, 0, 75)
                                distance.BackgroundTransparency = 1
                                distance.TextColor3 = Color3.new(0, 0, 0)
                                distance.TextScaled = true
                                distance.Text = "[" .. rounded .. " studs]"
                                distance.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.distance.Text = "[" .. rounded .. " studs]"
                            end
                        end
                    end
                end, function(err)
                    warn("Tier 4 ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif t4esp == false then
                break
            end
        end
    else
        t4esp = false
        t4espconnect:Disconnect()
        t4espconnect2:Disconnect()
        t4esptable = {}
        for _, v in pairs(game.workspace.Things.Crystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 4 then
                v.ESPBillboard:Destroy()
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 4 then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Legendary ESP", function(state)
    if state then
        t5esp = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 5 then
                table.insert(t5esptable, v)
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 5 then
                table.insert(t5esptable, v)
            end
        end
        t5espconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 5 then
                table.insert(t5esptable, v)
            end
        end)
        t5espconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 5 then
                table.insert(t5esptable, v)
            end
        end)
        while task.wait(0.1) do
            if t5esp then
                xpcall(function()
                    for i = #t5esptable, 1, -1 do
                        local v = t5esptable[i]
                        if not v or not v.Parent then
                            table.remove(t5esptable, i)
                        else
                            local numdistance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                            local rounded = math.round(numdistance)
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 100)
                                billboard.StudsOffset = Vector3.new(0, 2, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local name = Instance.new("TextLabel")
                                name.Name = "name"
                                name.Size = UDim2.new(1, 0, 0.25, 0)
                                name.Position = UDim2.new(0, 0, 0, 0)
                                name.BackgroundTransparency = 1
                                name.TextColor3 = Color3.new(1, 1, 1)
                                name.TextScaled = true
                                name.Text = v:GetAttribute("CrystalName")
                                name.Parent = billboard

                                local size = Instance.new("TextLabel")
                                size.Name = "size"
                                size.Size = UDim2.new(0.5, 0, 0.25, 0)
                                size.Position = UDim2.new(0, 0, 0, 25)
                                size.BackgroundTransparency = 1
                                size.TextColor3 = Color3.fromRGB(200, 200, 200)
                                size.TextScaled = true
                                size.Text = v:GetAttribute("SizeClassName")
                                size.Parent = billboard

                                local tier = Instance.new("TextLabel")
                                tier.Name = "tier"
                                tier.Size = UDim2.new(0.5, 0, 0.25, 0)
                                tier.Position = UDim2.new(0.5, 0, 0, 25)
                                tier.BackgroundTransparency = 1
                                tier.TextColor3 = v.Color
                                tier.TextScaled = true
                                tier.Text = "Tier " .. v:GetAttribute("Tier")
                                tier.Parent = billboard

                                local value = Instance.new("TextLabel")
                                value.Name = "value"
                                value.Size = UDim2.new(0.5, 0, 0.25, 0)
                                value.Position = UDim2.new(0, 0, 0, 50)
                                value.BackgroundTransparency = 1
                                value.TextColor3 = Color3.new(1, 1, 0)
                                value.TextScaled = true
                                value.Text = "$" .. v:GetAttribute("Value")
                                value.Parent = billboard

                                local weight = Instance.new("TextLabel")
                                weight.Name = "weight"
                                weight.Size = UDim2.new(0.5, 0, 0.25, 0)
                                weight.Position = UDim2.new(0.5, 0, 0, 50)
                                weight.BackgroundTransparency = 1
                                weight.TextColor3 = Color3.new(0, 1, 1)
                                weight.TextScaled = true
                                weight.Text = v:GetAttribute("WeightKg") .. "kg"
                                weight.Parent = billboard

                                local distance = Instance.new("TextLabel")
                                distance.Name = "distance"
                                distance.Size = UDim2.new(1, 0, 0.25, 0)
                                distance.Position = UDim2.new(0, 0, 0, 75)
                                distance.BackgroundTransparency = 1
                                distance.TextColor3 = Color3.new(0, 0, 0)
                                distance.TextScaled = true
                                distance.Text = "[" .. rounded .. " studs]"
                                distance.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.distance.Text = "[" .. rounded .. " studs]"
                            end
                        end
                    end
                end, function(err)
                    warn("Tier 5 ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif t5esp == false then
                break
            end
        end
    else
        t5esp = false
        t5espconnect:Disconnect()
        t5espconnect2:Disconnect()
        t5esptable = {}
        for _, v in pairs(game.workspace.Things.Crystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 5 then
                v.ESPBillboard:Destroy()
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 5 then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Mythical ESP", function(state)
    if state then
        crystalglow = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 6 then
                table.insert(crystalglowtable, v)
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            if v:GetAttribute("Tier") == 6 then
                table.insert(crystalglowtable, v)
            end
        end
        crystalglowconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 6 then
                table.insert(crystalglowtable, v)
            end
        end)
        crystalglowconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            if v:GetAttribute("Tier") == 6 then
                table.insert(crystalglowtable, v)
            end
        end)
        while task.wait(0.1) do
            if crystalglow then
                xpcall(function()
                    for i = #crystalglowtable, 1, -1 do
                        local v = crystalglowtable[i]
                        if not v or not v.Parent then
                            table.remove(crystalglowtable, i)
                        else
                            local numdistance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                            local rounded = math.round(numdistance)
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 100, 0, 100)
                                billboard.StudsOffset = Vector3.new(0, 2, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local name = Instance.new("TextLabel")
                                name.Name = "name"
                                name.Size = UDim2.new(1, 0, 0.25, 0)
                                name.Position = UDim2.new(0, 0, 0, 0)
                                name.BackgroundTransparency = 1
                                name.TextColor3 = Color3.new(1, 1, 1)
                                name.TextScaled = true
                                name.Text = v:GetAttribute("CrystalName")
                                name.Parent = billboard

                                local size = Instance.new("TextLabel")
                                size.Name = "size"
                                size.Size = UDim2.new(0.5, 0, 0.25, 0)
                                size.Position = UDim2.new(0, 0, 0, 25)
                                size.BackgroundTransparency = 1
                                size.TextColor3 = Color3.fromRGB(200, 200, 200)
                                size.TextScaled = true
                                size.Text = v:GetAttribute("SizeClassName")
                                size.Parent = billboard

                                local tier = Instance.new("TextLabel")
                                tier.Name = "tier"
                                tier.Size = UDim2.new(0.5, 0, 0.25, 0)
                                tier.Position = UDim2.new(0.5, 0, 0, 25)
                                tier.BackgroundTransparency = 1
                                tier.TextColor3 = v.Color
                                tier.TextScaled = true
                                tier.Text = "Tier " .. v:GetAttribute("Tier")
                                tier.Parent = billboard

                                local value = Instance.new("TextLabel")
                                value.Name = "value"
                                value.Size = UDim2.new(0.5, 0, 0.25, 0)
                                value.Position = UDim2.new(0, 0, 0, 50)
                                value.BackgroundTransparency = 1
                                value.TextColor3 = Color3.new(1, 1, 0)
                                value.TextScaled = true
                                value.Text = "$" .. v:GetAttribute("Value")
                                value.Parent = billboard

                                local weight = Instance.new("TextLabel")
                                weight.Name = "weight"
                                weight.Size = UDim2.new(0.5, 0, 0.25, 0)
                                weight.Position = UDim2.new(0.5, 0, 0, 50)
                                weight.BackgroundTransparency = 1
                                weight.TextColor3 = Color3.new(0, 1, 1)
                                weight.TextScaled = true
                                weight.Text = v:GetAttribute("WeightKg") .. "kg"
                                weight.Parent = billboard

                                local distance = Instance.new("TextLabel")
                                distance.Name = "distance"
                                distance.Size = UDim2.new(1, 0, 0.25, 0)
                                distance.Position = UDim2.new(0, 0, 0, 75)
                                distance.BackgroundTransparency = 1
                                distance.TextColor3 = Color3.new(0, 0, 0)
                                distance.TextScaled = true
                                distance.Text = "[" .. rounded .. " studs]"
                                distance.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.distance.Text = "[" .. rounded .. " studs]"
                            end
                        end
                    end
                end, function(err)
                    warn("Tier 6 ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif crystalglow == false then
                break
            end
        end
    else
        crystalglow = false
        crystalglowconnect:Disconnect()
        crystalglowconnect2:Disconnect()
        crystalglowtable = {}
        for _, v in pairs(game.workspace.Things.Crystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 6 then
                v.ESPBillboard:Destroy()
            end
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") and v:GetAttribute("Tier") == 6 then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

local Teleport = Window:AddTab("Teleport")

Teleport:AddButton("Teleport To Spawn", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    hrp.CFrame = CFrame.new(-12.0329285, 29.2260914, 1069.58264, 0.993910015, -5.4116983e-21, -0.110194623, 5.00377022e-21, 1, -3.9784229e-21, 0.110194623, 3.40280576e-21, 0.993910015)
end)

Teleport:AddButton("Teleport To Common Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local count = 0

    for _, v in pairs(droppedcrystal:GetChildren()) do
        if v.Name == "DroppedCrystal_T1" then
            local part = Instance.new("Part")
            part.Name = "TPPart"
            part.Position = v.Position
            part.Size = Vector3.new(5, 1, 5)
            part.Anchored = true
            part.Parent = game.workspace
            local high = Instance.new("Highlight")
            high.Parent = part
            count += 1
            hrp.CFrame = part.CFrame
            hrp.Anchored = true
            task.wait(1)
            hrp.Anchored = false
            part:Destroy()

            game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Dropped Crystal", Duration = 4,})

            break
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Changing Folders", Text = "No Dropped Crystal", Duration = 4,})

        for _, v2 in pairs(crystal:GetChildren()) do
            if v2.Name == "Crystal_T1" then
                local part = Instance.new("Part")
                part.Name = "TPPart"
                part.Position = v2.Position
                part.Size = Vector3.new(5, 1, 5)
                part.Anchored = true
                part.Parent = game.workspace
                local high = Instance.new("Highlight")
                high.Parent = part
                count += 1
                hrp.CFrame = part.CFrame
                hrp.Anchored = true
                task.wait(1)
                hrp.Anchored = false
                part:Destroy()

                game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Crystal", Duration = 4,})

                break
            end
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Failed", Text = "No Tier 1 Crystal Found", Duration = 4,})
    end
end)

Teleport:AddButton("Teleport To Uncommon Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local count = 0

    for _, v in pairs(droppedcrystal:GetChildren()) do
        if v.Name == "DroppedCrystal_T2" then
            local part = Instance.new("Part")
            part.Name = "TPPart"
            part.Position = v.Position
            part.Size = Vector3.new(5, 1, 5)
            part.Anchored = true
            part.Parent = game.workspace
            local high = Instance.new("Highlight")
            high.Parent = part
            count += 1
            hrp.CFrame = part.CFrame
            hrp.Anchored = true
            task.wait(1)
            hrp.Anchored = false
            part:Destroy()

            game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Dropped Crystal", Duration = 4,})

            break
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Changing Folders", Text = "No Dropped Crystal", Duration = 4,})

        for _, v2 in pairs(crystal:GetChildren()) do
            if v2.Name == "Crystal_T2" then
                local part = Instance.new("Part")
                part.Name = "TPPart"
                part.Position = v2.Position
                part.Size = Vector3.new(5, 1, 5)
                part.Anchored = true
                part.Parent = game.workspace
                local high = Instance.new("Highlight")
                high.Parent = part
                count += 1
                hrp.CFrame = part.CFrame
                hrp.Anchored = true
                task.wait(1)
                hrp.Anchored = false
                part:Destroy()

                game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Crystal", Duration = 4,})

                break
            end
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Failed", Text = "No Tier 2 Crystal Found", Duration = 4,})
    end
end)

Teleport:AddButton("Teleport To Rare Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local count = 0

    for _, v in pairs(droppedcrystal:GetChildren()) do
        if v.Name == "DroppedCrystal_T3" then
            local part = Instance.new("Part")
            part.Name = "TPPart"
            part.Position = v.Position
            part.Size = Vector3.new(5, 1, 5)
            part.Anchored = true
            part.Parent = game.workspace
            local high = Instance.new("Highlight")
            high.Parent = part
            count += 1
            hrp.CFrame = part.CFrame
            hrp.Anchored = true
            task.wait(1)
            hrp.Anchored = false
            part:Destroy()

            game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Dropped Crystal", Duration = 4,})

            break
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Changing Folders", Text = "No Dropped Crystal", Duration = 4,})

        for _, v2 in pairs(crystal:GetChildren()) do
            if v2.Name == "Crystal_T3" then
                local part = Instance.new("Part")
                part.Name = "TPPart"
                part.Position = v2.Position
                part.Size = Vector3.new(5, 1, 5)
                part.Anchored = true
                part.Parent = game.workspace
                local high = Instance.new("Highlight")
                high.Parent = part
                count += 1
                hrp.CFrame = part.CFrame
                hrp.Anchored = true
                task.wait(1)
                hrp.Anchored = false
                part:Destroy()

                game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Crystal", Duration = 4,})

                break
            end
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Failed", Text = "No Tier 3 Crystal Found", Duration = 4,})
    end
end)

Teleport:AddButton("Teleport To Epic Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local count = 0

    for _, v in pairs(droppedcrystal:GetChildren()) do
        if v.Name == "DroppedCrystal_T4" then
            local part = Instance.new("Part")
            part.Name = "TPPart"
            part.Position = v.Position
            part.Size = Vector3.new(5, 1, 5)
            part.Anchored = true
            part.Parent = game.workspace
            local high = Instance.new("Highlight")
            high.Parent = part
            count += 1
            hrp.CFrame = part.CFrame
            hrp.Anchored = true
            task.wait(1)
            hrp.Anchored = false
            part:Destroy()

            game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Dropped Crystal", Duration = 4,})

            break
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Changing Folders", Text = "No Dropped Crystal", Duration = 4,})

        for _, v2 in pairs(crystal:GetChildren()) do
            if v2.Name == "Crystal_T4" then
                local part = Instance.new("Part")
                part.Name = "TPPart"
                part.Position = v2.Position
                part.Size = Vector3.new(5, 1, 5)
                part.Anchored = true
                part.Parent = game.workspace
                local high = Instance.new("Highlight")
                high.Parent = part
                count += 1
                hrp.CFrame = part.CFrame
                hrp.Anchored = true
                task.wait(1)
                hrp.Anchored = false
                part:Destroy()

                game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Crystal", Duration = 4,})

                break
            end
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Failed", Text = "No Tier 4 Crystal Found", Duration = 4,})
    end
end)

Teleport:AddButton("Teleport To Legendary Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local count = 0

    for _, v in pairs(droppedcrystal:GetChildren()) do
        if v.Name == "DroppedCrystal_T5" then
            local part = Instance.new("Part")
            part.Name = "TPPart"
            part.Position = v.Position
            part.Size = Vector3.new(5, 1, 5)
            part.Anchored = true
            part.Parent = game.workspace
            local high = Instance.new("Highlight")
            high.Parent = part
            count += 1
            hrp.CFrame = part.CFrame
            hrp.Anchored = true
            task.wait(1)
            hrp.Anchored = false
            part:Destroy()

            game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Dropped Crystal", Duration = 4,})

            break
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Changing Folders", Text = "No Dropped Crystal", Duration = 4,})

        for _, v2 in pairs(crystal:GetChildren()) do
            if v2.Name == "Crystal_T5" then
                local part = Instance.new("Part")
                part.Name = "TPPart"
                part.Position = v2.Position
                part.Size = Vector3.new(5, 1, 5)
                part.Anchored = true
                part.Parent = game.workspace
                local high = Instance.new("Highlight")
                high.Parent = part
                count += 1
                hrp.CFrame = part.CFrame
                hrp.Anchored = true
                task.wait(1)
                hrp.Anchored = false
                part:Destroy()

                game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Crystal", Duration = 4,})

                break
            end
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Failed", Text = "No Tier 5 Crystal Found", Duration = 4,})
    end
end)

Teleport:AddButton("Teleport To Mythical Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local count = 0

    for _, v in pairs(droppedcrystal:GetChildren()) do
        if v.Name == "DroppedCrystal_T6" then
            local part = Instance.new("Part")
            part.Name = "TPPart"
            part.Position = v.Position
            part.Size = Vector3.new(5, 1, 5)
            part.Anchored = true
            part.Parent = game.workspace
            local high = Instance.new("Highlight")
            high.Parent = part
            count += 1
            hrp.CFrame = part.CFrame
            hrp.Anchored = true
            task.wait(1)
            hrp.Anchored = false
            part:Destroy()

            game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Dropped Crystal", Duration = 4,})

            break
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Changing Folders", Text = "No Dropped Crystal", Duration = 4,})

        for _, v2 in pairs(crystal:GetChildren()) do
            if v2.Name == "Crystal_T6" then
                local part = Instance.new("Part")
                part.Name = "TPPart"
                part.Position = v2.Position
                part.Size = Vector3.new(5, 1, 5)
                part.Anchored = true
                part.Parent = game.workspace
                local high = Instance.new("Highlight")
                high.Parent = part
                count += 1
                hrp.CFrame = part.CFrame
                hrp.Anchored = true
                task.wait(1)
                hrp.Anchored = false
                part:Destroy()

                game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Found Crystal", Duration = 4,})

                break
            end
        end
    end

    if count == 0 then
        game.StarterGui:SetCore("SendNotification", {Title = "Failed", Text = "No Tier 6 Crystal Found", Duration = 4,})
    end
end)

Teleport:AddLabel("For Best Results Input Your Bag Weight Limit")

Teleport:AddTextBox("Max Kg", function(txt)
    kglimit = tonumber(txt)
end, {clear = false})

Teleport:AddButton("Teleport To Most Valuable Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local highestObject = nil
    local highestValue = -math.huge
    local drophighestObject = nil
    local drophighestValue = -math.huge

    for _, v in pairs(crystal:GetChildren()) do
        local value = v:GetAttribute("Value")
        local kg = v:GetAttribute("WeightKg")

        if value and value > highestValue and kg <= kglimit then
            highestValue = value
            highestObject = v
        end
    end

    for _, v2 in pairs(droppedcrystal:GetChildren()) do
        local value = v2:GetAttribute("Value")
        local kg = v2:GetAttribute("WeightKg")

        if value and value > drophighestValue and kg <= kglimit then
            drophighestValue = value
            drophighestObject = v2
        end
    end
    if highestValue > drophighestValue then
        local part = Instance.new("Part")
        part.Name = "TPPart"
        part.Position = highestObject.Position
        part.Size = Vector3.new(5, 1, 5)
        part.Anchored = true
        part.Parent = game.workspace
        local high = Instance.new("Highlight")
        high.Parent = part
        hrp.CFrame = part.CFrame
        hrp.Anchored = true
        task.wait(1)
        hrp.Anchored = false
        part:Destroy()
        game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Value: $" .. highestValue, Duration = 4,})
    elseif drophighestValue > highestValue then
        local part = Instance.new("Part")
        part.Name = "TPPart"
        part.Position = drophighestObject.Position
        part.Size = Vector3.new(5, 1, 5)
        part.Anchored = true
        part.Parent = game.workspace
        local high = Instance.new("Highlight")
        high.Parent = part
        hrp.CFrame = part.CFrame
        hrp.Anchored = true
        task.wait(1)
        hrp.Anchored = false
        part:Destroy()
        game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = "Value: $" .. drophighestValue, Duration = 4,})
    end
end)

Teleport:AddButton("Teleport To Heaviest Crystal", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals

    local highestObject = nil
    local highestValue = -math.huge
    local drophighestObject = nil
    local drophighestValue = -math.huge

    for _, v in pairs(crystal:GetChildren()) do
        local value = v:GetAttribute("WeightKg")

        if value and value > highestValue and value <= kglimit then
            highestValue = value
            highestObject = v
        end
    end

    for _, v2 in pairs(droppedcrystal:GetChildren()) do
        local value = v2:GetAttribute("WeightKg")

        if value and value > drophighestValue and value <= kglimit then
            drophighestValue = value
            drophighestObject = v2
        end
    end
    if highestValue > drophighestValue then
        local part = Instance.new("Part")
        part.Name = "TPPart"
        part.Position = highestObject.Position
        part.Size = Vector3.new(5, 1, 5)
        part.Anchored = true
        part.Parent = game.workspace
        local high = Instance.new("Highlight")
        high.Parent = part
        hrp.CFrame = part.CFrame
        hrp.Anchored = true
        task.wait(1)
        hrp.Anchored = false
        part:Destroy()
        game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = highestValue .. "kg", Duration = 4,})
    elseif drophighestValue > highestValue then
        local part = Instance.new("Part")
        part.Name = "TPPart"
        part.Position = drophighestObject.Position
        part.Size = Vector3.new(5, 1, 5)
        part.Anchored = true
        part.Parent = game.workspace
        local high = Instance.new("Highlight")
        high.Parent = part
        hrp.CFrame = part.CFrame
        hrp.Anchored = true
        task.wait(1)
        hrp.Anchored = false
        part:Destroy()
        game.StarterGui:SetCore("SendNotification", {Title = "Teleported", Text = drophighestValue .. "kg", Duration = 4,})
    end
end)

Teleport:AddLabel("Waypoints")

Teleport:AddSwitch("Toggle Waypoint", function(state)
    if state then
        local part = Instance.new("Part")
        part.Name = "Waypoint"
        part.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, -1, 0)
        part.Size = Vector3.new(1, 1, 1)
        part.Anchored = true
        part.CanCollide = false
        part.Parent = game.workspace
        local high = Instance.new("Highlight")
        high.FillColor = Color3.new(0, 0, 1)
        high.Parent = part
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "ESPBillboard"
        billboard.Size = UDim2.new(0, 100, 0, 25)
        billboard.StudsOffset = Vector3.new(0, 0, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = part
        local name = Instance.new("TextLabel")
        name.Name = "name"
        name.Size = UDim2.new(1, 0, 0, 25)
        name.Position = UDim2.new(0, 0, 0, 0)
        name.BackgroundTransparency = 1
        name.TextColor3 = Color3.new(0, 0, 1)
        name.TextScaled = true
        name.Text = "Waypoint"
        name.Parent = billboard
    else
        game.workspace.Waypoint:Destroy()
    end
end)

Teleport:AddButton("Teleport To Waypoint", function()
    hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    hrp.CFrame = game.workspace.Waypoint.CFrame
    hrp.Anchored = true
    task.wait(1)
    hrp.Anchored = false
end)

local Other = Window:AddTab("Other")

Other:AddSwitch("Instant Interaction", function(state)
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

Other:AddButton("Sell All", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local old = hrp.Position

    task.wait(0.1)
    local part = Instance.new("Part")
    part.Name = "TPPart"
    part.Position = Vector3.new(-40.29936599731445, 29.226091384887695, 1071.1024169921875)
    part.Size = Vector3.new(5, 1, 5)
    part.Anchored = true
    part.Parent = game.workspace
    local high = Instance.new("Highlight")
    high.Parent = part
    hrp.CFrame = part.CFrame
    hrp.Anchored = true
    task.wait(1)
    hrp.Anchored = false
    part:Destroy()
    game:GetService("ReplicatedStorage").Remotes.SellRequest:FireServer("all")
    task.wait(0.5)
    local part = Instance.new("Part")
    part.Name = "TPPart"
    part.Position = old
    part.Size = Vector3.new(5, 1, 5)
    part.Anchored = true
    part.Parent = game.workspace
    local high = Instance.new("Highlight")
    high.Parent = part
    hrp.CFrame = part.CFrame
    hrp.Anchored = true
    task.wait(1)
    hrp.Anchored = false
    part:Destroy()
end)

Other:AddSwitch("Show Mine All Near Aura", function(state)
    if state then
        local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
        local sphere = Instance.new("Part")
        sphere.Name = "AuraSphere"
        sphere.Shape = Enum.PartType.Ball
        sphere.Size = Vector3.new(20, 20, 20)
        sphere.Position = hrp.Position
        sphere.Color = Color3.new(1, 0, 0)
        sphere.Transparency = 0.9
        sphere.CanCollide = false
        sphere.Parent = workspace
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = hrp
        weld.Part1 = sphere
        weld.Parent = sphere
    else
        game.workspace.AuraSphere:Destroy()
    end
end)

Other:AddButton("Mine All Near You (Finicky)", function()
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart

    for _, v in pairs(crystal:GetChildren()) do
        local distance = (hrp.Position - v.Position).Magnitude
        if distance <= 20 then
            if v:FindFirstChild("ProximityPrompt") then
                fireproximityprompt(v.ProximityPrompt)
            end
        end
    end
    for _, v2 in pairs(droppedcrystal:GetChildren()) do
        local distance = (hrp.Position - v2.Position).Magnitude
        if distance <= 20 then
            if v2:FindFirstChild("ProximityPrompt") then
                fireproximityprompt(v2.ProximityPrompt)
            end
        end
    end
end)

Other:AddKeybind("Mine All Near You Keybind", function()
    local crystal = workspace.Things.Crystals
    local droppedcrystal = workspace.DroppedCrystals
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart

    for _, v in pairs(crystal:GetChildren()) do
        local distance = (hrp.Position - v.Position).Magnitude
        if distance <= 20 then
            if v:FindFirstChild("ProximityPrompt") then
                fireproximityprompt(v.ProximityPrompt)
            end
        end
    end
    for _, v2 in pairs(droppedcrystal:GetChildren()) do
        local distance = (hrp.Position - v2.Position).Magnitude
        if distance <= 20 then
            if v2:FindFirstChild("ProximityPrompt") then
                fireproximityprompt(v2.ProximityPrompt)
            end
        end
    end
end, {standard = Enum.KeyCode.B})

local Visual = Window:AddTab("Visual")

Visual:AddSwitch("FullBright", function(state)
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

Visual:AddSwitch("Disable Fog", function(state)
    if state then
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 100000
    else
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 1000
    end
end)

Visual:AddSwitch("Remove Crystal Glow", function(state)
    if state then
        crystalglow = true
        for _, v in pairs(game.workspace.Things.Crystals:GetDescendants()) do
            table.insert(crystalglowtable, v)
        end
        for _, v in pairs(game.workspace.DroppedCrystals:GetDescendants()) do
            table.insert(crystalglowtable, v)
        end
        crystalglowconnect = game.workspace.Things.Crystals.DescendantAdded:Connect(function(v)
            table.insert(crystalglowtable, v)
        end)
        crystalglowconnect2 = game.workspace.DroppedCrystals.DescendantAdded:Connect(function(v)
            table.insert(crystalglowtable, v)
        end)
        while task.wait(0.1) do
            if crystalglow then
                xpcall(function()
                    for i = #crystalglowtable, 1, -1 do
                        local v = crystalglowtable[i]
                        if not v or not v.Parent then
                            table.remove(crystalglowtable, i)
                        else
                            if v:FindFirstChild("CrystalGlow") then
                                v.CrystalGlow:Destroy()
                            end
                        end
                    end
                end, function(err)
                    warn("Crystal Glow Error")
                    warn(debug.traceback(err))
                end)
            elseif crystalglow == false then
                break
            end
        end
    else
        crystalglow = false
        crystalglowconnect:Disconnect()
        crystalglowconnect2:Disconnect()
        crystalglowtable = {}
    end
end)

local Fun = Window:AddTab("Fun")

local GenDropdown = Fun:AddDropdown("Select A Pickaxe", function(currentOption)
    dropdown = currentOption
end)

for _, v in pairs(pickaxes) do
    GenDropdown:Add(v)
end

Fun:AddSwitch("Generate Gems Above You", function(state)
    if state then
        gemgenabove = true
        game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
        while task.wait(0.1) do
            if gemgenabove then
                if dropdown ~= nil then
                    local name = dropdown
                    local pos = game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0)
                    game:GetService("ReplicatedStorage").Remotes.DigRequest:FireServer(name, pos)
                elseif dropdown == nil then
                    game.StarterGui:SetCore("SendNotification", {Title = "Warning", Text = "Select A Pickaxe First", Duration = 4,})
                    gemgenabove = false
                end
            elseif gemgenabove == false then
                break
            end
        end
    else
        gemgenabove = false
        game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
    end
end)

Fun:AddSwitch("Slow Fall (Prevent Falling)", function(state)
    if state then
        antiragdoll = true
        while task.wait(0.05) do
            if antiragdoll then
                if game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity.Y <= -65 then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity.X, -10, game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity.Z)
                end
            elseif antiragdoll == false then
                break
            end
        end
    else
        antiragdoll = false
    end
end)

Fun:AddSwitch("Debris Clearer", function(state)
    if state then
        for _, v in pairs(game.workspace:GetChildren()) do
            if v.Name == "Part" then
                v:Destroy()
            end
        end
        debrisclearer = game.workspace.ChildAdded:Connect(function(v)
            if v.Name == "Part" then
                v:Destroy()
            end
        end)
    else
        debrisclearer:Disconnect()
    end
end)
