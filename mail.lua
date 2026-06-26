local players = game:GetService("Players")
local runService = game:GetService("RunService")
local localPlayer = players.LocalPlayer

-- Настройки состояний по умолчанию
_G.AutoFarmEnabled = true
_G.FarmMode = "Slow" -- Варианты: "Slow" (280), "Fast" (700), "Custom" (ввод пользователя)
_G.CustomSpeedValue = 300 -- Значение кастомной скорости по умолчанию

-- Базовые координаты траектории
local X_LINE = -50     
local TARGET_Z = 9490  
local FLY_HEIGHT = 55

----------------- СОЗДАНИЕ ПЕРЕДВИЖАЕМОГО GUI -----------------
local oldGui = localPlayer:WaitForChild("PlayerGui"):FindFirstChild("UltimateFarmMenu")
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "UltimateFarmMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = localPlayer:WaitForChild("PlayerGui")

-- Главный фрейм меню
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 210, 0, 260) -- Увеличили высоту для поля ввода
mainFrame.Position = UDim2.new(0.05, 0, 0.1, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true 
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

-- Заголовок
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.Text = "BUILD A BOAT FARM"
titleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 14
titleLabel.BackgroundTransparency = 1
titleLabel.Parent = mainFrame

-- КНОПКА СТАТУСА (ПАУЗА)
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 180, 0, 35)
toggleButton.Position = UDim2.new(0, 15, 0, 35)
toggleButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113) 
toggleButton.Text = "СТАТУС: РАБОТАЕТ"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.TextSize = 13
toggleButton.Parent = mainFrame

local corner1 = Instance.new("UICorner")
corner1.CornerRadius = UDim.new(0, 6)
corner1.Parent = toggleButton

-- КНОПКА: Медленный фарм (280)
local slowButton = Instance.new("TextButton")
slowButton.Size = UDim2.new(0, 180, 0, 40)
slowButton.Position = UDim2.new(0, 15, 0, 80)
slowButton.BackgroundColor3 = Color3.fromRGB(241, 196, 15) 
slowButton.Text = "МЕДЛЕННЫЙ ФАРМ (280)"
slowButton.TextColor3 = Color3.fromRGB(0, 0, 0)
slowButton.Font = Enum.Font.SourceSansBold
slowButton.TextSize = 13
slowButton.Parent = mainFrame

local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0, 6)
corner2.Parent = slowButton

-- КНОПКА: Быстрый фарм (700)
local fastButton = Instance.new("TextButton")
fastButton.Size = UDim2.new(0, 180, 0, 40)
fastButton.Position = UDim2.new(0, 15, 0, 130)
fastButton.BackgroundColor3 = Color3.fromRGB(44, 62, 80) 
fastButton.Text = "БЫСТРЫЙ ФАРМ (700)"
fastButton.TextColor3 = Color3.fromRGB(200, 200, 200)
fastButton.Font = Enum.Font.SourceSansBold
fastButton.TextSize = 13
fastButton.Parent = mainFrame

local corner3 = Instance.new("UICorner")
corner3.CornerRadius = UDim.new(0, 6)
corner3.Parent = fastButton

-- ПОЛЕ ВВОДА КАСТОМНОЙ СКОРОСТИ
local speedInput = Instance.new("TextBox")
speedInput.Size = UDim2.new(0, 180, 0, 40)
speedInput.Position = UDim2.new(0, 15, 0, 185)
speedInput.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
speedInput.Text = "Своя скорость: 300"
speedInput.PlaceholderText = "Введите число..."
speedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
speedInput.Font = Enum.Font.SourceSansBold
speedInput.TextSize = 13
speedInput.ClearTextOnFocus = true -- Очищает поле при клике для удобства
speedInput.Parent = mainFrame

local corner4 = Instance.new("UICorner")
corner4.CornerRadius = UDim.new(0, 6)
corner4.Parent = speedInput

-- Функция для визуального сброса кнопок пресетов
local function resetButtonStyles()
    slowButton.BackgroundColor3 = Color3.fromRGB(44, 62, 80)
    slowButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    fastButton.BackgroundColor3 = Color3.fromRGB(44, 62, 80)
    fastButton.TextColor3 = Color3.fromRGB(200, 200, 200)
end

-- Логика кнопки Статуса
toggleButton.MouseButton1Click:Connect(function()
    _G.AutoFarmEnabled = not _G.AutoFarmEnabled
    if _G.AutoFarmEnabled then
        toggleButton.Text = "СТАТУС: РАБОТАЕТ"
        toggleButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    else
        toggleButton.Text = "СТАТУС: ПАУЗА"
        toggleButton.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
    end
end)

-- Логика кнопки Медленного режима
slowButton.MouseButton1Click:Connect(function()
    _G.FarmMode = "Slow"
    resetButtonStyles()
    slowButton.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
    slowButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    speedInput.Text = "Своя скорость: " .. tostring(_G.CustomSpeedValue)
end)

-- Логика кнопки Быстрого режима
fastButton.MouseButton1Click:Connect(function()
    _G.FarmMode = "Fast"
    resetButtonStyles()
    fastButton.BackgroundColor3 = Color3.fromRGB(231, 76, 60) 
    fastButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedInput.Text = "Своя скорость: " .. tostring(_G.CustomSpeedValue)
end)

-- Логика обработки ввода текста в TextBox
speedInput.FocusLost:Connect(function(enterPressed)
    local text = speedInput.Text
    local number = tonumber(text)
    
    -- Проверяем, ввёл ли игрок корректное число
    if number and number > 0 then
        _G.CustomSpeedValue = number
        _G.FarmMode = "Custom"
        resetButtonStyles() -- Сбрасываем стили стандартных кнопок
        speedInput.Text = "Своя скорость: " .. tostring(number)
        print("Установлена кастомная скорость полета: " .. tostring(number))
    else
        -- Если введено не число, возвращаем обратно старое значение
        speedInput.Text = "Ошибка! Число..."
        task.wait(1.5)
        if _G.FarmMode == "Custom" then
            speedInput.Text = "Своя скорость: " .. tostring(_G.CustomSpeedValue)
        else
            speedInput.Text = "Ввести свою скорость"
        end
    end
end)

----------------- НЕВИДИМАЯ ПЛАТФОРМА -----------------
local platform = workspace:FindFirstChild("FarmPlatform")
if not platform then
    platform = Instance.new("Part")
    platform.Name = "FarmPlatform"
    platform.Size = Vector3.new(12, 2, 12)
    platform.Transparency = 1 
    platform.Anchored = true
    platform.CanCollide = true
    platform.Parent = workspace
end

----------------- СЕРДЦЕВИНА ДВИЖЕНИЯ -----------------
local isAtChest = false
local timer = 0

runService.Heartbeat:Connect(function(deltaTime)
    if _G.AutoFarmEnabled == false then 
        platform.CanCollide = false
        return 
    end
    
    local character = localPlayer.Character
    if character == nil then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    
    if root and humanoid and humanoid.Health > 0 then
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        root.Velocity = Vector3.new(0, 0, 0)
        
        if isAtChest == false then
            platform.CanCollide = true
            
            -- Выбор скорости на основе активного режима в GUI
            local currentSpeed = 280
            if _G.FarmMode == "Fast" then
                currentSpeed = 700
            elseif _G.FarmMode == "Custom" then
                currentSpeed = _G.CustomSpeedValue
            end
            
            local nextZ = root.Position.Z + (currentSpeed * deltaTime)
            
            platform.CFrame = CFrame.new(X_LINE, FLY_HEIGHT - 2, nextZ)
            root.CFrame = CFrame.new(X_LINE, FLY_HEIGHT, nextZ)
            
            if nextZ >= TARGET_Z then
                isAtChest = true
                platform.CanCollide = false 
                timer = 0
            end
            
        else
            platform.CanCollide = false
            
            if root.Position.Y > -340 then
                root.Velocity = Vector3.new(0, -350, 0) 
                root.CFrame = CFrame.new(X_LINE, root.Position.Y, TARGET_Z)
            else
                root.Velocity = Vector3.new(0, 0, 0)
                root.CFrame = CFrame.new(X_LINE, -354, TARGET_Z)
            end
            
            timer = timer + deltaTime
            if timer >= 8.5 then
                humanoid.Health = 0 
            end
        end
    end
end)

localPlayer.CharacterAdded:Connect(function()
    isAtChest = false
    timer = 0
    task.wait(0.5)
end)
