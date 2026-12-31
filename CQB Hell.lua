local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local prompts = {}
local insta = false
local instaconnection
local nocliptable = {}
local noclip = false
local esptable = {}
local esp = false
local espconnect
local espcolor = Color3.fromRGB(255, 0, 0)
local supporttable = {}
local support = false
local supportconnect
local supportcolor = Color3.fromRGB(0, 255, 0)
local itemesptable = {}
local itemesp = false
local itemespconnect
local itemcolor = Color3.fromRGB(0, 255, 255)
local health = false
local healthcolor = Color3.fromRGB(0, 0, 0)
local viewmodel = false
local viewmodelcolor = Color3.fromRGB(255, 255, 255)
local viewmodeltransparency = 0
local hitboxtable = {}
local hitbox = false
local hitboxconnect
local corpsetable = {}
local corpse = false
local corpseconnect

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "CQB Hell", Duration = 4,})

local Window = library:AddWindow("Crystalline [CQB Hell]", ui_options)

local Main = Window:AddTab("Main")

Main:AddLabel("I Wouldn't Mess With Speed If I Were You")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 50})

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

Main:AddSwitch("Noclip", function(state)
    if state then
        noclip = true
        for _, v in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
            if v and (v:IsA("Part") or v:IsA("MeshPart")) then
                if v.CanCollide then
                    table.insert(nocliptable, v)
                end
            end
        end
        while task.wait(0.1) do
            if noclip then
                for _, v in pairs(nocliptable) do
                    v.CanCollide = false
                end
            elseif noclip == false then
                break
            end
        end
    else
        noclip = false
        for _, v in pairs(nocliptable) do
            v.CanCollide = true
        end
        nocliptable = {}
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

ESP:AddSwitch("Enemy ESP", function(state)
    if state then
        esp = true
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v:IsA("Humanoid") and v.Parent.Name ~= game.Players.LocalPlayer.Name and v.Parent ~= game.Workspace.Camera:FindFirstChild("Viewmodel") then
                table.insert(esptable, v)
            end
        end
        espconnect = game.Workspace.DescendantAdded:Connect(function(v)
            if v:IsA("Humanoid") and v.Parent.Name ~= game.Players.LocalPlayer.Name and v.Parent ~= game.Workspace.Camera:FindFirstChild("Viewmodel") then
                table.insert(esptable, v)
            end
        end)
        while task.wait(0.1) do
            if esp then
                xpcall(function()
                    for i = #esptable, 1, -1 do
                        local v = esptable[i]
                        if not v or not v.Parent then
                            table.remove(esptable, i)
                        else
                            if not v.Parent:FindFirstChild("ESPHighlight") then
                                if v.Health > 0 then
                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "ESPHighlight"
                                    highlight.FillColor = espcolor
                                    highlight.OutlineTransparency = 0.5
                                    highlight.Parent = v.Parent
                                end
                            elseif v.Parent:FindFirstChild("ESPHighlight") then
                                if v.Health > 0 then
                                    v.Parent.ESPHighlight.FillColor = espcolor
                                elseif v.Health <= 0 then
                                    v.Parent.ESPHighlight:Destroy()
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Enemy ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif esp == false then
                break
            end
        end
    else
        esp = false
        espconnect:Disconnect()
        esptable = {}
        for _, v in pairs(game.Workspace:GetDescendants()) do
	    	if v:IsA("Model") and v:FindFirstChild("Humanoid") then
	    		if v:FindFirstChild("ESPHighlight") then
	    			v.ESPHighlight:Destroy()
	    		end
	    	end
	    end
    end
end)

ESP:AddColorPicker(function(color)
    espcolor = color
end)

ESP:AddSwitch("Support Machine ESP", function(state)
    if state then
        support = true
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v.Name == "Ammo Dispencer" or v.Name == "Armor Dispencer" or v.Name == "Grenade Dispencer" or v.Name == "Medkit Dispencer" or v.Name == "Random Dispencer" or v.Name == "table" or v.Name == "wonder table" then
                table.insert(supporttable, v)
            end
        end
        supportconnect = game.Workspace.DescendantAdded:Connect(function(v)
            if v.Name == "Ammo Dispencer" or v.Name == "Armor Dispencer" or v.Name == "Grenade Dispencer" or v.Name == "Medkit Dispencer" or v.Name == "Random Dispencer" or v.Name == "table" or v.Name == "wonder table" then
                table.insert(supporttable, v)
            end
        end)
        while task.wait(0.1) do
            if support then
                xpcall(function()
                    for i = #supporttable, 1, -1 do
                        local v = supporttable[i]
                        if not v or not v.Parent then
                            table.remove(supporttable, i)
                        else
                            if v.Name == "Ammo Dispencer" or v.Name == "Armor Dispencer" or v.Name == "Grenade Dispencer" or v.Name == "Medkit Dispencer" or v.Name == "Random Dispencer" then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.PrimaryPart.Position).Magnitude
                                local rounded = math.round(distance)
                                if v:FindFirstChild("Button") then
                                    if not v.Button:FindFirstChild("ESPBillboard") then
                                        local billboard = Instance.new("BillboardGui")
                                        billboard.Name = "ESPBillboard"
                                        billboard.Size = UDim2.new(0, 100, 0, 25)
                                        billboard.StudsOffset = Vector3.new(0, 0, 0)
                                        billboard.AlwaysOnTop = true
                                        billboard.Parent = v.Button
                                        local name = Instance.new("TextLabel")
                                        name.Size = UDim2.new(1, 0, 0, 25)
                                        name.Position = UDim2.new(0, 0, 0, 0)
                                        name.BackgroundTransparency = 1
                                        name.TextColor3 = supportcolor
                                        name.TextScaled = true
                                        name.Text = v.Name .. " [" .. rounded .. "]"
                                        name.Parent = billboard
                                    elseif v.Button:FindFirstChild("ESPBillboard") then
                                        v.Button.ESPBillboard.TextLabel.TextColor3 = supportcolor
                                        v.Button.ESPBillboard.TextLabel.Text = v.Name .. " [" .. rounded .. "]"
                                    end
                                end
                            elseif v.Name == "table" then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.PrimaryPart.Position).Magnitude
                                local rounded = math.round(distance)
                                if not v.PrimaryPart:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 100, 0, 25)
                                    billboard.StudsOffset = Vector3.new(0, 1, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v.PrimaryPart

                                    local name = Instance.new("TextLabel")
                                    name.Size = UDim2.new(1, 0, 0, 25)
                                    name.Position = UDim2.new(0, 0, 0, 0)
                                    name.BackgroundTransparency = 1
                                    name.TextColor3 = supportcolor
                                    name.TextScaled = true
                                    name.Text = "Coffee Maker" .. " [" .. rounded .. "]"
                                    name.Parent = billboard
                                elseif v.PrimaryPart:FindFirstChild("ESPBillboard") then
                                    v.PrimaryPart.ESPBillboard.TextLabel.TextColor3 = supportcolor
                                    v.PrimaryPart.ESPBillboard.TextLabel.Text = "Coffee Maker" .. " [" .. rounded .. "]"
                                end
                            elseif v.Name == "wonder table" then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.PrimaryPart.Position).Magnitude
                                local rounded = math.round(distance)
                                if not v.PrimaryPart:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 100, 0, 25)
                                    billboard.StudsOffset = Vector3.new(0, 1, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v.PrimaryPart

                                    local name = Instance.new("TextLabel")
                                    name.Size = UDim2.new(1, 0, 0, 25)
                                    name.Position = UDim2.new(0, 0, 0, 0)
                                    name.BackgroundTransparency = 1
                                    name.TextColor3 = Color3.new(1, 1, 1)
                                    name.TextScaled = true
                                    name.Text = "Work Station" .. " [" .. rounded .. "]"
                                    name.Parent = billboard
                                elseif v.PrimaryPart:FindFirstChild("ESPBillboard") then
                                    v.PrimaryPart.ESPBillboard.TextLabel.TextColor3 = supportcolor
                                    v.PrimaryPart.ESPBillboard.TextLabel.Text = "Work Station" .. " [" .. rounded .. "]"
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Support ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif support == false then
                break
            end
        end
    else
        support = false
        supportconnect:Disconnect()
        supporttable = {}
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v.Name == "Ammo Dispencer" or v.Name == "Armor Dispencer" or v.Name == "Grenade Dispencer" or v.Name == "Medkit Dispencer" or v.Name == "Random Dispencer" then
                if v:FindFirstChild("Button") then
                    if v.Button:FindFirstChild("ESPBillboard") then
                        v.Button.ESPBillboard:Destroy()
                    end
                end
            elseif v.Name == "table" or v.Name == "wonder table" then
                if v:FindFirstChild("PrimaryPart") then
                    if v.PrimaryPart:FindFirstChild("ESPBillboard") then
                        v.PrimaryPart.ESPBillboard:Destroy()
                    end
                end
            end
        end
    end
end)

ESP:AddColorPicker(function(color)
    supportcolor = color
end)

ESP:AddSwitch("Loose Item ESP", function(state)
    if state then
        itemesp = true
        for _, v in pairs(game.Workspace:GetChildren()) do
            if v:IsA("BasePart") then
                table.insert(itemesptable, v)
            end
        end
        itemespconnect = game.Workspace.ChildAdded:Connect(function(v)
            if v:IsA("BasePart") then
                table.insert(itemesptable, v)
            end
        end)
        while task.wait(0.1) do
            if itemesp then
                xpcall(function()
                    for i = #itemesptable, 1, -1 do
                        local v = itemesptable[i]
                        if not v or not v.Parent then
                            table.remove(itemesptable, i)
                        else
                            if v:FindFirstChildWhichIsA("ProximityPrompt") then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Position).Magnitude
                                local rounded = math.round(distance)
                                if not v:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 100, 0, 25)
                                    billboard.StudsOffset = Vector3.new(0, 0, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v
                                    local name = Instance.new("TextLabel")
                                    name.Size = UDim2.new(1, 0, 0, 25)
                                    name.Position = UDim2.new(0, 0, 0, 0)
                                    name.BackgroundTransparency = 1
                                    name.TextColor3 = itemcolor
                                    name.TextScaled = true
                                    name.Text = v.Name .. " [" .. rounded .. "]"
                                    name.Parent = billboard
                                elseif v:FindFirstChild("ESPBillboard") then
                                    v.ESPBillboard.TextLabel.TextColor3 = itemcolor
                                    v.ESPBillboard.TextLabel.Text = v.Name .. " [" .. rounded .. "]"
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Item ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif itemesp == false then
                break
            end
        end
    else
        itemesp = false
        itemespconnect:Disconnect()
        itemesptable = {}
        for _, v in pairs(game.Workspace:GetChildren()) do
	    	if v:IsA("BasePart") then
	    		if v:FindFirstChild("ESPBillboard") then
	    			v.ESPBillboard:Destroy()
	    		end
	    	end
	    end
    end
end)

ESP:AddColorPicker(function(color)
    itemcolor = color
end)

local Visual = Window:AddTab("Visual")

Visual:AddSwitch("Fullbright", function(state)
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

Visual:AddSwitch("Show Your Health", function(state)
    if state then
        health = true
        local gui = Instance.new("ScreenGui")
        gui.Name = "ShowHealth"
        gui.Parent = game.Players.LocalPlayer.PlayerGui
        local text = Instance.new("TextLabel")
        text.Name = "HealthLabel"
        text.BackgroundTransparency = 1
        text.TextColor3 = healthcolor
        text.TextScaled = true
        text.Position = UDim2.new(0.031, 0, 0.868, 0)
        text.Size = UDim2.new(0, 180, 0, 50)
        text.Text = "Unknown"
        text.Parent = gui

        while task.wait(0.1) do
            if health then
                local human = game.Players.LocalPlayer.Character.Humanoid
                text.Text = "Health: " .. human.Health
                text.TextColor3 = healthcolor
            elseif health == false then
                break
            end
        end
    else
        health = false
        game.Players.LocalPlayer.PlayerGui.ShowHealth:Destroy()
    end
end)

Visual:AddColorPicker(function(color)
    healthcolor = color
end)

Visual:AddLabel("Modify Viewmodel Can Make Things Look Weird But Made For Fun")

Visual:AddSwitch("Modify Viewmodel", function(state)
    if state then
        viewmodel = true
        while task.wait(0.1) do
            if viewmodel then
                if game.Workspace.Camera:FindFirstChild("Viewmodel") then
                    if game.Workspace.Camera.Viewmodel.Part.Material ~= "ForceField" or game.Workspace.Camera.Viewmodel.Part.Color3 ~= viewmodelcolor or game.Workspace.Camera.Viewmodel.Part.Transparency ~= viewmodeltransparency then
                        for _, v in pairs(game.Workspace.Camera.Viewmodel:GetDescendants()) do
                            if v:IsA("BasePart") then
                                v.Material = "ForceField"
                                v.Color = viewmodelcolor
                                v.Transparency = viewmodeltransparency
                            end
                        end
                    end
                end
            elseif viewmodel == false then
                break
            end
        end
    else
        viewmodel = false
        if game.Workspace.Camera:FindFirstChild("Viewmodel") then
            game.StarterGui:SetCore("SendNotification", {Title = "Alert", Text = "Re-equip Gun To Fix Textures", Duration = 4,})
        end
    end
end)

Visual:AddColorPicker(function(color)
    viewmodelcolor = color
end)

Visual:AddSlider("Viewmodel Transparency", function(s)
    viewmodeltransparency = s / 10
end, {min = 0, max = 10})

Visual:AddSwitch("Hitbox Expander", function(state)
    if state then
        hitbox = true
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v:IsA("Humanoid") and v.Parent.Name ~= game.Players.LocalPlayer.Name and v.Parent ~= game.Workspace.Camera:FindFirstChild("Viewmodel") and game.Players:GetPlayerFromCharacter(v.Parent) == nil then
                table.insert(hitboxtable, v)
            end
        end
        hitboxconnect = game.Workspace.DescendantAdded:Connect(function(v)
            if v:IsA("Humanoid") and v.Parent.Name ~= game.Players.LocalPlayer.Name and v.Parent ~= game.Workspace.Camera:FindFirstChild("Viewmodel") and game.Players:GetPlayerFromCharacter(v.Parent) == nil then
                table.insert(hitboxtable, v)
            end
        end)
        while task.wait(0.1) do
            if hitbox then
                xpcall(function()
                    for i = #hitboxtable, 1, -1 do
                        local v = hitboxtable[i]
                        if not v or not v.Parent then
                            table.remove(hitboxtable, i)
                        else
                            if v.Health > 0 then
                                if v.Parent:FindFirstChild("Head") then
                                    if v.Parent.Head.Size ~= Vector3.new(5, 5, 5) then
                                        v.Parent.Head.Size = Vector3.new(5, 5, 5)
                                    end
                                end
                            elseif v.Health <= 0 then
                                if v.Parent:FindFirstChild("Head") then
                                    if v.Parent.Head.Size == Vector3.new(5, 5, 5) then
                                        v.Parent.Head.Size = Vector3.new(1, 1, 1)
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Hitbox Expander Error")
                    warn(debug.traceback(err))
                end)
            elseif hitbox == false then
                break
            end
        end
    else
        hitbox = false
        hitboxconnect:Disconnect()
        hitboxtable = {}
        for _, v in pairs(game.Workspace:GetDescendants()) do
	    	if v:IsA("Model") and v:FindFirstChild("Humanoid") then
	    		if v:FindFirstChild("Head") then
	    			v.Head.Size = Vector3.new(1, 1, 1)
	    		end
	    	end
	    end
    end
end)

Visual:AddSwitch("Clean Corpses", function(state)
    if state then
        corpse = true
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v:IsA("Humanoid") and v.Parent.Name ~= game.Players.LocalPlayer.Name and v.Parent ~= game.Workspace.Camera:FindFirstChild("Viewmodel") and game.Players:GetPlayerFromCharacter(v.Parent) == nil then
                table.insert(corpsetable, v)
            end
        end
        corpseconnect = game.Workspace.DescendantAdded:Connect(function(v)
            if v:IsA("Humanoid") and v.Parent.Name ~= game.Players.LocalPlayer.Name and v.Parent ~= game.Workspace.Camera:FindFirstChild("Viewmodel") and game.Players:GetPlayerFromCharacter(v.Parent) == nil then
                table.insert(corpsetable, v)
            end
        end)
        while task.wait(0.1) do
            if corpse then
                xpcall(function()
                    for i = #corpsetable, 1, -1 do
                        local v = corpsetable[i]
                        if not v or not v.Parent then
                            table.remove(corpsetable, i)
                        else
                            if v.Health <= 0 then
                                v.Parent:Destroy()
                            end
                        end
                    end
                end, function(err)
                    warn("Corpse Cleaner Error")
                    warn(debug.traceback(err))
                end)
            elseif corpse == false then
                break
            end
        end
    else
        corpse = false
        corpseconnect:Disconnect()
        corpsetable = {}
    end
end)
