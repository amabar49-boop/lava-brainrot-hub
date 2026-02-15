-- Lava Brainrot Hub Script
-- Compatible dengan: Survive LAVA for Brainrots & Save Brainrots from LAVA
-- Created by: AI Assistant

local LavaBrainrotHub = {
    Version = "1.0.0",
    GameName = "Lava Brainrot Hub",
    Enabled = true
}

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

-- Configuration
local Config = {
    AutoFarm = false,
    AutoCollect = false,
    AutoUpgrade = false,
    InfiniteJump = false,
    GodMode = false,
    RemoveLava = false,
    WalkSpeed = 16,
    JumpPower = 50,
    AutoSteal = false,
    AntiAFK = true,
    ESP = false,
    NoClip = false,
    Fly = false,
    FlySpeed = 50
}

-- UI Library (Gunakan library favorit Anda, contoh menggunakan OrionLib)
local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

-- Main Window
local Window = OrionLib:MakeWindow({
    Name = "🔥 Lava Brainrot Hub v1.0",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "LavaBrainrotHub",
    IntroEnabled = true,
    IntroText = "Lava Brainrot Hub"
})

-- Tabs
local MainTab = Window:MakeTab({
    Name = "Main",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local FarmTab = Window:MakeTab({
    Name = "Auto Farm",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local PlayerTab = Window:MakeTab({
    Name = "Player",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local TeleportTab = Window:MakeTab({
    Name = "Teleport",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local MiscTab = Window:MakeTab({
    Name = "Misc",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- ==================== MAIN FEATURES ====================

MainTab:AddToggle({
    Name = "God Mode (Lava Immune)",
    Default = false,
    Callback = function(Value)
        Config.GodMode = Value
        if Value then
            -- Anti-Lava
            spawn(function()
                while Config.GodMode do
                    wait()
                    local lava = Workspace:FindFirstChild("Lava") or Workspace:FindFirstChild("LavaFolder")
                    if lava then
                        for _, part in pairs(lava:GetDescendants()) do
                            if part:IsA("BasePart") and part.CanTouch then
                                part.CanTouch = false
                                part.CanQuery = false
                            end
                        end
                    end
                end
            end)
        end
    end
})

MainTab:AddToggle({
    Name = "Remove Lava",
    Default = false,
    Callback = function(Value)
        Config.RemoveLava = Value
        local lava = Workspace:FindFirstChild("Lava") or Workspace:FindFirstChild("LavaFolder")
        if lava then
            lava.Parent = Value and ReplicatedStorage or Workspace
        end
    end
})

MainTab:AddToggle({
    Name = "Anti AFK",
    Default = true,
    Callback = function(Value)
        Config.AntiAFK = Value
        if Value then
            LocalPlayer.Idled:Connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end
})

-- ==================== AUTO FARM ====================

FarmTab:AddToggle({
    Name = "Auto Farm Brainrots",
    Default = false,
    Callback = function(Value)
        Config.AutoFarm = Value
        if Value then
            spawn(function()
                while Config.AutoFarm do
                    wait(1)
                    -- Cari brainrot di map
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and obj:FindFirstChild("HumanoidRootPart") then
                            if obj.Name:lower():find("brainrot") or obj.Name:lower():find("celestial") then
                                local brainrotHRP = obj:FindFirstChild("HumanoidRootPart")
                                if brainrotHRP and (brainrotHRP.Position - HumanoidRootPart.Position).Magnitude < 50 then
                                    -- Teleport ke brainrot
                                    HumanoidRootPart.CFrame = brainrotHRP.CFrame
                                    wait(0.5)
                                    -- Interact/Collect
                                    local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                                    if prompt then
                                        fireproximityprompt(prompt)
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
})

FarmTab:AddToggle({
    Name = "Auto Collect Cash",
    Default = false,
    Callback = function(Value)
        Config.AutoCollect = Value
        if Value then
            spawn(function()
                while Config.AutoCollect do
                    wait(2)
                    -- Cari cash collector di base
                    local base = Workspace:FindFirstChild(LocalPlayer.Name .. "Base") or Workspace:FindFirstChild("Base")
                    if base then
                        for _, button in pairs(base:GetDescendants()) do
                            if button:IsA("ProximityPrompt") and button.ActionText:lower():find("collect") then
                                fireproximityprompt(button)
                            end
                        end
                    end
                end
            end)
        end
    end
})

FarmTab:AddToggle({
    Name = "Auto Upgrade Brainrots",
    Default = false,
    Callback = function(Value)
        Config.AutoUpgrade = Value
        if Value then
            spawn(function()
                while Config.AutoUpgrade do
                    wait(5)
                    local base = Workspace:FindFirstChild(LocalPlayer.Name .. "Base") or Workspace:FindFirstChild("Base")
                    if base then
                        for _, plaque in pairs(base:GetDescendants()) do
                            if plaque.Name:lower():find("upgrade") or plaque.Name:lower():find("level") then
                                local prompt = plaque:FindFirstChildWhichIsA("ProximityPrompt")
                                if prompt then
                                    fireproximityprompt(prompt)
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
})

FarmTab:AddDropdown({
    Name = "Farm Rarity",
    Default = "All",
    Options = {"All", "Common", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Celestial", "Godly"},
    Callback = function(Value)
        Config.FarmRarity = Value
    end
})

-- ==================== PLAYER MODS ====================

PlayerTab:AddSlider({
    Name = "WalkSpeed",
    Min = 16,
    Max = 500,
    Default = 16,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Speed",
    Callback = function(Value)
        Config.WalkSpeed = Value
        Humanoid.WalkSpeed = Value
    end
})

PlayerTab:AddSlider({
    Name = "JumpPower",
    Min = 50,
    Max = 500,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Power",
    Callback = function(Value)
        Config.JumpPower = Value
        Humanoid.JumpPower = Value
    end
})

PlayerTab:AddToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(Value)
        Config.InfiniteJump = Value
        if Value then
            UserInputService.JumpRequest:Connect(function()
                if Config.InfiniteJump then
                    Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
    end
})

PlayerTab:AddToggle({
    Name = "Fly",
    Default = false,
    Callback = function(Value)
        Config.Fly = Value
        if Value then
            -- Fly Script
            local flyPart = Instance.new("Part")
            flyPart.Size = Vector3.new(1, 1, 1)
            flyPart.Transparency = 1
            flyPart.Anchored = true
            flyPart.CanCollide = false
            flyPart.Parent = Workspace
            flyPart.CFrame = HumanoidRootPart.CFrame
            
            local bodyGyro = Instance.new("BodyGyro")
            bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            bodyGyro.P = 9e9
            bodyGyro.CFrame = HumanoidRootPart.CFrame
            bodyGyro.Parent = flyPart
            
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            bodyVelocity.Parent = flyPart
            
            spawn(function()
                while Config.Fly and flyPart.Parent do
                    RunService.RenderStepped:Wait()
                    flyPart.CFrame = HumanoidRootPart.CFrame
                    local moveDir = Vector3.new(0, 0, 0)
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        moveDir = moveDir + Workspace.CurrentCamera.CFrame.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        moveDir = moveDir - Workspace.CurrentCamera.CFrame.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        moveDir = moveDir - Workspace.CurrentCamera.CFrame.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        moveDir = moveDir + Workspace.CurrentCamera.CFrame.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        moveDir = moveDir + Vector3.new(0, 1, 0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        moveDir = moveDir - Vector3.new(0, 1, 0)
                    end
                    
                    bodyVelocity.Velocity = moveDir * Config.FlySpeed
                    bodyGyro.CFrame = Workspace.CurrentCamera.CFrame
                end
                flyPart:Destroy()
            end)
        end
    end
})

PlayerTab:AddSlider({
    Name = "Fly Speed",
    Min = 10,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Speed",
    Callback = function(Value)
        Config.FlySpeed = Value
    end
})

-- ==================== TELEPORT ====================

local Zones = {
    ["Base/Spawn"] = CFrame.new(0, 10, 0),
    ["Common Zone"] = CFrame.new(50, 10, 0),
    ["Rare Zone"] = CFrame.new(100, 10, 0),
    ["Epic Zone"] = CFrame.new(150, 10, 0),
    ["Legendary Zone"] = CFrame.new(200, 10, 0),
    ["Mythic Zone"] = CFrame.new(250, 10, 0),
    ["Secret Zone"] = CFrame.new(300, 10, 0),
    ["Celestial Zone"] = CFrame.new(350, 10, 0),
    ["Godly Zone"] = CFrame.new(400, 10, 0),
    ["End Zone"] = CFrame.new(500, 10, 0)
}

TeleportTab:AddDropdown({
    Name = "Teleport to Zone",
    Default = "Base/Spawn",
    Options = {"Base/Spawn", "Common Zone", "Rare Zone", "Epic Zone", "Legendary Zone", "Mythic Zone", "Secret Zone", "Celestial Zone", "Godly Zone", "End Zone"},
    Callback = function(Value)
        if Zones[Value] then
            HumanoidRootPart.CFrame = Zones[Value]
        end
    end
})

TeleportTab:AddButton({
    Name = "TP to Safe Place (High Ground)",
    Callback = function()
        -- Cari tempat tinggi untuk aman dari lava
        for _, part in pairs(Workspace:GetDescendants()) do
            if part:IsA("BasePart") and part.Position.Y > 100 then
                HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0, 5, 0)
                break
            end
        end
    end
})

TeleportTab:AddButton({
    Name = "TP to Lucky Block Machine",
    Callback = function()
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj.Name:lower():find("lucky") or obj.Name:lower():find("block") then
                if obj:IsA("BasePart") or obj:IsA("Model") then
                    local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
                    if part then
                        HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0, 5, 0)
                        break
                    end
                end
            end
        end
    end
})

-- ==================== MISC ====================

MiscTab:AddToggle({
    Name = "ESP (Brainrots)",
    Default = false,
    Callback = function(Value)
        Config.ESP = Value
        if Value then
            -- ESP Logic
            spawn(function()
                while Config.ESP do
                    wait(1)
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and obj:FindFirstChild("HumanoidRootPart") then
                            if obj.Name:lower():find("brainrot") and not obj:FindFirstChild("ESPHighlight") then
                                local highlight = Instance.new("Highlight")
                                highlight.Name = "ESPHighlight"
                                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                highlight.FillTransparency = 0.5
                                highlight.Parent = obj
                                
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPGui"
                                billboard.Size = UDim2.new(0, 100, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 3, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = obj
                                
                                local text = Instance.new("TextLabel")
                                text.Size = UDim2.new(1, 0, 1, 0)
                                text.BackgroundTransparency = 1
                                text.Text = obj.Name
                                text.TextColor3 = Color3.fromRGB(255, 255, 255)
                                text.TextStrokeTransparency = 0
                                text.Parent = billboard
                            end
                        end
                    end
                end
                -- Cleanup ESP
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj:FindFirstChild("ESPHighlight") then
                        obj.ESPHighlight:Destroy()
                    end
                    if obj:FindFirstChild("ESPGui") then
                        obj.ESPGui:Destroy()
                    end
                end
            end)
        end
    end
})

MiscTab:AddToggle({
    Name = "NoClip",
    Default = false,
    Callback = function(Value)
        Config.NoClip = Value
        if Value then
            RunService.Stepped:Connect(function()
                if Config.NoClip and Character then
                    for _, part in pairs(Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        end
    end
})

MiscTab:AddButton({
    Name = "Rebirth (Auto)",
    Callback = function()
        -- Trigger rebirth
        local rebirthButton = LocalPlayer.PlayerGui:FindFirstChild("Rebirth") or Workspace:FindFirstChild("RebirthButton")
        if rebirthButton then
            -- Fire click event
        end
    end
})

MiscTab:AddButton({
    Name = "Destroy GUI",
    Callback = function()
        OrionLib:Destroy()
    end
})

-- Initialize
OrionLib:Init()

-- Notify
OrionLib:MakeNotification({
    Name = "Lava Brainrot Hub Loaded!",
    Content = "Script loaded successfully! Enjoy farming!",
    Image = "rbxassetid://4483345998",
    Time = 5
})

print("🔥 Lava Brainrot Hub v1.0 Loaded Successfully!")
