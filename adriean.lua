local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

local Window = Fluent:CreateWindow({
    Title = "AdrieanHub",
    SubTitle = "Premium Steal An Egg",
    TabWidth = 140, -- Dikecilkan sikit untuk phone
    Size = UDim2.fromOffset(450, 350), -- Saiz skrin dikecilkan
    Acrylic = true, 
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})

local Tabs = {
    Steal = Window:AddTab({ Title = "Steal", Icon = "hand" }),
    Farm = Window:AddTab({ Title = "Farm", Icon = "activity" })
}

-- TAB STEAL
local AutoSteal = Tabs.Steal:AddToggle("AutoSteal", {
    Title = "Auto Steal Egg",
    Default = false,
    Flag = "autosteal"
})

AutoSteal:OnChanged(function(Value)
    _G.AdrieanAutoSteal = Value
    if Value then
        Fluent:Notify({ Title = "AdrieanHub", Content = "Auto Steal ON", Duration = 3 })
        
        task.spawn(function()
            while _G.AdrieanAutoSteal do
                task.wait(0.1) 
                local player = game.Players.LocalPlayer
                local char = player.Character
                
                if char and char:FindFirstChild("HumanoidRootPart") then
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("BasePart") and obj.Name:lower():find("egg") then
                            char.HumanoidRootPart.CFrame = obj.CFrame
                            
                            -- Cari Remote Event
                            for _, v in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                                if v:IsA("RemoteEvent") and (v.Name:lower():find("steal") or v.Name:lower():find("grab") or v.Name:lower():find("egg")) then
                                    v:FireServer(obj)
                                end
                            end
                        end
                    end
                end
            end
        end)
    else
        Fluent:Notify({ Title = "AdrieanHub", Content = "Auto Steal OFF", Duration = 3 })
    end
end)

-- TAB FARM
local SpeedToggle = Tabs.Farm:AddToggle("SpeedHack", {
    Title = "Speed Hack",
    Default = false,
    Flag = "speedhack"
})

SpeedToggle:OnChanged(function(Value)
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        if Value then
            player.Character.Humanoid.WalkSpeed = 100
        else
            player.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

Fluent:Notify({
    Title = "AdrieanHub",
    Content = "Script dimuatkan!",
    Duration = 5
})

Fluent:SelectTab(Tabs.Steal)
