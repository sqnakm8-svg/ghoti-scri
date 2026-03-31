-- [[ QOTI HUB V30 | THE STABLE EDITION - حقوق قوطي ]] --
-- TikTok: k22v8_8 | Telegram: k22v8

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "QotiHub_V30_Stable"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()

-- متغيرات التحكم
_G.SilentAim = false
_G.Reach = false
_G.AntiGrip = false
_G.AutoFarm = false
_G.AntiWater = false

-- تصميم الواجهة (احترافي وبسيط)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 580, 0, 430); Main.Position = UDim2.new(0.5, -290, 0.5, -215)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18); Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
local Stroke = Instance.new("UIStroke", Main); Stroke.Color = Color3.fromRGB(0, 255, 200); Stroke.Thickness = 2

-- نظام الأقسام
local SideBar = Instance.new("Frame", Main)
SideBar.Size = UDim2.new(0, 140, 1, 0); SideBar.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
Instance.new("UICorner", SideBar)

local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1, -155, 1, -20); Container.Position = UDim2.new(0, 150, 0, 10); Container.BackgroundTransparency = 1

local function createPage()
    local F = Instance.new("ScrollingFrame", Container)
    F.Size = UDim2.new(1, 0, 1, 0); F.BackgroundTransparency = 1; F.Visible = false; F.CanvasSize = UDim2.new(0,0,0,1000); F.ScrollBarThickness = 0
    Instance.new("UIListLayout", F).Padding = UDim.new(0, 8)
    return F
end

local CombatPage = createPage()
local ShieldPage = createPage()
local ModsPage = createPage()
local CreditsPage = createPage()

function addToggle(parent, text, callback)
    local B = Instance.new("TextButton", parent)
    B.Size = UDim2.new(1, -10, 0, 40); B.BackgroundColor3 = Color3.fromRGB(25, 25, 30); B.Text = "  " .. text
    B.TextColor3 = Color3.fromRGB(255, 255, 255); B.Font = Enum.Font.Gotham; B.TextSize = 14; B.TextXAlignment = Enum.TextXAlignment.Left; Instance.new("UICorner", B)
    local s = false
    B.MouseButton1Click:Connect(function() s = not s; B.BackgroundColor3 = s and Color3.fromRGB(0, 255, 200) or Color3.fromRGB(25, 25, 30); B.TextColor3 = s and Color3.fromRGB(0,0,0) or Color3.fromRGB(255,255,255); callback(s) end)
end

function addTab(name, page, pos)
    local T = Instance.new("TextButton", SideBar)
    T.Size = UDim2.new(1, -10, 0, 40); T.Position = UDim2.new(0, 5, 0, pos)
    T.Text = name; T.BackgroundColor3 = Color3.fromRGB(20, 20, 25); T.TextColor3 = Color3.fromRGB(255, 255, 255); T.Font = Enum.Font.GothamBold; Instance.new("UICorner", T)
    T.MouseButton1Click:Connect(function() CombatPage.Visible = false; ShieldPage.Visible = false; ModsPage.Visible = false; CreditsPage.Visible = false; page.Visible = true end)
end

addTab("⚔️ قتال", CombatPage, 50); addTab("🛡️ حماية", ShieldPage, 100); addTab("⚙️ ميزات", ModsPage, 150); addTab("📜 الحقوق", CreditsPage, 200)

-- --- [ الأكواد المصلحة 100% ] ---

-- 1. إصلاح Silent Aim (يعمل بالتحكم في الكاميرا والماوس)
local function GetClosest()
    local t, d = nil, 500
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local pos = camera:WorldToViewportPoint(v.Character.HumanoidRootPart.Position)
            local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(mouse.X, mouse.Y)).magnitude
            if mag < d then t = v.Character.HumanoidRootPart; d = mag end
        end
    end
    return t
end

addToggle(CombatPage, "سيلنت ايم (Silent Aim)", function(v)
    _G.SilentAim = v
    task.spawn(function()
        local raw = getrawmetatable(game)
        setreadonly(raw, false)
        local old = raw.__index
        raw.__index = newcclosure(function(self, idx)
            if _G.SilentAim and self == mouse and idx == "Hit" then
                local target = GetClosest()
                if target then return target.CFrame end
            end
            return old(self, idx)
        end)
    end)
end)

-- 2. حبل الأسهم الذهبية (Reach) - مصلح
addToggle(ModsPage, "حبل الأسهم (Infinite Reach)", function(v)
    _G.Reach = v
    task.spawn(function()
        while _G.Reach do
            local g = char:FindFirstChild("Grip") or player.Backpack:FindFirstChild("Grip")
            if g and g:FindFirstChild("Distance") then
                g.Distance.Value = 2000
                if g:FindFirstChild("Line") then
                    g.Line.Texture = "rbxassetid://6682583464"
                    g.Line.Color = Color3.fromRGB(255, 215, 0)
                end
            end
            task.wait(0.5)
        end
    end)
end)

-- 3. مانع الإمساك (Anti-Grip) - مصلح وسريع
addToggle(ShieldPage, "مانع الإمساك (Anti-Grip)", function(v)
    _G.AntiGrip = v
    task.spawn(function()
        while _G.AntiGrip do
            for _, p in pairs(game.Players:GetPlayers()) do
                pcall(function()
                    local target = p.Character.Grip.Target
                    if target.Value == char then p.Character.Grip:Destroy() end
                end)
            end
            task.wait(0.01)
        end
    end)
end)

-- 4. العودة من الماء (Anti-Water)
addToggle(ShieldPage, "مانع الغرق (Auto Return)", function(v)
    _G.AntiWater = v
    task.spawn(function()
        while _G.AntiWater do
            if root.Position.Y < 2 or hum.FloorMaterial == Enum.Material.Water then
                root.CFrame = CFrame.new(0, 25, 0); root.Velocity = Vector3.new(0,0,0)
            end
            task.wait(0.1)
        end
    end)
end)

-- 5. تجميع كوينز (Auto Farm)
addToggle(ModsPage, "تجميع كوينز (Auto Farm)", function(v)
    _G.AutoFarm = v
    task.spawn(function()
        while _G.AutoFarm do
            for _, c in pairs(workspace:GetDescendants()) do
                if (c.Name == "Coin" or c.Name == "Credit") and c:IsA("BasePart") then
                    firetouchinterest(root, c, 0); firetouchinterest(root, c, 1)
                end
            end
            task.wait(0.5)
        end
    end)
end)

-- قسم الحقوق
local T = Instance.new("TextLabel", CreditsPage)
T.Size = UDim2.new(1, 0, 0, 150); T.Text = "صناعة وتطوير: قوطي\n\nTikTok: k22v8_8\nTelegram: k22v8"; T.TextColor3 = Color3.fromRGB(0, 255, 200); T.Font = Enum.Font.GothamBold; T.TextSize = 20; T.BackgroundTransparency = 1

-- زر الإغلاق/الفتح
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 60, 0, 60); ToggleBtn.Position = UDim2.new(0, 10, 0.5, 0); ToggleBtn.Text = "قوطي"; ToggleBtn.BackgroundColor3 = Color3.fromRGB(0,0,0); ToggleBtn.TextColor3 = Color3.fromRGB(0,255,200)
Instance.new("UICorner", ToggleBtn); Instance.new("UIStroke", ToggleBtn).Color = Color3.fromRGB(0,255,200)
ToggleBtn.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

CombatPage.Visible = true
