local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local safe = false
local scrap = false
local crate = false
local dealer = false

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Criminality", Duration = 4,})

local Window = library:AddWindow("Crystalline [Criminality]", ui_options)

local Main = Window:AddTab("Main")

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

ESP:AddSwitch("Safes And Registers", function(state)
    if state then
        safe = true
        while wait(1) do
            if not safe then break end

            local containers = workspace.Map.BredMakurz
            local player = game.Players.LocalPlayer
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")

            for _, v in pairs(containers:GetChildren()) do
                if not v:IsA("Model") or not v:FindFirstChild("Values") or not v.Values:FindFirstChild("Broken") then
                    continue
                end

                local isBroken = v.Values.Broken.Value
                local isInRange = hrp and v.PrimaryPart and (v.PrimaryPart.Position - hrp.Position).Magnitude <= 50

                if isBroken then
                    if v:FindFirstChild("ESPBillboard") then
                        v.ESPBillboard:Destroy()
                    end
                    if v:FindFirstChild("ESPHighlight") then
                        v.ESPHighlight:Destroy()
                    end
                    continue
                end

                if not v:FindFirstChild("ESPBillboard") then
                    local billboard = Instance.new("BillboardGui")
                    billboard.Name = "ESPBillboard"
                    billboard.Size = UDim2.new(0, 50, 0, 50)
                    billboard.StudsOffset = Vector3.new(0, 1, 0)
                    billboard.AlwaysOnTop = true
                    billboard.Parent = v

                    local textLabel = Instance.new("TextLabel")
                    textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                    textLabel.Position = UDim2.new(0, 0, 0, 0)
                    textLabel.BackgroundTransparency = 1
                    textLabel.TextColor3 = Color3.fromRGB(85, 107, 47)

                    if v.Name:find("Register") then
                        textLabel.Text = "Register"
                    elseif v.Name:find("SmallSafe") then
                        textLabel.Text = "SmallSafe"
                    elseif v.Name:find("MediumSafe") then
                        textLabel.Text = "MediumSafe"
                    else
                        textLabel.Text = v.Name
                    end

                    textLabel.Parent = billboard
                end

                if isInRange then
                    if not v:FindFirstChild("ESPHighlight") then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "ESPHighlight"
                        highlight.Adornee = v
                        highlight.FillTransparency = 0.5
                        highlight.FillColor = Color3.fromRGB(85, 107, 47)
                        highlight.OutlineTransparency = 0
                        highlight.OutlineColor = Color3.fromRGB(85, 107, 47)
                        highlight.Parent = v
                    end
                else
                    if v:FindFirstChild("ESPHighlight") then
                        v.ESPHighlight:Destroy()
                    end
                end
            end
        end
    else
        safe = false
        local containers = workspace.Map.BredMakurz
        for _, v in pairs(containers:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
            if v:FindFirstChild("ESPHighlight") then
                v.ESPHighlight:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Scrap", function(state)
    if state then
        scrap = true
        while wait(1) do
            if scrap == true then
                local scraps = game:GetService("Workspace").Filter.SpawnedPiles
                local player = game.Players.LocalPlayer
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")

                for _, v in pairs(scraps:GetChildren()) do
                    if v:IsA("Model") and not v:FindFirstChild("ESPBillboard") then
                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = "ESPBillboard"
                        billboard.Size = UDim2.new(0, 50, 0, 50)
                        billboard.StudsOffset = Vector3.new(0, 1, 0)
                        billboard.AlwaysOnTop = true
                        billboard.Parent = v

                        local scrapName = "Scrap"
                        if v.Name == "S1" then
                            scrapName = "Scrap_Tier_1"
                        elseif v.Name == "S2" then
                            scrapName = "Scrap_Tier_2"
                        end

                        local textLabel = Instance.new("TextLabel")
                        textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                        textLabel.Position = UDim2.new(0, 0, 0, 0)
                        textLabel.BackgroundTransparency = 1
                        textLabel.TextColor3 = Color3.fromRGB(0, 0, 139)
                        textLabel.Text = scrapName
                        textLabel.Parent = billboard
                    end

                    if hrp and v.PrimaryPart and (v.PrimaryPart.Position - hrp.Position).Magnitude <= 50 then
                        if not v:FindFirstChild("ESPHighlight") then
                            local highlight = Instance.new("Highlight")
                            highlight.Name = "ESPHighlight"
                            highlight.Adornee = v
                            highlight.FillTransparency = 0.5
                            highlight.FillColor = Color3.fromRGB(0, 0, 139)
                            highlight.OutlineTransparency = 0
                            highlight.OutlineColor = Color3.fromRGB(0, 0, 139)
                            highlight.Parent = v
                        end
                    else
                        if v:FindFirstChild("ESPHighlight") then
                            v.ESPHighlight:Destroy()
                        end
                    end
                end
            elseif scrap == false then
                break
            end
        end
    else
        scrap = false
        local scraps = workspace.Filter.SpawnedPiles
        for _, v in pairs(scraps:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
            if v:FindFirstChild("ESPHighlight") then
                v.ESPHighlight:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Crates", function(state)
    if state then
        crate = true
        while wait(1) do
            if crate == true then
                local crates = game:GetService("Workspace").Filter.SpawnedPiles
                local player = game.Players.LocalPlayer
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")

                for _, v in pairs(crates:GetChildren()) do
                    if v:IsA("Model") and v.Name == "C1" then
                        if not v:FindFirstChild("ESPBillboard") then
                            local billboard = Instance.new("BillboardGui")
                            billboard.Name = "ESPBillboard"
                            billboard.Size = UDim2.new(0, 50, 0, 50)
                            billboard.StudsOffset = Vector3.new(0, 1, 0)
                            billboard.AlwaysOnTop = true
                            billboard.Parent = v

                            local textLabel = Instance.new("TextLabel")
                            textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                            textLabel.Position = UDim2.new(0, 0, 0, 0)
                            textLabel.BackgroundTransparency = 1
                            textLabel.TextColor3 = Color3.fromRGB(139, 69, 19)
                            textLabel.Text = "Crate"
                            textLabel.Parent = billboard
                        end

                        if hrp and v.PrimaryPart and (v.PrimaryPart.Position - hrp.Position).Magnitude <= 50 then
                            if not v:FindFirstChild("ESPHighlight") then
                                local highlight = Instance.new("Highlight")
                                highlight.Name = "ESPHighlight"
                                highlight.Adornee = v
                                highlight.FillTransparency = 0.5
                                highlight.FillColor = Color3.fromRGB(139, 69, 19)
                                highlight.OutlineTransparency = 0
                                highlight.OutlineColor = Color3.fromRGB(139, 69, 19)
                                highlight.Parent = v
                            end
                        else
                            if v:FindFirstChild("ESPHighlight") then
                                v.ESPHighlight:Destroy()
                            end
                        end
                    end
                end
            else
                break
            end
        end
    else
        crate = false
        local crates = workspace.Filter.SpawnedPiles
        for _, v in pairs(crates:GetChildren()) do
            if v:IsA("Model") and v.Name == "C1" then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
                if v:FindFirstChild("ESPHighlight") then
                    v.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

ESP:AddSwitch("Dealers", function(state)
    if state then
        dealer = true
        while wait(1) do
            if not dealer then break end

            local shopz = workspace.Map.Shopz
            local player = game.Players.LocalPlayer
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")

            for _, shop in pairs(shopz:GetChildren()) do
                for _, npcName in pairs({"DealerMan", "ArmoryMan"}) do
                    local npc = shop:FindFirstChild(npcName)

                    if npc and npc:IsA("Model") then
                        if not npc.PrimaryPart then
                            local head = npc:FindFirstChild("Head") or npc:FindFirstChildWhichIsA("BasePart")
                            if head then npc.PrimaryPart = head end
                        end

                        if not npc:FindFirstChild("ESPBillboard") then
                            local billboard = Instance.new("BillboardGui")
                            billboard.Name = "ESPBillboard"
                            billboard.Size = UDim2.new(0, 50, 0, 50)
                            billboard.StudsOffset = Vector3.new(0, 2, 0)
                            billboard.AlwaysOnTop = true
                            billboard.Parent = npc

                            local label = Instance.new("TextLabel")
                            label.Size = UDim2.new(1, 0, 0.5, 0)
                            label.Position = UDim2.new(0, 0, 0, 0)
                            label.BackgroundTransparency = 1
                            label.TextColor3 = Color3.fromRGB(173, 216, 230)
                            label.Font = Enum.Font.Gotham
                            label.TextSize = 12
                            label.TextTransparency = 0.15
                            label.Text = (npcName == "DealerMan") and "Dealer" or "ArmoryDealer"
                            label.Parent = billboard
                        end

                        if hrp and npc.PrimaryPart and (npc.PrimaryPart.Position - hrp.Position).Magnitude <= 50 then
                            if not npc:FindFirstChild("ESPHighlight") then
                                local highlight = Instance.new("Highlight")
                                highlight.Name = "ESPHighlight"
                                highlight.Adornee = npc
                                highlight.FillTransparency = 0.5
                                highlight.FillColor = Color3.fromRGB(173, 216, 230)
                                highlight.OutlineTransparency = 0
                                highlight.OutlineColor = Color3.fromRGB(173, 216, 230)
                                highlight.Parent = npc
                            end
                        elseif npc:FindFirstChild("ESPHighlight") then
                            npc.ESPHighlight:Destroy()
                        end
                    end
                end
            end
        end
    else
        dealer = false
        for _, shop in pairs(workspace.Map.Shopz:GetChildren()) do
            for _, npcName in pairs({"DealerMan", "ArmoryMan"}) do
                local npc = shop:FindFirstChild(npcName)
                if npc then
                    if npc:FindFirstChild("ESPBillboard") then
                        npc.ESPBillboard:Destroy()
                    end
                    if npc:FindFirstChild("ESPHighlight") then
                        npc.ESPHighlight:Destroy()
                    end
                end
            end
        end
    end
end)
