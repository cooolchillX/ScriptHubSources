local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()

game.StarterGui:SetCore("SendNotification", {Title = "Loaded", Text = "Brook Haven", Duration = 4,})

local Window = library:AddWindow("Crystalline [Brook Haven]", ui_options)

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

local Troll = Window:AddTab("Troll")

Troll:AddButton("Kill Player Your Holding", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4.80150032, -308.765106, 86.7627106, 0.501104712, 0.133183151, -0.85507679, -1.59719937e-09, 0.988086402, 0.153900161, 0.865386665, -0.0771200955, 0.495134741)
end)

Troll:AddButton("Fake IP Logger", function()
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("Cracking IP Address...")
    wait(3)
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("Getting [Testing] IP...")
    wait(2)
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("Loading... Please Wait!")
    wait(1)
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("Data Has Been Successfully Stolen")
    wait(2)
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("Successfully Got The IP...")
    wait(1)
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("IP: Successfully Logged")
    wait(2)
    game.TextChatService.TextChannels.RBXGeneral:SendAsync("Leaked IP: Copied Country, (Saved Notes) Pinned: Street")
end)
