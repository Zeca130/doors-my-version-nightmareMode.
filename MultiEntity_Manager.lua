--[[
    Multi-Entity Manager
    Управляет несколькими сущностями одновременно
    Включает систему спавна с задержками и случайным выбором
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- Конфигурация сущностей
local EntityConfig = {
    -- Быстрая сущность
    {
        Name = "Rusher",
        URL = "https://raw.githubusercontent.com/Zeca130/doors-my-version-nightmareMode./refs/heads/main/Nightmare%20rush",
        SpawnDelay = 120, -- Спавн через 2 минуты
        SpawnChance = 0.7, -- 70% шанс спавна
        Repeatable = true,
        RepeatInterval = 180 -- Повтор каждые 3 минуты
    },
    
    -- Медленная сущность
    {
        Name = "Stalker",
        URL = "https://raw.githubusercontent.com/Zeca130/doors-my-version-nightmareMode./refs/heads/main/Silence",
        SpawnDelay = 300, -- Спавн через 5 минут
        SpawnChance = 0.5, -- 50% шанс спавна
        Repeatable = true,
        RepeatInterval = 400
    },
    
    -- Редкая сущность
    {
        Name = "Nightmare",
        URL = "https://raw.githubusercontent.com/Zeca130/doors-my-version-nightmareMode./refs/heads/main/Nightmare%20entity",
        SpawnDelay = 600, -- Спавн через 10 минут
        SpawnChance = 0.3, -- 30% шанс спавна
        Repeatable = false,
        RepeatInterval = 0
    }
}

-- Система логирования
local function Log(message, level)
    level = level or "INFO"
    local timestamp = os.date("%H:%M:%S")
    print(string.format("[%s][%s] %s", timestamp, level, message))
end

-- Функция спавна сущности
local function SpawnEntity(config)
    task.spawn(function()
        pcall(function()
            Log("Попытка спавна: " .. config.Name)
            
            -- Проверка шанса спавна
            if math.random() > config.SpawnChance then
                Log("Спавн отменен (не прошел проверку шанса): " .. config.Name, "WARN")
                return
            end
            
            -- Загрузка и выполнение скрипта сущности
            local success, err = pcall(function()
                loadstring(game:HttpGet(config.URL))()
            end)
            
            if success then
                Log("Успешно заспавнена: " .. config.Name, "SUCCESS")
            else
                Log("Ошибка спавна " .. config.Name .. ": " .. tostring(err), "ERROR")
            end
        end)
    end)
end

-- Функция управления повторяющимися спавнами
local function ManageRepeatingSpawns(config)
    if not config.Repeatable then return end
    
    task.spawn(function()
        wait(config.SpawnDelay)
        
        while true do
            SpawnEntity(config)
            wait(config.RepeatInterval)
        end
    end)
end

-- Инициализация менеджера
local function InitializeManager()
    Log("=== Инициализация Multi-Entity Manager ===")
    Log("Загружено конфигураций: " .. #EntityConfig)
    
    -- Ожидание загрузки игры
    ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
    Log("Игра загружена, начинаем спавн сущностей")
    
    -- Запуск всех сущностей
    for _, config in ipairs(EntityConfig) do
        -- Первоначальный спавн с задержкой
        task.spawn(function()
            wait(config.SpawnDelay)
            SpawnEntity(config)
        end)
        
        -- Настройка повторяющихся спавнов
        ManageRepeatingSpawns(config)
        
        Log(string.format(
            "Настроена сущность: %s (Задержка: %ds, Шанс: %d%%, Повтор: %s)",
            config.Name,
            config.SpawnDelay,
            config.SpawnChance * 100,
            config.Repeatable and "Да" or "Нет"
        ))
    end
    
    Log("=== Менеджер успешно инициализирован ===")
end

-- Система мониторинга производительности
local function StartPerformanceMonitor()
    task.spawn(function()
        while true do
            wait(60) -- Проверка каждую минуту
            
            local stats = {
                FPS = math.floor(1 / RunService.Heartbeat:Wait()),
                Memory = math.floor(collectgarbage("count")),
                Players = #game.Players:GetPlayers()
            }
            
            Log(string.format(
                "Статистика: FPS=%d, Память=%dKB, Игроки=%d",
                stats.FPS,
                stats.Memory,
                stats.Players
            ))
        end
    end)
end

-- Запуск системы
InitializeManager()
StartPerformanceMonitor()

Log("Multi-Entity Manager активен и работает!")
