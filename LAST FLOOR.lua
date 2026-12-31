local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local features = {
    -- speed
    speed = 16,
    speedtoggle = false,
    -- height
    height = 0,
    heighttoggle = false,
    -- gagun
    gaguntable = {},
    gagun = false,
    gagunconnect = nil,
    -- bluebattery
    bluebatterytable = {},
    bluebattery = false,
    bluebatteryconnect = nil,
    -- yellowbattery
    yellowbatterytable = {},
    yellowbattery = false,
    yellowbatteryconnect = nil,
    -- entity
    entitytable = {},
    entity = false,
    entityconnect = nil,
    -- adrenaline
    adrenalinetable = {},
    adrenaline = false,
    adrenalineconnect = nil,
    -- bandage
    bandagetable = {},
    bandage = false,
    bandageconnect = nil,
    -- healthbottle
    healthbottletable = {},
    healthbottle = false,
    healthbottleconnect = nil,
    -- boltcutter
    boltcuttertable = {},
    boltcutter = false,
    boltcutterconnect = nil,
    -- hidingspot
    hidingspottable = {},
    hidingspot = false,
    hidingspotconnect = nil,
    -- bleak
    bleaktable = {},
    bleak = false,
    bleakconnect = nil,
    -- cubeevent
    cubeeventtable = {},
    cubeevent = false,
    cubeeventconnect = nil,
    -- eventelectricbox
    eventelectricboxtable = {},
    eventelectricbox = false,
    eventelectricboxconnect = nil,
    -- eventboltcutter
    eventboltcuttertable = {},
    eventboltcutter = false,
    eventboltcutterconnect = nil,
    -- showenergy
    showenergy = false,
    -- instantinteract
    instantinteracttable = {},
    instantinteract = false,
    instantinteractconnect = nil,
    -- disablebleak
    disablebleaktable = {},
    disablebleak = false,
    disablebleakconnect = nil,
    -- maximum
    maximum = 1
}

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "LAST FLOOR", Duration = 4,})

local Window = library:AddWindow("Crystalline [LAST FLOOR]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
    features.speed = s
end, {min = 16, max = 50})

Main:AddSlider("HipHeight", function(s)
    game.Players.LocalPlayer.Character.Humanoid.HipHeight = s
    features.height = s
end, {min = 0, max = 5})

Main:AddSwitch("Loop Walkspeed", function(state)
    if state then
        features.speedtoggle = true
        while task.wait(0.1) do
            if features.speedtoggle then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = features.speed
            elseif features.speedtoggle == false then
                break
            end
        end
    else
        features.speedtoggle = false
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

Main:AddSwitch("Loop HipHeight", function(state)
    if state then
        features.heighttoggle = true
        while task.wait(0.1) do
            if features.heighttoggle then
                game.Players.LocalPlayer.Character.Humanoid.HipHeight = features.height
            elseif features.heighttoggle == false then
                break
            end
        end
    else
        features.heighttoggle = false
        game.Players.LocalPlayer.Character.Humanoid.HipHeight = 0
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

local ESP = Window:AddTab("ESP")

ESP:AddSwitch("Gagun ESP", function(state)
    if state then
        features.gagun = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "banka" then
                table.insert(features.gaguntable, v)
            end
        end
        features.gagunconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "banka" then
                table.insert(features.gaguntable, v)
            end
        end)
        while task.wait(0.1) do
            if features.gagun then
                xpcall(function()
                    for i = #features.gaguntable, 1, -1 do
                        local v = features.gaguntable[i]
                        if not v or not v.Parent then
                            table.remove(features.gaguntable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.new(0, 1, 0)
                                label.TextScaled = true
                                label.Text = "Gagun"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Gagun ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.gagun == false then
                break
            end
        end
    else
        features.gagun = false
        features.gagunconnect:Disconnect()
        features.gaguntable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "banka" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Blue Battery(x1 energy) ESP", function(state)
    if state then
        features.bluebattery = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "battery_pick" then
                table.insert(features.bluebatterytable, v)
            end
        end
        features.bluebatteryconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "battery_pick" then
                table.insert(features.bluebatterytable, v)
            end
        end)
        while task.wait(0.1) do
            if features.bluebattery then
                xpcall(function()
                    for i = #features.bluebatterytable, 1, -1 do
                        local v = features.bluebatterytable[i]
                        if not v or not v.Parent then
                            table.remove(features.bluebatterytable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.new(0, 0, 1)
                                label.TextScaled = true
                                label.Text = "Battery"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Blue Battery ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.bluebattery == false then
                break
            end
        end
    else
        features.bluebattery = false
        features.bluebatteryconnect:Disconnect()
        features.bluebatterytable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "battery_pick" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Yellow Battery(x2 energy) ESP", function(state)
    if state then
        features.yellowbattery = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "batteryX2_pick" then
                table.insert(features.yellowbatterytable, v)
            end
        end
        features.yellowbatteryconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "batteryX2_pick" then
                table.insert(features.yellowbatterytable, v)
            end
        end)
        while task.wait(0.1) do
            if features.yellowbattery then
                xpcall(function()
                    for i = #features.yellowbatterytable, 1, -1 do
                        local v = features.yellowbatterytable[i]
                        if not v or not v.Parent then
                            table.remove(features.yellowbatterytable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.new(0, 0, 1)
                                label.TextScaled = true
                                label.Text = "Batteryx2"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Yellow Battery ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.yellowbattery == false then
                break
            end
        end
    else
        features.yellowbattery = false
        features.yellowbatteryconnect:Disconnect()
        features.yellowbatterytable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "batteryX2_pick" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Entity ESP", function(state)
    if state then
        features.entity = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "stul" or v.Name == "korobkaSDEK" or v.Name == "KOLESO" or v.Name == "nout" or v.Name == "dush" or v.Name == "minanozhka" or v.Name == "mob" or v.Name == "samolet" then
                table.insert(features.entitytable, v)
            end
        end
        features.entityconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "stul" or v.Name == "korobkaSDEK" or v.Name == "KOLESO" or v.Name == "nout" or v.Name == "dush" or v.Name == "minanozhka" or v.Name == "mob" or v.Name == "samolet" then
                table.insert(features.entitytable, v)
            end
        end)
        while task.wait(0.1) do
            if features.entity then
                xpcall(function()
                    for i = #features.entitytable, 1, -1 do
                        local v = features.entitytable[i]
                        if not v or not v.Parent then
                            table.remove(features.entitytable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.new(1, 0, 0)
                                label.TextScaled = true
                                label.Text = "Entity"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Entity ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.entity == false then
                break
            end
        end
    else
        features.entity = false
        features.entityconnect:Disconnect()
        features.entitytable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if (v.Name == "stul" or v.Name == "korobkaSDEK" or v.Name == "KOLESO" or v.Name == "nout" or v.Name == "dush" or v.Name == "minanozhka" or v.Name == "mob" or v.Name == "samolet") and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Adrenaline ESP", function(state)
    if state then
        features.adrenaline = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "adrenaline_pick" then
                table.insert(features.adrenalinetable, v)
            end
        end
        features.adrenalineconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "adrenaline_pick" then
                table.insert(features.adrenalinetable, v)
            end
        end)
        while task.wait(0.1) do
            if features.adrenaline then
                xpcall(function()
                    for i = #features.adrenalinetable, 1, -1 do
                        local v = features.adrenalinetable[i]
                        if not v or not v.Parent then
                            table.remove(features.adrenalinetable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 100, 0)
                                label.TextScaled = true
                                label.Text = "Adrenaline"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Adrenaline ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.adrenaline == false then
                break
            end
        end
    else
        features.adrenaline = false
        features.adrenalineconnect:Disconnect()
        features.adrenalinetable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "adrenaline_pick" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Bandage ESP", function(state)
    if state then
        features.bandage = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "bandage_pick" then
                table.insert(features.bandagetable, v)
            end
        end
        features.bandageconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "bandage_pick" then
                table.insert(features.bandagetable, v)
            end
        end)
        while task.wait(0.1) do
            if features.bandage then
                xpcall(function()
                    for i = #features.bandagetable, 1, -1 do
                        local v = features.bandagetable[i]
                        if not v or not v.Parent then
                            table.remove(features.bandagetable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 100, 0)
                                label.TextScaled = true
                                label.Text = "Bandage"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Bandage ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.bandage == false then
                break
            end
        end
    else
        features.bandage = false
        features.bandageconnect:Disconnect()
        features.bandagetable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "bandage_pick" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Health Bottle ESP", function(state)
    if state then
        features.healthbottle = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "healthbottle_pick" then
                table.insert(features.healthbottletable, v)
            end
        end
        features.healthbottleconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "healthbottle_pick" then
                table.insert(features.healthbottletable, v)
            end
        end)
        while task.wait(0.1) do
            if features.healthbottle then
                xpcall(function()
                    for i = #features.healthbottletable, 1, -1 do
                        local v = features.healthbottletable[i]
                        if not v or not v.Parent then
                            table.remove(features.healthbottletable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 100, 0)
                                label.TextScaled = true
                                label.Text = "Health Bottle"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Health Bottle ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.healthbottle == false then
                break
            end
        end
    else
        features.healthbottle = false
        features.healthbottleconnect:Disconnect()
        features.healthbottletable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "healthbottle_pick" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Bolt Cutter ESP", function(state)
    if state then
        features.boltcutter = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "kusachki_pik" then
                table.insert(features.boltcuttertable, v)
            end
        end
        features.boltcutterconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "kusachki_pik" then
                table.insert(features.boltcuttertable, v)
            end
        end)
        while task.wait(0.1) do
            if features.boltcutter then
                xpcall(function()
                    for i = #features.boltcuttertable, 1, -1 do
                        local v = features.boltcuttertable[i]
                        if not v or not v.Parent then
                            table.remove(features.boltcuttertable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 255, 0)
                                label.TextScaled = true
                                label.Text = "Bolt Cutter"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Bolt Cutter ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.boltcutter == false then
                break
            end
        end
    else
        features.boltcutter = false
        features.boltcutterconnect:Disconnect()
        features.boltcuttertable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "kusachki_pik" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Hiding Spot ESP", function(state)
    if state then
        features.hidingspot = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if (v.Name == "shkaf" and v:FindFirstChild("shkaf")) or (v.Name == "musor" and v:FindFirstChild("musor")) then
                table.insert(features.hidingspottable, v)
            end
        end
        features.hidingspotconnect = game.workspace.DescendantAdded:Connect(function(v)
            if (v.Name == "shkaf" and v:FindFirstChild("shkaf")) or (v.Name == "musor" and v:FindFirstChild("musor")) then
                table.insert(features.hidingspottable, v)
            end
        end)
        while task.wait(0.1) do
            if features.hidingspot then
                xpcall(function()
                    for i = #features.hidingspottable, 1, -1 do
                        local v = features.hidingspottable[i]
                        if not v or not v.Parent then
                            table.remove(features.hidingspottable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(0, 255, 255)
                                label.TextScaled = true
                                label.Text = "Hiding Spot"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Hiding Spot ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.hidingspot == false then
                break
            end
        end
    else
        features.hidingspot = false
        features.hidingspotconnect:Disconnect()
        features.hidingspottable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if (v.Name == "shkaf" or v.Name == "musor") and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Bleak Trigger Point ESP", function(state)
    if state then
        features.bleak = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "TRAHATEL" and v:FindFirstChild("TouchInterest") then
                table.insert(features.bleaktable, v)
            end
        end
        features.bleakconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "TRAHATEL" and v:FindFirstChild("TouchInterest") then
                table.insert(features.bleaktable, v)
            elseif v.Name == "TouchInterest" and v.Parent and v.Parent.Name == "TRAHATEL" then
                table.insert(features.bleaktable, v.Parent)
            end
        end)
        while task.wait(0.1) do
            if features.bleak then
                xpcall(function()
                    for i = #features.bleaktable, 1, -1 do
                        local v = features.bleaktable[i]
                        if not v or not v.Parent then
                            table.remove(features.bleaktable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 0, 0)
                                label.TextScaled = false
                                label.Text = "Bleak Trigger"
                                label.Parent = billboard

                                v.Transparency = 0.5
                                v.Color = Color3.fromRGB(255, 0, 0)
                            end
                        end
                    end
                end, function(err)
                    warn("Bleak ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.bleak == false then
                break
            end
        end
    else
        features.bleak = false
        features.bleakconnect:Disconnect()
        features.bleaktable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "TRAHATEL" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                    v.Transparency = 1
                    v.Color = Color3.fromRGB(163, 162, 165)
                end
            end
        end
    end
end)

ESP:AddSwitch("Floor 20 Event Cube ESP", function(state)
    if state then
        features.cubeevent = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "cube" and v:FindFirstChild("spawned") and v.spawned.Value == true then
                table.insert(features.cubeeventtable, v)
            end
        end
        features.cubeeventconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "cube" and v:FindFirstChild("spawned") and v.spawned.Value == true then
                table.insert(features.cubeeventtable, v)
            elseif v.Name == "spawned" and v.Parent and v.Parent.Name == "cube" and v.Value == true then
                table.insert(features.cubeeventtable, v.Parent)
            end
        end)
        while task.wait(0.1) do
            if features.cubeevent then
                xpcall(function()
                    for i = #features.cubeeventtable, 1, -1 do
                        local v = features.cubeeventtable[i]
                        if not v or not v.Parent then
                            table.remove(features.cubeeventtable, i)
                        else
                            if v:FindFirstChild("spawned") and v.spawned.Value == true then
                                if not v:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 50, 0, 50)
                                    billboard.StudsOffset = Vector3.new(0, 0, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v

                                    local label = Instance.new("TextLabel")
                                    label.Size = UDim2.new(1, 0, 0.25, 0)
                                    label.Position = UDim2.new(0, 0, 0, 0)
                                    label.BackgroundTransparency = 1
                                    label.TextColor3 = Color3.fromRGB(255, 255, 0)
                                    label.TextScaled = true
                                    label.Text = "Cube"
                                    label.Parent = billboard
                                end
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard:Destroy()
                            end
                        end
                    end
                end, function(err)
                    warn("Cube ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.cubeevent == false then
                break
            end
        end
    else
        features.cubeevent = false
        features.cubeeventconnect:Disconnect()
        features.cubeeventtable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "cube" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Floor 35 Event Electric Box ESP", function(state)
    if state then
        features.eventelectricbox = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "hahatunchik" and v:FindFirstChild("Par") then
                table.insert(features.eventelectricboxtable, v)
            end
        end
        features.eventelectricboxconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "hahatunchik" and v:FindFirstChild("Par") then
                table.insert(features.eventelectricboxtable, v)
            elseif v.Name == "Par" and v.Parent and v.Parent.Name == "hahatunchik" then
                table.insert(features.eventelectricboxtable, v.Parent)
            end
        end)
        while task.wait(0.1) do
            if features.eventelectricbox then
                xpcall(function()
                    for i = #features.eventelectricboxtable, 1, -1 do
                        local v = features.eventelectricboxtable[i]
                        if not v or not v.Parent then
                            table.remove(features.eventelectricboxtable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 255, 0)
                                label.TextScaled = true
                                label.Text = "Electric Box"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Electric Box ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.eventelectricbox == false then
                break
            end
        end
    else
        features.eventelectricbox = false
        features.eventelectricboxconnect:Disconnect()
        features.eventelectricboxtable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "hahatunchik" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Floor 35 Event Bolt Cutter ESP", function(state)
    if state then
        features.eventboltcutter = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "kusachkiv2_pik" then
                table.insert(features.eventboltcuttertable, v)
            end
        end
        features.eventboltcutterconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "kusachkiv2_pik" then
                table.insert(features.eventboltcuttertable, v)
            end
        end)
        while task.wait(0.1) do
            if features.eventboltcutter then
                xpcall(function()
                    for i = #features.eventboltcuttertable, 1, -1 do
                        local v = features.eventboltcuttertable[i]
                        if not v or not v.Parent then
                            table.remove(features.eventboltcuttertable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 255, 0)
                                label.TextScaled = true
                                label.Text = "Bolt Cutter"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Event Bolt Cutter ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.eventboltcutter == false then
                break
            end
        end
    else
        features.eventboltcutter = false
        features.eventboltcutterconnect:Disconnect()
        features.eventboltcuttertable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "kusachkiv2_pik" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

local Visual = Window:AddTab("Visual")

Visual:AddSwitch("No Fog", function(state)
    if state then
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 100000
    else
        local lighting = game:GetService("Lighting")
        lighting.FogEnd = 1000
    end
end)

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

local Extra = Window:AddTab("Extra")

Extra:AddLabel("Every Light Bar Is Worth 55 Energy")
Extra:AddLabel("A Normal Battery Charges 35 Energy")
Extra:AddLabel("The Energy Max Is 220 Energy")

Extra:AddSwitch("See Remaining Energy", function(state)
    if state then
        features.showenergy = true
        local energy = game:GetService("ReplicatedStorage").EnergyTimer
        local player = game.Players.LocalPlayer
        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "TopCenterLabel"
        screenGui.ResetOnSpawn = false
        screenGui.Parent = player:WaitForChild("PlayerGui")

        local label = Instance.new("TextLabel")
        label.Name = "InfoLabel"
        label.Size = UDim2.new(0, 260, 0, 40)
        label.AnchorPoint = Vector2.new(0.5, 0)
        label.Position = UDim2.new(0.5, 0, 0, 10)
        label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        label.BackgroundTransparency = 0.1
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Text = "Unknown"
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.Parent = screenGui

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = label

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(60, 60, 60)
        stroke.Thickness = 1
        stroke.Parent = label
        while task.wait(0.1) do
            if features.showenergy then
                label.Text = "Energy: " .. tostring(energy.Value)
            elseif features.showenergy == false then
                break
            end
        end
    else
        features.showenergy = false
        if game.Players.LocalPlayer.PlayerGui:FindFirstChild("TopCenterLabel") then
            game.Players.LocalPlayer.PlayerGui.TopCenterLabel:Destroy()
        end
    end
end)

Extra:AddSwitch("Instant Interaction", function(state)
    if state then
        features.instantinteract = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                table.insert(features.instantinteracttable, v)
            end
        end
        features.instantinteractconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v:IsA("ProximityPrompt") then
                table.insert(features.instantinteracttable, v)
            end
        end)
        while task.wait(0.1) do
            if features.instantinteract then
                xpcall(function()
                    for i = #features.instantinteracttable, 1, -1 do
                        local v = features.instantinteracttable[i]
                        if not v or not v.Parent then
                            table.remove(features.instantinteracttable, i)
                        else
                            v.HoldDuration = 0
                        end
                    end
                end, function(err)
                    warn("Instant Interact Error")
                    warn(debug.traceback(err))
                end)
            elseif features.instantinteract == false then
                break
            end
        end
    else
        features.instantinteract = false
        features.instantinteractconnect:Disconnect()
        features.instantinteracttable = {}
    end
end)

Extra:AddSwitch("Disable Bleak Triggers", function(state)
    if state then
        features.disablebleak = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "TRAHATEL" then
                table.insert(features.disablebleaktable, v)
            end
        end
        features.disablebleakconnect = game.workspace.DescendantAdded:Connect(function(v)
            if v.Name == "TRAHATEL" then
                table.insert(features.disablebleaktable, v)
            end
        end)
        while task.wait(0.1) do
            if features.disablebleak then
                xpcall(function()
                    for i = #features.disablebleaktable, 1, -1 do
                        local v = features.disablebleaktable[i]
                        if not v or not v.Parent then
                            table.remove(features.disablebleaktable, i)
                        else
                            if v:FindFirstChild("TouchInterest") and v.CanTouch == true then
                                v.CanTouch = false
                            end
                        end
                    end
                end, function(err)
                    warn("Disable Bleak Error")
                    warn(debug.traceback(err))
                end)
            elseif features.disablebleak == false then
                break
            end
        end
    else
        features.disablebleak = false
        features.disablebleakconnect:Disconnect()
        features.disablebleaktable = {}
        for _, v in pairs(game.workspace:GetDescendants()) do
            if v.Name == "TRAHATEL" and v:FindFirstChild("TouchInterest") then
                if v.CanTouch == false then
                    v.CanTouch = true
                end
            end
        end
    end
end)

Extra:AddButton("Club Count", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label

    local clubCount = 0
    for _, v in pairs(workspace:GetDescendants()) do
        if v.Name == "club" then
            clubCount += 1
        end
    end

    label.Text = "Total Clubs: " .. clubCount
    wait(3)
    screenGui:Destroy()
end)

local Event = Window:AddTab("Event")

Event:AddButton("Skip Floor 10 Event", function()
    for _, v in pairs(game.workspace:GetDescendants()) do
        if v.Name == "floor_10" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.event.lestnica.schetok.sf.CFrame
        end
    end
end)

Event:AddButton("Skip Floor 20 Event", function()
    for _, v in pairs(game.workspace:GetDescendants()) do
        if v.Name == "floor_20" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.event:FindFirstChild("lestnica chb 1").schetok.sf.CFrame
        end
    end
end)

Event:AddButton("Skip Floor 35 Event", function()
    for _, v in pairs(game.workspace:GetDescendants()) do
        if v.Name == "floor_35" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.event.lestnica.schetok.sf.CFrame
        end
    end
end)

Event:AddButton("Tp To Train Floor 50 Event", function()
    for _, v in pairs(game.workspace:GetDescendants()) do
        if v.Name == "floor_50" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.event.kpkpk.Graffiti.CFrame
        end
    end
end)

local Troll = Window:AddTab("Troll")

Troll:AddButton("Teleport Existing Bleak Trigger To You", function()
    for _, v in pairs(game.workspace:GetDescendants()) do
        if v.Name == "TRAHATEL" and v:FindFirstChild("TouchInterest") then
            v.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
        end
    end
end)

local Optimize = Window:AddTab("Optimization")

Optimize:AddLabel("Make Sure You Are Past The Event Room For Those Floors")

Optimize:AddButton("Delete Floors 1-10", function()
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_1" or v.Name == "floor_2" or v.Name == "floor_3" or v.Name == "floor_4" or v.Name == "floor_5" or v.Name == "floor_6" or v.Name == "floor_7" or v.Name == "floor_8" or v.Name == "floor_9" or v.Name == "floor_10" then
            v:Destroy()
        end
    end
end)

Optimize:AddButton("Delete Floors 11-20", function()
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_11" or v.Name == "floor_12" or v.Name == "floor_13" or v.Name == "floor_14" or v.Name == "floor_15" or v.Name == "floor_16" or v.Name == "floor_17" or v.Name == "floor_18" or v.Name == "floor_19" or v.Name == "floor_20" then
            v:Destroy()
        end
    end
end)

Optimize:AddButton("Delete Floors 21-34", function()
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_21" or v.Name == "floor_22" or v.Name == "floor_23" or v.Name == "floor_24" or v.Name == "floor_25" or v.Name == "floor_26" or v.Name == "floor_27" or v.Name == "floor_28" or v.Name == "floor_29" or v.Name == "floor_30" or v.Name == "floor_31" or v.Name == "floor_32" or v.Name == "floor_33" or v.Name == "floor_34" then
            v:Destroy()
        end
    end
end)

local Auto = Window:AddTab("AutoFarm")

Auto:AddButton("Auto Go Door 50", function()
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local workspace = game:GetService("Workspace")

    -- These are the floor numbers present in your original script.
    -- I kept the gaps (10, 11, 20, 21, etc.) exactly as they were.
    local floorNumbers = {
        3, 4, 5, 6, 7, 8, 9,
        12, 13, 14, 15, 16, 17, 18, 19,
        22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
        37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49
    }

    local FLOOR_TIMEOUT = 20
    local OBJECT_TIMEOUT = 0.1
    local POLL_INTERVAL = 0.1

    local function waitForChild(parent, childName, timeout)
        if not parent then
            return nil
        end

        local started = os.clock()
        repeat
            local child = parent:FindFirstChild(childName)
            if child then
                return child
            end
            task.wait(POLL_INTERVAL)
        until os.clock() - started >= timeout

        return nil
    end

    -- Waits for an object anywhere below a parent, not just a direct child.
    local function waitForDescendant(parent, objectName, timeout)
        if not parent then
            return nil
        end

        local started = os.clock()
        repeat
            local object = parent:FindFirstChild(objectName, true)
            if object then
                return object
            end
            task.wait(POLL_INTERVAL)
        until os.clock() - started >= timeout

        return nil
    end

    local function getRootPart()
        local character = player.Character or player.CharacterAdded:Wait()
        local root = waitForChild(character, "HumanoidRootPart", 10)
        return root
    end

    local function moveToObject(object)
        if not object then
            return false
        end

        local root = getRootPart()
        if not root then
            return false
        end

        local targetPart
        if object:IsA("BasePart") then
            targetPart = object
        elseif object:IsA("Model") then
            targetPart = object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart", true)
        end

        if not targetPart then
            return false
        end

        root.CFrame = targetPart.CFrame
        return true
    end

    local screenGui
    local function setStatus(label, message)
        if label and label.Parent then
            label.Text = message
        end
    end

    local function run()
        local playerGui = waitForChild(player, "PlayerGui", 10)
        if not playerGui then
            error("PlayerGui did not load.")
        end

        screenGui = Instance.new("ScreenGui")
        screenGui.Name = "AutoTopCenterLabel"
        screenGui.ResetOnSpawn = false
        screenGui.Parent = playerGui

        local label = Instance.new("TextLabel")
        label.Name = "InfoLabel"
        label.Size = UDim2.new(0, 260, 0, 40)
        label.AnchorPoint = Vector2.new(0.5, 0)
        label.Position = UDim2.new(0.5, 0, 0, 10)
        label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        label.BackgroundTransparency = 0.1
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Text = "Starting..."
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.Parent = screenGui

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = label

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(60, 60, 60)
        stroke.Thickness = 1
        stroke.Parent = label

        for _, floorNumber in ipairs(floorNumbers) do
            local floorName = "floor_" .. floorNumber
            setStatus(label, "Waiting for " .. floorName .. "...")

            -- WaitForChild is correct here because floors are direct Workspace children.
            local floor = waitForChild(workspace, floorName, FLOOR_TIMEOUT)
            if not floor then
                error(floorName .. " did not appear within " .. FLOOR_TIMEOUT .. " seconds.")
            end

            -- kusachki_pik is optional. If it exists, visit and activate it;
            -- if it does not exist, skip directly to door_zamok.
            setStatus(label, floorName .. " - checking for kusachki_pik...")
            local cutters = waitForDescendant(floor, "kusachki_pik", OBJECT_TIMEOUT)

            if cutters then
                local cutterPrompt = waitForChild(cutters, "ProximityPrompt", OBJECT_TIMEOUT)

                if moveToObject(cutters) then
                    task.wait(0.5)
                    if cutterPrompt and cutterPrompt:IsA("ProximityPrompt") then
                        fireproximityprompt(cutterPrompt)
                    else
                        warn("[Auto Go Door 50] " .. floorName .. " has kusachki_pik but no ProximityPrompt; skipping its activation.")
                    end
                else
                    warn("[Auto Go Door 50] " .. floorName .. " kusachki_pik was found but is not a usable part/model; continuing to door.")
                end
            else
                setStatus(label, floorName .. " - no kusachki_pik; going to door...")
            end

            setStatus(label, floorName .. " - waiting for door_zamok...")
            local lockDoor = waitForDescendant(floor, "door_zamok", OBJECT_TIMEOUT)
            if not lockDoor then
                error(floorName .. " did not contain door_zamok.")
            end

            if not moveToObject(lockDoor) then
                error(floorName .. " door_zamok is not a usable part or model.")
            end

            setStatus(label, floorName .. " - waiting for pr...")
            local lockPrompt = waitForDescendant(floor, "pr", OBJECT_TIMEOUT)
            if not lockPrompt or not lockPrompt:IsA("ProximityPrompt") then
                error(floorName .. " did not contain a ProximityPrompt named pr.")
            end

            -- Preserve the original script's key-1 press before the door prompt.
            local VirtualInputManager = game:GetService("VirtualInputManager")
            task.wait(0.2)
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
            task.wait(0.2)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
            task.wait(0.5)
            fireproximityprompt(lockPrompt)

            -- The next loop iteration waits for the next floor itself;
            -- no fixed 2.5-second guess is needed.
        end

        local finalFloorName = "floor_50"
        setStatus(label, "Waiting for " .. finalFloorName .. "...")
        local finalFloor = waitForChild(workspace, finalFloorName, FLOOR_TIMEOUT)
        if not finalFloor then
            error(finalFloorName .. " did not appear within " .. FLOOR_TIMEOUT .. " seconds.")
        end

        setStatus(label, "floor_50 - waiting for door_nachalo_eventa...")
        local eventDoor = waitForDescendant(finalFloor, "door_nachalo_eventa", OBJECT_TIMEOUT)
        if not eventDoor then
            error("floor_50 did not contain door_nachalo_eventa.")
        end

        if not moveToObject(eventDoor) then
            error("door_nachalo_eventa is not a usable part or model.")
        end

        setStatus(label, "Complete!")
        task.wait(3)
    end

    local ok, err = xpcall(run, debug.traceback)

    if screenGui then
        screenGui:Destroy()
    end

    if not ok then
        warn("[Auto Go Door 50] " .. tostring(err))
    end
end)

Auto:AddButton("Grab All Gagun", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local bankas = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "banka" and v:IsA("BasePart") then
            table.insert(bankas, v)
        end
    end

    local total = #bankas

    for index, banka in ipairs(bankas) do
        if banka and banka:IsDescendantOf(workspace) then
            label.Text = "Gagun: " .. index .. "/" .. total
            hrp.CFrame = banka.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            fireproximityprompt(banka.ProximityPrompt)
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_50" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_nachalo_eventa")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All bankas visited, loop ended.")
end)

Auto:AddButton("Grab All Of Both Battery Types", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local batteries = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "battery_pick" or v.Name == "batteryX2_pick" and v:IsA("BasePart") then
            table.insert(batteries, v)
        end
    end

    local total = #batteries

    for index, battery in ipairs(batteries) do
        if battery and battery:IsDescendantOf(workspace) then
            label.Text = "Battery: " .. index .. "/" .. total
            hrp.CFrame = battery.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            fireproximityprompt(battery.ProximityPrompt)
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_50" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_nachalo_eventa")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All battery_pick objects visited, loop ended.")
end)

Auto:AddButton("Grab All Adrenaline", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local adrPickups = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "adrenaline_pick" and v:IsA("BasePart") then
            table.insert(adrPickups, v)
        end
    end

    local total = #adrPickups

    for index, adr in ipairs(adrPickups) do
        if adr and adr:IsDescendantOf(workspace) then
            label.Text = "Adrenaline: " .. index .. "/" .. total
            hrp.CFrame = adr.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            fireproximityprompt(adr.ProximityPrompt)
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_50" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_nachalo_eventa")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All adrenaline_pick objects visited, loop ended.")
end)

Auto:AddButton("Grab All Bandages", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local bandages = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "bandage_pick" and v:IsA("BasePart") then
            table.insert(bandages, v)
        end
    end

    local total = #bandages

    for index, bandage in ipairs(bandages) do
        if bandage and bandage:IsDescendantOf(workspace) then
            label.Text = "Bandage: " .. index .. "/" .. total
            hrp.CFrame = bandage.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            fireproximityprompt(bandage.ProximityPrompt)
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_50" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_nachalo_eventa")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All bandage_pick objects visited, loop ended.")
end)

Auto:AddButton("Grab All Health Bottles", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local healthBottles = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "healthbottle_pick" and v:IsA("BasePart") then
            table.insert(healthBottles, v)
        end
    end

    local total = #healthBottles

    for index, bottle in ipairs(healthBottles) do
        if bottle and bottle:IsDescendantOf(workspace) then
            label.Text = "HealthBottle: " .. index .. "/" .. total
            hrp.CFrame = bottle.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            fireproximityprompt(bottle.ProximityPrompt)
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_50" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_nachalo_eventa")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All healthbottle_pick objects visited, loop ended.")
end)

Auto:AddButton("Open All Sub Doors", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local Doors = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "doorhitbox" and v:IsA("BasePart") then
            table.insert(Doors, v)
        end
    end

    local total = #Doors

    for index, Door in ipairs(Doors) do
        if Door and Door:IsDescendantOf(workspace) then
            label.Text = "Door: " .. index .. "/" .. total
            hrp.CFrame = Door.CFrame
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_50" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_nachalo_eventa")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All door objects visited, loop ended.")
end)

Auto:AddLabel("Use Door 49 Method For Using Batteries")

Auto:AddButton("Auto Go Door 49", function()
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local workspace = game:GetService("Workspace")

    -- These are the floor numbers present in your original script.
    -- I kept the gaps (10, 11, 20, 21, etc.) exactly as they were.
    local floorNumbers = {
        3, 4, 5, 6, 7, 8, 9,
        12, 13, 14, 15, 16, 17, 18, 19,
        22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
        37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49
    }

    local FLOOR_TIMEOUT = 20
    local OBJECT_TIMEOUT = 0.1
    local POLL_INTERVAL = 0.1

    local function waitForChild(parent, childName, timeout)
        if not parent then
            return nil
        end

        local started = os.clock()
        repeat
            local child = parent:FindFirstChild(childName)
            if child then
                return child
            end
            task.wait(POLL_INTERVAL)
        until os.clock() - started >= timeout

        return nil
    end

    -- Waits for an object anywhere below a parent, not just a direct child.
    local function waitForDescendant(parent, objectName, timeout)
        if not parent then
            return nil
        end

        local started = os.clock()
        repeat
            local object = parent:FindFirstChild(objectName, true)
            if object then
                return object
            end
            task.wait(POLL_INTERVAL)
        until os.clock() - started >= timeout

        return nil
    end

    local function getRootPart()
        local character = player.Character or player.CharacterAdded:Wait()
        local root = waitForChild(character, "HumanoidRootPart", 10)
        return root
    end

    local function moveToObject(object)
        if not object then
            return false
        end

        local root = getRootPart()
        if not root then
            return false
        end

        local targetPart
        if object:IsA("BasePart") then
            targetPart = object
        elseif object:IsA("Model") then
            targetPart = object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart", true)
        end

        if not targetPart then
            return false
        end

        root.CFrame = targetPart.CFrame
        return true
    end

    local screenGui
    local function setStatus(label, message)
        if label and label.Parent then
            label.Text = message
        end
    end

    local function run()
        local playerGui = waitForChild(player, "PlayerGui", 10)
        if not playerGui then
            error("PlayerGui did not load.")
        end

        screenGui = Instance.new("ScreenGui")
        screenGui.Name = "AutoTopCenterLabel"
        screenGui.ResetOnSpawn = false
        screenGui.Parent = playerGui

        local label = Instance.new("TextLabel")
        label.Name = "InfoLabel"
        label.Size = UDim2.new(0, 260, 0, 40)
        label.AnchorPoint = Vector2.new(0.5, 0)
        label.Position = UDim2.new(0.5, 0, 0, 10)
        label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        label.BackgroundTransparency = 0.1
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Text = "Starting..."
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.Parent = screenGui

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = label

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(60, 60, 60)
        stroke.Thickness = 1
        stroke.Parent = label

        for _, floorNumber in ipairs(floorNumbers) do
            local floorName = "floor_" .. floorNumber
            setStatus(label, "Waiting for " .. floorName .. "...")

            -- WaitForChild is correct here because floors are direct Workspace children.
            local floor = waitForChild(workspace, floorName, FLOOR_TIMEOUT)
            if not floor then
                error(floorName .. " did not appear within " .. FLOOR_TIMEOUT .. " seconds.")
            end

            -- kusachki_pik is optional. If it exists, visit and activate it;
            -- if it does not exist, skip directly to door_zamok.
            setStatus(label, floorName .. " - checking for kusachki_pik...")
            local cutters = waitForDescendant(floor, "kusachki_pik", OBJECT_TIMEOUT)

            if cutters then
                local cutterPrompt = waitForChild(cutters, "ProximityPrompt", OBJECT_TIMEOUT)

                if moveToObject(cutters) then
                    task.wait(0.5)
                    if cutterPrompt and cutterPrompt:IsA("ProximityPrompt") then
                        fireproximityprompt(cutterPrompt)
                    else
                        warn("[Auto Go Door 50] " .. floorName .. " has kusachki_pik but no ProximityPrompt; skipping its activation.")
                    end
                else
                    warn("[Auto Go Door 50] " .. floorName .. " kusachki_pik was found but is not a usable part/model; continuing to door.")
                end
            else
                setStatus(label, floorName .. " - no kusachki_pik; going to door...")
            end

            setStatus(label, floorName .. " - waiting for door_zamok...")
            local lockDoor = waitForDescendant(floor, "door_zamok", OBJECT_TIMEOUT)
            if not lockDoor then
                error(floorName .. " did not contain door_zamok.")
            end

            if not moveToObject(lockDoor) then
                error(floorName .. " door_zamok is not a usable part or model.")
            end

            setStatus(label, floorName .. " - waiting for pr...")
            local lockPrompt = waitForDescendant(floor, "pr", OBJECT_TIMEOUT)
            if not lockPrompt or not lockPrompt:IsA("ProximityPrompt") then
                error(floorName .. " did not contain a ProximityPrompt named pr.")
            end

            -- Preserve the original script's key-1 press before the door prompt.
            local VirtualInputManager = game:GetService("VirtualInputManager")
            task.wait(0.2)
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
            task.wait(0.2)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
            task.wait(0.5)
            fireproximityprompt(lockPrompt)

            -- The next loop iteration waits for the next floor itself;
            -- no fixed 2.5-second guess is needed.
        end

        setStatus(label, "Complete!")
        task.wait(3)
    end

    local ok, err = xpcall(run, debug.traceback)

    if screenGui then
        screenGui:Destroy()
    end

    if not ok then
        warn("[Auto Go Door 49] " .. tostring(err))
    end
end)

Auto:AddButton("Open All Sub Doors Door 49 Method", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local Doors = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "doorhitbox" and v:IsA("BasePart") then
            table.insert(Doors, v)
        end
    end

    local total = #Doors

    for index, Door in ipairs(Doors) do
        if Door and Door:IsDescendantOf(workspace) then
            label.Text = "Door: " .. index .. "/" .. total
            hrp.CFrame = Door.CFrame
            task.wait(0.2)
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_49" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_zamok")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All door objects visited, loop ended.")
end)

Auto:AddButton("Grab All Gagun Door 49 Method", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local bankas = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "banka" and v:IsA("BasePart") then
            table.insert(bankas, v)
        end
    end

    local total = #bankas

    for index, banka in ipairs(bankas) do
        if banka and banka:IsDescendantOf(workspace) then
            label.Text = "Gagun: " .. index .. "/" .. total
            hrp.CFrame = banka.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            for i = 1, 5 do
                local prompt = banka:FindFirstChild("ProximityPrompt")
                if prompt then
                    fireproximityprompt(prompt)
                    task.wait(0.1)
                else
                    break
                end
            end
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_49" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_zamok")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All bankas visited, loop ended.")
end)



Auto:AddButton("Grab All Of Both Battery Types Door 49 Method", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local batteries = {}

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "battery_pick" or v.Name == "batteryX2_pick" and v:IsA("BasePart") then
            table.insert(batteries, v)
        end
    end

    local total = #batteries

    for index, battery in ipairs(batteries) do
        if battery and battery:IsDescendantOf(workspace) then
            label.Text = "Battery: " .. index .. "/" .. total
            hrp.CFrame = battery.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.2)
            for i = 1, 5 do
                local prompt = battery:FindFirstChild("ProximityPrompt")
                if prompt then
                    fireproximityprompt(prompt)
                    task.wait(0.1)
                else
                    break
                end
            end
        end
    end

    local doorTeleported = false
    for _, floor in ipairs(workspace:GetChildren()) do
        if floor.Name == "floor_49" then
            for _, obj in ipairs(floor:GetChildren()) do
                local door = obj:FindFirstChild("door_zamok")
                if door and door:IsA("BasePart") then
                    hrp.CFrame = door.CFrame
                    doorTeleported = true
                    break
                end
            end
        end
        if doorTeleported then break end
    end
    wait(3)
    screenGui:Destroy()

    print("All battery_pick objects visited, loop ended.")
end)

Auto:AddLabel("To Use All Batteries Make Sure Power Is Decreasing And Hold Out Batteries")

Auto:AddSlider("Battery Count", function(s)
    features.maximum = s
end, {min = 1, max = 100})

Auto:AddButton("Use All Batteries", function()
    local player = game.Players.LocalPlayer
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTopCenterLabel"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")

    local label = Instance.new("TextLabel")
    label.Name = "InfoLabel"
    label.Size = UDim2.new(0, 260, 0, 40)
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, 10)
    label.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    label.BackgroundTransparency = 0.1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = "Unknown"
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = label

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    stroke.Parent = label
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local count = 0

    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "schetok" and v:IsA("Model") then
            local batr = v:FindFirstChild("batr")
            local batrx2 = v:FindFirstChild("batrx2")

            local skip = false

            if batr and batr:IsA("BasePart") and batr.Transparency == 0 then
                skip = true
            end

            if batrx2 and batrx2:IsA("BasePart") and batrx2.Transparency == 0 then
                skip = true
            end

            if not skip then
                count += 1

                label.Text = "Input: " .. count .. "/" .. features.maximum
                hrp.CFrame = v:FindFirstChild("Cube.001").CFrame
                task.wait(0.4)
                for i = 1, 5 do
                    local prompt = v["Cube.001"].energy:FindFirstChild("ProximityPrompt")
                    if prompt then
                        fireproximityprompt(prompt)
                        task.wait(0.1)
                    else
                        break
                    end
                end

                if count >= features.maximum then
                    for _, floor in ipairs(workspace:GetChildren()) do
                        if floor.Name == "floor_49" then
                            for _, obj in ipairs(floor:GetChildren()) do
                                local door = obj:FindFirstChild("door_zamok")
                                if door and door:IsA("BasePart") then
                                    hrp.CFrame = door.CFrame
                                    break
                                end
                            end
                        end
                    end
                    print("Reached maximum, stopping loop.")
                    break
                end
            end
        end
    end
    wait(3)
    screenGui:Destroy()

    print("Finished. Total teleports:" .. count)
end)

Auto:AddButton("Teleport To Lobby", function()
    for _, v in pairs(workspace:GetChildren()) do
        if v.Name == "helper" then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
        end
    end
end)

Auto:AddButton("Teleport To Floor 50", function()
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_50" then
            for _, v2 in pairs(v:GetChildren()) do
                if v2:FindFirstChild("door_nachalo_eventa") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v2.door_nachalo_eventa.CFrame
                end
            end
        end
    end
end)

local Manual = Window:AddTab("Manual")

Manual:AddButton("Teleport To Floor 3", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_3" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 4", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_4" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 5", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_5" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 6", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_6" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 7", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_7" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 8", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_8" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 9", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_9" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 12", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_12" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 13", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_13" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 14", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_14" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 15", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_15" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 16", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_16" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 17", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_17" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 18", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_18" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 19", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_19" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 22", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_22" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 23", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_23" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 24", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_24" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 25", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_25" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 26", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_26" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 27", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_27" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 28", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_28" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 29", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_29" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 30", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_30" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 31", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_31" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 32", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_32" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 33", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_33" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 34", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_34" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 37", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_37" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 38", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_38" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 39", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_39" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 40", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_40" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 41", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_41" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 42", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_42" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 43", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_43" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 44", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_44" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 45", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_45" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 46", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_46" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 47", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_47" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 48", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_48" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)

Manual:AddButton("Teleport To Floor 49", function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace:GetChildren()) do
        if v.Name == "floor_49" then
            for _, check in pairs(v:GetDescendants()) do
                if check.Name == "kusachki_pik" then
                    hrp.CFrame = check.CFrame
                    wait(0.5)
                    fireproximityprompt(check.ProximityPrompt)
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                            for _, check2 in pairs(v:GetDescendants()) do
                                if check2.Name == "pr" then
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
                                    wait(0.2)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
                                    wait(0.5)
                                    fireproximityprompt(check2)
                                end
                            end
                        end
                    end
                else
                    for _, v2 in pairs(v:GetChildren()) do
                        if v2:FindFirstChild("door_zamok") then
                            hrp.CFrame = v2.door_zamok.CFrame
                        end
                    end
                end
            end
        end
    end
end)
