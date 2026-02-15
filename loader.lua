-- Lava Brainrot Hub Mobile Loader
-- Compatible dengan: Delta, Fluxus Mobile, Codex, Hydrogen, Trigon Evo

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Konfigurasi URL GitHub Anda
local CONFIG = {
    ScriptURL = "https://raw.githubusercontent.com/username/lava-brainrot-hub/main/script.lua",
    Version = "1.0.0",
    AutoUpdate = true
}

-- Fungsi untuk fetch script dari GitHub
local function LoadScriptFromGitHub()
    local success, result = pcall(function()
        return game:HttpGet(CONFIG.ScriptURL)
    end)
    
    if success and result then
        return result
    else
        warn("❌ Gagal load script dari GitHub: " .. tostring(result))
        return nil
    end
end

-- Fungsi utama
local function InitHub()
    -- Loading UI
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LavaBrainrotLoader"
    ScreenGui.Parent = game.CoreGui
    
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 300, 0, 150)
    Frame.Position = UDim2.new(0.5, -150, 0.5, -75)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = Frame
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Position = UDim2.new(0, 0, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "🔥 Lava Brainrot Hub"
    Title.TextColor3 = Color3.fromRGB(255, 100, 0)
    Title.TextSize = 20
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Frame
    
    local Status = Instance.new("TextLabel")
    Status.Size = UDim2.new(1, -20, 0, 30)
    Status.Position = UDim2.new(0, 10, 0.5, -15)
    Status.BackgroundTransparency = 1
    Status.Text = "Loading script from GitHub..."
    Status.TextColor3 = Color3.fromRGB(255, 255, 255)
    Status.TextSize = 14
    Status.Font = Enum.Font.Gotham
    Status.Parent = Frame
    
    local ProgressBar = Instance.new("Frame")
    ProgressBar.Size = UDim2.new(0.8, 0, 0, 4)
    ProgressBar.Position = UDim2.new(0.1, 0, 0.8, 0)
    ProgressBar.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
    ProgressBar.BorderSizePixel = 0
    ProgressBar.Parent = Frame
    
    -- Load script
    spawn(function()
        local scriptContent = LoadScriptFromGitHub()
        
        if scriptContent then
            Status.Text = "✅ Script loaded! Executing..."
            wait(0.5)
            
            -- Execute script
            local success, err = pcall(function()
                loadstring(scriptContent)()
            end)
            
            if success then
                Status.Text = "🎉 Hub loaded successfully!"
                Status.TextColor3 = Color3.fromRGB(0, 255, 0)
                wait(1)
                ScreenGui:Destroy()
            else
                Status.Text = "❌ Error: " .. tostring(err)
                Status.TextColor3 = Color3.fromRGB(255, 0, 0)
            end
        else
            Status.Text = "❌ Failed to load script"
            Status.TextColor3 = Color3.fromRGB(255, 0, 0)
            
            -- Tombol retry
            local RetryButton = Instance.new("TextButton")
            RetryButton.Size = UDim2.new(0, 100, 0, 30)
            RetryButton.Position = UDim2.new(0.5, -50, 0.9, -15)
            RetryButton.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
            RetryButton.Text = "Retry"
            RetryButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            RetryButton.Parent = Frame
            
            RetryButton.MouseButton1Click:Connect(function()
                ScreenGui:Destroy()
                InitHub()
            end)
        end
    end)
end

-- Auto-execute saat spawn
if game:IsLoaded() then
    InitHub()
else
    game.Loaded:Connect(InitHub)
end

-- Anti-kick/deteksi sederhana
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if method == "Kick" then
        warn("🛡️ Kick attempt blocked!")
        return nil
    end
    return oldNamecall(self, ...)
end)

print("🔥 Lava Brainrot Mobile Loader initialized!")
