local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local suspensionchoices = {"Stiffness", "MaxLength", "MinLength", "FreeLength", "Damping"}
local axises = {"X", "Y", "Z"}
local choice = "Stiffness"
local choice2 = "Stiffness"
local amount = "1"
local choice3 = "Y"
local amount2 = "1"
local amount3 = "1"
local amount4 = "1"
local garbagetable = {}
local garbage = false
local garbageconnect

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Greenville", Duration = 4,})

local Window = library:AddWindow("Crystalline [Greenville]", ui_options)

local Checks = Window:AddTab("Checks")

Checks:AddLabel("Check Suspension")

local suspensiondropdown = Checks:AddDropdown("Suspension Part", function(currentOption)
    choice = currentOption
end)

for _, v in pairs(suspensionchoices) do
    suspensiondropdown:Add(v)
end

Checks:AddButton("Check Car Suspension", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    local found = false
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("SpringConstraint") and not found then
            found = true
            game.StarterGui:SetCore("SendNotification", {Title = choice .. " Is", Text = tostring(v[choice]), Duration = 4,})
        end
    end
end)

Checks:AddLabel("")
Checks:AddLabel("Menu Based Stuff")

Checks:AddButton("Return To Script Hub", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/cooolchillX-HUB/main/HUB.lua"))()
end)

Checks:AddButton("Close UI", function()
    game.CoreGui.imgui:Destroy()
end)

Checks:AddKeybind("UI Toggle", function()
    game.CoreGui.imgui.Visible = not game.CoreGui.imgui.Visible
end, {standard = Enum.KeyCode.RightShift})

local Modifiers = Window:AddTab("Modifiers")

Modifiers:AddLabel("Modify Suspension")

local suspensionmoddropdown = Modifiers:AddDropdown("Suspension Part", function(currentOption)
    choice2 = currentOption
end)

for _, v in pairs(suspensionchoices) do
    suspensionmoddropdown:Add(v)
end

Modifiers:AddTextBox("Amount", function(txt)
    amount = txt
end, {clear = false})

Modifiers:AddButton("Mod Car Suspension", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("SpringConstraint") then
            v[choice2] = amount
        end
    end
end)

Modifiers:AddLabel("")
Modifiers:AddLabel("Modify Velocity")

local axisdropdown = Modifiers:AddDropdown("Choose Axis", function(currentOption)
    choice3 = currentOption
end)

for _, v in pairs(axises) do
    axisdropdown:Add(v)
end

Modifiers:AddTextBox("Amount", function(txt)
    amount2 = txt
end, {clear = false})

Modifiers:AddButton("Modify Car Linear Velocity", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("Part") and v.Name == "#Weight" then
            local vel = v.AssemblyLinearVelocity
            if choice3 == "X" then
                v.AssemblyLinearVelocity = Vector3.new(tonumber(amount2), vel.Y, vel.Z)
            elseif choice3 == "Y" then
                v.AssemblyLinearVelocity = Vector3.new(vel.X, tonumber(amount2), vel.Z)
            elseif choice3 == "Z" then
                v.AssemblyLinearVelocity = Vector3.new(vel.X, vel.Y, tonumber(amount2))
            end
        end
    end
end)

Modifiers:AddButton("Modify Car Angular Velocity", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("Part") and v.Name == "#Weight" then
            local vel = v.AssemblyAngularVelocity
            if choice3 == "X" then
                v.AssemblyAngularVelocity = Vector3.new(tonumber(amount2), vel.Y, vel.Z)
            elseif choice3 == "Y" then
                v.AssemblyAngularVelocity = Vector3.new(vel.X, tonumber(amount2), vel.Z)
            elseif choice3 == "Z" then
                v.AssemblyAngularVelocity = Vector3.new(vel.X, vel.Y, tonumber(amount2))
            end
        end
    end
end)

Modifiers:AddLabel("")
Modifiers:AddLabel("Speed Booster")

Modifiers:AddTextBox("Amount", function(txt)
    amount3 = txt
end, {clear = false})

Modifiers:AddButton("Speed Boost", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("Part") and v.Name == "#Weight" then
            local vel = v.AssemblyLinearVelocity
            local vel2 = v.AssemblyAngularVelocity
            v.AssemblyLinearVelocity = Vector3.new(-vel.X, -vel.Y, -vel.Z)
            v.AssemblyAngularVelocity = Vector3.new(-vel2.X, -vel2.Y, -vel2.Z)
            v.AssemblyLinearVelocity = Vector3.new(hrp.CFrame.LookVector.X * tonumber(amount3), v.AssemblyLinearVelocity.Y, hrp.CFrame.LookVector.Z * tonumber(amount3))
        end
    end
end)

Modifiers:AddButton("Stop Movement", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("Part") and v.Name == "#Weight" then
            local vel = v.AssemblyLinearVelocity
            local vel2 = v.AssemblyAngularVelocity
            v.AssemblyLinearVelocity = Vector3.new(-vel.X, -vel.Y, -vel.Z)
            v.AssemblyAngularVelocity = Vector3.new(-vel2.X, -vel2.Y, -vel2.Z)
        end
    end
end)

Modifiers:AddLabel("")
Modifiers:AddLabel("Car Weight")

Modifiers:AddTextBox("Amount", function(txt)
    amount4 = txt
end, {clear = false})

Modifiers:AddButton("Change Car Weight", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("Part") and v.Name == "#Weight" then
            v.Size = Vector3.new(tonumber(amount4), tonumber(amount4), tonumber(amount4))
        end
    end
end)

local Troll = Window:AddTab("Troll")

Troll:AddLabel("You Must Be Driver Or Have Nobody In The Car")

Troll:AddButton("Fling Closest Car Damping Method", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("SpringConstraint") then
            v.Damping = 1000000
        end
    end
end)

Troll:AddButton("Fling Closest Car Velocity Method", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local far = math.huge
    local farobj = nil
    for _, v in pairs(workspace._SessionVehicles:GetChildren()) do
        for _, v2 in pairs(v:GetChildren()) do
            if v2:IsA("Model") then
                local pos = v2:GetPivot().Position
                local dist = (pos - hrp.Position).Magnitude
                if dist and dist < far then
                    far = dist
                    farobj = v2
                end
            end
        end
    end
    for _, v in pairs(farobj:GetDescendants()) do
        if v:IsA("Part") and v.Name == "#Weight" then
            v.AssemblyLinearVelocity = Vector3.new(1000000, 1000000, 1000000)
        end
    end
end)

local Extra = Window:AddTab("Extra")

Extra:AddSwitch("Remove Map Garbage", function(state)
    if state then
        garbage = true
        for _, v in pairs(game.workspace:GetDescendants()) do
            if string.find(string.lower(v.Name), "tree") then
                table.insert(garbagetable, v)
            elseif v.Name == "PowerlineSystem" or v.Name == "PowerlinesSystem" then
                table.insert(garbagetable, v)
            elseif string.find(string.lower(v.Name), "sign") then
                table.insert(garbagetable, v)
            end
        end
        garbageconnect = game.workspace.DescendantAdded:Connect(function(v)
            if string.find(string.lower(v.Name), "tree") then
                table.insert(garbagetable, v)
            elseif v.Name == "PowerlineSystem" or v.Name == "PowerlinesSystem" then
                table.insert(garbagetable, v)
            elseif string.find(string.lower(v.Name), "sign") then
                table.insert(garbagetable, v)
            end
        end)
        while task.wait(0.1) do
            if garbage then
                xpcall(function()
                    for i = #garbagetable, 1, -1 do
                        local v = garbagetable[i]
                        if not v or not v.Parent then
                            table.remove(garbagetable, i)
                        else
                            v:Destroy()
                        end
                    end
                end, function(err)
                    warn("Garbage Error")
                    warn(debug.traceback(err))
                end)
            elseif garbage == false then
                break
            end
        end
    else
        garbage = false
        garbageconnect:Disconnect()
        garbagetable = {}
    end
end)