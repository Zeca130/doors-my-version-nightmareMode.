--[[
    Advanced Lighting System для Roblox Doors
    Создает динамическую систему освещения с эффектами
    Включает: мерцание, затемнение, цветовые эффекты
]]

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- Конфигурация системы освещения
local LightingConfig = {
    -- Нормальное освещение
    Normal = {
        Brightness = 2,
        Ambient = Color3.fromRGB(150, 150, 150),
        OutdoorAmbient = Color3.fromRGB(127, 127, 127),
        FogStart = 100,
        FogEnd = 500,
        FogColor = Color3.fromRGB(192, 192, 192),
        ExposureCompensation = 0
    },
    
    -- Темное освещение (для хоррор эффектов)
    Dark = {
        Brightness = 0.5,
        Ambient = Color3.fromRGB(10, 10, 10),
        OutdoorAmbient = Color3.fromRGB(10, 10, 10),
        FogStart = 10,
        FogEnd = 50,
        FogColor = Color3.fromRGB(0, 0, 0),
        ExposureCompensation = -1
    },
    
    -- Красное освещение (опасность)
    Danger = {
        Brightness = 1,
        Ambient = Color3.fromRGB(100, 20, 20),
        OutdoorAmbient = Color3.fromRGB(80, 10, 10),
        FogStart = 20,
        FogEnd = 100,
        FogColor = Color3.fromRGB(50, 0, 0),
        ExposureCompensation = -0.5
    },
    
    -- Синее освещение (мистика)
    Mystic = {
        Brightness = 1.5,
        Ambient = Color3.fromRGB(20, 20, 100),
        OutdoorAmbient = Color3.fromRGB(10, 10, 80),
        FogStart = 30,
        FogEnd = 150,
        FogColor = Color3.fromRGB(0, 0, 50),
        ExposureCompensation = 0
    }
}

-- Текущий режим освещения
local currentMode = "Normal"
local isFlickering = false
local originalSettings = {}

-- Сохранение оригинальных настроек
local function SaveOriginalSettings()
    originalSettings = {
        Brightness = Lighting.Brightness,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
        FogColor = Lighting.FogColor,
        ExposureCompensation = Lighting.ExposureCompensation
    }
end

-- Применение настроек освещения
local function ApplyLightingSettings(settings, duration)
    duration = duration or 2
    
    local tween = TweenService:Create(
        Lighting,
        TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        settings
    )
    
    tween:Play()
    return tween
end

-- Смена режима освещения
local function SetLightingMode(mode, duration)
    if not LightingConfig[mode] then
        warn("Неизвестный режим освещения: " .. tostring(mode))
        return
    end
    
    currentMode = mode
    ApplyLightingSettings(LightingConfig[mode], duration)
    print("Режим освещения изменен на: " .. mode)
end

-- Эффект мерцания света
local function FlickerLights(duration, intensity)
    if isFlickering then return end
    
    isFlickering = true
    intensity = intensity or 0.5
    local startTime = tick()
    
    task.spawn(function()
        local originalBrightness = Lighting.Brightness
        
        while tick() - startTime < duration do
            -- Случайное мерцание
            local flicker = math.random() < intensity
            
            if flicker then
                Lighting.Brightness = math.random(0, 10) / 10
                
                -- Мерцание света в комнатах
                for _, room in pairs(Workspace.CurrentRooms:GetChildren()) do
                    for _, light in pairs(room:GetDescendants()) do
                        if light:IsA("Light") then
                            light.Enabled = math.random() > 0.5
                        end
                    end
                end
            else
                Lighting.Brightness = originalBrightness
            end
            
            task.wait(math.random(1, 10) / 100)
        end
        
        -- Восстановление нормального освещения
        Lighting.Brightness = originalBrightness
        
        for _, room in pairs(Workspace.CurrentRooms:GetChildren()) do
            for _, light in pairs(room:GetDescendants()) do
                if light:IsA("Light") then
                    light.Enabled = true
                end
            end
        end
        
        isFlickering = false
        print("Мерцание завершено")
    end)
end

-- Постепенное затемнение
local function FadeToBlack(duration)
    duration = duration or 3
    
    local darkSettings = {
        Brightness = 0,
        Ambient = Color3.fromRGB(0, 0, 0),
        OutdoorAmbient = Color3.fromRGB(0, 0, 0),
        FogStart = 0,
        FogEnd = 10,
        FogColor = Color3.fromRGB(0, 0, 0),
        ExposureCompensation = -2
    }
    
    ApplyLightingSettings(darkSettings, duration)
    print("Затемнение активировано")
end

-- Восстановление освещения
local function RestoreLighting(duration)
    duration = duration or 3
    ApplyLightingSettings(originalSettings, duration)
    print("Освещение восстановлено")
end

-- Пульсирующий эффект
local function PulseEffect(color, duration, pulseSpeed)
    color = color or Color3.fromRGB(255, 0, 0)
    duration = duration or 10
    pulseSpeed = pulseSpeed or 1
    
    task.spawn(function()
        local startTime = tick()
        local originalAmbient = Lighting.Ambient
        
        while tick() - startTime < duration do
            local pulse = (math.sin(tick() * pulseSpeed) + 1) / 2
            Lighting.Ambient = originalAmbient:Lerp(color, pulse)
            task.wait()
        end
        
        Lighting.Ambient = originalAmbient
        print("Пульсация завершена")
    end)
end

-- Эффект грозы
local function ThunderEffect()
    task.spawn(function()
        local originalBrightness = Lighting.Brightness
        
        -- Вспышка молнии
        Lighting.Brightness = 10
        task.wait(0.1)
        Lighting.Brightness = originalBrightness
        task.wait(0.05)
        Lighting.Brightness = 10
        task.wait(0.1)
        Lighting.Brightness = originalBrightness
        
        -- Звук грома
        local thunder = Instance.new("Sound")
        thunder.SoundId = "rbxassetid://1843619849"
        thunder.Volume = 0.5
        thunder.Parent = Workspace
        thunder:Play()
        
        task.delay(3, function()
            thunder:Destroy()
        end)
        
        print("Эффект грозы воспроизведен")
    end)
end

-- Система автоматических эффектов
local function StartAutomaticEffects()
    task.spawn(function()
        while true do
            wait(math.random(60, 180)) -- Случайная задержка 1-3 минуты
            
            local effects = {
                function() FlickerLights(5, 0.3) end,
                function() ThunderEffect() end,
                function() 
                    SetLightingMode("Dark", 2)
                    wait(10)
                    SetLightingMode("Normal", 2)
                end
            }
            
            -- Выбор случайного эффекта
            local randomEffect = effects[math.random(1, #effects)]
            randomEffect()
        end
    end)
end

-- Инициализация системы
local function Initialize()
    print("=== Advanced Lighting System ===")
    SaveOriginalSettings()
    print("Оригинальные настройки сохранены")
    
    -- Применение начальных настроек
    SetLightingMode("Normal", 0)
    
    -- Запуск автоматических эффектов
    StartAutomaticEffects()
    
    print("Система освещения активна!")
end

-- Экспорт функций для использования в других скриптах
_G.LightingSystem = {
    SetMode = SetLightingMode,
    Flicker = FlickerLights,
    FadeToBlack = FadeToBlack,
    Restore = RestoreLighting,
    Pulse = PulseEffect,
    Thunder = ThunderEffect
}

-- Запуск системы
Initialize()

-- Примеры использования:
-- _G.LightingSystem.SetMode("Dark", 3)
-- _G.LightingSystem.Flicker(10, 0.7)
-- _G.LightingSystem.Thunder()
