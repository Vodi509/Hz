-- GUI "Морат-Хаос" - чистые визуальные приколы без воздействия на геймплей
-- Работает в любой игре Roblox

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

-- Создаём GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MoratChaos"
screenGui.Parent = player.PlayerGui

-- ОСНОВНОЕ ОКНО
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 350, 0, 480)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -240)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 3
mainFrame.BorderColor3 = Color3.fromRGB(255, 0, 200)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- ЗАГОЛОВОК
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(255, 0, 200)
title.BackgroundTransparency = 0.3
title.Text = "🔥 МОРАТ-ХАОС 🔥"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = mainFrame

-- КНОПКА ЗАКРЫТИЯ
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -37, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.Parent = mainFrame
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- СОЗДАНИЕ КНОПОК
local function createChaosButton(y, text, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = color
    btn.BackgroundTransparency = 0.2
    btn.BorderSizePixel = 2
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 15
    btn.Parent = mainFrame
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ===== КНОПКИ (НЕ ТРОГАЮТ ГЕЙМПЛЕЙ) =====

-- 1. ЭКРАННЫЙ ШУМ
createChaosButton(45, "📺 ЭКРАННЫЙ ШУМ", Color3.fromRGB(100, 0, 150), function()
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 0.5
    frame.ZIndex = 999
    frame.Parent = player.PlayerGui
    
    local noise = Instance.new("ImageLabel")
    noise.Size = UDim2.new(1, 0, 1, 0)
    noise.Image = "rbxassetid://5738021472" -- текстура шума
    noise.BackgroundTransparency = 1
    noise.ZIndex = 1000
    noise.Parent = frame
    
    game:GetService("TweenService"):Create(frame, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    wait(0.5)
    frame:Destroy()
end)

-- 2. РАДУЖНЫЙ СВЕТ
createChaosButton(95, "🌈 РАДУЖНЫЙ СВЕТ", Color3.fromRGB(200, 0, 100), function()
    local lights = {}
    for i = 1, 20 do
        local light = Instance.new("PointLight")
        light.Parent = player.Character or player.CharacterAdded:Wait()
        light.Color = Color3.fromHSV(i/20, 1, 1)
        light.Range = 10
        light.Brightness = 2
        table.insert(lights, light)
    end
    wait(3)
    for _, l in pairs(lights) do l:Destroy() end
end)

-- 3. ВЗРЫВ ЦВЕТОВ
createChaosButton(145, "🎆 ВЗРЫВ ЦВЕТОВ", Color3.fromRGB(0, 150, 200), function()
    local pos = mouse.Hit.Position or Vector3.new(0, 5, 0)
    for i = 1, 30 do
        local part = Instance.new("Part")
        part.Size = Vector3.new(1, 1, 1)
        part.Position = pos + Vector3.new(math.random(-10, 10), math.random(0, 10), math.random(-10, 10))
        part.Color = Color3.fromHSV(math.random(), 1, 1)
        part.Material = Enum.Material.Neon
        part.Anchored = true
        part.CanCollide = false
        part.Parent = workspace
        game:GetService("Debris"):AddItem(part, 2)
    end
end)

-- 4. СМЕНА ФОНА GUI
createChaosButton(195, "🎨 СМЕНА ЦВЕТА GUI", Color3.fromRGB(50, 200, 50), function()
    local colors = {Color3.fromRGB(255,0,0), Color3.fromRGB(0,255,0), Color3.fromRGB(0,0,255), Color3.fromRGB(255,255,0), Color3.fromRGB(255,0,255)}
    local randomColor = colors[math.random(#colors)]
    mainFrame.BorderColor3 = randomColor
    title.BackgroundColor3 = randomColor
end)

-- 5. ПАДАЮЩИЕ ЗВЁЗДЫ
createChaosButton(245, "⭐ ПАДАЮЩИЕ ЗВЁЗДЫ", Color3.fromRGB(200, 200, 0), function()
    for i = 1, 15 do
        local star = Instance.new("Part")
        star.Size = Vector3.new(0.5, 0.5, 0.5)
        star.Position = Vector3.new(math.random(-50, 50), math.random(20, 40), math.random(-50, 50))
        star.Color = Color3.fromRGB(255, 255, 255)
        star.Material = Enum.Material.Neon
        star.Anchored = false
        star.CanCollide = false
        star.Parent = workspace
        star.Velocity = Vector3.new(math.random(-10, 10), -30, math.random(-10, 10))
        game:GetService("Debris"):AddItem(star, 3)
    end
end)

-- 6. ФЕЙЕРВЕРК В ЧАТЕ
createChaosButton(295, "💬 ФЕЙЕРВЕРК В ЧАТЕ", Color3.fromRGB(255, 150, 0), function()
    local messages = {"🔥", "💥", "⚡", "🌟", "🎉", "✨", "🚀", "💫", "🌈", "🎆"}
    for i = 1, 20 do
        local msg = Instance.new("Message")
        msg.Text = messages[math.random(#messages)] .. "  " .. messages[math.random(#messages)]
        msg.Parent = game:GetService("Players").LocalPlayer
        wait(0.1)
    end
end)

-- 7. ВИБРАЦИЯ ЭКРАНА
createChaosButton(345, "📱 ВИБРАЦИЯ ЭКРАНА", Color3.fromRGB(150, 0, 200), function()
    local originalPos = mainFrame.Position
    for i = 1, 10 do
        mainFrame.Position = mainFrame.Position + UDim2.new(math.random(-10, 10)/1000, 0, math.random(-10, 10)/1000, 0)
        wait(0.05)
    end
    mainFrame.Position = originalPos
end)

-- 8. ЗВУКОВОЙ ХАОС
createChaosButton(395, "🔊 ЗВУКОВОЙ ХАОС", Color3.fromRGB(200, 50, 50), function()
    local soundIds = {9125021608, 9125021849, 9125022040, 9125022250}
    for i = 1, 5 do
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://" .. soundIds[math.random(#soundIds)]
        sound.Parent = workspace
        sound.PlayOnRemove = true
        sound.Volume = 0.5
        sound:Destroy()
        wait(0.3)
    end
end)

-- КНОПКА СТОП
local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(0.9, 0, 0, 40)
stopBtn.Position = UDim2.new(0.05, 0, 0, 440)
stopBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
stopBtn.BackgroundTransparency = 0.2
stopBtn.BorderSizePixel = 2
stopBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
stopBtn.Text = "⛔ ОСТАНОВИТЬ ВСЁ"
stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stopBtn.Font = Enum.Font.GothamBold
stopBtn.TextSize = 16
stopBtn.Parent = mainFrame
stopBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
    for _, child in pairs(workspace:GetChildren()) do
        if child:IsA("Sound") or child:IsA("Part") and child.Material == Enum.Material.Neon then
            child:Destroy()
        end
    end
end)

print("[Морат] GUI загружен. Наслаждайся хаосом без последствий!")
