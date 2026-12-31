local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

local nocliptable = {}
local noclip = false
local dragclip = false
local dragtable = {}
local drag = false
local dragconnect
local drag2connect
local tplocation = "TP Point"
local range = 10
local selectedinstance = nil
local oretable = {}
local ore = false
local oreconnect
local treetable = {}
local tree = false
local treeconnect
local playertable = {}
local player = false
local playerconnect
local seatable = {}
local sea = false
local seaconnect
local spottable = {}
local spot = false
local spotconnect
local oilpartholder = {}
local orecolor = Color3.fromRGB(255, 0, 0)
local treecolor = Color3.fromRGB(0, 0, 255)
local playercolor = Color3.fromRGB(0, 255, 0)
local seacolor = Color3.fromRGB(0, 255, 0)
local spotcolor = Color3.fromRGB(85,255,255)
local oilcolor = Color3.fromRGB(85,255,255)
local lightingconnects = {}
local showtime = false
local onleave
local antiafk
local antiragdoll

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

local FlySpeed = 100
local VehicleFlySpeed = 100


local FlyActive = false
local VehicleFlyActive = false

local FlyHeartbeat = nil
local VehicleFlyHeartbeat = nil

local FlyVelocityObject = nil
local VehicleVelocityObject = nil
local VehicleGyroObject = nil

local CurrentVehicleRoot = nil
local CurrentVehicleSeat = nil
local VehicleRotationOffset = nil

local MovementState = {
    W = false,
    A = false,
    S = false,
    D = false
}

local MovementVector = Vector3.zero


local function GetPlayerCharacter()
    local PlayerCharacter = LocalPlayer.Character

    if PlayerCharacter and PlayerCharacter.Parent then
        return PlayerCharacter
    end

    return nil
end

local function GetPlayerHumanoid(PlayerCharacter)
    if not PlayerCharacter then
        return nil
    end

    return PlayerCharacter:FindFirstChildOfClass("Humanoid")
end

local function GetPlayerRoot(PlayerCharacter)
    if not PlayerCharacter then
        return nil
    end

    return PlayerCharacter:FindFirstChild("HumanoidRootPart")
end

local function UpdateMovement()
    local NewVector = Vector3.zero

    if MovementState.W then
        NewVector += Vector3.new(0, 0, -1)
    end

    if MovementState.S then
        NewVector += Vector3.new(0, 0, 1)
    end

    if MovementState.A then
        NewVector += Vector3.new(-1, 0, 0)
    end

    if MovementState.D then
        NewVector += Vector3.new(1, 0, 0)
    end

    MovementVector = NewVector
end

local function ClearMovement()
    MovementState.W = false
    MovementState.A = false
    MovementState.S = false
    MovementState.D = false

    MovementVector = Vector3.zero
end

UIS.InputBegan:Connect(function(InputObject, GameProcessed)
    if GameProcessed then
        return
    end

    if InputObject.KeyCode == Enum.KeyCode.W then
        MovementState.W = true
    elseif InputObject.KeyCode == Enum.KeyCode.A then
        MovementState.A = true
    elseif InputObject.KeyCode == Enum.KeyCode.S then
        MovementState.S = true
    elseif InputObject.KeyCode == Enum.KeyCode.D then
        MovementState.D = true
    end

    UpdateMovement()
end)

UIS.InputEnded:Connect(function(InputObject)
    if InputObject.KeyCode == Enum.KeyCode.W then
        MovementState.W = false
    elseif InputObject.KeyCode == Enum.KeyCode.A then
        MovementState.A = false
    elseif InputObject.KeyCode == Enum.KeyCode.S then
        MovementState.S = false
    elseif InputObject.KeyCode == Enum.KeyCode.D then
        MovementState.D = false
    end

    UpdateMovement()
end)

UIS.TextBoxFocused:Connect(function()
    ClearMovement()
end)

UIS.WindowFocusReleased:Connect(function()
    ClearMovement()
end)


local function GetMovementDirection()
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return Vector3.zero
    end

    if MovementVector.Magnitude <= 0 then
        return Vector3.zero
    end

    local WorldDirection =
        CurrentCamera.CFrame:VectorToWorldSpace(MovementVector)

    if WorldDirection.Magnitude <= 0 then
        return Vector3.zero
    end

    return WorldDirection.Unit
end


local function RemoveFlyObject()
    if FlyVelocityObject then
        if FlyVelocityObject.Parent then
            FlyVelocityObject:Destroy()
        end

        FlyVelocityObject = nil
    end
end


function startFly()
    FlyActive = true

    if FlyHeartbeat then
        return
    end

    FlyHeartbeat = RunService.Heartbeat:Connect(function()
        if not FlyActive then
            return
        end

        local PlayerCharacter = GetPlayerCharacter()

        if not PlayerCharacter then
            RemoveFlyObject()
            return
        end

        local PlayerHumanoid =
            GetPlayerHumanoid(PlayerCharacter)

        local PlayerRoot =
            GetPlayerRoot(PlayerCharacter)

        if not PlayerHumanoid or not PlayerRoot then
            RemoveFlyObject()
            return
        end

        if not FlyVelocityObject
            or FlyVelocityObject.Parent ~= PlayerRoot then

            RemoveFlyObject()

            FlyVelocityObject = Instance.new("BodyVelocity")
            FlyVelocityObject.Name = "FlyVelocityObject"
            FlyVelocityObject.MaxForce = Vector3.new(
                math.huge,
                math.huge,
                math.huge
            )
            FlyVelocityObject.P = 10000
            FlyVelocityObject.Velocity = Vector3.zero
            FlyVelocityObject.Parent = PlayerRoot
        end

        local MovementDirection = GetMovementDirection()

        if MovementDirection.Magnitude > 0 then
            FlyVelocityObject.Velocity =
                MovementDirection * FlySpeed
        else
            FlyVelocityObject.Velocity =
                Vector3.zero
        end
    end)
end

function stopFly()
    FlyActive = false

    RemoveFlyObject()
    ClearMovement()

    if FlyHeartbeat then
        FlyHeartbeat:Disconnect()
        FlyHeartbeat = nil
    end
end


local function RemoveVehicleFlyObjects()
    if VehicleVelocityObject then
        if VehicleVelocityObject.Parent then
            VehicleVelocityObject:Destroy()
        end

        VehicleVelocityObject = nil
    end

    if VehicleGyroObject then
        if VehicleGyroObject.Parent then
            VehicleGyroObject:Destroy()
        end

        VehicleGyroObject = nil
    end

    CurrentVehicleRoot = nil
    CurrentVehicleSeat = nil
    VehicleRotationOffset = nil
end


local function CreateVehicleFlyObjects(NewRoot, NewSeat)
    RemoveVehicleFlyObjects()

    CurrentVehicleRoot = NewRoot
    CurrentVehicleSeat = NewSeat

    VehicleRotationOffset =
        NewSeat.CFrame:ToObjectSpace(NewRoot.CFrame)

    VehicleVelocityObject = Instance.new("BodyVelocity")
    VehicleVelocityObject.Name = "VehicleFlyVelocityObject"
    VehicleVelocityObject.MaxForce = Vector3.new(
        math.huge,
        math.huge,
        math.huge
    )
    VehicleVelocityObject.P = 10000
    VehicleVelocityObject.Velocity = Vector3.zero
    VehicleVelocityObject.Parent = NewRoot

    VehicleGyroObject = Instance.new("BodyGyro")
    VehicleGyroObject.Name = "VehicleFlyGyroObject"
    VehicleGyroObject.MaxTorque = Vector3.new(
        math.huge,
        math.huge,
        math.huge
    )
    VehicleGyroObject.P = 10000
    VehicleGyroObject.D = 500
    VehicleGyroObject.CFrame = NewRoot.CFrame
    VehicleGyroObject.Parent = NewRoot
end


function vflyOn()
    VehicleFlyActive = true

    if VehicleFlyHeartbeat then
        return
    end

    VehicleFlyHeartbeat = RunService.Heartbeat:Connect(function()
        if not VehicleFlyActive then
            return
        end

        local PlayerCharacter = GetPlayerCharacter()

        if not PlayerCharacter then
            RemoveVehicleFlyObjects()
            return
        end

        local PlayerHumanoid =
            GetPlayerHumanoid(PlayerCharacter)

        if not PlayerHumanoid then
            RemoveVehicleFlyObjects()
            return
        end

        local CurrentSeat = PlayerHumanoid.SeatPart

        if not CurrentSeat
            or not CurrentSeat:IsA("VehicleSeat") then

            RemoveVehicleFlyObjects()
            return
        end

        local VehicleRoot =
            CurrentSeat.AssemblyRootPart

        if not VehicleRoot
            or not VehicleRoot.Parent then

            RemoveVehicleFlyObjects()
            return
        end

        if not VehicleVelocityObject
            or not VehicleGyroObject
            or CurrentVehicleRoot ~= VehicleRoot
            or CurrentVehicleSeat ~= CurrentSeat
            or VehicleVelocityObject.Parent ~= VehicleRoot
            or VehicleGyroObject.Parent ~= VehicleRoot
            or not VehicleRotationOffset then

            CreateVehicleFlyObjects(
                VehicleRoot,
                CurrentSeat
            )
        end

        if not VehicleVelocityObject
            or not VehicleGyroObject
            or not VehicleRotationOffset then

            return
        end

        local MovementDirection = GetMovementDirection()

        if MovementDirection.Magnitude > 0 then
            VehicleVelocityObject.Velocity =
                MovementDirection * VehicleFlySpeed
        else
            VehicleVelocityObject.Velocity =
                Vector3.zero
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local CameraLook =
                CurrentCamera.CFrame.LookVector

            if CameraLook.Magnitude > 0 then

                local CameraCFrame = CFrame.lookAt(
                    VehicleRoot.Position,
                    VehicleRoot.Position + CameraLook
                )

                -- Apply the original vehicle/seat offset.
                local TargetCFrame =
                    CameraCFrame * VehicleRotationOffset

                VehicleGyroObject.CFrame =
                    CFrame.new(VehicleRoot.Position) *
                    (TargetCFrame - TargetCFrame.Position)
            end
        end
    end)
end

function vflyOff()
    VehicleFlyActive = false

    RemoveVehicleFlyObjects()
    ClearMovement()

    if VehicleFlyHeartbeat then
        VehicleFlyHeartbeat:Disconnect()
        VehicleFlyHeartbeat = nil
    end
end

LocalPlayer.CharacterAdded:Connect(function(NewCharacter)

    RemoveFlyObject()
    RemoveVehicleFlyObjects()
    ClearMovement()

    task.spawn(function()
        NewCharacter:WaitForChild(
            "HumanoidRootPart",
            10
        )
    end)
end)

LocalPlayer.CharacterRemoving:Connect(function()
    RemoveFlyObject()
    RemoveVehicleFlyObjects()
end)

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Refinery Caves 2", Duration = 4,})

local Window = library:AddWindow("Crystalline [Refinery Caves 2]", ui_options)

local Main = Window:AddTab("Main")

Main:AddSlider("WalkSpeed", function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end, {min = 16, max = 100})

Main:AddSlider("JumpPower", function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end, {min = 50, max = 100})

Main:AddSlider("HipHeight", function(s)
    game.Players.LocalPlayer.Character.Humanoid.HipHeight = s
end, {min = 0, max = 50})

Main:AddSlider("Field Of View", function(s)
    game.Workspace.Camera.FieldOfView = s
end, {min = 70, max = 120})

Main:AddSlider("Gravity", function(s)
    game.Workspace.Gravity = s
end, {min = 0, max = 1000})

Main:AddButton("Reset Gravity", function()
    game.Workspace.Gravity = 196.2
end)

Main:AddSlider("Max Camera Zoom", function(s)
    game.Players.LocalPlayer.CameraMaxZoomDistance = s
end, {min = 80, max = 200})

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

Main:AddSwitch("Fly", function(state)
    if state then
        startFly()
    else
        stopFly()
    end
end)

Main:AddSlider("Fly Speed", function(s)
    FlySpeed = s
end, {min = 100, max = 500})

Main:AddSwitch("Vehicle Fly", function(state)
    if state then
        vflyOn()
    else
        vflyOff()
    end
end)

Main:AddSlider("Vehicle Fly Speed", function(s)
    VehicleFlySpeed = s
end, {min = 100, max = 500})

Main:AddSwitch("Hard Dragger", function(state)
    if state then
        drag = true
        for _, v in pairs(game.workspace.Grab:GetDescendants()) do
            if v.Name == "_Grab" then
                table.insert(dragtable, v)
            end
        end
        for _, v in pairs(game.workspace.Vehicles:GetDescendants()) do
            if v.Name == "_Grab" then
                table.insert(dragtable, v)
            end
        end
        dragconnect = game.workspace.Grab.DescendantAdded:Connect(function(v)
            if v.Name == "_Grab" then
                table.insert(dragtable, v)
            end
        end)
        drag2connect = game.workspace.Vehicles.DescendantAdded:Connect(function(v)
            if v.Name == "_Grab" then
                table.insert(dragtable, v)
            end
        end)
        while task.wait(0.1) do
            if drag then
                xpcall(function()
                    for i = #dragtable, 1, -1 do
                        local v = dragtable[i]
                        if not v or not v.Parent then
                            table.remove(dragtable, i)
                        else
                            if dragclip then
                                v.P.Responsiveness = 200
                                v.P.MaxForce = 1000000
                                v.P.RigidityEnabled = false
                                v.R.Responsiveness = 200
                                v.R.MaxTorque = 1200000
                                v.R.RigidityEnabled = false
                                v.BGui.ImageLabel.ImageColor3 = Color3.new(1, 0, 0)
                            else
                                v.P.Responsiveness = 200
                                v.P.MaxForce = 1000000
                                v.P.RigidityEnabled = true
                                v.R.Responsiveness = 200
                                v.R.MaxTorque = 1200000
                                v.R.RigidityEnabled = true
                                v.BGui.ImageLabel.ImageColor3 = Color3.new(1, 0, 0)
                            end
                        end
                    end
                end, function(err)
                    warn("Hard Dragger Error")
                    warn(debug.traceback(err))
                end)
            elseif drag == false then
                break
            end
        end
    else
        drag = false
        dragconnect:Disconnect()
        drag2connect:Disconnect()
        dragtable = {}
    end
end)

Main:AddSwitch("Disable Object Noclip On Hard Dragger", function(state)
    if state then
        dragclip = true
    else
        dragclip = false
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

local Item = Window:AddTab("Item Teleports")

local ItemPointRow = Item:AddHorizontalAlignment()

ItemPointRow:AddButton("Create TP Point", function()
    local waitforclick
    game.StarterGui:SetCore("SendNotification", {Title = "Waiting", Text = "Click Where You Want The Point", Duration = 4,})
    waitforclick = game.UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local point = Instance.new("Part")
            point.Name = "TpPoint"
            point.Size = Vector3.new(1, 1, 1)
            point.Position = game.Players.LocalPlayer:GetMouse().Hit.Position + Vector3.new(0, 3, 0)
            point.Anchored = true
            point.Color = Color3.new(1, 1, 1)
            point.CanCollide = false
            point.Parent = game.workspace
            local highlight = Instance.new("Highlight")
            highlight.Name = "Highlight"
            highlight.FillColor = Color3.fromRGB(0, 255, 0)
            highlight.Parent = point

            local billboard = Instance.new("BillboardGui")
            billboard.Name = "ESPBillboard"
            billboard.Size = UDim2.new(0, 50, 0, 50)
            billboard.StudsOffset = Vector3.new(0, 0, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = point

            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1, 0, 0.25, 0)
            label.Position = UDim2.new(0, 0, 0, 0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(0, 1, 0)
            label.TextScaled = true
            label.Text = "TP Point"
            label.Parent = billboard
            game.StarterGui:SetCore("SendNotification", {Title = "Point Set", Text = "TP Point Has Been Set", Duration = 4,})
            waitforclick:Disconnect()
        end
    end)
end)

ItemPointRow:AddButton("TP To Point", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace.TpPoint.CFrame
end)

ItemPointRow:AddButton("Delete TP Point", function()
    game.workspace.TpPoint:Destroy()
end)

local tptodropdown = Item:AddDropdown("Where To TP Things To", function(currentOption)
    tplocation = currentOption
end)

for _, v in pairs({"TP Point", "Silvers Sellzone", "Tuckers Sellzone"}) do
    tptodropdown:Add(v)
end

Item:AddSlider("Range", function(s)
    range = s
end, {min = 10, max = 30})

Item:AddSwitch("Don't Return To Old Position", function(state)
    if state then
        noold = true
    else
        noold = false
    end
end)

local ItemTreeTPRow = Item:AddHorizontalAlignment()

ItemTreeTPRow:AddButton("Select A Tree", function()
    local waitforclick
    game.StarterGui:SetCore("SendNotification", {Title = "Waiting", Text = "Click One The Object To Select It", Duration = 4,})
    waitforclick = game.UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            if game.Players.LocalPlayer:GetMouse().Target.Parent.Name == "WoodPart" and game.Players.LocalPlayer:GetMouse().Target.Parent:GetAttribute("_Network") == game.Players.LocalPlayer.Name then
                selectedinstance = game.Players.LocalPlayer:GetMouse().Target
                game.StarterGui:SetCore("SendNotification", {Title = selectedinstance.Parent:GetAttribute("Tree") .. " Found", Text = selectedinstance.Parent:GetAttribute("_Network") .. " Is Owner", Duration = 4,})
                waitforclick:Disconnect()
            end
        end
    end)
end)

ItemTreeTPRow:AddButton("TP Selected Tree", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local old = hrp.CFrame
    if selectedinstance then
        local distance = (hrp.Position - selectedinstance.Position).Magnitude
        if distance <= range then
            hrp.CFrame = selectedinstance.CFrame
            game.ReplicatedStorage.Events.GrabHandler:InvokeServer(selectedinstance, "Grab", selectedinstance.Position, nil)
            if tplocation == "TP Point" then
                hrp.CFrame = game.workspace.TpPoint.CFrame
                selectedinstance.CFrame = game.workspace.TpPoint.CFrame
            elseif tplocation == "Silvers Sellzone" then
                hrp.CFrame = CFrame.new(943.082642, 29.9241428, -701.586121, 0.374673784, 2.47338772e-08, 0.927156687, -8.19141945e-08, 1, 6.42526077e-09, -0.927156687, -7.83546668e-08, 0.374673784)
                selectedinstance.CFrame = CFrame.new(943.082642, 29.9241428, -701.586121, 0.374673784, 2.47338772e-08, 0.927156687, -8.19141945e-08, 1, 6.42526077e-09, -0.927156687, -7.83546668e-08, 0.374673784)
            elseif tplocation == "Tuckers Sellzone" then
                hrp.CFrame = CFrame.new(1597.13538, 3.03214693, -1291.15503, -0.967363417, 9.06615316e-09, 0.253393054, -3.25229399e-09, 1, -4.81950977e-08, -0.253393054, -4.74462851e-08, -0.967363417)
                selectedinstance.CFrame = CFrame.new(1597.13538, 3.03214693, -1291.15503, -0.967363417, 9.06615316e-09, 0.253393054, -3.25229399e-09, 1, -4.81950977e-08, -0.253393054, -4.74462851e-08, -0.967363417)
            end
            task.wait(0.3)
            if not noold then
                hrp.CFrame = old
            end
        elseif distance > 10 then
            game.StarterGui:SetCore("SendNotification", {Title = "Warning", Text = "Object Is Too Far Away", Duration = 4,})
        end
    elseif selectedinstance == nil or selectedinstance.Parent == nil then
        game.StarterGui:SetCore("SendNotification", {Title = "Error", Text = "Object Does Not Exist", Duration = 4,})
    end
end)

Item:AddButton("TP All Nearby Items", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    local old = hrp.CFrame
    local objects = {}
    for _, v in pairs(game.workspace.Grab:GetChildren()) do
        if v:IsA("Model") then
            pcall(function()
                local distance = (hrp.Position - v.PrimaryPart.Position).Magnitude
                if distance <= range then
                    table.insert(objects, v)
                end
            end)
        end
    end
    game.StarterGui:SetCore("SendNotification", {Title = "Teleporting", Text = "Total:" .. tostring(#objects), Duration = 4,})
    for _, v in pairs(objects) do
        task.wait(0.01)
        pcall(function()
            game.ReplicatedStorage.Events.GrabHandler:InvokeServer(v.PrimaryPart, "Grab", v.PrimaryPart.Position, nil)
        end)
    end
    if tplocation == "TP Point" then
        hrp.CFrame = game.workspace.TpPoint.CFrame
        for _, v in pairs(objects) do
            v.PrimaryPart.CFrame = game.workspace.TpPoint.CFrame
        end
    elseif tplocation == "Silvers Sellzone" then
        hrp.CFrame = CFrame.new(943.082642, 29.9241428, -701.586121, 0.374673784, 2.47338772e-08, 0.927156687, -8.19141945e-08, 1, 6.42526077e-09, -0.927156687, -7.83546668e-08, 0.374673784)
        for _, v in pairs(objects) do
            v.PrimaryPart.CFrame = CFrame.new(943.082642, 29.9241428, -701.586121, 0.374673784, 2.47338772e-08, 0.927156687, -8.19141945e-08, 1, 6.42526077e-09, -0.927156687, -7.83546668e-08, 0.374673784)
        end
    elseif tplocation == "Tuckers Sellzone" then
        hrp.CFrame = CFrame.new(1597.13538, 3.03214693, -1291.15503, -0.967363417, 9.06615316e-09, 0.253393054, -3.25229399e-09, 1, -4.81950977e-08, -0.253393054, -4.74462851e-08, -0.967363417)
        for _, v in pairs(objects) do
            v.PrimaryPart.CFrame = CFrame.new(1597.13538, 3.03214693, -1291.15503, -0.967363417, 9.06615316e-09, 0.253393054, -3.25229399e-09, 1, -4.81950977e-08, -0.253393054, -4.74462851e-08, -0.967363417)
        end
    end
    task.wait(0.3)
    if not noold then
        hrp.CFrame = old
    end
    objects = {}
end)

Item:AddButton("Fix Grabbing For Nearby Items", function()
    local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
    for _, v in pairs(game.workspace.Grab:GetChildren()) do
        if v:IsA("Model") and v.PrimaryPart then
            pcall(function()
                local distance = (hrp.Position - v.PrimaryPart.Position).Magnitude
                if distance <= 10 then
                    game.ReplicatedStorage.Events.GrabHandler:InvokeServer(v.PrimaryPart, "Ungrab")
                end
            end)
        end
    end
    game.StarterGui:SetCore("SendNotification", {Title = "Finished", Text = "Fixed Nearby Objects", Duration = 4,})
end)

local Teleport = Window:AddTab("Teleport")

Teleport:AddLabel("Novabay Surface")

Teleport:AddButton("Teleport To Your Plot", function()
    for _, v in pairs(game.workspace.Plots:GetChildren()) do
        if v:GetAttribute("Owner") == game.Players.LocalPlayer.Name then
            local humanoid = game.Players.LocalPlayer.Character.Humanoid
            local seat = humanoid.SeatPart
            if seat and seat:IsA("VehicleSeat") then
                local car = seat.Parent
                car:PivotTo(v:GetPivot() + Vector3.new(0, 50, 0))
            else
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v:GetPivot() + Vector3.new(0, 50, 0)
            end
        end
    end
end)

local plottpdropdown = Teleport:AddDropdown("Teleport To A Plot", function(currentOption)
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(game.workspace.Plots[currentOption]:GetPivot() + Vector3.new(0, 50, 0))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace.Plots[currentOption]:GetPivot() + Vector3.new(0, 50, 0)
    end
end)

for _, v in pairs({"Plot1", "Plot2", "Plot3", "Plot4", "Plot5", "Plot6", "Plot7", "Plot8"}) do
    plottpdropdown:Add(v)
end

Teleport:AddButton("RCS", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1271.18115, 30.0803394, -672.174561, 0.81131804, 3.06424419e-09, 0.584605038, -2.51111185e-08, 1, 2.96077829e-08, -0.584605038, -3.87014154e-08, 0.81131804))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1271.18115, 30.0803394, -672.174561, 0.81131804, 3.06424419e-09, 0.584605038, -2.51111185e-08, 1, 2.96077829e-08, -0.584605038, -3.87014154e-08, 0.81131804)
    end
end)

Teleport:AddButton("Land Agency", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1361.15186, 30.0883808, -736.642883, 0.984713495, -6.50326655e-08, 0.174181849, 6.93757585e-08, 1, -1.88457179e-08, -0.174181849, 3.06416297e-08, 0.984713495))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1361.15186, 30.0883808, -736.642883, 0.984713495, -6.50326655e-08, 0.174181849, 6.93757585e-08, 1, -1.88457179e-08, -0.174181849, 3.06416297e-08, 0.984713495)
    end
end)

Teleport:AddButton("Silver's Sellzone", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(943.082642, 29.9241428, -701.586121, 0.374673784, 2.47338772e-08, 0.927156687, -8.19141945e-08, 1, 6.42526077e-09, -0.927156687, -7.83546668e-08, 0.374673784))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(943.082642, 29.9241428, -701.586121, 0.374673784, 2.47338772e-08, 0.927156687, -8.19141945e-08, 1, 6.42526077e-09, -0.927156687, -7.83546668e-08, 0.374673784)
    end
end)

Teleport:AddButton("Craig's Dealership", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(724.298767, 27.2801323, -578.419617, -0.763801217, -1.81496318e-10, 0.645451546, 1.09337694e-08, 1, 1.32197719e-08, -0.645451546, 1.71544965e-08, -0.763801217))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(724.298767, 27.2801323, -578.419617, -0.763801217, -1.81496318e-10, 0.645451546, 1.09337694e-08, 1, 1.32197719e-08, -0.645451546, 1.71544965e-08, -0.763801217)
    end
end)

Teleport:AddButton("Tucker's Sellzone", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1597.13538, 3.03214693, -1291.15503, -0.967363417, 9.06615316e-09, 0.253393054, -3.25229399e-09, 1, -4.81950977e-08, -0.253393054, -4.74462851e-08, -0.967363417))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1597.13538, 3.03214693, -1291.15503, -0.967363417, 9.06615316e-09, 0.253393054, -3.25229399e-09, 1, -4.81950977e-08, -0.253393054, -4.74462851e-08, -0.967363417)
    end
end)

Teleport:AddButton("Nautic Finds", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1811.14453, 3.07790494, -1378.85925, -0.477113724, 2.87448216e-08, -0.878841579, 2.98036973e-08, 1, 1.65275189e-08, 0.878841579, -1.83072224e-08, -0.477113724))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1811.14453, 3.07790494, -1378.85925, -0.477113724, 2.87448216e-08, -0.878841579, 2.98036973e-08, 1, 1.65275189e-08, 0.878841579, -1.83072224e-08, -0.477113724)
    end
end)

Teleport:AddButton("Coal's Furniture", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1192.03674, 101.316422, 541.095215, -0.291325986, -7.78698439e-09, 0.956623852, -4.28637463e-08, 1, -4.91346652e-09, -0.956623852, -4.24359037e-08, -0.291325986))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1192.03674, 101.316422, 541.095215, -0.291325986, -7.78698439e-09, 0.956623852, -4.28637463e-08, 1, -4.91346652e-09, -0.956623852, -4.24359037e-08, -0.291325986)
    end
end)

Teleport:AddButton("Marble Valley", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-597.256165, 78.8054352, -205.099518, 0.68529731, 3.96321447e-08, 0.728263438, 1.169842e-08, 1, -6.54283028e-08, -0.728263438, 5.33573719e-08, 0.68529731))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-597.256165, 78.8054352, -205.099518, 0.68529731, 3.96321447e-08, 0.728263438, 1.169842e-08, 1, -6.54283028e-08, -0.728263438, 5.33573719e-08, 0.68529731)
    end
end)

Teleport:AddButton("Jungle", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(267.584167, 213.789032, 3360.47266, -0.993389785, -1.30917777e-09, 0.11478997, -1.31624589e-09, 1, 1.42217713e-11, -0.11478997, -1.36964065e-10, -0.993389785))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(267.584167, 213.789032, 3360.47266, -0.993389785, -1.30917777e-09, 0.11478997, -1.31624589e-09, 1, 1.42217713e-11, -0.11478997, -1.36964065e-10, -0.993389785)
    end
end)

Teleport:AddButton("Stone Cradle", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(332.335632, -96.1293488, 3327.82251, -0.819238067, 9.33340871e-08, 0.573453546, 6.06714607e-08, 1, -7.60823866e-08, -0.573453546, -2.75373253e-08, -0.819238067))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(332.335632, -96.1293488, 3327.82251, -0.819238067, 9.33340871e-08, 0.573453546, 6.06714607e-08, 1, -7.60823866e-08, -0.573453546, -2.75373253e-08, -0.819238067)
    end
end)

Teleport:AddButton("Murk's Shack", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1051.97949, 263.394836, 3930.57715, 0.702562153, -9.01209418e-08, -0.711622417, 6.36717132e-08, 1, -6.37804618e-08, 0.711622417, -5.0047988e-10, 0.702562153))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1051.97949, 263.394836, 3930.57715, 0.702562153, -9.01209418e-08, -0.711622417, 6.36717132e-08, 1, -6.37804618e-08, 0.711622417, -5.0047988e-10, 0.702562153)
    end
end)

Teleport:AddButton("Lighthouse", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(73.4067993, 36.742939, 4526.00293, 0.531940281, -6.40811759e-09, 0.846781909, -1.55409885e-09, 1, 8.54388293e-09, -0.846781909, -5.86081805e-09, 0.531940281))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(73.4067993, 36.742939, 4526.00293, 0.531940281, -6.40811759e-09, 0.846781909, -1.55409885e-09, 1, 8.54388293e-09, -0.846781909, -5.86081805e-09, 0.5319402818)
    end
end)

Teleport:AddButton("Deadzone", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1351.36743, 126.499702, 3352.66479, 0.655124962, 7.46671844e-08, -0.755520582, -6.27956437e-11, 1, 9.87743434e-08, 0.755520582, -6.46620961e-08, 0.655124962))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1351.36743, 126.499702, 3352.66479, 0.655124962, 7.46671844e-08, -0.755520582, -6.27956437e-11, 1, 9.87743434e-08, 0.755520582, -6.46620961e-08, 0.655124962)
    end
end)

Teleport:AddButton("Swamp", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(740.906189, 2.45746231, 2104.48145, 0.28273347, 4.59551686e-08, -0.959198534, 5.97283423e-09, 1, 4.96705219e-08, 0.959198534, -1.97726528e-08, 0.28273347))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(740.906189, 2.45746231, 2104.48145, 0.28273347, 4.59551686e-08, -0.959198534, 5.97283423e-09, 1, 4.96705219e-08, 0.959198534, -1.97726528e-08, 0.28273347)
    end
end)

Teleport:AddButton("Dell's Shipyard", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-146.833786, 1.4900142, 3371.12988, 0.590224981, 4.95481878e-08, 0.807238758, -8.21575057e-08, 1, -1.30912436e-09, -0.807238758, -6.55480434e-08, 0.590224981))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-146.833786, 1.4900142, 3371.12988, 0.590224981, 4.95481878e-08, 0.807238758, -8.21575057e-08, 1, -1.30912436e-09, -0.807238758, -6.55480434e-08, 0.590224981)
    end
end)

Teleport:AddButton("Quarry", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-1244.17285, 63.8321648, 1182.64587, -0.29685986, 5.3240985e-08, -0.954921067, 1.12440219e-07, 1, 2.07996216e-08, 0.954921067, -1.0119696e-07, -0.29685986))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1244.17285, 63.8321648, 1182.64587, -0.29685986, 5.3240985e-08, -0.954921067, 1.12440219e-07, 1, 2.07996216e-08, 0.954921067, -1.0119696e-07, -0.29685986)
    end
end)

Teleport:AddLabel("Nova's Cave System")

Teleport:AddButton("Layer 1", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(1090.70959, -259.4599, -1.27028537, -0.943470776, 5.20665555e-09, 0.331455797, 1.56337547e-11, 1, -1.56639466e-08, -0.331455797, -1.47732937e-08, -0.943470776))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1090.70959, -259.4599, -1.27028537, -0.943470776, 5.20665555e-09, 0.331455797, 1.56337547e-11, 1, -1.56639466e-08, -0.331455797, -1.47732937e-08, -0.943470776)
    end
end)

Teleport:AddButton("Layer 2", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-202.812042, -542.75354, 1113.41064, -0.743081629, 4.2907633e-08, -0.669200778, -2.46761528e-10, 1, 6.43917346e-08, 0.669200778, 4.80134474e-08, -0.743081629))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-202.812042, -542.75354, 1113.41064, -0.743081629, 4.2907633e-08, -0.669200778, -2.46761528e-10, 1, 6.43917346e-08, 0.669200778, 4.80134474e-08, -0.743081629)
    end
end)

Teleport:AddButton("Wizard", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-611.555969, -490.884308, 1273.52441, 0.300665915, -6.58720651e-08, 0.95372951, 6.50896337e-10, 1, 6.88626756e-08, -0.95372951, -2.00838794e-08, 0.300665915))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-611.555969, -490.884308, 1273.52441, 0.300665915, -6.58720651e-08, 0.95372951, 6.50896337e-10, 1, 6.88626756e-08, -0.95372951, -2.00838794e-08, 0.300665915)
    end
end)

Teleport:AddButton("Lush Shop", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-637.9375, -543.008545, 963.513855, -0.208393127, -3.63316808e-08, -0.978045166, 9.21530869e-08, 1, -5.67823975e-08, 0.978045166, -1.01962939e-07, -0.208393127))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-637.9375, -543.008545, 963.513855, -0.208393127, -3.63316808e-08, -0.978045166, 9.21530869e-08, 1, -5.67823975e-08, 0.978045166, -1.01962939e-07, -0.208393127)
    end
end)

Teleport:AddButton("Overgrown Podium", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(32.9136276, -542.558655, 2356.78149, -0.946261704, -4.95140213e-08, -0.323401958, -1.89168308e-08, 1, -9.77537411e-08, 0.323401958, -8.6382876e-08, -0.946261704))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(32.9136276, -542.558655, 2356.78149, -0.946261704, -4.95140213e-08, -0.323401958, -1.89168308e-08, 1, -9.77537411e-08, 0.323401958, -8.6382876e-08, -0.946261704)
    end
end)

Teleport:AddButton("Layer 3", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-1861.79285, -649.085083, 2269.19727, -0.0303507987, -3.92086363e-08, 0.999539316, -3.36484091e-10, 1, 3.92164914e-08, -0.999539316, 8.53922766e-10, -0.0303507987))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1861.79285, -649.085083, 2269.19727, -0.0303507987, -3.92086363e-08, 0.999539316, -3.36484091e-10, 1, 3.92164914e-08, -0.999539316, 8.53922766e-10, -0.0303507987)
    end
end)

Teleport:AddButton("Layer 4", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4149.5498, -886.929626, 2652.33496, -0.960367441, -6.84009436e-08, 0.278737217, -6.84194674e-08, 1, 9.6618411e-09, -0.278737217, -9.79213421e-09, -0.960367441))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4149.5498, -886.929626, 2652.33496, -0.960367441, -6.84009436e-08, 0.278737217, -6.84194674e-08, 1, 9.6618411e-09, -0.278737217, -9.79213421e-09, -0.960367441)
    end
end)

Teleport:AddButton("Layer 4 Castle", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-3871.63672, -916.958496, 3786.55005, -0.962824643, -2.17193623e-08, 0.270127118, -7.4051596e-09, 1, 5.40097247e-08, -0.270127118, 5.00015602e-08, -0.962824643))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3871.63672, -916.958496, 3786.55005, -0.962824643, -2.17193623e-08, 0.270127118, -7.4051596e-09, 1, 5.40097247e-08, -0.270127118, 5.00015602e-08, -0.962824643)
    end
end)

Teleport:AddLabel("Frozen Castle")

Teleport:AddButton("Library", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-3829.67114, -917.058044, 3898.5249, 0.212273866, -6.76988279e-08, 0.977210224, -6.0877575e-08, 1, 8.25017423e-08, -0.977210224, -7.70031576e-08, 0.212273866))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3829.67114, -917.058044, 3898.5249, 0.212273866, -6.76988279e-08, 0.977210224, -6.0877575e-08, 1, 8.25017423e-08, -0.977210224, -7.70031576e-08, 0.212273866)
    end
end)

Teleport:AddButton("King's Quarter", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4003.12671, -916.934509, 3874.19385, 0.426732033, -1.10623475e-08, 0.904378116, 3.6440106e-08, 1, -4.96231989e-09, -0.904378116, 3.50732137e-08, 0.426732033))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4003.12671, -916.934509, 3874.19385, 0.426732033, -1.10623475e-08, 0.904378116, 3.6440106e-08, 1, -4.96231989e-09, -0.904378116, 3.50732137e-08, 0.426732033)
    end
end)

Teleport:AddButton("Dining Room", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4014.94287, -883.059326, 3880.34814, 0.393786371, -2.48266776e-08, 0.91920197, 1.05720686e-08, 1, 2.24798686e-08, -0.91920197, 8.65600425e-10, 0.393786371))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4014.94287, -883.059326, 3880.34814, 0.393786371, -2.48266776e-08, 0.91920197, 1.05720686e-08, 1, 2.24798686e-08, -0.91920197, 8.65600425e-10, 0.393786371)
    end
end)

Teleport:AddButton("Jail Cells", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-3933.77002, -942.687439, 3786.34131, -0.277041435, 7.34383505e-08, -0.960857987, -2.64564615e-09, 1, 7.71927873e-08, 0.960857987, 2.39276901e-08, -0.277041435))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3933.77002, -942.687439, 3786.34131, -0.277041435, 7.34383505e-08, -0.960857987, -2.64564615e-09, 1, 7.71927873e-08, 0.960857987, 2.39276901e-08, -0.277041435)
    end
end)

Teleport:AddButton("Wizard's Room", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4029.14014, -883.034424, 3809.58936, 0.931499243, -3.55527447e-08, -0.363743335, 4.41673471e-08, 1, 1.53655204e-08, 0.363743335, -3.03785477e-08, 0.931499243))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4029.14014, -883.034424, 3809.58936, 0.931499243, -3.55527447e-08, -0.363743335, 4.41673471e-08, 1, 1.53655204e-08, 0.363743335, -3.03785477e-08, 0.931499243)
    end
end)

Teleport:AddButton("Treasure Room", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4017.67725, -916.939758, 4071.76562, -0.913556159, -2.31228037e-09, 0.406712562, -2.24597194e-08, 1, -4.47636381e-08, -0.406712562, -5.00287491e-08, -0.913556159))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4017.67725, -916.939758, 4071.76562, -0.913556159, -2.31228037e-09, 0.406712562, -2.24597194e-08, 1, -4.47636381e-08, -0.406712562, -5.00287491e-08, -0.913556159)
    end
end)

Teleport:AddLabel("Ocean")

Teleport:AddButton("Oil Rig", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-2311.25024, 102.052567, 5369.77637, -0.82302916, 3.3572757e-08, 0.567999125, 6.41579634e-09, 1, -4.98105841e-08, -0.567999125, -3.73513949e-08, -0.82302916))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2311.25024, 102.052567, 5369.77637, -0.82302916, 3.3572757e-08, 0.567999125, 6.41579634e-09, 1, -4.98105841e-08, -0.567999125, -3.73513949e-08, -0.82302916)
    end
end)

Teleport:AddLabel("Rosewell")

Teleport:AddButton("Araw's Automation", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5404.97363, 12.405036, -1371.56787, -0.677505314, 1.98969605e-08, 0.735517859, -3.69166531e-10, 1, -2.73916836e-08, -0.735517859, -1.88295406e-08, -0.677505314))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5404.97363, 12.405036, -1371.56787, -0.677505314, 1.98969605e-08, 0.735517859, -3.69166531e-10, 1, -2.73916836e-08, -0.735517859, -1.88295406e-08, -0.677505314)
    end
end)

Teleport:AddButton("Vi's Logics", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5148.03809, 59.7154121, -2829.74927, 0.997086287, 1.01241229e-08, -0.0762815848, -5.65205616e-09, 1, 5.88416533e-08, 0.0762815848, -5.82390598e-08, 0.997086287))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5148.03809, 59.7154121, -2829.74927, 0.997086287, 1.01241229e-08, -0.0762815848, -5.65205616e-09, 1, 5.88416533e-08, 0.0762815848, -5.82390598e-08, 0.997086287)
    end
end)

Teleport:AddButton("Vi's Lab", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4498.48828, 129.565063, -1908.57251, 0.202024609, 6.31735162e-08, 0.979380429, -1.1013914e-07, 1, -4.1784272e-08, -0.979380429, -9.94266713e-08, 0.202024609))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4498.48828, 129.565063, -1908.57251, 0.202024609, 6.31735162e-08, 0.979380429, -1.1013914e-07, 1, -4.1784272e-08, -0.979380429, -9.94266713e-08, 0.202024609)
    end
end)

Teleport:AddButton("Vi's Lab Inside", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-4443.63086, -195.823303, -2021.24219, -0.0159949269, 4.715206e-08, -0.999872088, 3.92838722e-08, 1, 4.65296708e-08, 0.999872088, -3.85346084e-08, -0.0159949269))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4443.63086, -195.823303, -2021.24219, -0.0159949269, 4.715206e-08, -0.999872088, 3.92838722e-08, 1, 4.65296708e-08, 0.999872088, -3.85346084e-08, -0.0159949269)
    end
end)

Teleport:AddButton("Crash Site", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-6235.18115, -19.7800884, -2161.48682, 0.217048958, 7.77799443e-08, 0.976160705, -4.60883349e-08, 1, -6.94317208e-08, -0.976160705, -2.99195406e-08, 0.217048958))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6235.18115, -19.7800884, -2161.48682, 0.217048958, 7.77799443e-08, 0.976160705, -4.60883349e-08, 1, -6.94317208e-08, -0.976160705, -2.99195406e-08, 0.217048958)
    end
end)

Teleport:AddButton("The Aether", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-7246.10645, 772.545898, -2932.43579, -0.995813429, -1.02048938e-08, 0.0914093107, -1.77125177e-08, 1, -8.13206995e-08, -0.0914093107, -8.25993283e-08, -0.995813429))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7246.10645, 772.545898, -2932.43579, -0.995813429, -1.02048938e-08, 0.0914093107, -1.77125177e-08, 1, -8.13206995e-08, -0.0914093107, -8.25993283e-08, -0.995813429)
    end
end)

Teleport:AddButton("Meteor Spawn", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-7235.1499, 858.949524, -3396.89771, 0.769860864, -4.02060962e-08, 0.638211787, 1.06026761e-08, 1, 5.02082713e-08, -0.638211787, -3.1886632e-08, 0.769860864))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7235.1499, 858.949524, -3396.89771, 0.769860864, -4.02060962e-08, 0.638211787, 1.06026761e-08, 1, 5.02082713e-08, -0.638211787, -3.1886632e-08, 0.769860864)
    end
end)

Teleport:AddButton("Sarcophagus", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-6777.5874, 2.95113182, -4160.26074, -0.376405984, -1.0138701e-09, -0.926454842, 2.82990714e-10, 1, -1.20932986e-09, 0.926454842, -7.17377102e-10, -0.376405984))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6777.5874, 2.95113182, -4160.26074, -0.376405984, -1.0138701e-09, -0.926454842, 2.82990714e-10, 1, -1.20932986e-09, 0.926454842, -7.17377102e-10, -0.376405984)
    end
end)

Teleport:AddButton("Miners Hideout", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-7939.84229, 166.520874, -3195.15796, 0.177075282, -1.18355494e-07, -0.984197319, -2.92915314e-09, 1, -1.20782872e-07, 0.984197319, 2.42705251e-08, 0.177075282))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7939.84229, 166.520874, -3195.15796, 0.177075282, -1.18355494e-07, -0.984197319, -2.92915314e-09, 1, -1.20782872e-07, 0.984197319, 2.42705251e-08, 0.177075282)
    end
end)

Teleport:AddButton("Scorching Valley", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-7427.10205, -573.513672, -2902.70361, -0.237354517, -5.11855873e-08, -0.97142309, 5.49177148e-10, 1, -5.28255271e-08, 0.97142309, -1.30718609e-08, -0.237354517))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7427.10205, -573.513672, -2902.70361, -0.237354517, -5.11855873e-08, -0.97142309, 5.49177148e-10, 1, -5.28255271e-08, 0.97142309, -1.30718609e-08, -0.237354517)
    end
end)

Teleport:AddButton("Cursed Cave", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-7136.00391, -711.760071, -2555.74048, -0.848859131, 2.4583505e-08, -0.528619111, -3.90032433e-08, 1, 1.09136735e-07, 0.528619111, 1.13259574e-07, -0.848859131))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7136.00391, -711.760071, -2555.74048, -0.848859131, 2.4583505e-08, -0.528619111, -3.90032433e-08, 1, 1.09136735e-07, 0.528619111, 1.13259574e-07, -0.848859131)
    end
end)

Teleport:AddLabel("Rosewell Mines")

Teleport:AddButton("Rosewell Mines", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5567.48242, 12.1550512, -1719.29468, 0.828729749, -1.1890207e-08, 0.559648991, -1.54248525e-08, 1, 4.40869954e-08, -0.559648991, -4.51687079e-08, 0.828729749))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5567.48242, 12.1550512, -1719.29468, 0.828729749, -1.1890207e-08, 0.559648991, -1.54248525e-08, 1, 4.40869954e-08, -0.559648991, -4.51687079e-08, 0.828729749)
    end
end)

Teleport:AddButton("Salt Cave", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5591.62695, -101.447861, -1500.83508, 0.186986253, -1.19104598e-07, 0.982362509, -1.77396302e-08, 1, 1.24619646e-07, -0.982362509, -4.07289065e-08, 0.186986253))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5591.62695, -101.447861, -1500.83508, 0.186986253, -1.19104598e-07, 0.982362509, -1.77396302e-08, 1, 1.24619646e-07, -0.982362509, -4.07289065e-08, 0.186986253)
    end
end)

Teleport:AddButton("Crystalized Abyss", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-6636.28564, -592.950684, 837.279419, -0.999454379, -2.67363376e-08, 0.0330290608, -2.24679013e-08, 1, 1.29603876e-07, -0.0330290608, 1.28791072e-07, -0.999454379))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6636.28564, -592.950684, 837.279419, -0.999454379, -2.67363376e-08, 0.0330290608, -2.24679013e-08, 1, 1.29603876e-07, -0.0330290608, 1.28791072e-07, -0.999454379)
    end
end)

Teleport:AddLabel("Sakura")

Teleport:AddButton("Wise Man", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5689.49561, 33.8852921, 4484.38818, -0.353633016, 3.6987668e-08, 0.935384274, -9.82026336e-08, 1, -7.66694157e-08, -0.935384274, -1.18970036e-07, -0.353633016))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5689.49561, 33.8852921, 4484.38818, -0.353633016, 3.6987668e-08, 0.935384274, -9.82026336e-08, 1, -7.66694157e-08, -0.935384274, -1.18970036e-07, -0.353633016)
    end
end)

Teleport:AddButton("Lunar Palace", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-6238.42285, 125.116753, 4841.55957, -0.20284602, 8.37969552e-08, -0.979210675, 1.44558436e-08, 1, 8.25814581e-08, 0.979210675, 2.59600408e-09, -0.20284602))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6238.42285, 125.116753, 4841.55957, -0.20284602, 8.37969552e-08, -0.979210675, 1.44558436e-08, 1, 8.25814581e-08, 0.979210675, 2.59600408e-09, -0.20284602)
    end
end)

Teleport:AddLabel("Sakura Cave")

Teleport:AddButton("Spore Cave", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5578.68262, -138.856171, 4953.22998, -0.989535689, 4.6880837e-09, -0.144288123, 7.41458983e-09, 1, -1.83585289e-08, 0.144288123, -1.9236257e-08, -0.989535689))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5578.68262, -138.856171, 4953.22998, -0.989535689, 4.6880837e-09, -0.144288123, 7.41458983e-09, 1, -1.83585289e-08, 0.144288123, -1.9236257e-08, -0.989535689)
    end
end)

Teleport:AddButton("Spore Axe Pedestal", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5720.22119, -192.427841, 5486.27979, -0.989061952, 1.48734571e-08, 0.147500634, -3.0506031e-10, 1, -1.0288214e-07, -0.147500634, -1.01801803e-07, -0.989061952))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5720.22119, -192.427841, 5486.27979, -0.989061952, 1.48734571e-08, 0.147500634, -3.0506031e-10, 1, -1.0288214e-07, -0.147500634, -1.01801803e-07, -0.989061952)
    end
end)

Teleport:AddButton("Odd River", function()
    local humanoid = game.Players.LocalPlayer.Character.Humanoid
    local seat = humanoid.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        local car = seat.Parent
        car:PivotTo(CFrame.new(-5316.9502, -172.695877, 5537.38037, -0.655549467, -2.29837127e-08, -0.755152285, -1.47029118e-08, 1, -1.76722335e-08, 0.755152285, -4.82086038e-10, -0.655549467))
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-5316.9502, -172.695877, 5537.38037, -0.655549467, -2.29837127e-08, -0.755152285, -1.47029118e-08, 1, -1.76722335e-08, 0.755152285, -4.82086038e-10, -0.655549467)
    end
end)

Teleport:AddLabel("Extra Point For Quality Of Life")

local ExtraPointRow = Teleport:AddHorizontalAlignment()

ExtraPointRow:AddButton("Create Extra TP Point", "Makes Things Easier", function()
    local waitforclick
    game.StarterGui:SetCore("SendNotification", {Title = "Waiting", Text = "Click Where You Want The Point", Duration = 4,})
    waitforclick = game.UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local point = Instance.new("Part")
            point.Name = "ExtraTpPoint"
            point.Size = Vector3.new(1, 1, 1)
            point.Position = game.Players.LocalPlayer:GetMouse().Hit.Position + Vector3.new(0, 3, 0)
            point.Anchored = true
            point.Color = Color3.new(1, 1, 1)
            point.CanCollide = false
            point.Parent = game.workspace
            local highlight = Instance.new("Highlight")
            highlight.Name = "Highlight"
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
            highlight.Parent = point

            local billboard = Instance.new("BillboardGui")
            billboard.Name = "ESPBillboard"
            billboard.Size = UDim2.new(0, 50, 0, 50)
            billboard.StudsOffset = Vector3.new(0, 0, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = point

            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1, 0, 0.25, 0)
            label.Position = UDim2.new(0, 0, 0, 0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1, 0, 0)
            label.TextScaled = true
            label.Text = "Extra TP Point"
            label.Parent = billboard
            game.StarterGui:SetCore("SendNotification", {Title = "Extra Point Set", Text = "Extra TP Point Has Been Set", Duration = 4,})
            waitforclick:Disconnect()
        end
    end)
end)

ExtraPointRow:AddButton("TP To Extra TP Point", "Makes Things Easier", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.workspace.ExtraTpPoint.CFrame
end)

ExtraPointRow:AddButton("Delete Extra TP Point", "Makes Things Easier", function()
    game.workspace.ExtraTpPoint:Destroy()
end)

local ESP = Window:AddTab("ESP")

ESP:AddSwitch("Ore ESP", function(state)
    if state then
        ore = true
        for _, v in pairs(game.workspace.WorldSpawn.Ores:GetChildren()) do
            if v.Name ~= "_Decoration" and v.Name ~= "Null" and v.Name ~= "Tall Grass" and v.Name ~= "Bush" and v.Name ~= "Flower Grass" then
                table.insert(oretable, v)
            end
        end
        oreconnect = game.workspace.WorldSpawn.Ores.ChildAdded:Connect(function(v)
            if v.Name ~= "_Decoration" and v.Name ~= "Null" and v.Name ~= "Tall Grass" and v.Name ~= "Bush" and v.Name ~= "Flower Grass" then
                table.insert(oretable, v)
            end
        end)
        while task.wait(0.1) do
            if ore then
                xpcall(function()
                    for i = #oretable, 1, -1 do
                        local v = oretable[i]
                        if not v or not v.Parent then
                            table.remove(oretable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local textLabel = Instance.new("TextLabel")
                                textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                                textLabel.Position = UDim2.new(0, 0, 0, 0)
                                textLabel.BackgroundTransparency = 0
                                textLabel.TextColor3 = orecolor
                                textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                textLabel.AutomaticSize = "XY"
                                textLabel.BorderSizePixel = 0
                                textLabel.Text = v.Name
                                textLabel.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.TextLabel.TextColor3 = orecolor
                            end
                        end
                    end
                end, function(err)
                    warn("Ore ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif ore == false then
                break
            end
        end
    else
        ore = false
        oreconnect:Disconnect()
        oretable = {}
        for _, v in pairs(game.workspace.WorldSpawn.Ores:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Tree ESP", function(state)
    if state then
        tree = true
        for _, v in pairs(game.workspace.WorldSpawn.Trees:GetChildren()) do
            if v.Name ~= "_Decoration" then
                table.insert(treetable, v)
            end
        end
        treeconnect = game.workspace.WorldSpawn.Trees.ChildAdded:Connect(function(v)
            if v.Name ~= "_Decoration" then
                table.insert(treetable, v)
            end
        end)
        while task.wait(0.1) do
            if tree then
                xpcall(function()
                    for i = #treetable, 1, -1 do
                        local v = treetable[i]
                        if not v or not v.Parent then
                            table.remove(treetable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local textLabel = Instance.new("TextLabel")
                                textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                                textLabel.Position = UDim2.new(0, 0, 0, 0)
                                textLabel.BackgroundTransparency = 0
                                textLabel.TextColor3 = treecolor
                                textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                textLabel.AutomaticSize = "XY"
                                textLabel.BorderSizePixel = 0
                                textLabel.Text = v.Name
                                textLabel.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.TextLabel.TextColor3 = treecolor
                            end
                        end
                    end
                end, function(err)
                    warn("Tree ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif tree == false then
                break
            end
        end
    else
        tree = false
        treeconnect:Disconnect()
        treetable = {}
        for _, v in pairs(game.workspace.WorldSpawn.Trees:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Player ESP", function(state)
    if state then
        player = true
        for _, v in pairs(game.workspace.Live:GetChildren()) do
            table.insert(playertable, v)
        end
        playerconnect = game.workspace.Live.ChildAdded:Connect(function(v)
            table.insert(playertable, v)
        end)
        while task.wait(0.1) do
            if player then
                xpcall(function()
                    for i = #playertable, 1, -1 do
                        local v = playertable[i]
                        if not v or not v.Parent then
                            table.remove(playertable, i)
                        else
                            if v.Name ~= game.Players.LocalPlayer.Name then
                                if v:FindFirstChild("HumanoidRootPart") then
                                    if not v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                                        local billboard = Instance.new("BillboardGui")
                                        billboard.Name = "ESPBillboard"
                                        billboard.Size = UDim2.new(0, 50, 0, 50)
                                        billboard.StudsOffset = Vector3.new(0, 1, 0)
                                        billboard.AlwaysOnTop = true
                                        billboard.Parent = v.HumanoidRootPart

                                        local textLabel = Instance.new("TextLabel")
                                        textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                                        textLabel.Position = UDim2.new(0, 0, 0, 0)
                                        textLabel.BackgroundTransparency = 0
                                        textLabel.TextColor3 = playercolor
                                        textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                        textLabel.AutomaticSize = "XY"
                                        textLabel.BorderSizePixel = 0
                                        textLabel.Text = v.Name
                                        textLabel.Parent = billboard
                                    elseif v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                                        v.HumanoidRootPart.ESPBillboard.TextLabel.TextColor3 = playercolor
                                    end
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Player ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif player == false then
                break
            end
        end
    else
        player = false
        playerconnect:Disconnect()
        playertable = {}
        for _, v in pairs(game.workspace.Live:GetChildren()) do
            if v:FindFirstChild("HumanoidRootPart") then
                if v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                    v.HumanoidRootPart.ESPBillboard:Destroy()
                end
            end
        end
    end
end)

ESP:AddSwitch("Sea Monster ESP", function(state)
    if state then
        sea = true
        for _, v in pairs(game.workspace.BigFish:GetChildren()) do
            table.insert(seatable, v)
        end
        seaconnect = game.workspace.BigFish.ChildAdded:Connect(function(v)
            table.insert(seatable, v)
        end)
        while task.wait(0.1) do
            if sea then
                xpcall(function()
                    for i = #seatable, 1, -1 do
                        local v = seatable[i]
                        if not v or not v.Parent then
                            table.remove(seatable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local textLabel = Instance.new("TextLabel")
                                textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                                textLabel.Position = UDim2.new(0, 0, 0, 0)
                                textLabel.BackgroundTransparency = 0
                                textLabel.TextColor3 = seacolor
                                textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                textLabel.AutomaticSize = "XY"
                                textLabel.BorderSizePixel = 0
                                textLabel.Text = v.Name
                                textLabel.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.TextLabel.TextColor3 = seacolor
                            end
                        end
                    end
                end, function(err)
                    warn("Sea Monster ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif sea == false then
                break
            end
        end
    else
        sea = false
        seaconnect:Disconnect()
        seatable = {}
        for _, v in pairs(game.workspace.BigFish:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Fishing Hotspot ESP", function(state)
    if state then
        spot = true
        for _, v in pairs(game.workspace.MouseIgnore.FishHotspots:GetChildren()) do
            table.insert(spottable, v)
        end
        spotconnect = game.workspace.MouseIgnore.FishHotspots.ChildAdded:Connect(function(v)
            table.insert(spottable, v)
        end)
        while task.wait(0.1) do
            if spot then
                xpcall(function()
                    for i = #spottable, 1, -1 do
                        local v = spottable[i]
                        if not v or not v.Parent then
                            table.remove(spottable, i)
                        else
                            if not v:FindFirstChild("ESPBillboard") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local textLabel = Instance.new("TextLabel")
                                textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                                textLabel.Position = UDim2.new(0, 0, 0, 0)
                                textLabel.BackgroundTransparency = 0
                                textLabel.TextColor3 = spotcolor
                                textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                textLabel.AutomaticSize = "XY"
                                textLabel.BorderSizePixel = 0
                                textLabel.Text = v.Name .. " Luck:" .. tostring(v:GetAttribute("Luck"))
                                textLabel.Parent = billboard
                            elseif v:FindFirstChild("ESPBillboard") then
                                v.ESPBillboard.TextLabel.TextColor3 = spotcolor
                            end
                        end
                    end
                end, function(err)
                    warn("Fishing Hotspot ESP Error")
                    warn(debug.traceback(err))
                end)
            elseif spot == false then
                break
            end
        end
    else
        spot = false
        spotconnect:Disconnect()
        spottable = {}
        for _, v in pairs(workspace.MouseIgnore.FishHotspots:GetChildren()) do
            if v:FindFirstChild("ESPBillboard") then
                v.ESPBillboard:Destroy()
            end
        end
    end
end)

ESP:AddSwitch("Oil Spot ESP", function(state)
    if state then
        oil = true
        while task.wait(0.1) do
            if oil then
                local oilspots = game:GetService("ReplicatedStorage").Events.OilUpdates.OilUpdatesRPC:InvokeServer()
                local currentIDs = {}
                for _, oilspot in pairs(oilspots) do
                    currentIDs[oilspot.id] = true
                    if not oilpartholder[oilspot.id] then
                        local part = Instance.new("Part")
                        part.Name = "OilESP_" .. oilspot.id
                        part.Size = Vector3.new(1, 1, 1)
                        part.Transparency = 1
                        part.Anchored = true
                        part.CanCollide = false
                        part.CanTouch = false
                        part.CanQuery = false
                        part.Position = oilspot.pos + Vector3.new(0, 260, 0)
                        part.Parent = workspace
                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = "ESPBillboard"
                        billboard.Size = UDim2.new(0, 50, 0, 50)
                        billboard.StudsOffset = Vector3.new(0, 1, 0)
                        billboard.AlwaysOnTop = true
                        billboard.Parent = part

                        local textLabel = Instance.new("TextLabel")
                        textLabel.Size = UDim2.new(1, 0, 0.4, 0)
                        textLabel.Position = UDim2.new(0, 0, 0, 0)
                        textLabel.BackgroundTransparency = 0
                        textLabel.TextColor3 = oilcolor
                        textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                        textLabel.AutomaticSize = "XY"
                        textLabel.BorderSizePixel = 0
                        textLabel.Text = "Oil Spot" .. tostring(oilspot.amount) .. "/" .. tostring(oilspot.max)
                        textLabel.Parent = billboard
                        part:SetAttribute("SpotID", oilspot.id)
                        oilpartholder[oilspot.id] = part
                    elseif oilpartholder[oilspot.id] then
                        if game.workspace:FindFirstChild("OilESP_" .. oilspot.id) then
                            local part = game.workspace["OilESP_" .. oilspot.id]
                            if part:FindFirstChild("ESPBillboard") then
                                part.ESPBillboard.TextLabel.Text = "Oil Spot" .. tostring(oilspot.amount) .. "/" .. tostring(oilspot.max)
                            end
                        end
                    end
                end
                for id, part in pairs(oilpartholder) do
                    if not currentIDs[id] then
                        if part then
                            part:Destroy()
                        end
                        oilpartholder[id] = nil
                    end
                end
                for _, v in pairs(game.workspace:GetChildren()) do
                    if string.find(string.lower(v.Name), "oilesp") then
                        if v:FindFirstChild("ESPBillboard") then
                            v.ESPBillboard.TextLabel.TextColor3 = oilcolor
                        end
                    end
                end
            elseif oil == false then
                break
            end
        end
    else
        oil = false
        for _, v in pairs(oilpartholder) do
            if v then
                v:Destroy()
            end
        end
        oilpartholder = {}
    end
end)

local ESPCustom = Window:AddTab("ESP Customization")

ESPCustom:AddLabel("Ore Color")

ESPCustom:AddColorPicker(function(color)
    orecolor = color
end)

ESPCustom:AddLabel("Tree Color")

ESPCustom:AddColorPicker(function(color)
    treecolor = color
end)

ESPCustom:AddLabel("Player Color")

ESPCustom:AddColorPicker(function(color)
    playercolor = color
end)

ESPCustom:AddLabel("Sea Creature Color")

ESPCustom:AddColorPicker(function(color)
    seacolor = color
end)

ESPCustom:AddLabel("Fishing Hotspot Color")

ESPCustom:AddColorPicker(function(color)
    spotcolor = color
end)

ESPCustom:AddLabel("Oil Spot Color")

ESPCustom:AddColorPicker(function(color)
    oilcolor = color
end)

local Mods = Window:AddTab("Machine Mods")

Mods:AddLabel("Make Them More Efficient")

Mods:AddButton("Mod Polisher", function()
    for _, v in pairs(game.workspace.Plots:GetDescendants()) do
        if v:IsA("Model") and v.Name == "Polisher" then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance <= 10 then
                for _, v2 in pairs(v:GetDescendants()) do
                    if v2.Name == "InsideHitbox" then
                        v2.Transparency = 0.5
                    else
                        v2:Destroy()
                    end
                end
            end
        end
    end
end)

Mods:AddButton("Mod Sawmill", function()
    for _, v in pairs(game.workspace.Plots:GetDescendants()) do
        if v:IsA("Model") and string.find(string.lower(v.Name), "sawmill") then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance <= 10 then
                for _, v2 in pairs(v:GetDescendants()) do
                    if v2.Name == "Hitbox" then
                        if v2.Parent ~= v then
                            v2.Transparency = 0.5
                        end
                    else
                        v2:Destroy()
                    end
                end
            end
        end
    end
end)

Mods:AddButton("Mod Furnace", function()
    for _, v in pairs(game.workspace.Plots:GetDescendants()) do
        if v:IsA("Model") and string.find(string.lower(v.Name), "furnace") then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance <= 10 then
                for _, v2 in pairs(v:GetDescendants()) do
                    if v2.Name == "Hitbox" then
                        if v2.Parent ~= v then
                            v2.Transparency = 0.5
                        end
                    else
                        v2:Destroy()
                    end
                end
            end
        end
    end
end)

Mods:AddButton("Mod Packager", function()
    for _, v in pairs(game.workspace.Plots:GetDescendants()) do
        if v:IsA("Model") and v.Name == "Packager" then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance <= 10 then
                for _, v2 in pairs(v:GetDescendants()) do
                    if v2.Name == "Hitbox" then
                        if v2.Parent.Name == "Packager" then
                            v2.Transparency = 0.5
                        end
                    elseif v2.Name == "PanelHitbox" or (v2.Name == "Interact" and v2:IsA("RemoteEvent")) then
                        if v2.Name == "PanelHitbox" then
                            v2.Transparency = 0.5
                        end
                    else
                        v2:Destroy()
                    end
                end
            end
        end
    end
end)

Mods:AddButton("Mod Industrial Packager", function()
    for _, v in pairs(game.workspace.Plots:GetDescendants()) do
        if v:IsA("Model") and v.Name == "Industrial Packager" then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance <= 10 then
                for _, v2 in pairs(v:GetDescendants()) do
                    if v2.Name == "InsideHitbox" or v2.Name == "WoodHitbox" then
                        v2.Transparency = 0.5
                    elseif v2.Name == "Screen" or v2:IsDescendantOf(v.Screen) or v2.Name == "PanelHitbox" or (v2.Name == "Interact" and v2:IsA("RemoteEvent")) then
                        if v2.Name == "PanelHitbox" then
                            v2.Transparency = 0.5
                        end
                    else
                        v2:Destroy()
                    end
                end
            end
        end
    end
end)

Mods:AddButton("Mod Side Material Storage", function()
    for _, v in pairs(game.workspace.Plots:GetDescendants()) do
        if v:IsA("Model") and v.Name == "Side Material Storage" then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v:GetPivot().Position).Magnitude
            if distance <= 10 then
                for _, v2 in pairs(v:GetDescendants()) do
                    if v2:IsDescendantOf(v.ScriptingParts) then
                        if v2.Name == "ItemInput" or v2.Name == "ItemOutput" then
                            v2.Transparency = 0.5
                        end
                    else
                        if v2.Name ~= "ScriptingParts" then
                            v2:Destroy()
                        end
                    end
                end
            end
        end
    end
end)

local Visual = Window:AddTab("Visuals")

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

Visual:AddSwitch("Show Current Time", function(state)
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
                game.Players.LocalPlayer.PlayerGui.ShowTime.Time.Text = "Time: " .. tostring(game.Lighting.TimeOfDay)
            elseif showtime == false then
                break
            end
        end
    else
        showtime = false
        game.Players.LocalPlayer.PlayerGui.ShowTime:Destroy()
    end
end)

local Misc = Window:AddTab("Miscellaneous")

Misc:AddSwitch("Toggle Crystalized Abyss Bridge", function(state)
    if state then
        workspace.Map.Structures.LightBridge.Bridge.Transparency = 0.5
        workspace.Map.Structures.LightBridge.Bridge.CanCollide = true
    else
        workspace.Map.Structures.LightBridge.Bridge.Transparency = 1
        workspace.Map.Structures.LightBridge.Bridge.CanCollide = false
    end
end)

Misc:AddSwitch("Anti Crash", function(state)
    if state then
        onleave = game.Players.PlayerRemoving:Connect(function(player)
            game.StarterGui:SetCore("SendNotification", {Title = "Alert", Text = player.Name .. " Teleporting", Duration = 4,})
            local humanoid = game.Players.LocalPlayer.Character.Humanoid
            local seat = humanoid.SeatPart
            if seat and seat:IsA("VehicleSeat") then
                local car = seat.Parent
                old = car:GetPivot()
                car:PivotTo(CFrame.new(-2311.25024, 102.052567, 5369.77637, -0.82302916, 3.3572757e-08, 0.567999125, 6.41579634e-09, 1, -4.98105841e-08, -0.567999125, -3.73513949e-08, -0.82302916))
                task.wait(2)
                car:PivotTo(old)
            else
                old = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2311.25024, 102.052567, 5369.77637, -0.82302916, 3.3572757e-08, 0.567999125, 6.41579634e-09, 1, -4.98105841e-08, -0.567999125, -3.73513949e-08, -0.82302916)
                task.wait(2)
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = old
            end
        end)
    else
        onleave:Disconnect()
    end
end)

Misc:AddSwitch("Anti AFK", function(state)
    if state then
        antiafk = game.Players.LocalPlayer.Idled:Connect(function()
            game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.F13, false, game)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.F13, false, game)
        end)
    else
        antiafk:Disconnect()
    end
end)

Misc:AddSwitch("Anti Ragdoll", function(state)
    if state then
        game.Players.LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        game.Players.LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        antiragdoll = game.Players.LocalPlayer.Character.Humanoid.StateChanged:Connect(function(_, newState)
            if newState == Enum.HumanoidStateType.Ragdoll
                or newState == Enum.HumanoidStateType.FallingDown then
                game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end)
    else
        antiragdoll:Disconnect()
    end
end)

local Remove = Window:AddTab("Remover")

Remove:AddButton("Remove Stone Cradle And Deadzone Walls", function()
    game.workspace.Map.Novabay.Terrain.Model:Destroy()
end)

Remove:AddButton("Remove Sarcophagus Gate", function()
    game.workspace.Map.Structures.Checkpoint.Gate:Destroy()
end)

Remove:AddSwitch("Remove Meteor Crater", function(state)
    if game.workspace.Map:FindFirstChild("CraterSolar") then
        game.workspace.Map.CraterSolar:Destroy()
    elseif game.workspace.Map:FindFirstChild("CraterLunar") then
        game.workspace.Map.CraterLunar:Destroy()
    end
end)
