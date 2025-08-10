-- furizaScript (ULTRA HYPER HIGHTECH EDITION)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- Ожидаем загрузку
if not game:IsLoaded() then game.Loaded:Wait() end
local player = Players.LocalPlayer
repeat task.wait() until player

-- Создаем интерфейс
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FurizaScriptHightechUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

-- Главный контейнер
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 250)
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0

-- Скругление углов (везде!)
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 14)
UICorner.Parent = MainFrame

-- Неоновая обводка
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(120, 60, 255)
UIStroke.Thickness = 2
UIStroke.Transparency = 0.3
UIStroke.Parent = MainFrame

-- Пульсация обводки
task.spawn(function()
    while true do
        TweenService:Create(UIStroke, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Transparency = 0.7
        }):Play()
        task.wait(1.5)
        TweenService:Create(UIStroke, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Transparency = 0.3
        }):Play()
        task.wait(1.5)
    end
end)

-- Элементы интерфейса
local function createElement(type, props, cornerRadius)
    local element = Instance.new(type)
    for prop, value in pairs(props) do
        element[prop] = value
    end
    if cornerRadius then
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, cornerRadius)
        corner.Parent = element
    end
    return element
end

-- Заголовок с градиентом
local Title = createElement("TextLabel", {
    Text = "FURIZA SCRIPT",
    Size = UDim2.new(1, 0, 0, 40),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(20, 20, 25),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTransparency = 0.1
}, 14)

local TitlePadding = Instance.new("UIPadding")
TitlePadding.PaddingLeft = UDim.new(0, 15)
TitlePadding.Parent = Title

-- Кнопка с эффектом наведения
local FreezeButton = createElement("TextButton", {
    Text = "ЗАМОРОЗИТЬ ТРЕЙД",
    Size = UDim2.new(0.92, 0, 0, 50),
    Position = UDim2.new(0.04, 0, 0.22, 0),
    BackgroundColor3 = Color3.fromRGB(100, 50, 255),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    AutoButtonColor = false,
    TextTransparency = 0
}, 10)

-- Эффект свечения кнопки
local ButtonGlow = Instance.new("UIGradient")
ButtonGlow.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 70, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 30, 220))
})
ButtonGlow.Rotation = 90
ButtonGlow.Parent = FreezeButton

-- Выход
local ExitButton = createElement("TextButton", {
    Text = "ВЫХОД",
    Size = UDim2.new(0.92, 0, 0, 50),
    Position = UDim2.new(0.04, 0, 0.55, 0),
    BackgroundColor3 = Color3.fromRGB(40, 40, 45),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    AutoButtonColor = false
}, 10)

-- Таймер
local CountdownLabel = createElement("TextLabel", {
    Text = "COUNTDOWN: 5",
    Size = UDim2.new(1, -20, 0, 25),
    Position = UDim2.new(0, 10, 0.85, 0),
    BackgroundTransparency = 1,
    TextColor3 = Color3.fromRGB(180, 180, 255),
    Font = Enum.Font.GothamMedium,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left
})

-- Сборка интерфейса
Title.Parent = MainFrame
FreezeButton.Parent = MainFrame
ExitButton.Parent = MainFrame
CountdownLabel.Parent = MainFrame
MainFrame.Parent = ScreenGui

-- Анимации кнопок
local function createButtonEffect(button, defaultColor, hoverColor)
    -- Эффект наведения
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
            BackgroundColor3 = hoverColor,
            Size = UDim2.new(0.94, 0, 0, 52)
        }):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
            BackgroundColor3 = defaultColor,
            Size = UDim2.new(0.92, 0, 0, 50)
        }):Play()
    end)
    
    -- Эффект нажатия
    button.MouseButton1Down:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.1), {
            Size = UDim2.new(0.90, 0, 0, 48),
            BackgroundTransparency = 0.2
        }):Play()
    end)
    
    button.MouseButton1Up:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
            Size = UDim2.new(0.92, 0, 0, 50),
            BackgroundTransparency = 0
        }):Play()
        
        -- Эффект "вспышки"
        local ripple = Instance.new("Frame")
        ripple.Size = UDim2.new(1, 0, 1, 0)
        ripple.Position = UDim2.new(0, 0, 0, 0)
        ripple.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ripple.BackgroundTransparency = 0.8
        ripple.ZIndex = -1
        ripple.Parent = button
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = ripple
        
        TweenService:Create(ripple, TweenInfo.new(0.5), {
            BackgroundTransparency = 1,
            Size = UDim2.new(1.5, 0, 1.5, 0),
            Position = UDim2.new(-0.25, 0, -0.25, 0)
        }):Play()
        
        game:GetService("Debris"):AddItem(ripple, 0.5)
    end)
end

createButtonEffect(FreezeButton, Color3.fromRGB(100, 50, 255), Color3.fromRGB(130, 80, 255))
createButtonEffect(ExitButton, Color3.fromRGB(40, 40, 45), Color3.fromRGB(60, 60, 65))

-- Перемещение окна
local dragging = false
local dragStartPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
        
        -- Эффект при захвате
        TweenService:Create(MainFrame, TweenInfo.new(0.2), {
            Size = UDim2.new(0, 275, 0, 245)
        }):Play()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStartPos
        MainFrame.Position = UDim2.new(0, MainFrame.AbsolutePosition.X + delta.X, 0, MainFrame.AbsolutePosition.Y + delta.Y)
        dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
            Size = UDim2.new(0, 280, 0, 250)
        }):Play()
    end
end)

-- Функционал
FreezeButton.MouseButton1Click:Connect(function()
    for i = 5, 1, -1 do
        CountdownLabel.Text = "COUNTDOWN: "..i
        task.wait(1)
    end
    CountdownLabel.Text = "COUNTDOWN: 0"
end)

ExitButton.MouseButton1Click:Connect(function()
    TweenService:Create(MainFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0)
    }):Play()
    task.wait(0.3)
    ScreenGui:Destroy()
end)

-- Запуск
print("FurizaScript HIGHTECH loaded!")
