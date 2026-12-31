local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local maxspeedconnect
local rakeesp = false
local scraptable = {}
local scrapesp = false
local scrapconnect = false
local showtime = false
local powerleft = false
local lightingconnects = {}
local nofogconnect

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "The Rake", Duration = 4,})

local Window = library:AddWindow("Crystalline [The Rake]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 30})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 70})

Main:AddSwitch("Move Max Speed", function(state)
    if state then
        maxspeedconnect = game.Players.LocalPlayer.Character.Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            if game.Players.LocalPlayer.Character.Humanoid.WalkSpeed ~= 30 then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 30
            end
        end)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 30
    else
        maxspeedconnect:Disconnect()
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

ESP:AddSwitch("ESP Rake", function(state)
    if state then
        rakeesp = true
        while task.wait(0.1) do
            if rakeesp then
                xpcall(function()
                    if game.workspace:FindFirstChild("Rake") then
                        if not game.workspace.Rake:FindFirstChild("ESPHighlight") then
                            local highlight = Instance.new("Highlight")
                            highlight.Name = "ESPHighlight"
                            highlight.FillColor = Color3.fromRGB(255, 0, 0)
                            highlight.Parent = game.workspace.Rake
                        end
                    end
                end, function(err)
                    warn("Rake ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif rakeesp == false then
                break
            end
        end
    else
        rakeesp = false
        if game.workspace:FindFirstChild("Rake") then
            if game.workspace.Rake:FindFirstChild("ESPHighlight") then
                game.workspace.Rake.ESPHighlight:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("ESP Scrap", function(state)
    if state then
        for _, v in pairs(game.workspace.Filter.ScrapSpawns:GetDescendants()) do
            if v and v:IsA("Model") and string.find(string.lower(v.Name), "scrap") then
                table.insert(scraptable, v)
            end
        end
        scrapconnect = game.workspace.Filter.ScrapSpawns.DescendantAdded:Connect(function(v)
            if v and v:IsA("Model") and string.find(string.lower(v.Name), "scrap") then
                table.insert(scraptable, v)
            end
        end)
        scrapesp = true
        while task.wait(0.1) do
            if scrapesp then
                xpcall(function()
                    for i = #scraptable, 1, -1 do
                        local v = scraptable[i]
                        if not v or not v.Parent then
                            table.remove(scraptable, i)
                        else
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
                                label.TextColor3 = Color3.new(1, 1, 0)
                                label.TextScaled = true
                                label.Text = "Scrap"
                                label.Parent = billboard
                            end
                        end
                    end
                end, function(err)
                    warn("Scrap ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif scrapesp == false then
                break
            end
        end
    else
        scrapesp = false
        scrapconnect:Disconnect()
        scraptable = {}
        for _, v in pairs(game.workspace.Filter.ScrapSpawns:GetDescendants()) do
            if v and v:IsA("Model") and string.find(string.lower(v.Name), "scrap") then
                if v:FindFirstChild("ESPBillboard") then
                    v.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

local Visual = Window:AddTab("Visual")

Visual:AddSwitch("Show Time", function(state)
    if state then
        local gui = Instance.new("ScreenGui")
        gui.Name = "ShowTime"
        gui.Parent = game.Players.LocalPlayer.PlayerGui
        local namelabel = Instance.new("TextLabel")
        namelabel.Name = "Time"
        namelabel.Text = "Time: "
        namelabel.TextScaled = true
        namelabel.Position = UDim2.new(0, 0, 0, 0)
        namelabel.Size = UDim2.new(0, 200, 0, 50)
        namelabel.Parent = gui
        showtime = true
        while task.wait(0.1) do
            if showtime then
                game.Players.LocalPlayer.PlayerGui.ShowTime.Time.Text = "Time: " .. tostring(game.ReplicatedStorage.Timer.Value)
            elseif showtime == false then
                break
            end
        end
    else
        showtime = false
        game.Players.LocalPlayer.PlayerGui.ShowTime:Destroy()
    end
end)

Visual:AddSwitch("Show Power", function(state)
    if state then
        local gui = Instance.new("ScreenGui")
        gui.Name = "ShowPower"
        gui.Parent = game.Players.LocalPlayer.PlayerGui
        local namelabel = Instance.new("TextLabel")
        namelabel.Name = "Power"
        namelabel.Text = "Time: "
        namelabel.TextScaled = true
        namelabel.Position = UDim2.new(0, 0, 0, 50)
        namelabel.Size = UDim2.new(0, 200, 0, 50)
        namelabel.Parent = gui
        powerleft = true
        while task.wait(0.1) do
            if powerleft then
                game.Players.LocalPlayer.PlayerGui.ShowPower.Power.Text = "Power: " .. tostring(game.ReplicatedStorage.PowerValues.PowerLevel.Value)
            elseif powerleft == false then
                break
            end
        end
    else
        powerleft = false
        game.Players.LocalPlayer.PlayerGui.ShowPower:Destroy()
    end
end)

Visual:AddSwitch("FullBright", function(state)
    if state then
        local lighting = game:GetService("Lighting")
        local properties = {ClockTime = 14, GlobalShadows = false, Ambient = Color3.fromRGB(255, 255, 255), Brightness = 5, OutdoorAmbient = Color3.fromRGB(255, 255, 255)}
        for i, v in pairs(properties) do
            lighting[i] = v
            lightingconnects[i] = lighting:GetPropertyChangedSignal(i):Connect(function()
                if lighting[i] ~= v then
                    lighting[i] = v
                end
            end)
        end
    else
        for _, v in pairs(lightingconnects) do
            v:Disconnect()
        end
        lightingconnects = {}
    end
end)

Visual:AddSwitch("No Fog", function(state)
    if state then
        nofogconnect = game.Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
            if game.Lighting.FogEnd ~= 10000 then
                game.Lighting.FogEnd = 10000
            end
        end)
        game.Lighting.FogEnd = 10000
    else
        nofogconnect:Disconnect()
    end
end)
