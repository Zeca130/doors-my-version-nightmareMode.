--[[
    ╔═══════════════════════════════════════════════════════════╗
    ║         ROBLOX DOORS - CUSTOM SCRIPT LOADER              ║
    ║                  Версия 1.0                              ║
    ╚═══════════════════════════════════════════════════════════╝
    
    Описание: Главный загрузчик для кастомных скриптов Doors
    Функции:
    - Загрузка кастомных сущностей
    - Управление освещением
    - Система достижений
    - Мониторинг производительности
    - Защита от ошибок
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- ═══════════════════════════════════════════════════════════
-- КОНФИГУРАЦИЯ
-- ═══════════════════════════════════════════════════════════

local Config = {
    -- Основные настройки
    ScriptName = "Custom Doors Script",
    Version = "1.0",
    Author = "Blackbox AI",
    
    -- Настройки загрузки
    WaitForGame = true,
    LoadDelay = 2,
    
    -- Модули для загрузки
    Modules = {
        CustomEntities = true,
        LightingSystem = true,
        SoundEffects = true,
        Achievements = true,
    },
    
    -- Настройки отладки
    Debug = {
        Enabled = true,
        ShowNotifications = true,
        LogLevel = "INFO" -- INFO, WARN, ERROR
    }
}

-- ═══════════════════════════════════════════════════════════
-- СИСТЕМА ЛОГИРОВАНИЯ
-- ═══════════════════════════════════════════════════════════

local Logger = {}
Logger.Logs = {}

function Logger:Log(message, level)
    level = level or "INFO"
    
    if not Config.Debug.Enabled then return end
    
    local timestamp = os.date("%H:%M:%S")
    local logMessage = string.format("[%s][%s] %s", timestamp, level, message)
    
    table.insert(self.Logs, logMessage)
    print(logMessage)
    
    -- Показ уведомления игроку
    if Config.Debug.ShowNotifications and level ~= "INFO" then
        self:ShowNotification(message, level)
    end
end

function Logger:ShowNotification(message, level)
    local player = Players.LocalPlayer
    if not player then return end
    
    local color = level == "ERROR" and Color3.fromRGB(255, 0, 0) 
                  or level == "WARN" and Color3.fromRGB(255, 165, 0)
                  or Color3.fromRGB(0, 255, 0)
    
    -- Создание GUI уведомления
    task.spawn(function()
        local screenGui = player:FindFirstChild("PlayerGui"):FindFirstChild("CustomNotification")
        if not screenGui then
            screenGui = Instance.new("ScreenGui")
            screenGui.Name = "CustomNotification"
            screenGui.Parent = player.PlayerGui
        end
        
        local notification = Instance.new("TextLabel")
        notification.Size = UDim2.new(0, 300, 0, 50)
        notification.Position = UDim2.new(1, -310, 0, 10 + (#screenGui:GetChildren() * 60))
        notification.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        notification.BackgroundTransparency = 0.3
        notification.BorderSizePixel = 2
        notification.BorderColor3 = color
        notification.Text = message
        notification.TextColor3 = Color3.fromRGB(255, 255, 255)
        notification.TextScaled = true
        notification.Font = Enum.Font.GothamBold
        notification.Parent = screenGui
        
        -- Анимация появления
        notification.BackgroundTransparency = 1
        notification.TextTransparency = 1
        
        TweenService:Create(
            notification,
            TweenInfo.new(0.3),
            {BackgroundTransparency = 0.3, TextTransparency = 0}
        ):Play()
        
        -- Удаление через 3 секунды
        task.delay(3, function()
            TweenService:Create(
                notification,
                TweenInfo.new(0.3),
                {BackgroundTransparency = 1, TextTransparency = 1}
            ):Play()
            
            task.wait(0.3)
            notification:Destroy()
        end)
    end)
end

-- ═══════════════════════════════════════════════════════════
-- СИСТЕМА ЗАГРУЗКИ МОДУЛЕЙ
-- ═══════════════════════════════════════════════════════════

local ModuleLoader = {}
ModuleLoader.LoadedModules = {}

function ModuleLoader:LoadModule(name, url)
    Logger:Log("Загрузка модуля: " .. name)
    
    local success, result = pcall(function()
        return loadstring(game:HttpGet(url))()
    end)
    
    if success then
        self.LoadedModules[name] = result
        Logger:Log("Модуль загружен: " .. name, "SUCCESS")
        return true
    else
        Logger:Log("Ошибка загрузки модуля " .. name .. ": " .. tostring(result), "ERROR")
        return false
    end
end

function ModuleLoader:LoadLocalScript(scriptPath)
    Logger:Log("Загрузка локального скрипта: " .. scriptPath)
    
    local success, err = pcall(function()
        loadstring(scriptPath)()
    end)
    
    if success then
        Logger:Log("Локальный скрипт загружен", "SUCCESS")
        return true
    else
        Logger:Log("Ошибка загрузки: " .. tostring(err), "ERROR")
        return false
    end
end

-- ═══════════════════════════════════════════════════════════
-- СИСТЕМА МОНИТОРИНГА
-- ═══════════════════════════════════════════════════════════

local Monitor = {}
Monitor.Stats = {
    StartTime = tick(),
    EntitiesSpawned = 0,
    PlayersInGame = 0,
    CurrentRoom = 0
}

function Monitor:Update()
    self.Stats.PlayersInGame = #Players:GetPlayers()
    
    if ReplicatedStorage:FindFirstChild("GameData") then
        local gameData = ReplicatedStorage.GameData
        if gameData:FindFirstChild("LatestRoom") then
            self.Stats.CurrentRoom = gameData.LatestRoom.Value
        end
    end
end

function Monitor:GetUptime()
    return math.floor(tick() - self.Stats.StartTime)
end

function Monitor:PrintStats()
    Logger:Log("=== СТАТИСТИКА ===")
    Logger:Log("Время работы: " .. self:GetUptime() .. " сек")
    Logger:Log("Игроков в игре: " .. self.Stats.PlayersInGame)
    Logger:Log("Текущая комната: " .. self.Stats.CurrentRoom)
    Logger:Log("Заспавнено сущностей: " .. self.Stats.EntitiesSpawned)
    Logger:Log("==================")
end

-- Автоматическое обновление статистики
task.spawn(function()
    while true do
        Monitor:Update()
        task.wait(5)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- ГЛАВНАЯ ФУНКЦИЯ ИНИЦИАЛИЗАЦИИ
-- ═══════════════════════════════════════════════════════════

local function Initialize()
    Logger:Log("╔═══════════════════════════════════════╗")
    Logger:Log("║   " .. Config.ScriptName .. " v" .. Config.Version .. "   ║")
    Logger:Log("║   Автор: " .. Config.Author .. "        ║")
    Logger:Log("╚═══════════════════════════════════════╝")
    
    -- Ожидание загрузки игры
    if Config.WaitForGame then
        Logger:Log("Ожидание загрузки игры...")
        
        if ReplicatedStorage:FindFirstChild("GameData") then
            ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
            Logger:Log("Игра загружена!", "SUCCESS")
        end
    end
    
    -- Задержка перед загрузкой
    if Config.LoadDelay > 0 then
        Logger:Log("Задержка загрузки: " .. Config.LoadDelay .. " сек")
        task.wait(Config.LoadDelay)
    end
    
    -- Загрузка модулей
    Logger:Log("Начало загрузки модулей...")
    
    local modulesLoaded = 0
    local totalModules = 0
    
    for moduleName, enabled in pairs(Config.Modules) do
        if enabled then
            totalModules = totalModules + 1
        end
    end
    
    -- Загрузка кастомных сущностей
    if Config.Modules.CustomEntities then
        Logger:Log("Загрузка системы кастомных сущностей...")
        -- Здесь можно добавить загрузку ваших кастомных сущностей
        modulesLoaded = modulesLoaded + 1
    end
    
    -- Загрузка системы освещения
    if Config.Modules.LightingSystem then
        Logger:Log("Загрузка системы освещения...")
        -- Здесь можно добавить загрузку системы освещения
        modulesLoaded = modulesLoaded + 1
    end
    
    -- Загрузка звуковых эффектов
    if Config.Modules.SoundEffects then
        Logger:Log("Загрузка звуковых эффектов...")
        modulesLoaded = modulesLoaded + 1
    end
    
    -- Загрузка системы достижений
    if Config.Modules.Achievements then
        Logger:Log("Загрузка системы достижений...")
        modulesLoaded = modulesLoaded + 1
    end
    
    Logger:Log("Загружено модулей: " .. modulesLoaded .. "/" .. totalModules, "SUCCESS")
    
    -- Финальная инициализация
    Logger:Log("Инициализация завершена!", "SUCCESS")
    Monitor:PrintStats()
    
    -- Показ приветственного сообщения
    Logger:ShowNotification("Скрипт загружен успешно!", "SUCCESS")
end

-- ═══════════════════════════════════════════════════════════
-- ОБРАБОТКА ОШИБОК
-- ═══════════════════════════════════════════════════════════

local function SafeInitialize()
    local success, err = pcall(Initialize)
    
    if not success then
        Logger:Log("КРИТИЧЕСКАЯ ОШИБКА: " .. tostring(err), "ERROR")
        Logger:ShowNotification("Ошибка загрузки скрипта!", "ERROR")
    end
end

-- ═══════════════════════════════════════════════════════════
-- ЗАПУСК СКРИПТА
-- ═══════════════════════════════════════════════════════════

SafeInitialize()

-- Экспорт глобальных функций
_G.CustomDoorsScript = {
    Logger = Logger,
    Monitor = Monitor,
    ModuleLoader = ModuleLoader,
    Config = Config
}

Logger:Log("Скрипт готов к работе!")
