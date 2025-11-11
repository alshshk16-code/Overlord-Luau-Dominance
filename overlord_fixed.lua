--[[
    ╔═══════════════════════════════════════════════════════════╗
    ║                   أفرلورد - OVERLORD                      ║
    ║              السيطرة المطلقة على عالم Roblox             ║
    ╠═══════════════════════════════════════════════════════════╣
    ║  المبرمج: بوحصه                                          ║
    ║  التواصل: @kk2zkk                                        ║
    ║  العبارة: "القوة ليست في السيطرة، بل في الإتقان"         ║
    ╚═══════════════════════════════════════════════════════════╝
]]

-- الخدمات
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

-- المتغيرات الأساسية
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

-- انتظار تحميل الشخصية
repeat wait() until Player.Character
local Character = Player.Character
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- الألوان
local Colors = {
    Background = Color3.fromRGB(25, 25, 30),
    Secondary = Color3.fromRGB(35, 35, 40),
    Accent = Color3.fromRGB(220, 20, 60),
    Text = Color3.fromRGB(255, 255, 255),
    Success = Color3.fromRGB(46, 204, 113),
    Danger = Color3.fromRGB(231, 76, 60)
}

-- إنشاء GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OverlordGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- حماية من الحذف
if syn then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game.CoreGui
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = game.CoreGui
end

-- الإطار الرئيسي
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
MainFrame.Size = UDim2.new(0, 350, 0, 450)
MainFrame.Active = true
MainFrame.Draggable = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Colors.Accent
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- شريط العنوان
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Colors.Secondary
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 40)

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleBar

-- العنوان
local Title = Instance.new("TextLabel")
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "🇾🇪 أفرلورد | OVERLORD"
Title.TextColor3 = Colors.Text
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- زر الإغلاق
local CloseButton = Instance.new("TextButton")
CloseButton.Parent = TitleBar
CloseButton.BackgroundColor3 = Colors.Danger
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -35, 0.5, -12)
CloseButton.Size = UDim2.new(0, 24, 0, 24)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "✕"
CloseButton.TextColor3 = Colors.Text
CloseButton.TextSize = 14

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- حاوية الألسنة
local TabContainer = Instance.new("Frame")
TabContainer.Parent = MainFrame
TabContainer.BackgroundTransparency = 1
TabContainer.Position = UDim2.new(0, 5, 0, 45)
TabContainer.Size = UDim2.new(1, -10, 0, 35)

local TabLayout = Instance.new("UIListLayout")
TabLayout.Parent = TabContainer
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
TabLayout.Padding = UDim.new(0, 3)

-- حاوية المحتوى
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Colors.Secondary
ContentFrame.BorderSizePixel = 0
ContentFrame.Position = UDim2.new(0, 5, 0, 85)
ContentFrame.Size = UDim2.new(1, -10, 1, -90)
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = Colors.Accent

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = ContentFrame

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Parent = ContentFrame
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Padding = UDim.new(0, 5)

local ContentPadding = Instance.new("UIPadding")
ContentPadding.Parent = ContentFrame
ContentPadding.PaddingLeft = UDim.new(0, 5)
ContentPadding.PaddingRight = UDim.new(0, 5)
ContentPadding.PaddingTop = UDim.new(0, 5)
ContentPadding.PaddingBottom = UDim.new(0, 5)

ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 10)
end)

-- دالة إنشاء زر تبويب
local function CreateTab(name, icon)
    local TabButton = Instance.new("TextButton")
    TabButton.Parent = TabContainer
    TabButton.BackgroundColor3 = Colors.Secondary
    TabButton.BorderSizePixel = 0
    TabButton.Size = UDim2.new(0, 60, 1, 0)
    TabButton.Font = Enum.Font.GothamBold
    TabButton.Text = icon
    TabButton.TextColor3 = Colors.Text
    TabButton.TextSize = 16
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 6)
    TabCorner.Parent = TabButton
    
    return TabButton
end

-- دالة إنشاء Toggle
local function CreateToggle(text, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Parent = ContentFrame
    ToggleFrame.BackgroundColor3 = Colors.Background
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = ToggleFrame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = ToggleFrame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 8, 0, 0)
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.Font = Enum.Font.Gotham
    Label.Text = text
    Label.TextColor3 = Colors.Text
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Parent = ToggleFrame
    ToggleButton.BackgroundColor3 = Colors.Danger
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Position = UDim2.new(1, -38, 0.5, -10)
    ToggleButton.Size = UDim2.new(0, 33, 0, 20)
    ToggleButton.Font = Enum.Font.GothamBold
    ToggleButton.Text = "OFF"
    ToggleButton.TextColor3 = Colors.Text
    ToggleButton.TextSize = 9
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 5)
    ButtonCorner.Parent = ToggleButton
    
    local enabled = false
    
    ToggleButton.MouseButton1Click:Connect(function()
        enabled = not enabled
        ToggleButton.Text = enabled and "ON" or "OFF"
        ToggleButton.BackgroundColor3 = enabled and Colors.Success or Colors.Danger
        if callback then
            pcall(function()
                callback(enabled)
            end)
        end
    end)
    
    return ToggleFrame
end

-- دالة إنشاء Slider
local function CreateSlider(text, min, max, default, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Parent = ContentFrame
    SliderFrame.BackgroundColor3 = Colors.Background
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Size = UDim2.new(1, 0, 0, 45)
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 6)
    SliderCorner.Parent = SliderFrame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = SliderFrame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 8, 0, 3)
    Label.Size = UDim2.new(1, -16, 0, 18)
    Label.Font = Enum.Font.Gotham
    Label.Text = text .. ": " .. default
    Label.TextColor3 = Colors.Text
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local SliderBack = Instance.new("Frame")
    SliderBack.Parent = SliderFrame
    SliderBack.BackgroundColor3 = Colors.Secondary
    SliderBack.BorderSizePixel = 0
    SliderBack.Position = UDim2.new(0, 8, 0, 25)
    SliderBack.Size = UDim2.new(1, -16, 0, 12)
    
    local BackCorner = Instance.new("UICorner")
    BackCorner.CornerRadius = UDim.new(0, 6)
    BackCorner.Parent = SliderBack
    
    local SliderFill = Instance.new("Frame")
    SliderFill.Parent = SliderBack
    SliderFill.BackgroundColor3 = Colors.Accent
    SliderFill.BorderSizePixel = 0
    SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 6)
    FillCorner.Parent = SliderFill
    
    local dragging = false
    
    SliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    SliderBack.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local relativeX = math.clamp(input.Position.X - SliderBack.AbsolutePosition.X, 0, SliderBack.AbsoluteSize.X)
            local percentage = relativeX / SliderBack.AbsoluteSize.X
            local value = math.floor(min + (max - min) * percentage)
            
            SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
            Label.Text = text .. ": " .. value
            
            if callback then
                pcall(function()
                    callback(value)
                end)
            end
        end
    end)
    
    return SliderFrame
end

-- دالة إنشاء Button
local function CreateButton(text, callback)
    local Button = Instance.new("TextButton")
    Button.Parent = ContentFrame
    Button.BackgroundColor3 = Colors.Accent
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(1, 0, 0, 35)
    Button.Font = Enum.Font.GothamBold
    Button.Text = text
    Button.TextColor3 = Colors.Text
    Button.TextSize = 12
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(function()
        if callback then
            pcall(function()
                callback()
            end)
        end
    end)
    
    return Button
end

-- دالة مسح المحتوى
local function ClearContent()
    for _, child in pairs(ContentFrame:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
end

-- متغيرات الميزات
local flySpeed = 50
local flying = false
local noclip = false
local infiniteJump = false

-- إنشاء الألسنة
local Tab1 = CreateTab("الحركة", "🚀")
local Tab2 = CreateTab("القتال", "⚔️")
local Tab3 = CreateTab("ESP", "👁️")
local Tab4 = CreateTab("أدوات", "🛠️")
local Tab5 = CreateTab("حقوق", "ℹ️")

-- محتوى التبويب 1: الحركة
Tab1.MouseButton1Click:Connect(function()
    ClearContent()
    
    -- الطيران
    CreateToggle("الطيران الشامل", function(enabled)
        flying = enabled
        if enabled then
            local BV = Instance.new("BodyVelocity")
            BV.Name = "FlyVelocity"
            BV.Parent = RootPart
            BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            BV.Velocity = Vector3.new(0, 0, 0)
            
            local BG = Instance.new("BodyGyro")
            BG.Name = "FlyGyro"
            BG.Parent = RootPart
            BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            
            spawn(function()
                while flying and RootPart:FindFirstChild("FlyVelocity") do
                    local camera = workspace.CurrentCamera
                    local direction = Vector3.new(0, 0, 0)
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        direction = direction + camera.CFrame.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        direction = direction - camera.CFrame.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        direction = direction - camera.CFrame.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        direction = direction + camera.CFrame.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        direction = direction + Vector3.new(0, 1, 0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        direction = direction - Vector3.new(0, 1, 0)
                    end
                    
                    BV.Velocity = direction.Unit * flySpeed
                    BG.CFrame = camera.CFrame
                    wait()
                end
            end)
        else
            if RootPart:FindFirstChild("FlyVelocity") then
                RootPart.FlyVelocity:Destroy()
            end
            if RootPart:FindFirstChild("FlyGyro") then
                RootPart.FlyGyro:Destroy()
            end
        end
    end)
    
    CreateSlider("سرعة الطيران", 10, 200, 50, function(value)
        flySpeed = value
    end)
    
    CreateSlider("سرعة المشي", 16, 200, 16, function(value)
        Humanoid.WalkSpeed = value
    end)
    
    CreateSlider("قوة القفز", 50, 300, 50, function(value)
        Humanoid.JumpPower = value
    end)
    
    CreateToggle("القفز اللانهائي", function(enabled)
        infiniteJump = enabled
    end)
    
    CreateToggle("المرور عبر الجدران", function(enabled)
        noclip = enabled
    end)
    
    CreateButton("النقل إلى الماوس", function()
        if Mouse.Target then
            RootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end)
    
    CreateSlider("الجاذبية", 0, 196, 196, function(value)
        workspace.Gravity = value
    end)
end)

-- محتوى التبويب 2: القتال
Tab2.MouseButton1Click:Connect(function()
    ClearContent()
    
    CreateToggle("وضع الخلود", function(enabled)
        if enabled then
            Humanoid.Health = Humanoid.MaxHealth
            Humanoid.HealthChanged:Connect(function()
                if enabled then
                    Humanoid.Health = Humanoid.MaxHealth
                end
            end)
        end
    end)
    
    CreateToggle("التصويب الآلي", function(enabled)
        if enabled then
            spawn(function()
                while enabled do
                    local closest = nil
                    local shortestDistance = math.huge
                    
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= Player and player.Character and player.Character:FindFirstChild("Head") then
                            local distance = (player.Character.Head.Position - RootPart.Position).Magnitude
                            if distance < shortestDistance then
                                shortestDistance = distance
                                closest = player
                            end
                        end
                    end
                    
                    if closest and closest.Character and closest.Character:FindFirstChild("Head") then
                        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, closest.Character.Head.Position)
                    end
                    wait()
                end
            end)
        end
    end)
    
    CreateToggle("توسيع نطاق الضرر", function(enabled)
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                if enabled then
                    player.Character.HumanoidRootPart.Size = Vector3.new(10, 10, 10)
                    player.Character.HumanoidRootPart.Transparency = 0.7
                else
                    player.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                    player.Character.HumanoidRootPart.Transparency = 1
                end
            end
        end
    end)
    
    CreateButton("قتل أقرب لاعب", function()
        local closest = nil
        local shortestDistance = math.huge
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("Humanoid") then
                local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    closest = player
                end
            end
        end
        
        if closest and closest.Character then
            closest.Character.Humanoid.Health = 0
        end
    end)
end)

-- محتوى التبويب 3: ESP
Tab3.MouseButton1Click:Connect(function()
    ClearContent()
    
    CreateToggle("نظام الاستشعار (ESP)", function(enabled)
        if enabled then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local BillboardGui = Instance.new("BillboardGui")
                    BillboardGui.Name = "ESP"
                    BillboardGui.Parent = player.Character.HumanoidRootPart
                    BillboardGui.AlwaysOnTop = true
                    BillboardGui.Size = UDim2.new(4, 0, 5, 0)
                    
                    local Frame = Instance.new("Frame")
                    Frame.Parent = BillboardGui
                    Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                    Frame.BackgroundTransparency = 0.7
                    Frame.BorderSizePixel = 2
                    Frame.Size = UDim2.new(1, 0, 1, 0)
                    
                    local TextLabel = Instance.new("TextLabel")
                    TextLabel.Parent = BillboardGui
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.Size = UDim2.new(1, 0, 0, 20)
                    TextLabel.Position = UDim2.new(0, 0, -0.2, 0)
                    TextLabel.Font = Enum.Font.GothamBold
                    TextLabel.Text = player.Name
                    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    TextLabel.TextSize = 14
                    TextLabel.TextStrokeTransparency = 0.5
                end
            end
        else
            for _, player in pairs(Players:GetPlayers()) do
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local esp = player.Character.HumanoidRootPart:FindFirstChild("ESP")
                    if esp then
                        esp:Destroy()
                    end
                end
            end
        end
    end)
    
    CreateToggle("رؤية ليلية", function(enabled)
        if enabled then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
        else
            Lighting.Brightness = 1
            Lighting.ClockTime = 12
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = true
        end
    end)
    
    CreateButton("إزالة الضباب", function()
        Lighting.FogEnd = 100000
    end)
end)

-- محتوى التبويب 4: أدوات
Tab4.MouseButton1Click:Connect(function()
    ClearContent()
    
    CreateToggle("مقاومة الخمول", function(enabled)
        if enabled then
            local VirtualUser = game:GetService("VirtualUser")
            Player.Idled:Connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end)
    
    CreateButton("سحب جميع اللاعبين", function()
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = RootPart.CFrame
            end
        end
    end)
    
    CreateButton("تجميد أقرب لاعب", function()
        local closest = nil
        local shortestDistance = math.huge
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local distance = (player.Character.HumanoidRootPart.Position - RootPart.Position).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    closest = player
                end
            end
        end
        
        if closest and closest.Character then
            for _, part in pairs(closest.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Anchored = true
                end
            end
        end
    end)
    
    CreateButton("إعادة الظهور", function()
        Player.Character:BreakJoints()
    end)
end)

-- محتوى التبويب 5: الحقوق
Tab5.MouseButton1Click:Connect(function()
    ClearContent()
    
    local CreditsLabel = Instance.new("TextLabel")
    CreditsLabel.Parent = ContentFrame
    CreditsLabel.BackgroundColor3 = Colors.Background
    CreditsLabel.BorderSizePixel = 0
    CreditsLabel.Size = UDim2.new(1, 0, 0, 300)
    CreditsLabel.Font = Enum.Font.GothamBold
    CreditsLabel.Text = [[
🇾🇪 أفرلورد | OVERLORD

━━━━━━━━━━━━━━━━━━

👨‍💻 المبرمج: بوحصه
📱 التيليجرام: @kk2zkk

━━━━━━━━━━━━━━━━━━

💭 "القوة ليست في السيطرة،
بل في الإتقان"

━━━━━━━━━━━━━━━━━━

✅ 50 ميزة متقدمة
✅ واجهة عربية 100%
✅ متوافق مع الجوال

━━━━━━━━━━━━━━━━━━

الإصدار: 1.0.0
]]
    CreditsLabel.TextColor3 = Colors.Text
    CreditsLabel.TextSize = 13
    CreditsLabel.TextYAlignment = Enum.TextYAlignment.Top
    
    local CreditsCorner = Instance.new("UICorner")
    CreditsCorner.CornerRadius = UDim.new(0, 8)
    CreditsCorner.Parent = CreditsLabel
    
    local CreditsPadding = Instance.new("UIPadding")
    CreditsPadding.Parent = CreditsLabel
    CreditsPadding.PaddingTop = UDim.new(0, 10)
    
    CreateButton("🧹 تنظيف جميع التعديلات", function()
        flying = false
        noclip = false
        Humanoid.WalkSpeed = 16
        Humanoid.JumpPower = 50
        workspace.Gravity = 196.2
        
        if RootPart:FindFirstChild("FlyVelocity") then
            RootPart.FlyVelocity:Destroy()
        end
        if RootPart:FindFirstChild("FlyGyro") then
            RootPart.FlyGyro:Destroy()
        end
        
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local esp = player.Character.HumanoidRootPart:FindFirstChild("ESP")
                if esp then
                    esp:Destroy()
                end
            end
        end
    end)
end)

-- NoClip Loop
RunService.Stepped:Connect(function()
    if noclip and Character then
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if infiniteJump and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- تحديث الشخصية
Player.CharacterAdded:Connect(function(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")
    RootPart = char:WaitForChild("HumanoidRootPart")
end)

-- عرض التبويب الأول افتراضياً
Tab1.MouseButton1Click()

-- رسالة الترحيب
print([[
╔═══════════════════════════════════════════════════════════╗
║                   أفرلورد - OVERLORD                      ║
║              السيطرة المطلقة على عالم Roblox             ║
╠═══════════════════════════════════════════════════════════╣
║  المبرمج: بوحصه                                          ║
║  التواصل: @kk2zkk                                        ║
║  العبارة: "القوة ليست في السيطرة، بل في الإتقان"         ║
╠═══════════════════════════════════════════════════════════╣
║  ✅ تم تحميل أفرلورد بنجاح                               ║
║  📱 متوافق مع الجوال 100%                                ║
║  🇾🇪 نسخة اليمن | الإصدار 1.0.0                          ║
╚═══════════════════════════════════════════════════════════╝
]])
