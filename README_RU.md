# 🚪 Roblox Doors - Кастомные Скрипты

Коллекция профессиональных скриптов для Roblox Doors с кастомными сущностями, эффектами освещения и системой управления.

## 📋 Содержание

1. [Установка](#установка)
2. [Скрипты](#скрипты)
3. [Использование](#использование)
4. [Настройка](#настройка)
5. [Примеры](#примеры)

---

## 🔧 Установка

### Метод 1: Прямая загрузка
```lua
loadstring(game:HttpGet("URL_ВАШЕГО_СКРИПТА"))()
```

### Метод 2: Через Executor
1. Откройте ваш executor (Synapse X, KRNL, Fluxus и т.д.)
2. Скопируйте содержимое нужного скрипта
3. Вставьте в executor и нажмите Execute

---

## 📦 Скрипты

### 1. **CustomEntity_Shadow.lua**
Кастомная сущность "Shadow" с уникальными характеристиками.

**Особенности:**
- ⚡ Высокая скорость (250% от Rush)
- 💡 Мерцание света перед появлением
- 🎯 Множественные циклы атак (2-4)
- 🎬 Кастомный джампскер
- 📝 Уникальные сообщения о смерти
- 🏆 Система достижений

**Использование:**
```lua
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()
```

---

### 2. **MultiEntity_Manager.lua**
Менеджер для управления несколькими сущностями одновременно.

**Особенности:**
- 🎲 Система случайного спавна
- ⏱️ Настраиваемые задержки
- 🔄 Повторяющиеся спавны
- 📊 Мониторинг производительности
- 📝 Детальное логирование

**Конфигурация:**
```lua
local EntityConfig = {
    {
        Name = "Rusher",
        URL = "URL_СКРИПТА",
        SpawnDelay = 120,      -- Задержка в секундах
        SpawnChance = 0.7,     -- Шанс спавна (0-1)
        Repeatable = true,     -- Повторяющийся спавн
        RepeatInterval = 180   -- Интервал повтора
    }
}
```

---

### 3. **Advanced_Lighting_System.lua**
Продвинутая система освещения с динамическими эффектами.

**Режимы освещения:**
- 🌟 **Normal** - Обычное освещение
- 🌑 **Dark** - Темное освещение (хоррор)
- 🔴 **Danger** - Красное освещение (опасность)
- 🔵 **Mystic** - Синее освещение (мистика)

**Эффекты:**
- ⚡ Мерцание света
- 🌩️ Эффект грозы
- 💓 Пульсирующее освещение
- 🌑 Затемнение экрана

**Использование:**
```lua
-- Загрузка системы
loadstring(game:HttpGet("PATH/Advanced_Lighting_System.lua"))()

-- Использование функций
_G.LightingSystem.SetMode("Dark", 3)        -- Темный режим за 3 секунды
_G.LightingSystem.Flicker(10, 0.7)          -- Мерцание 10 сек, интенсивность 0.7
_G.LightingSystem.Thunder()                 -- Эффект грозы
_G.LightingSystem.FadeToBlack(5)            -- Затемнение за 5 секунд
_G.LightingSystem.Restore(3)                -- Восстановление за 3 секунды
```

---

### 4. **Main_Loader.lua**
Главный загрузчик со всеми системами.

**Возможности:**
- 📦 Модульная система загрузки
- 📊 Мониторинг производительности
- 🔔 Система уведомлений
- 📝 Детальное логирование
- 🛡️ Защита от ошибок

**Конфигурация:**
```lua
local Config = {
    ScriptName = "Custom Doors Script",
    Version = "1.0",
    
    Modules = {
        CustomEntities = true,   -- Кастомные сущности
        LightingSystem = true,   -- Система освещения
        SoundEffects = true,     -- Звуковые эффекты
        Achievements = true,     -- Достижения
    },
    
    Debug = {
        Enabled = true,          -- Отладка
        ShowNotifications = true,
        LogLevel = "INFO"
    }
}
```

---

## 🎮 Использование

### Быстрый старт

1. **Запуск одной сущности:**
```lua
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()
```

2. **Запуск с системой освещения:**
```lua
-- Сначала загрузите систему освещения
loadstring(game:HttpGet("PATH/Advanced_Lighting_System.lua"))()

-- Затем загрузите сущность
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()

-- Активируйте темный режим
_G.LightingSystem.SetMode("Dark", 2)
```

3. **Полная загрузка всех систем:**
```lua
loadstring(game:HttpGet("PATH/Main_Loader.lua"))()
```

---

## ⚙️ Настройка

### Создание своей сущности

```lua
local entity = Spawner.createEntity({
    CustomName = "МояСущность",
    Model = "rbxassetid://ВАША_МОДЕЛЬ",
    Speed = 200,              -- Скорость (100 = Rush)
    DelayTime = 5,            -- Задержка перед спавном
    CanKill = true,           -- Может убивать
    KillRange = 30,           -- Дистанция убийства
    BreakLights = true,       -- Ломает свет
    
    FlickerLights = {
        true,                 -- Включено
        60                    -- Длительность мерцания
    },
    
    Cycles = {
        Min = 1,              -- Минимум циклов
        Max = 3,              -- Максимум циклов
        WaitTime = 5,         -- Время ожидания
    },
    
    CustomDialog = {
        {"Сообщение 1", "Сообщение 2"},
        {"Сообщение при второй смерти"}
    }
})

Spawner.runEntity(entity)
```

### Настройка освещения

```lua
-- Создание своего режима освещения
LightingConfig.MyMode = {
    Brightness = 1.5,
    Ambient = Color3.fromRGB(100, 50, 150),
    FogStart = 20,
    FogEnd = 100,
    FogColor = Color3.fromRGB(50, 25, 75)
}

-- Применение
_G.LightingSystem.SetMode("MyMode", 3)
```

---

## 📚 Примеры

### Пример 1: Сущность с эффектами
```lua
-- Загрузка систем
loadstring(game:HttpGet("PATH/Advanced_Lighting_System.lua"))()
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()

-- При спавне сущности активируем эффекты
task.spawn(function()
    wait(5)
    _G.LightingSystem.Flicker(5, 0.8)
    wait(5)
    _G.LightingSystem.SetMode("Dark", 2)
end)
```

### Пример 2: Множественные сущности
```lua
-- Загрузка менеджера
loadstring(game:HttpGet("PATH/MultiEntity_Manager.lua"))()

-- Сущности будут спавниться автоматически
-- согласно конфигурации в скрипте
```

### Пример 3: Кастомный сценарий
```lua
-- Загрузка всех систем
loadstring(game:HttpGet("PATH/Main_Loader.lua"))()

-- Создание кастомного сценария
task.spawn(function()
    -- Ожидание комнаты 50
    repeat 
        wait() 
    until game.ReplicatedStorage.GameData.LatestRoom.Value >= 50
    
    -- Активация темного режима
    _G.LightingSystem.SetMode("Dark", 3)
    
    -- Мерцание света
    wait(3)
    _G.LightingSystem.Flicker(10, 0.9)
    
    -- Спавн сущности
    wait(5)
    loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()
end)
```

---

## 🎯 Советы и рекомендации

### Производительность
- ⚠️ Не загружайте слишком много сущностей одновременно
- 📊 Используйте систему мониторинга для отслеживания FPS
- 🔄 Настройте интервалы спавна для оптимизации

### Безопасность
- 🛡️ Всегда используйте `pcall()` для защиты от ошибок
- 📝 Включайте логирование для отладки
- ⚡ Тестируйте скрипты в приватном сервере

### Совместимость
- ✅ Скрипты работают с большинством executors
- ✅ Совместимы с оригинальной игрой Doors
- ⚠️ Могут конфликтовать с другими модификациями

---

## 🐛 Решение проблем

### Сущность не спавнится
```lua
-- Проверьте, загружена ли игра
if game.ReplicatedStorage:FindFirstChild("GameData") then
    print("Игра загружена")
else
    print("Ожидание загрузки игры...")
end
```

### Освещение не меняется
```lua
-- Убедитесь, что система загружена
if _G.LightingSystem then
    print("Система освещения активна")
    _G.LightingSystem.SetMode("Dark", 2)
else
    print("Система освещения не загружена!")
end
```

### Ошибки в консоли
```lua
-- Включите детальное логирование
Config.Debug.Enabled = true
Config.Debug.LogLevel = "INFO"
```

---

## 📞 Поддержка

Если у вас возникли проблемы или вопросы:
1. Проверьте раздел "Решение проблем"
2. Убедитесь, что используете последнюю версию скриптов
3. Проверьте консоль на наличие ошибок

---

## 📄 Лицензия

Эти скрипты предоставляются "как есть" для образовательных целей.
Используйте на свой страх и риск.

---

## 🌟 Благодарности

- Создателям Roblox Doors
- Сообществу разработчиков скриптов
- Всем тестерам и контрибьюторам

---

**Версия:** 1.0  
**Дата обновления:** 2025  
**Автор:** Blackbox AI

---

## 🚀 Быстрые команды

```lua
-- Загрузка всего
loadstring(game:HttpGet("PATH/Main_Loader.lua"))()

-- Только сущность
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()

-- Только освещение
loadstring(game:HttpGet("PATH/Advanced_Lighting_System.lua"))()

-- Менеджер сущностей
loadstring(game:HttpGet("PATH/MultiEntity_Manager.lua"))()
```

---

**Приятной игры! 🎮**
