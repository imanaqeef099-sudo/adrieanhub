-- ==========================================
-- ADRIEAN HUB (KAVO UI)
-- ==========================================

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("AdrieanHub", "DarkTheme")

local StealTab = Window:NewTab("Steal")
local StealSection = StealTab:NewSection("Auto Steal")

StealSection:NewToggle("Auto Steal Egg", "Automatik curi telur", function(state)
    _G.AdrieanAutoSteal = state
    if state then
        task.spawn(function()
            while _G.AdrieanAutoSteal do
                task.wait(0.1)
                local player = game.Players.LocalPlayer
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("BasePart") and obj.Name:lower():find("egg") then
                            char.HumanoidRootPart.CFrame = obj.CFrame
                            for _, v in pairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                                if v:IsA("RemoteEvent") and (v.Name:lower():find("steal") or v.Name:lower():find("grab")) then
                                    v:FireServer(obj)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)

local FarmTab = Window:NewTab("Farm")
local FarmSection = FarmTab:NewSection("Player Mods")

FarmSection:NewToggle("Speed Hack", "Lari laju", function(state)
    if game.Players.LocalPlayer.Character then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = state and 100 or 16
    end
end)

local FlyTab = Window:NewTab("Fly")
local FlySection = FlyTab:NewSection("Fly Mods")

local flying = false
local bv
FlySection:NewToggle("Fly", "Terbang", function(state)
    flying = state
    if flying then
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bv.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
        
        game:GetService("RunService").RenderStepped:Connect(function()
            if flying and bv then
                local dir = Vector3.new()
                local UIS = game:GetService("UserInputService")
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir += workspace.Camera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= workspace.Camera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
                bv.Velocity = dir * 50
            end
        end)
    else
        if bv then bv:Destroy() end
    end
end)
