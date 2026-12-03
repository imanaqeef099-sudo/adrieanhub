-- ==========================================
-- ADRIEAN HUB | STEAL AN EGG
-- ==========================================

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "AdrieanHub",
    SubTitle = "Premium Steal An Egg",
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 400),
    Acrylic = true, 
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})

local Tabs = {
    Main = Window:AddTab({ Title = "Steal", Icon = "hand" }),
    Farm = Window:AddTab({ Title = "Farm", Icon = "activity" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
}

-- ==========================================
-- TAB 1: STEAL (AUTO STEAL & TELEPORT)
-- ==========================================
local StealGroup = Tabs.Main:AddGroup("Auto Steal")

StealGroup:AddParagraph({
    Title = "Adriean Auto Steal",
    Content = "Tekan butang di bawah untuk aktifkan auto steal."
})

local AutoSteal = Tabs.Main:AddToggle("AutoSteal", {
    Title = "Auto Steal Egg",
    Default = false,
    Tooltip = "Automatik curi telur orang",
    Flag = "autosteal"
})

AutoSteal:OnChanged(function(Value)
    _G.AdrieanAutoSteal = Value
    if Value then
        Fluent:Notify({
            Title = "AdrieanHub",
            Content = "Auto Steal diaktifkan!",
            Duration = 3
        })
        
        -- LOGIK STEAL (TELEPORT + FIRE REMOTE)
        task.spawn(function()
            while _G.AdrieanAutoSteal do
                task.wait(0.1) 
                
                local player = game.Players.LocalPlayer
                local char = player.Character
                
                if char and char:FindFirstChild("HumanoidRootPart") then
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("BasePart") and obj.Name:lower():find("egg") then
                            
                            -- Teleport ke telur
                            char.HumanoidRootPart.CFrame = obj.CFrame
                            
                            -- Trigger Remote Event
                            local remote = game:GetService("ReplicatedStorage"):FindFirstChild("StealEgg") 
                                        or game:GetService("ReplicatedStorage"):FindFirstChild("GrabEgg")
                                        or game:GetService("ReplicatedStorage"):FindFirstChild("Claim")
                                        or game:GetService("ReplicatedStorage"):FindFirstChild("Collect")
                            
                            if remote and remote:IsA("RemoteEvent") then
                                remote:FireServer(obj)
                            end
                        end
                    end
                end
            end
        end)
    else
        Fluent:Notify({
            Title = "AdrieanHub",
            Content = "Auto Steal dimatikan.",
            Duration = 3
        })
    end
end)

local AutoHatch = Tabs.Main:AddToggle("AutoHatch", {
    Title = "Auto Hatch Egg",
    Default = false,
    Tooltip = "Automatik buka telur",
    Flag = "autohatch"
})

AutoHatch:OnChanged(function(Value)
    _G.AdrieanAutoHatch = Value
    if Value then
        task.spawn(function()
            while _G.AdrieanAutoHatch do
                task.wait(1)
                -- TAMBAH KOD HATCH KAT SINI (Kalau perlu)
            end
        end)
    end
end)

-- ==========================================
-- TAB 2: FARM (PLAYER)
-- ==========================================
local PlayerGroup = Tabs.Farm:AddGroup("Adriean Player Mods")

local SpeedToggle = Tabs.Farm:AddToggle("SpeedHack", {
    Title = "Speed Hack",
    Default = false,
    Tooltip = "Lari lebih laju",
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

local FlyToggle = Tabs.Farm:AddToggle("FlyHack", {
    Title = "Fly",
    Default = false,
    Tooltip = "Terbang",
    Flag = "flyhack"
})

FlyToggle:OnChanged(function(Value)
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        if Value then
            local bv = Instance.new("BodyVelocity")
            bv.MaxVelocity = math.huge
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = hrp
            
            _G.AdrieanFlyConnection = game:GetService("RunService").RenderStepped:Connect(function()
                if not Value then return end
                local UIS = game:GetService("UserInputService")
                local dir = Vector3.new()
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir += workspace.CurrentCamera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= workspace.CurrentCamera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
                bv.Velocity = dir * 50
            end)
        else
            if _G.AdrieanFlyConnection then _G.AdrieanFlyConnection:Disconnect() end
            local bv = hrp:FindFirstChildOfClass("BodyVelocity")
            if bv then bv:Destroy() end
        end
    end
end)

-- ==========================================
-- TAB 3: SETTINGS (SAVE CONFIG)
-- ==========================================
InterfaceManager:SetLibrary(Fluent)
SaveManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
InterfaceManager:SetFolder("AdrieanHub")
SaveManager:SetFolder("AdrieanHub/StealAnEgg")
SaveManager:BuildConfigSection(Tabs.Settings)
InterfaceManager:BuildInterfaceSection(Tabs.Settings)

-- Notifikasi Mula
Fluent:Notify({
    Title = "AdrieanHub",
    Content = "Script berjaya dimuatkan!",
    Duration = 5
})

Fluent:SelectTab(Tabs.Main)
