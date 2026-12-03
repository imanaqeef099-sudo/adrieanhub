-- ==========================================
-- ADRIEAN HUB (LIGHTWEIGHT UI)
-- ==========================================

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer

-- Buat UI (Gui)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AdrieanHub"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 250, 0, 250)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

-- Header
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "AdrieanHub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14

-- Butang Auto Steal
local StealBtn = Instance.new("TextButton")
StealBtn.Parent = MainFrame
StealBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
StealBtn.Position = UDim2.new(0, 10, 0, 40)
StealBtn.Size = UDim2.new(1, -20, 0, 40)
StealBtn.Font = Enum.Font.Gotham
StealBtn.Text = "Auto Steal: OFF"
StealBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StealBtn.TextSize = 14

-- Butang Speed
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Parent = MainFrame
SpeedBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SpeedBtn.Position = UDim2.new(0, 10, 0, 90)
SpeedBtn.Size = UDim2.new(1, -20, 0, 40)
SpeedBtn.Font = Enum.Font.Gotham
SpeedBtn.Text = "Speed Hack: OFF"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.TextSize = 14

-- Butang Fly
local FlyBtn = Instance.new("TextButton")
FlyBtn.Parent = MainFrame
FlyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
FlyBtn.Position = UDim2.new(0, 10, 0, 140)
FlyBtn.Size = UDim2.new(1, -20, 0, 40)
FlyBtn.Font = Enum.Font.Gotham
FlyBtn.Text = "Fly: OFF"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.TextSize = 14

-- ==========================================
-- LOGIK AUTO STEAL
-- ==========================================
local autoSteal = false
StealBtn.MouseButton1Click:Connect(function()
    autoSteal = not autoSteal
    StealBtn.Text = autoSteal and "Auto Steal: ON" or "Auto Steal: OFF"
    StealBtn.BackgroundColor3 = autoSteal and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(40, 40, 40)
    
    if autoSteal then
        task.spawn(function()
            while autoSteal do
                task.wait(0.1)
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

-- ==========================================
-- LOGIK SPEED HACK
-- ==========================================
local speedOn = false
SpeedBtn.MouseButton1Click:Connect(function()
    speedOn = not speedOn
    SpeedBtn.Text = speedOn and "Speed Hack: ON" or "Speed Hack: OFF"
    SpeedBtn.BackgroundColor3 = speedOn and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(40, 40, 40)
    
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = speedOn and 100 or 16
    end
end)

-- ==========================================
-- LOGIK FLY
-- ==========================================
local flyOn = false
local bv
FlyBtn.MouseButton1Click:Connect(function()
    flyOn = not flyOn
    FlyBtn.Text = flyOn and "Fly: ON" or "Fly: OFF"
    FlyBtn.BackgroundColor3 = flyOn and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(40, 40, 40)
    
    if flyOn then
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bv.Parent = player.Character.HumanoidRootPart
        
        RunService.RenderStepped:Connect(function()
            if flyOn and bv then
                local dir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += workspace.Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= workspace.Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
                bv.Velocity = dir * 50
            end
        end)
    else
        if bv then bv:Destroy() end
    end
end)
