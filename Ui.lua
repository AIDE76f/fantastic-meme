-- الخدمات الأساسية المطلوبة
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ==========================================
-- 1. إنشاء الواجهة الأساسية (ScreenGui)
-- ==========================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ProPlayerGUI"
screenGui.ResetOnSpawn = false 
screenGui.Parent = playerGui

-- ==========================================
-- 2. إطار القائمة الرئيسية (Main Frame)
-- ==========================================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 250, 0, 190) -- تكبير الإطار ليناسب الزرين
mainFrame.Position = UDim2.new(0.5, -125, 0.4, -95)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "⚡ لوحة التحكم الاحترافية"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.Parent = mainFrame

-- ==========================================
-- 3. زر تفعيل السرعة (Speed Boost)
-- ==========================================
local speedButton = Instance.new("TextButton")
speedButton.Name = "SpeedButton"
speedButton.Size = UDim2.new(0, 210, 0, 45)
speedButton.Position = UDim2.new(0.5, -105, 0, 55)
speedButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
speedButton.Text = "تفعيل السرعة (2x)"
speedButton.TextColor3 = Color3.fromRGB(255, 255, 255)
speedButton.Font = Enum.Font.GothamSemibold
speedButton.TextSize = 15
speedButton.AutoButtonColor = false
speedButton.Parent = mainFrame

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 8)
speedCorner.Parent = speedButton

-- ==========================================
-- 4. زر تفعيل وضع الانتقال (Teleport Mode)
-- ==========================================
local tpModeButton = Instance.new("TextButton")
tpModeButton.Name = "TpModeButton"
tpModeButton.Size = UDim2.new(0, 210, 0, 45)
tpModeButton.Position = UDim2.new(0.5, -105, 0, 115)
tpModeButton.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
tpModeButton.Text = "إظهار زر الانتقال الآني"
tpModeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
tpModeButton.Font = Enum.Font.GothamSemibold
tpModeButton.TextSize = 15
tpModeButton.AutoButtonColor = false
tpModeButton.Parent = mainFrame

local tpModeCorner = Instance.new("UICorner")
tpModeCorner.CornerRadius = UDim.new(0, 8)
tpModeCorner.Parent = tpModeButton

-- ==========================================
-- 5. زر التنفيذ (Action Button) - يظهر أسفل الشاشة
-- ==========================================
local executeTpButton = Instance.new("TextButton")
executeTpButton.Name = "ExecuteTpButton"
executeTpButton.Size = UDim2.new(0, 200, 0, 55)
executeTpButton.Position = UDim2.new(0.5, -100, 0.85, 0) -- أسفل منتصف الشاشة
executeTpButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50) -- لون أحمر مميز
executeTpButton.Text = "🎯 انتقال خلف الأقرب!"
executeTpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
executeTpButton.Font = Enum.Font.GothamBold
executeTpButton.TextSize = 18
executeTpButton.Visible = false -- مخفي افتراضياً
executeTpButton.Parent = screenGui

local executeTpCorner = Instance.new("UICorner")
executeTpCorner.CornerRadius = UDim.new(0, 27) -- حواف دائرية بالكامل
executeTpCorner.Parent = executeTpButton

-- ==========================================
-- 6. دوال ومتغيرات التحكم (Logic & Functions)
-- ==========================================
local isSpeedBoosted = false
local isTpModeActive = false
local defaultSpeed = 16
local boostedSpeed = defaultSpeed * 2

-- دالة تغيير اللون بسلاسة
local function tweenColor(guiObject, color)
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(guiObject, tweenInfo, {BackgroundColor3 = color}):Play()
end

-- التحكم بالسرعة
speedButton.MouseButton1Click:Connect(function()
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        isSpeedBoosted = not isSpeedBoosted
        if isSpeedBoosted then
            humanoid.WalkSpeed = boostedSpeed
            speedButton.Text = "إلغاء السرعة (1x)"
            tweenColor(speedButton, Color3.fromRGB(255, 170, 0)) -- لون برتقالي
        else
            humanoid.WalkSpeed = defaultSpeed
            speedButton.Text = "تفعيل السرعة (2x)"
            tweenColor(speedButton, Color3.fromRGB(0, 170, 255))
        end
    end
end)

-- التحكم بظهور زر الانتقال
tpModeButton.MouseButton1Click:Connect(function()
    isTpModeActive = not isTpModeActive
    executeTpButton.Visible = isTpModeActive
    
    if isTpModeActive then
        tpModeButton.Text = "إخفاء زر الانتقال الآني"
        tweenColor(tpModeButton, Color3.fromRGB(80, 200, 80)) -- لون أخضر
        tpModeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        tpModeButton.Text = "إظهار زر الانتقال الآني"
        tweenColor(tpModeButton, Color3.fromRGB(40, 40, 50))
        tpModeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
end)

-- ==========================================
-- 7. دالة العثور على أقرب لاعب والانتقال خلفه
-- ==========================================
executeTpButton.MouseButton1Click:Connect(function()
    local myCharacter = player.Character
    if not myCharacter then return end
    
    local myRoot = myCharacter:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end

    local nearestPlayer = nil
    local shortestDistance = math.huge -- قيمة لا نهائية للبدء بها

    -- البحث عن أقرب لاعب
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character then
            local otherRoot = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
            local otherHumanoid = otherPlayer.Character:FindFirstChild("Humanoid")
            
            -- التأكد من أن اللاعب حي وموجود
            if otherRoot and otherHumanoid and otherHumanoid.Health > 0 then
                local distance = (myRoot.Position - otherRoot.Position).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    nearestPlayer = otherPlayer
                end
            end
        end
    end

    -- إذا تم العثور على لاعب، انتقل خلفه
    if nearestPlayer and nearestPlayer.Character then
        local targetRoot = nearestPlayer.Character.HumanoidRootPart
        
        -- الحسبة الرياضية:
        -- CFrame.new(0, 0, 3) تعني 3 خطوات (Studs) على المحور Z
        -- في روبلوكس، المحور Z الموجب يعني "للخلف" بناءً على اتجاه نظر اللاعب
        local positionBehind = targetRoot.CFrame * CFrame.new(0, 0, 3)
        
        -- نقل اللاعب الخاص بنا إلى النقطة المحسوبة مع الحفاظ على اتجاه النظر نحو ظهر الخصم
        myRoot.CFrame = CFrame.new(positionBehind.Position, targetRoot.Position)
        
        -- تأثير بصري خفيف عند النقل (اختياري)
        local flash = Instance.new("ColorCorrectionEffect")
        flash.Brightness = 1
        flash.Parent = game.Lighting
        TweenService:Create(flash, TweenInfo.new(0.5), {Brightness = 0}):Play()
        game.Debris:AddItem(flash, 0.5)
    end
end)

-- ==========================================
-- 8. جعل القائمة الرئيسية قابلة للسحب (Draggable)
-- ==========================================
local function makeDraggable(guiObject)
    local dragging, dragInput, dragStart, startPos
    
    guiObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = guiObject.Position
        end
    end)
    
    guiObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            else
                local delta = input.Position - dragStart
                guiObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)
end

makeDraggable(mainFrame)

-- الحفاظ على السرعة بعد الترسبن
player.CharacterAdded:Connect(function(character)
    local humanoid = character:WaitForChild("Humanoid", 5)
    if humanoid and isSpeedBoosted then
        humanoid.WalkSpeed = boostedSpeed
    end
end)
