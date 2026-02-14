-- [[ ━━━━━━━━━━━━━━━━━━━━━━━━━━━ ]] --
-- [[ EXHUB CUSTOM GUI | WATER MOD  ]] --
-- [[   ULTRA LITE FOR MOBILE      ]] --
-- [[ ━━━━━━━━━━━━━━━━━━━━━━━━━━━ ]] --

local player = game.Players.LocalPlayer
local coreGui = game:GetService("CoreGui")

-- Hapus GUI lama kalau ada
if coreGui:FindFirstChild("EXHUB_MINI") then coreGui.EXHUB_MINI:Destroy() end

-- KONFIGURASI
_G.AvoidWater = false
_G.FloorHeight = -2.5
local floorPart = nil

-- UI DASAR
local ScreenGui = Instance.new("ScreenGui", coreGui)
ScreenGui.Name = "EXHUB_MINI"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 180, 0, 120)
MainFrame.Position = UDim2.new(0.5, -90, 0.4, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 2
MainFrame.Active = true
MainFrame.Draggable = true -- Biar bisa digeser di layar HP

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "EXHUB V1.0 | WATER"
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.TextColor3 = Color3.new(1, 0, 0)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16

-- TOMBOL TOGGLE AVOID WATER
local ToggleBtn = Instance.new("TextButton", MainFrame)
ToggleBtn.Text = "Avoid Water: OFF"
ToggleBtn.Size = UDim2.new(0.9, 0, 0, 35)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.3, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)

-- FUNGSI AVOID WATER
ToggleBtn.MouseButton1Click:Connect(function()
    _G.AvoidWater = not _G.AvoidWater
    if _G.AvoidWater then
        ToggleBtn.Text = "Avoid Water: ON"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        
        floorPart = Instance.new("Part", workspace)
        floorPart.Name = "EXHUB_PLATFORM"
        floorPart.Size = Vector3.new(5000, 1, 5000)
        floorPart.Anchored = true
        floorPart.Transparency = 0.6
        floorPart.Color = Color3.new(1, 0, 0)
        
        spawn(function()
            while _G.AvoidWater do
                task.wait()
                local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                if hrp and floorPart then
                    floorPart.Position = Vector3.new(hrp.Position.X, _G.FloorHeight, hrp.Position.Z)
                end
            end
            if floorPart then floorPart:Destroy() end
        end)
    else
        ToggleBtn.Text = "Avoid Water: OFF"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
    end
end)

-- INPUT TINGGI (HEIGHT)
local HeightInput = Instance.new("TextBox", MainFrame)
HeightInput.Text = tostring(_G.FloorHeight)
HeightInput.PlaceholderText = "Set Height..."
HeightInput.Size = UDim2.new(0.9, 0, 0, 30)
HeightInput.Position = UDim2.new(0.05, 0, 0.65, 0)
HeightInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HeightInput.TextColor3 = Color3.new(1, 1, 1)

HeightInput.FocusLost:Connect(function()
    local val = tonumber(HeightInput.Text)
    if val then
        _G.FloorHeight = val
        print("EXHUB: Height set to " .. val)
    end
end)
