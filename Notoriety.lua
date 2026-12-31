local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local features = {
    --infstam
    infstam = false,
    --collidetect
    collidedetecttable = {},
    collidedetect = false,
    collidedetectconnect = nil,
    --police
    policetable = {},
    police = false,
    policeconnect = nil,
    --keycardguard
    keycardguardtable = {},
    keycardguard = false,
    keycardguardconnect = nil,
    --camera
    cameratable = {},
    camera = false,
    cameraconnect = nil,
    --civilian
    civilian = false,
    civiliantable = {},
    civilianconnect = nil,
    --safe
    safe = false,
    safetable = {},
    safeconnect = nil,
    --keycard
    keycard = false,
    keycardtable = {},
    keycardconnect = nil,
    --atm
    atm = false,
    atmtable = {},
    atmconnect = nil,
    --colors
    prox = 50,
    polcolor = Color3.fromRGB(255, 0, 0),
    keycardguardcolor = Color3.fromRGB(255, 255, 0),
    camcolor = Color3.fromRGB(255, 165, 0),
    civcolor = Color3.fromRGB(0, 255, 0),
    untiedcivcolor = Color3.fromRGB(255, 0, 0),
    tiedcivcolor = Color3.fromRGB(255, 100, 0),
    --noguards
    noguards = false,
    --nocivilians
    nocivilians = false,
    --secure
    securetable = {},
    secure = false,
    secureconnect = nil,
    --teleportpolice
    teleportpolice = false,
    --keyguard
    keyguard = false,
    keyguardtable = {},
    keyguardconnect = nil,
    keyguardcolor = Color3.fromRGB(255, 255, 0),
    --key
    key = false,
    keytable = {},
    keyconnect = nil,
    --boss
    boss = false,
    bosstable = {},
    bossconnect = nil,
    bosscolor = Color3.fromRGB(0, 0, 255),
    --crate
    crate = false,
    cratetable = {},
    crateconnect = nil,
    --camswitch
    camswitch = false,
    camswitchtable = {},
    camswitchconnect = nil,
    --timedcrate
    timedcrate = false,
    timedcratetable = {},
    timedcrateconnect = nil,
    --egg
    egg = false,
    eggtable = {},
    eggconnect = nil,
    --shadowcrate
    shadowcrate = false,
    shadowcratetable = {},
    shadowcrateconnect = nil,
    --alarmbox
    alarmbox = false,
    alarmboxtable = {},
    alarmboxconnect = nil,
    --painting
    painting = false,
    paintingtable = {},
    paintingconnect = nil,
    --masterpainting
    masterpainting = false,
    masterpaintingtable = {},
    masterpaintingconnect = nil,
    --rfid
    rfid = false
}

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Notoriety", Duration = 4,})

local Window = library:AddWindow("Crystalline [Notoriety]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSwitch("Infinite Stamina", function(state)
    if state then
        features.infstam = true
        while task.wait(0.1) do
            if features.infstam then
                game.Players.LocalPlayer.Character.Stamina.Value = workspace.Camera.VMCharacter.Stamina.Value
            elseif features.infstam == false then
                break
            end
        end
    else
        features.infstam = false
    end
end)

Main:AddSwitch("Guard Collision Detection", function(state)
    if state then
        features.collidedetect = true
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            table.insert(features.collidedetecttable, v)
        end
        features.collidedetectconnect = game.workspace.Police.ChildAdded:Connect(function(v)
            table.insert(features.collidedetecttable, v)
        end)
        while task.wait(0.1) do
            if features.collidedetect then
                xpcall(function()
                    for i = #features.collidedetecttable, 1, -1 do
                        local v = features.collidedetecttable[i]
                        if not v or not v.Parent then
                            table.remove(features.collidedetecttable, i)
                        else
                            for _, v2 in pairs(v:GetChildren()) do
                                if v2:IsA("Part") or v2:IsA("MeshPart") then
                                    if v2.CanTouch ~= false then
                                        v2.CanTouch = false
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Collision Detection Error")
                    warn(debug.traceback(err))
                end)
            elseif features.collidedetect == false then
                break
            end
        end
    else
        features.collidedetect = false
        features.collidedetectconnect:Disconnect()
        features.collidedetecttable = {}
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            for _, v2 in pairs(v:GetChildren()) do
                if v2:IsA("Part") or v2:IsA("MeshPart") then
                    if v2.CanTouch ~= true then
                        v2.CanTouch = true
                    end
                end
            end
        end
    end
end)

Main:AddSwitch("No Detection (Can Sometimes Be Buggy)", function(state)
    if state then
        local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
        hrp.Anchored = true
        local folder = Instance.new("Folder")
        folder.Name = "PlatformFolder"
        folder.Parent = game.workspace

        local part = Instance.new("Part")
        part.Name = "HoldPlatform"
        part.Size = Vector3.new(8, 1, 8)
        part.Position = Vector3.new(hrp.Position.X, -1000, hrp.Position.Z)
        part.Anchored = true
        part.Material = "ForceField"
        part.Parent = folder

        local part2 = Instance.new("Part")
        part2.Name = "HoldPlatform"
        part2.Size = Vector3.new(8, 1, 8)
        part2.Position = part.Position + Vector3.new(0, 10.5, 0)
        part2.Anchored = true
        part2.Material = "ForceField"
        part2.Parent = folder

        local part3 = Instance.new("Part")
        part3.Name = "HoldPlatform"
        part3.Size = Vector3.new(8, 9.5, 1)
        part3.Position = part.Position + Vector3.new(0, 5.25, 3.5)
        part3.Anchored = true
        part3.Material = "ForceField"
        part3.Parent = folder

        local part4 = Instance.new("Part")
        part4.Name = "HoldPlatform"
        part4.Size = Vector3.new(8, 9.5, 1)
        part4.Position = part.Position + Vector3.new(0, 5.25, -3.5)
        part4.Anchored = true
        part4.Material = "ForceField"
        part4.Parent = folder

        local part5 = Instance.new("Part")
        part5.Name = "HoldPlatform"
        part5.Size = Vector3.new(1, 9.5, 6)
        part5.Position = part.Position + Vector3.new(3.5, 5.25, 0)
        part5.Anchored = true
        part5.Material = "ForceField"
        part5.Parent = folder

        local part6 = Instance.new("Part")
        part6.Name = "HoldPlatform"
        part6.Size = Vector3.new(1, 9.5, 6)
        part6.Position = part.Position + Vector3.new(-3.5, 5.25, 0)
        part6.Anchored = true
        part6.Material = "ForceField"
        part6.Parent = folder

        local old = hrp.CFrame
        hrp.CFrame = part.CFrame + Vector3.new(0, 5, 0)
        task.wait(0.3)
        local sphere = Instance.new("Part")
        sphere.Name = "AuraSphere"
        sphere.Shape = Enum.PartType.Ball
        sphere.Size = Vector3.new(20, 20, 20)
        sphere.Position = hrp.Position
        sphere.Transparency = 1
        sphere.CanCollide = false
        sphere.Parent = game.workspace
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = hrp
        weld.Part1 = sphere
        weld.Parent = sphere
        task.wait(0.3)
        hrp.CFrame = old
        hrp.Anchored = false
    else
        game.workspace.PlatformFolder:Destroy()
        game.workspace.AuraSphere:Destroy()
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

local Remover = Window:AddTab("Remover")

Remover:AddButton("Remove Glass", function()
    for _, v in pairs(game.workspace.Glass:GetChildren()) do
        v:Destroy()
    end
end)

Remover:AddLabel("For Stealth Ensure You Kill The Camera Guard First")

Remover:AddSwitch("Remove Police (Host Only)", function(state)
    if state then
        features.noguards = true
        while task.wait(0.5) do
            if features.noguards then
                for _, v in pairs(game.workspace.Police:GetChildren()) do
                    if v and not v:FindFirstChild("Lanyard") and not v:FindFirstChild("KeyAccessory") then
                        if v:FindFirstChild("HumanoidRootPart") then
                            v.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(5000000, 5000000, 5000000)
                        end
                    end
                end
            elseif features.noguards == false then
                break
            end
        end
    else
        features.noguards = false
    end
end)

Remover:AddSwitch("Remove Tied Civilians (Host Only)", function(state)
    if state then
        features.nocivilians = true
        while task.wait(0.5) do
            if features.nocivilians then
                for _, v in pairs(game.workspace.Citizens:GetChildren()) do
                    if v.Name == "CitizenTied" then
                        if v:FindFirstChild("HumanoidRootPart") then
                            v.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(5000000, 5000000, 5000000)
                        end
                    end
                end
            elseif features.nocivilians == false then
                break
            end
        end
    else
        features.nocivilians = false
    end
end)

local Teleport = Window:AddTab("Teleport")

Teleport:AddSwitch("Teleport Bags To Secure Area", function(state)
    if state then
        features.secure = true
        for _, v in pairs(game.workspace.Bags:GetChildren()) do
            table.insert(features.securetable, v)
        end
        features.secureconnect = game.workspace.Bags.ChildAdded:Connect(function(v)
            table.insert(features.securetable, v)
        end)
        while task.wait(0.1) do
            if features.secure then
                xpcall(function()
                    for i = #features.securetable, 1, -1 do
                        local v = features.securetable[i]
                        if not v or not v.Parent then
                            table.remove(features.securetable, i)
                        else
                            for _, v2 in pairs(v:GetChildren()) do
                                if v2:IsA("UnionOperation") then
                                    if game.workspace:GetAttribute("CurrentHeist") == "Trick Or Treat" then
                                        for _, v3 in pairs(workspace.Map.Dumpsters:GetChildren()) do
                                            v2.Position = v3:GetPivot().Position + Vector3.new(0, 5, 0)
                                        end
                                    else
                                        v2.Position = game.workspace.BagSecuredArea.FloorPart.Position
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Teleport Bag Error")
                    warn(debug.traceback(err))
                end)
            elseif features.secure == false then
                break
            end
        end
    else
        features.secure = false
        features.secureconnect:Disconnect()
        features.securetable = {}
    end
end)

Teleport:AddButton("Teleport To Secure Area", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.BagSecuredArea.FloorPart.CFrame + Vector3.new(0, 5, 0)
end)

Teleport:AddKeybind("Teleport Police Infront Of You", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local distance = 10
    for _, v in pairs(game.workspace.Police:GetChildren()) do
        v.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0, 0, -distance)
    end
end, {standard = Enum.KeyCode.N})

Teleport:AddSwitch("Toggle Police Spawn Point", function(state)
    if state then
        local part = Instance.new("Part")
        part.Name = "Waypoint"
        part.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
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
        name.Text = "Spawn Point"
        name.Parent = billboard
    else
        game.workspace.Waypoint:Destroy()
    end
end)

Teleport:AddSwitch("Teleport Police To Spawn Point", function(state)
    if state then
        features.teleportpolice = true
        while task.wait(0.1) do
            if features.teleportpolice then
                for _, v in pairs(game.workspace.Police:GetChildren()) do
                    if v and v:FindFirstChild("HumanoidRootPart") then
                    v.HumanoidRootPart.CFrame = game.workspace.Waypoint.CFrame
                    end
                end
            elseif features.teleportpolice == false then
                break
            end
        end
    else
        features.teleportpolice = false
    end
end)

local ESP = Window:AddTab("ESP")

ESP:AddSlider("Proximity Size", function(s)
    features.prox = s
end, {min = 50, max = 200})

ESP:AddSwitch("Police Proximity ESP", function(state)
    if state then
        features.police = true
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            table.insert(features.policetable, v)
        end
        features.policeconnect = game.workspace.Police.ChildAdded:Connect(function(v)
            table.insert(features.policetable, v)
        end)
        while task.wait(0.1) do
            if features.police then
                xpcall(function()
                    for i = #features.policetable, 1, -1 do
                        local v = features.policetable[i]
                        if not v or not v.Parent then
                            table.remove(features.policetable, i)
                        else
                            if features.keycardguard then
                                if not v:FindFirstChild("Lanyard") then
                                    local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.HumanoidRootPart.Position).Magnitude
                                    local rounded = math.round(distance)
                                    if rounded <= features.prox then
                                        if not v:FindFirstChild("PoliceHighlight") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "PoliceHighlight"
                                            highlight.FillTransparency = 0.5
                                            highlight.FillColor = features.polcolor
                                            highlight.OutlineTransparency = 0.5
                                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                            highlight.Parent = v
                                        elseif v and v:FindFirstChild("PoliceHighlight") then
                                            v.PoliceHighlight.FillColor = features.polcolor
                                        end
                                    elseif rounded > features.prox and v:FindFirstChild("PoliceHighlight") then
                                        v.PoliceHighlight:Destroy()
                                    end
                                end
                            elseif features.keyguard then
                                if not v:FindFirstChild("KeyAccessory") then
                                    local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.HumanoidRootPart.Position).Magnitude
                                    local rounded = math.round(distance)
                                    if rounded <= features.prox then
                                        if not v:FindFirstChild("PoliceHighlight") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "PoliceHighlight"
                                            highlight.FillTransparency = 0.5
                                            highlight.FillColor = features.polcolor
                                            highlight.OutlineTransparency = 0.5
                                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                            highlight.Parent = v
                                        elseif v and v:FindFirstChild("PoliceHighlight") then
                                            v.PoliceHighlight.FillColor = features.polcolor
                                        end
                                    elseif rounded > features.prox and v:FindFirstChild("PoliceHighlight") then
                                        v.PoliceHighlight:Destroy()
                                    end
                                end
                            else
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.HumanoidRootPart.Position).Magnitude
                                local rounded = math.round(distance)
                                if rounded <= features.prox then
                                    if v and not v:FindFirstChild("PoliceHighlight") then
                                        local highlight = Instance.new("Highlight")
                                        highlight.Name = "PoliceHighlight"
                                        highlight.FillTransparency = 0.5
                                        highlight.FillColor = features.polcolor
                                        highlight.OutlineTransparency = 0.5
                                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                        highlight.Parent = v
                                    elseif v and v:FindFirstChild("PoliceHighlight") then
                                        v.PoliceHighlight.FillColor = features.polcolor
                                    end
                                elseif rounded > features.prox and v:FindFirstChild("PoliceHighlight") then
                                    v.PoliceHighlight:Destroy()
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Police ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.police == false then
                break
            end
        end
    else
        features.police = false
        features.policeconnect:Disconnect()
        features.policetable = {}
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            if v:FindFirstChild("PoliceHighlight") then
                v.PoliceHighlight:Destroy()
            end
        end
    end
end)

ESP:AddColorPicker(function(color)
    features.polcolor = color
end)

ESP:AddSwitch("Keycard Guard Proximity ESP", function(state)
    if state then
        features.keycardguard = true
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            table.insert(features.keycardguardtable, v)
        end
        features.keycardguardconnect = game.workspace.Police.ChildAdded:Connect(function(v)
            table.insert(features.keycardguardtable, v)
        end)
        while task.wait(0.1) do
            if features.keycardguard then
                xpcall(function()
                    for i = #features.keycardguardtable, 1, -1 do
                        local v = features.keycardguardtable[i]
                        if not v or not v.Parent then
                            table.remove(features.keycardguardtable, i)
                        else
                            if v:FindFirstChild("Lanyard") then
                                if not v:FindFirstChild("KeycardGuardHighlight") then
                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "KeycardGuardHighlight"
                                    highlight.FillTransparency = 0.5
                                    highlight.FillColor = features.keycardguardcolor
                                    highlight.OutlineTransparency = 0.5
                                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                    highlight.Parent = v
                                elseif v:FindFirstChild("KeycardGuardHighlight") then
                                    v.KeycardGuardHighlight.FillColor = features.keycardguardcolor
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Keycard Gaurd ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.keycardguard == false then
                break
            end
        end
    else
        features.keycardguard = false
        features.keycardguardconnect:Disconnect()
        features.keycardguardtable = {}
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            if v:FindFirstChild("Lanyard") then
                if v:FindFirstChild("KeycardGuardHighlight") then
                    v.KeycardGuardHighlight:Destroy()
                end
            end
        end
    end
end)

ESP:AddColorPicker(function(color)
    features.keycardguardcolor = color
end)

ESP:AddSwitch("Camera Proximity ESP", function(state)
    if state then
        features.camera = true
        for _, v in pairs(game.workspace.Cameras:GetChildren()) do
            table.insert(features.cameratable, v)
        end
        features.cameraconnect = game.workspace.Cameras.ChildAdded:Connect(function(v)
            table.insert(features.cameratable, v)
        end)
        while task.wait(0.1) do
            if features.camera then
                xpcall(function()
                    for i = #features.cameratable, 1, -1 do
                        local v = features.cameratable[i]
                        if not v or not v.Parent then
                            table.remove(features.cameratable, i)
                        else
                            if v.Name == "Camera" then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.HeadPart.Position).Magnitude
                                local rounded = math.round(distance)
                                if rounded <= features.prox then
                                    if v and not v:FindFirstChild("CameraHighlight") then
                                        local highlight = Instance.new("Highlight")
                                        highlight.Name = "CameraHighlight"
                                        highlight.FillTransparency = 0.5
                                        highlight.FillColor = features.camcolor
                                        highlight.OutlineTransparency = 0.5
                                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                        highlight.Parent = v
                                    elseif v and v:FindFirstChild("CameraHighlight") then
                                        v.CameraHighlight.FillColor = features.camcolor
                                    end
                                elseif rounded > prox and v:FindFirstChild("CameraHighlight") then
                                    v.CameraHighlight:Destroy()
                                end
                            elseif v.Name == "DeathwishCamera" then
                                local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Union.Position).Magnitude
                                local rounded = math.round(distance)
                                if rounded <= features.prox then
                                    if v and not v:FindFirstChild("CameraHighlight") then
                                        local highlight = Instance.new("Highlight")
                                        highlight.Name = "CameraHighlight"
                                        highlight.FillTransparency = 0.5
                                        highlight.FillColor = features.camcolor
                                        highlight.OutlineTransparency = 0.5
                                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                        highlight.Parent = v
                                    elseif v and v:FindFirstChild("CameraHighlight") then
                                        v.CameraHighlight.FillColor = features.camcolor
                                    end
                                elseif rounded > features.prox and v:FindFirstChild("CameraHighlight") then
                                    v.CameraHighlight:Destroy()
                                end
                            elseif v.Name == "Disabled" then
                                if v:FindFirstChild("CameraHighlight") then
                                    v.CameraHighlight:Destroy()
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Camera ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.camera == false then
                break
            end
        end
    else
        features.camera = false
        features.cameraconnect:Disconnect()
        features.cameratable = {}
        for _, v in pairs(game.workspace.Cameras:GetChildren()) do
            if v:FindFirstChild("CameraHighlight") then
                v.CameraHighlight:Destroy()
            end
        end
    end
end)

ESP:AddColorPicker(function(color)
    features.camcolor = color
end)


ESP:AddSwitch("Civilian Proximity ESP", function(state)
    if state then
        features.civilian = true
        for _, v in pairs(game.workspace.Citizens:GetChildren()) do
            table.insert(features.civiliantable, v)
        end
        features.civilianconnect = game.workspace.Citizens.ChildAdded:Connect(function(v)
            table.insert(features.civiliantable, v)
        end)
        while task.wait(0.1) do
            if features.civilian then
                xpcall(function()
                    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
                    for i = #features.civiliantable, 1, -1 do
                        local v = features.civiliantable[i]
                        if not v or not v.Parent then
                            table.remove(features.civiliantable, i)
                        else
                            if v:FindFirstChild("HumanoidRootPart") then
                                local distance = (hrp.Position - v.HumanoidRootPart.Position).Magnitude
                                local rounded = math.round(distance)
                                if rounded <= features.prox then
                                    if v.Name == "Citizen" then
                                        if not v:FindFirstChild("CivilianHighlight") and not v:FindFirstChild("MafiaBossHighlight") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "CivilianHighlight"
                                            highlight.FillTransparency = 0.5
                                            highlight.FillColor = features.civcolor
                                            highlight.OutlineTransparency = 0.5
                                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                            highlight.Parent = v
                                        elseif v:FindFirstChild("CivilianHighlight") then
                                            v.CivilianHighlight.FillColor = features.civcolor
                                        end
                                    elseif v.Name == "CitizenHostage" then
                                        if not v:FindFirstChild("CivilianHighlight") and not v:FindFirstChild("MafiaBossHighlight") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "CivilianHighlight"
                                            highlight.FillTransparency = 0.5
                                            highlight.FillColor = features.untiedcivcolor
                                            highlight.OutlineTransparency = 0.5
                                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                            highlight.Parent = v
                                        elseif v:FindFirstChild("CivilianHighlight") then
                                            v.CivilianHighlight.FillColor = features.untiedcivcolor
                                        end
                                    elseif v.Name == "CitizenTied" then
                                        if not v:FindFirstChild("CivilianHighlight") and not v:FindFirstChild("MafiaBossHighlight") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "CivilianHighlight"
                                            highlight.FillTransparency = 0.5
                                            highlight.FillColor = features.tiedcivcolor
                                            highlight.OutlineTransparency = 0.5
                                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                            highlight.Parent = v
                                        elseif v:FindFirstChild("CivilianHighlight") then
                                            v.CivilianHighlight.FillColor = features.tiedcivcolor
                                        end
                                    end
                                elseif rounded > features.prox and v:FindFirstChild("CivilianHighlight") then
                                    v.CivilianHighlight:Destroy()
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Civilian ESP Error")
                    warn(debug.traceback(err))
                end)

            elseif civilian == false then
                break
            end
        end

    else
        civilian = false
        civilianconnect:Disconnect()
        civiliantable = {}
        for _, v in pairs(game.workspace.Citizens:GetChildren()) do
            if v and v:FindFirstChild("CivilianHighlight") then
                v.CivilianHighlight:Destroy()
            end
        end
    end
end)

ESP:AddColorPicker(function(color)
    features.civcolor = color
end)

ESP:AddLabel("Untied")

ESP:AddColorPicker(function(color)
    features.untiedcivcolor = color
end)

ESP:AddLabel("Tied")

ESP:AddColorPicker(function(color)
    features.tiedcivcolor = color
end)


ESP:AddSwitch("Keycard ESP", function(state)
    if state then
        features.keycard = true
        for _, v in pairs(game.workspace.Map:GetChildren()) do
            if v.Name == "KeyCard" then
                table.insert(features.keycardtable, v)
            end
        end
        features.keycardconnect = game.workspace.Map.ChildAdded:Connect(function(v)
            if v.Name == "KeyCard" then
                table.insert(features.keycardtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.keycard then
                xpcall(function()
                    for i = #features.keycardtable, 1, -1 do
                        local v = features.keycardtable[i]
                        if not v or not v.Parent then
                            table.remove(features.keycardtable, i)
                        else
                            if v:FindFirstChild("KeyCard") then
                                if not v.KeyCard:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 50, 0, 50)
                                    billboard.StudsOffset = Vector3.new(0, 0, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v.KeyCard

                                    local label = Instance.new("TextLabel")
                                    label.Size = UDim2.new(1, 0, 0.25, 0)
                                    label.Position = UDim2.new(0, 0, 0, 0)
                                    label.BackgroundTransparency = 1
                                    label.TextColor3 = Color3.new(0, 1, 0)
                                    label.TextScaled = true
                                    label.Text = "Keycard"
                                    label.Parent = billboard
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Keycard ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.keycard == false then
                break
            end
        end
    else
        features.keycard = false
        features.keycardconnect:Disconnect()
        features.keycardtable = {}
        for _, v in pairs(game.workspace.Map:GetChildren()) do
            if v.Name == "KeyCard" then
                if v:FindFirstChild("KeyCard") and v.KeyCard:FindFirstChild("ESPBillboard") then
                    v.KeyCard.ESPBillboard:Destroy()
                end
            end
        end
    end
end)


ESP:AddSwitch("Safe ESP", function(state)
    if state then
        features.safe = true
        for _, v in pairs(game.workspace.SafeSpots:GetChildren()) do
            if v.Name == "CardboardSafeSpot" or v.Name == "MetalSafeSpot" then
                table.insert(features.safetable, v)
            end
        end
        features.safeconnect = game.workspace.SafeSpots.ChildAdded:Connect(function(v)
            if v.Name == "CardboardSafeSpot" or v.Name == "MetalSafeSpot" then
                table.insert(features.safetable, v)
            end
        end)
        while task.wait(0.1) do
            if features.safe then
                xpcall(function()
                    for i = #features.safetable, 1, -1 do
                        local v = features.safetable[i]
                        if not v or not v.Parent then
                            table.remove(features.safetable, i)
                        else
                            if v.Name == "CardboardSafeSpot" then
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
                                    label.Text = "Cardboard Safe"
                                    label.Parent = billboard
                                end
                            elseif v.Name == "MetalSafeSpot" then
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
                                    label.Text = "Metal Safe"
                                    label.Parent = billboard
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Safe ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.safe == false then
                break
            end
        end
    else
        features.safe = false
        features.safeconnect:Disconnect()
        features.safetable = {}
        for _, v in pairs(game.workspace.SafeSpots:GetChildren()) do
            if v.Name ~= "SafesScript" then
                if v and v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)


ESP:AddSwitch("ATM ESP", function(state)
    if state then
        features.atm = true
        for _, v in pairs(game.workspace.Map:GetChildren()) do
            if v.Name == "Atm" then
                table.insert(features.atmtable, v)
            end
        end
        features.atmconnect = game.workspace.Map.ChildAdded:Connect(function(v)
            if v.Name == "Atm" then
                table.insert(features.atmtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.atm then
                xpcall(function()
                    for i = #features.atmtable, 1, -1 do
                        local v = features.atmtable[i]
                        if not v or not v.Parent then
                            table.remove(features.atmtable, i)
                        else
                            local opened = v:FindFirstChild("Opened")
                            if opened then
                                if opened.Value ~= true and not v:FindFirstChild("ESPBillboard") then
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
                                    label.Text = "ATM"
                                    label.Parent = billboard
                                elseif opened.Value == true and v:FindFirstChild("ESPBillboard") then
                                    v.ESPBillboard:Destroy()
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("ATM ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.atm == false then
                break
            end
        end
    else
        features.atm = false
        features.atmconnect:Disconnect()
        features.atmtable = {}
        for _, v in pairs(game.workspace.Map:GetChildren()) do
            if v.Name == "Atm" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

local Map = Window:AddTab("Map Specific")

Map:AddLabel("The Depot")

Map:AddSwitch("Key Guard Proximity ESP", function(state)
    if state then
        features.keyguard = true
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            table.insert(features.keyguardtable, v)
        end
        features.keyguardconnect = game.workspace.Police.ChildAdded:Connect(function(v)
            table.insert(features.keyguardtable, v)
        end)
        while task.wait(0.1) do
            if features.keyguard then
                xpcall(function()
                    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
                    for i = #features.keyguardtable, 1, -1 do
                        local v = features.keyguardtable[i]
                        if not v or not v.Parent then
                            table.remove(features.keyguardtable, i)
                        else
                            if v:FindFirstChild("HumanoidRootPart") then
                                if v:FindFirstChild("KeyAccessory") then
                                    local distance = (hrp.Position - v.HumanoidRootPart.Position).Magnitude
                                    local rounded = math.round(distance)
                                    if rounded <= features.prox then
                                        if not v:FindFirstChild("KeyGuardHighlight") then
                                            local highlight = Instance.new("Highlight")
                                            highlight.Name = "KeyGuardHighlight"
                                            highlight.FillTransparency = 0.5
                                            highlight.FillColor = features.keyguardcolor
                                            highlight.OutlineTransparency = 0.5
                                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                            highlight.Parent = v
                                        elseif v:FindFirstChild("KeyGuardHighlight") then
                                            v.KeyGuardHighlight.FillColor = features.keyguardcolor
                                        end
                                    elseif rounded > features.prox and v:FindFirstChild("KeyGuardHighlight") then
                                        v.KeyGuardHighlight:Destroy()
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Key Guard ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.keyguard == false then
                break
            end
        end
    else
        features.keyguard = false
        features.keyguardconnect:Disconnect()
        features.keyguardtable = {}
        for _, v in pairs(game.workspace.Police:GetChildren()) do
            if v:FindFirstChild("KeyGuardHighlight") then
                v.KeyGuardHighlight:Destroy()
            end
        end
    end
end)

Map:AddColorPicker(function(color)
    features.keyguardcolor = color
end)

Map:AddSwitch("Key ESP", function(state)
    if state then
        features.key = true
        for _, v in pairs(game.workspace.Map.Keys:GetChildren()) do
            if v.Name == "Key" then
                table.insert(features.keytable, v)
            end
        end
        features.keyconnect = game.workspace.Map.Keys.ChildAdded:Connect(function(v)
            if v.Name == "Key" then
                table.insert(features.keytable, v)
            end
        end)
        while task.wait(0.1) do
            if features.key then
                xpcall(function()
                    for i = #features.keytable, 1, -1 do
                        local v = features.keytable[i]
                        if not v or not v.Parent then
                            table.remove(features.keytable, i)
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
                                label.TextColor3 = Color3.new(1, 1, 0)
                                label.TextScaled = true
                                label.Text = "Key"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Key ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.key == false then
                break
            end
        end
    else
        features.key = false
        features.keyconnect:Disconnect()
        features.keytable = {}
        for _, v in pairs(game.workspace.Map.Keys:GetChildren()) do
            if v.Name == "Key" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddSwitch("Crate ESP", function(state)
    if state then
        features.crate = true
        for _, v in pairs(game.workspace.Map.Crates:GetChildren()) do
            if v.Name == "RandomCrate" or v.Name == "OpenCrate" then
                table.insert(features.cratetable, v)
            end
        end
        features.crateconnect = game.workspace.Map.Crates.ChildAdded:Connect(function(v)
            if v.Name == "RandomCrate" or v.Name == "OpenCrate" then
                table.insert(features.cratetable, v)
            end
        end)
        while task.wait(0.1) do
            if features.crate then
                xpcall(function()
                    for i = #features.cratetable, 1, -1 do
                        local v = features.cratetable[i]
                        if not v or not v.Parent then
                            table.remove(features.cratetable, i)
                        elseif v.Name == "RandomCrate" then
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
                                label.Text = "Crate"
                                label.Parent = billboard
                            end
                        elseif v.Name == "OpenCrate" then
                            if v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard:Destroy()
                            end
                        end
                    end
                end, function(err)
                    warn("Crate ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.crate == false then
                break
            end
        end
    else
        features.crate = false
        features.crateconnect:Disconnect()
        features.cratetable = {}
        for _, v in pairs(game.workspace.Map.Crates:GetChildren()) do
            if v.Name == "RandomCrate" or v.Name == "OpenCrate" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddSwitch("Mafia Boss ESP", function(state)
    if state then
        features.boss = true
        for _, v in pairs(game.workspace.Citizens:GetChildren()) do
            table.insert(features.bosstable, v)
        end
        features.bossconnect = game.workspace.Citizens.ChildAdded:Connect(function(v)
            table.insert(features.bosstable, v)
        end)
        while task.wait(0.1) do
            if features.boss then
                xpcall(function()
                    for i = #features.bosstable, 1, -1 do
                        local v = features.bosstable[i]
                        if not v or not v.Parent then
                            table.remove(features.bosstable, i)
                        else
                            if v:FindFirstChild("HumanoidRootPart") then
                                if v:FindFirstChild("Minty Fedora") and not v:FindFirstChild("MafiaBossHighlight") then
                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "MafiaBossHighlight"
                                    highlight.FillTransparency = 0.5
                                    highlight.FillColor = features.bosscolor
                                    highlight.OutlineTransparency = 0.5
                                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                    highlight.Parent = v
                                elseif v:FindFirstChild("MafiaBossHighlight") then
                                    v.MafiaBossHighlight.FillColor = features.bosscolor
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Mafia Boss ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.boss == false then
                break
            end
        end
    else
        features.boss = false
        features.bossconnect:Disconnect()
        features.bosstable = {}
        for _, v in pairs(game.workspace.Citizens:GetChildren()) do
            if v:FindFirstChild("MafiaBossHighlight") then
                v.MafiaBossHighlight:Destroy()
            end
        end
    end
end)

Map:AddColorPicker(function(color)
    features.bosscolor = color
end)

Map:AddSwitch("Cam Switch ESP", function(state)
    if state then
        features.camswitch = true
        for _, v in pairs(game.workspace.Map.CameraBoxes:GetChildren()) do
            if v.Name == "CamDisabler" then
                table.insert(features.camswitchtable, v)
            end
        end
        features.camswitchconnect = game.workspace.Map.CameraBoxes.ChildAdded:Connect(function(v)
            if v.Name == "CamDisabler" then
                table.insert(features.camswitchtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.camswitch then
                xpcall(function()
                    for i = #features.camswitchtable, 1, -1 do
                        local v = features.camswitchtable[i]
                        if not v or not v.Parent then
                            table.remove(features.camswitchtable, i)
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
                                label.TextColor3 = Color3.new(0, 1, 1)
                                label.TextScaled = true
                                label.Text = "Cam Switch"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Cam Switch ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.camswitch == false then
                break
            end
        end
    else
        features.camswitch = false
        features.camswitchconnect:Disconnect()
        features.camswitchtable = {}
        for _, v in pairs(game.workspace.Map.CameraBoxes:GetChildren()) do
            if v.Name == "CamDisabler" or v.Name == "TransportBoatSignal" or v.Name == "pulledSignal" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddLabel("")

Map:AddLabel("Authority")

Map:AddSwitch("Timed Crate ESP", function(state)
    if state then
        features.timedcrate = true
        for _, v in pairs(game.workspace.Map:GetChildren()) do
            if v.Name == "MilitaryCrateTIMED" or v.Name == "MilitaryCrateUNTIMED" then
                table.insert(features.timedcratetable, v)
            end
        end
        features.timedcrateconnect = game.workspace.Map.ChildAdded:Connect(function(v)
            if v.Name == "MilitaryCrateTIMED" or v.Name == "MilitaryCrateUNTIMED" then
                table.insert(features.timedcratetable, v)
            end
        end)
        while task.wait(0.1) do
            if features.timedcrate then
                xpcall(function()
                    for i = #features.timedcratetable, 1, -1 do
                        local v = features.timedcratetable[i]
                        if not v or not v.Parent then
                            table.remove(features.timedcratetable, i)
                        else
                            if v.Name == "MilitaryCrateTIMED" then
                                local time = v:FindFirstChild("Timer")
                                if time then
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
                                        label.TextColor3 = Color3.new(1, 1, 0)
                                        label.TextScaled = true
                                        label.Text = "Crate [" .. time.Value .. "]"
                                        label.Parent = billboard
                                    elseif v:FindFirstChild("ESPBillboard") then
                                        v.ESPBillboard.TextLabel.Text = "Crate [" .. time.Value .. "]"
                                    end
                                end
                            elseif v.Name == "MilitaryCrateUNTIMED" then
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
                                    label.TextColor3 = Color3.new(1, 1, 0)
                                    label.TextScaled = true
                                    label.Text = "Disarmed Crate"
                                    label.Parent = billboard
                                elseif v:FindFirstChild("ESPBillboard") then
                                    v.ESPBillboard.TextLabel.Text = "Disarmed Crate"
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Timed Crate ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.timedcrate == false then
                break
            end
        end
    else
        features.timedcrate = false
        features.timedcrateconnect:Disconnect()
        features.timedcratetable = {}
        for _, v in pairs(game.workspace.Map:GetChildren()) do
            if v.Name == "MilitaryCrateTIMED" or v.Name == "BoomedBox" or v.Name == "MilitaryCrateUNTIMED" or v.Name == "OpenMilitaryCrate" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddLabel("")

Map:AddLabel("Downtown Bank")

Map:AddButton("Remove Security Door", function()
    for _, v in pairs(game.workspace.Map:GetChildren()) do
        if v.Name == "SecurityDoor" and v:FindFirstChild("Security Door") then
            v["Security Door"]:Destroy()
        end
    end
end)

Map:AddSwitch("Easter Egg ESP", function(state)
    if state then
        features.egg = true
        for _, v in pairs(game.workspace.EasterEggs:GetChildren()) do
            if v.Name == "DowntownEgg" then
                table.insert(features.eggtable, v)
            end
        end
        features.eggconnect = game.workspace.EasterEggs.ChildAdded:Connect(function(v)
            if v.Name == "DowntownEgg" then
                table.insert(features.eggtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.egg then
                xpcall(function()
                    for i = #features.eggtable, 1, -1 do
                        local v = features.eggtable[i]
                        if not v or not v.Parent then
                            table.remove(features.eggtable, i)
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
                                label.TextColor3 = Color3.new(1, 1, 0)
                                label.TextScaled = true
                                label.Text = "Egg"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Easter Egg ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.egg == false then
                break
            end
        end
    else
        features.egg = false
        features.eggconnect:Disconnect()
        features.eggtable = {}
        for _, v in pairs(game.workspace.EasterEggs:GetChildren()) do
            if v.Name == "DowntownEgg" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddLabel("")

Map:AddLabel("Shadow Raid")

Map:AddSwitch("Crate ESP", function(state)
    if state then
        features.shadowcrate = true
        for _, v in pairs(game.workspace.Map.ShadowBoxes:GetChildren()) do
            if v.Name == "RandomCrate" or v.Name == "OpenCrate" then
                table.insert(features.shadowcratetable, v)
            end
        end
        features.shadowcrateconnect = game.workspace.Map.ShadowBoxes.ChildAdded:Connect(function(v)
            if v.Name == "RandomCrate" or v.Name == "OpenCrate" then
                table.insert(features.shadowcratetable, v)
            end
        end)
        while task.wait(0.1) do
            if features.shadowcrate then
                xpcall(function()
                    for i = #features.shadowcratetable, 1, -1 do
                        local v = features.shadowcratetable[i]
                        if not v or not v.Parent then
                            table.remove(features.shadowcratetable, i)
                        elseif v.Name == "RandomCrate" then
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
                                label.Text = "Crate"
                                label.Parent = billboard
                            end
                        elseif v.Name == "OpenCrate" then
                            if v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard:Destroy()
                            end
                        end
                    end
                end, function(err)
                    warn("Crate ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.shadowcrate == false then
                break
            end
        end
    else
        features.shadowcrate = false
        features.shadowcrateconnect:Disconnect()
        features.shadowcratetable = {}
        for _, v in pairs(game.workspace.Map.ShadowBoxes:GetChildren()) do
            if v.Name == "RandomCrate" or v.Name == "OpenCrate" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddButton("Remove Sewer Gates", function()
    for _, v in pairs(game.workspace.Map.Thermals:GetChildren()) do
        if v.Name == "ShadowThermalPaste" then
            v:Destroy()
        end
    end
end)

Map:AddLabel("")

Map:AddLabel("Art Gallery")

Map:AddSwitch("Place Truss On Exterior Wall", function(state)
    if state then
        local truss = Instance.new("TrussPart")
        truss.Size = Vector3.new(2, 15, 2)
        truss.Position = Vector3.new(72, 16, -45)
        truss.Anchored = true
        truss.Name = "WallClimbTruss"
        truss.Parent = game.workspace
    else
        game.workspace.WallClimbTruss:Destroy()
    end
end)

Map:AddSwitch("Alarm Box ESP", function(state)
    if state then
        features.alarmbox = true
        for _, v in pairs(game.workspace.Map.PowerBoxes:GetChildren()) do
            if v.Name == "ArtPowerBox" or v.Name == "TransportBoatSignal" or v.Name == "pulledSignal" then
                table.insert(features.alarmboxtable, v)
            end
        end
        features.alarmboxconnect = game.workspace.Map.PowerBoxes.ChildAdded:Connect(function(v)
            if v.Name == "ArtPowerBox" or v.Name == "TransportBoatSignal" or v.Name == "pulledSignal" then
                table.insert(features.alarmboxtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.alarmbox then
                xpcall(function()
                    for i = #features.alarmboxtable, 1, -1 do
                        local v = features.alarmboxtable[i]
                        if not v or not v.Parent then
                            table.remove(features.alarmboxtable, i)
                        elseif v.Name == "ArtPowerBox" then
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
                                label.TextColor3 = Color3.new(0, 1, 1)
                                label.TextScaled = true
                                label.Text = "Alarm Box"
                                label.Parent = billboard
                            end
                        elseif v.Name == "TransportBoatSignal" or v.Name == "pulledSignal" then
                            if v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard:Destroy()
                            end
                        end
                    end
                end, function(err)
                    warn("Alarm Box ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.alarmbox == false then
                break
            end
        end
    else
        features.alarmbox = false
        features.alarmboxconnect:Disconnect()
        features.alarmboxtable = {}
        for _, v in pairs(game.workspace.Map.PowerBoxes:GetChildren()) do
            if v.Name == "ArtPowerBox" or v.Name == "TransportBoatSignal" or v.Name == "pulledSignal" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddSwitch("Painting ESP", function(state)
    if state then
        features.painting = true
        for _, v in pairs(game.workspace.Map.Paintings:GetChildren()) do
            if v.Name == "Painting" then
                table.insert(features.paintingtable, v)
            end
        end
        features.paintingconnect = game.workspace.Map.Paintings.ChildAdded:Connect(function(v)
            if v.Name == "Painting" then
                table.insert(features.paintingtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.painting then
                xpcall(function()
                    for i = #features.paintingtable, 1, -1 do
                        local v = features.paintingtable[i]
                        if not v or not v.Parent then
                            table.remove(features.paintingtable, i)
                        elseif v.Name == "Painting" and v:FindFirstChild("LootablePainting") then
                            if not v.LootablePainting:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v.LootablePainting

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.fromRGB(255, 165, 0)
                                label.TextScaled = true
                                label.Text = "Painting"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Painting ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.painting == false then
                break
            end
        end
    else
        features.painting = false
        features.paintingconnect:Disconnect()
        features.paintingtable = {}
        for _, v in pairs(game.workspace.Map.Paintings:GetChildren()) do
            if v.Name == "Painting" then
                if v:FindFirstChild("LootablePainting") and v.LootablePainting:FindFirstChild("ESPBillboard") then
                    v.LootablePainting.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddSwitch("Masterpiece ESP", function(state)
    if state then
        features.masterpainting = true
        for _, v in pairs(game.workspace.Map.Paintings:GetChildren()) do
            if v.Name == "Painting" then
                table.insert(features.masterpaintingtable, v)
            end
        end
        features.masterpaintingconnect = game.workspace.Map.Paintings.ChildAdded:Connect(function(v)
            if v.Name == "Painting" then
                table.insert(features.masterpaintingtable, v)
            end
        end)
        while task.wait(0.1) do
            if features.masterpainting then
                xpcall(function()
                    for i = #features.masterpaintingtable, 1, -1 do
                        local v = features.masterpaintingtable[i]
                        if not v or not v.Parent then
                            table.remove(features.masterpaintingtable, i)
                        elseif v.Name == "Painting" and v:FindFirstChild("LootableMasterpiece") then
                            if not v.LootableMasterpiece:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 0, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v.LootableMasterpiece

                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.new(1, 0, 0.25, 0)
                                label.Position = UDim2.new(0, 0, 0, 0)
                                label.BackgroundTransparency = 1
                                label.TextColor3 = Color3.new(1, 0, 0)
                                label.TextScaled = true
                                label.Text = "Masterpiece"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Masterpiece ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif features.masterpainting == false then
                break
            end
        end
    else
        features.masterpainting = false
        features.masterpaintingconnect:Disconnect()
        features.masterpaintingtable = {}
        for _, v in pairs(game.workspace.Map.Paintings:GetChildren()) do
            if v.Name == "Painting" and v:FindFirstChild("LootableMasterpiece") then
                if v.LootableMasterpiece:FindFirstChild("ESPBillboard") then
                    v.LootableMasterpiece.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

Map:AddButton("Remove Security Door", function()
    for _, v in pairs(game.workspace.Map.ArtGallery:GetChildren()) do
        if v.Name == "SecurityRoomDoor1" or v.Name == "SecurityRoomDoor2" or v.Name == "SecurityRoomDoor3" then
            if v:FindFirstChild("Access") then
                v.Access.VaultDoor:Destroy()
            end
        end
    end
end)

Map:AddSwitch("Walk Throught Laser Doors", function(state)
    if state then
        for _, v in pairs(game.workspace.Map.Lasers:GetChildren()) do
            if v.Name == "LaserDoor" and v:FindFirstChild("LaserTouch") then
                v.LaserTouch.CanTouch = false
            end
        end
    else
        for _, v in pairs(game.workspace.Map.Lasers:GetChildren()) do
            if v.Name == "LaserDoor" and v:FindFirstChild("LaserTouch") then
                v.LaserTouch.CanTouch = true
            end
        end
    end
end)

Map:AddLabel("")

Map:AddLabel("The Ozela Heist")

Map:AddSwitch("Solve RFID And Correct Sequence ESP", function(state)
    if state then
        features.rfid = true
        while task.wait(0.1) do
            if features.rfid then
                local c1 = ""
                local c2 = ""
                local c3 = ""
                local c4 = ""
                local rfidreader = workspace.prop_stadium_cardReader
                for _, v in pairs(game.workspace:GetChildren()) do
                    if v.Name == "colorBoxRNG" then
                        for _, v2 in pairs(game.workspace.Blueprints.prop_stadium_blueprintTableRNG.prop_stadium_blueprint:GetChildren()) do
                            if v2.Name ~= "OzelaBlueprint" and v2.Name ~= "main" then
                                if v2:FindFirstChild("serial").SurfaceGui.TextLabel.Text == rfidreader.main.serial.SurfaceGui.TextLabel.Text then
                                    c1 = v2.colors["1"].SurfaceGui.TextLabel.Text
                                    c2 = v2.colors["2"].SurfaceGui.TextLabel.Text
                                    c3 = v2.colors["3"].SurfaceGui.TextLabel.Text
                                    c4 = v2.colors["4"].SurfaceGui.TextLabel.Text
                                end
                            end
                        end
                        if v.serial.SurfaceGui.TextLabel.Text == rfidreader.main.serial.SurfaceGui.TextLabel.Text then
                            if v and not v:FindFirstChild("ESPBillboard") then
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
                                label.Text = "Code: " .. c1 .. c2 .. c3 .. c4
                                label.Parent = billboard
                            end
                        end
                    end
                end
            elseif features.rfid == false then
                break
            end
        end
    else
        features.rfid = false
        for _, v in pairs(game.workspace:GetChildren()) do
            if v.Name == "colorBoxRNG" and v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

Map:AddLabel("")

Map:AddLabel("R&B Bank")

Map:AddButton("Remove Security Door", function()
    for _, v in pairs(game.workspace.Map:GetChildren()) do
        if v.Name == "SecurityDoor" then
            v:Destroy()
        end
    end
end)

Map:AddButton("Remove Invis Vault Part", function()
    for _, v in pairs(workspace.InvisibleParts:GetChildren()) do
        if v.Name == "invisibleVaultPart" then
            v:Destroy()
        end
    end
end)
