--[[
    Custom Entity: Shadow
    Описание: Темная сущность, которая преследует игрока через комнаты
    Особенности: Мерцание света, высокая скорость, требует укрытия
]]

-- Ожидание загрузки комнаты
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

-- Загрузка спавнера сущностей
local Spawner = loadstring(game:HttpGet('https://raw.githubusercontent.com/MuhXd/DoorSuff/main/OtherSuff/DoorEntitySpawn%2BSource'))()

-- Создание кастомной сущности
local entity = Spawner.createEntity({
    CustomName = "Shadow", -- Имя сущности
    Model = "rbxassetid://11401769490", -- Модель сущности
    Speed = 250, -- Скорость (250% от стандартной скорости Rush)
    DelayTime = 5, -- Задержка перед спавном (секунды)
    HeightOffset = 3,
    CanKill = true,
    NoDieOnCrouching = false,
    NoHiding = false,
    AntiCrucifix = false,
    KillRange = 35,
    OneRoom = false,
    DieOnLook = false,
    BreakLights = true,
    BackwardsMovement = false,
    
    MovementDeath = {
        false, -- Включено?
        '1',  -- '1' = мгновенная смерть | '2' = смерть при взгляде
    },
    
    FlickerLights = {
        true, -- Включено/Выключено
        60 -- Время мерцания (секунды)
    },
    
    Cycles = {
        Min = 2,
        Max = 4,
        WaitTime = 3,
    },
    
    CamShake = {
        true, -- Включено/Выключено
        {5, 25, 0.1, 1}, -- Параметры тряски камеры
        120, -- Дистанция начала тряски
    },
    
    Jumpscare = {
        true, -- Включено/Выключено
        {
            Type = "1", -- Тип джампскера
            Image1 = "rbxassetid://11401769490", -- Первое изображение
            Image2 = "rbxassetid://11401769490", -- Второе изображение
            Shake = true,
            Sound1 = {
                "5567523008", -- ID звука
                { Volume = 0.5 }, -- Громкость
            },
            Sound2 = {
                "5567523008", -- ID звука
                { Volume = 2 }, -- Громкость
            },
            Flashing = {
                true, -- Включено/Выключено
                Color3.fromRGB(0, 0, 0), -- Черный цвет для эффекта
            },
            Tease = {
                true, -- Включено/Выключено
                Min = 1,
                Max = 3,
            },
        },
    },
    
    Color = 'GuidingLight', -- Цвет подсказок (GuidingLight = синий, CuriousLight = желтый)
    DiffrentMessages = true,
    
    CustomDialog = {  
        {"Вы погибли от Shadow.", "Эта сущность движется очень быстро.", "Прячьтесь в шкафах, когда свет начинает мерцать!", "Будьте внимательны к звукам."},
        {"Shadow снова вас нашла...", "Реагируйте быстрее на мерцание света!"},
        {"Третья попытка?", "Shadow не прощает медлительности.", "Прячьтесь немедленно при первых признаках!"},
        {"Shadow становится сильнее...", "Используйте шкафы и кровати для укрытия!", "Не оставайтесь на открытом пространстве."},
        {"Вы все еще здесь?", "Shadow наслаждается охотой.", "Может, стоит быть осторожнее?"}
    }
})

-----[[ Продвинутое программирование ]]-----

-- Событие при движении сущности
entity.Debug.OnEntityMoving = function(Invincible, Hiding, plrCollisionPoint)
    print("Неуязвимость: " .. tostring(Invincible))
    print("Точка столкновения игрока с сущностью: " .. tostring(plrCollisionPoint))
    print("Прячется: " .. tostring(Hiding))
end

-- Событие при спавне сущности
entity.Debug.OnEntitySpawned = function()
    print("Shadow появилась!")
    
    -- Создание атмосферных эффектов
    local Lighting = game:GetService("Lighting")
    local TweenService = game:GetService("TweenService")
    
    -- Затемнение
    local originalBrightness = Lighting.Brightness
    local darkTween = TweenService:Create(
        Lighting,
        TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        {Brightness = 0.5}
    )
    darkTween:Play()
    
    -- Звуковое предупреждение
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://9114397505"
    sound.Volume = 1
    sound.Parent = workspace
    sound:Play()
    
    task.delay(5, function()
        sound:Destroy()
    end)
end

-- Событие при деспавне сущности
entity.Debug.OnEntityDespawned = function()
    print("Shadow исчезла!")
    
    -- Восстановление освещения
    local Lighting = game:GetService("Lighting")
    local TweenService = game:GetService("TweenService")
    
    local lightTween = TweenService:Create(
        Lighting,
        TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        {Brightness = 2}
    )
    lightTween:Play()
    
    -- Загрузка системы достижений
    local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
    
    -- Показ достижения
    achievementGiver({
        Title = "Выживший во тьме",
        Desc = "Вы пережили встречу с Shadow",
        Reason = "Избежать Shadow и выжить",
        Image = "rbxassetid://11401769490"
    })
end

-- Событие при завершении отскока
entity.Debug.OnEntityFinishedRebound = function()
    print("Shadow завершила цикл атаки")
end

-- Событие при входе в комнату
entity.Debug.OnEntityEnteredRoom = function(entityTable, room)
    print("Shadow вошла в комнату:", room)
    
    -- Дополнительные эффекты при входе в комнату
    local Players = game:GetService("Players")
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            -- Небольшая тряска экрана
            local humanoid = player.Character.Humanoid
            local camera = workspace.CurrentCamera
            
            task.spawn(function()
                for i = 1, 10 do
                    camera.CFrame = camera.CFrame * CFrame.Angles(
                        math.rad(math.random(-2, 2)),
                        math.rad(math.random(-2, 2)),
                        0
                    )
                    task.wait(0.05)
                end
            end)
        end
    end
end

-- Событие при взгляде на сущность
entity.Debug.OnLookAtEntity = function()
    print("Игрок посмотрел на Shadow")
end

-- Событие при смерти игрока
entity.Debug.OnDeath = function()
    warn("Игрок погиб от Shadow")
    
    -- Кастомное сообщение о смерти
    local func, setupval, getinfo, typeof, getgc, next = nil, debug.setupvalue or setupvalue, debug.getinfo or getinfo, typeof, getgc, next

    for i, v in next, getgc(false) do
        if typeof(v) == "function" then
            local info = getinfo(v)
            if info.currentline == 54 and info.nups == 2 and info.is_vararg == 0 then
                func = v
                break
            end
        end
    end

    local function DeathHint(hints, type)
        setupval(func, 1, hints)
        if type ~= nil then
            setupval(func, 2, type)
        end
    end

    DeathHint({
        "Вы погибли от Shadow",
        "Эта сущность прячется во тьме",
        "Когда свет начинает мерцать - прячьтесь!",
        "Используйте шкафы и кровати для укрытия"
    }, "Blue")
end

------------------------

-- Запуск созданной сущности
Spawner.runEntity(entity)
