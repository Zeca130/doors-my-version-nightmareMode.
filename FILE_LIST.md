# 📁 Список файлов проекта Roblox Doors

## 🆕 Новые скрипты (созданные)

### 1. **CustomEntity_Shadow.lua** (9.2KB)
**Описание:** Кастомная сущность "Shadow" с продвинутыми функциями
**Особенности:**
- Высокая скорость (250%)
- Мерцание света
- Множественные циклы атак
- Кастомный джампскер
- Система достижений
- Детальное логирование событий

**Использование:**
```lua
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()
```

---

### 2. **MultiEntity_Manager.lua** (5.2KB)
**Описание:** Менеджер для управления несколькими сущностями
**Особенности:**
- Система случайного спавна
- Настраиваемые задержки
- Повторяющиеся спавны
- Мониторинг производительности
- Детальное логирование

**Использование:**
```lua
loadstring(game:HttpGet("PATH/MultiEntity_Manager.lua"))()
```

---

### 3. **Advanced_Lighting_System.lua** (9.8KB)
**Описание:** Продвинутая система освещения
**Особенности:**
- 4 режима освещения (Normal, Dark, Danger, Mystic)
- Эффект мерцания
- Эффект грозы
- Пульсирующее освещение
- Затемнение экрана
- Автоматические эффекты

**Использование:**
```lua
loadstring(game:HttpGet("PATH/Advanced_Lighting_System.lua"))()

-- Примеры команд:
_G.LightingSystem.SetMode("Dark", 3)
_G.LightingSystem.Flicker(10, 0.7)
_G.LightingSystem.Thunder()
```

---

### 4. **Main_Loader.lua** (13KB)
**Описание:** Главный загрузчик со всеми системами
**Особенности:**
- Модульная система загрузки
- Система уведомлений
- Мониторинг производительности
- Детальное логирование
- Защита от ошибок
- Статистика в реальном времени

**Использование:**
```lua
loadstring(game:HttpGet("PATH/Main_Loader.lua"))()
```

---

### 5. **README_RU.md** (12KB)
**Описание:** Полная документация на русском языке
**Содержание:**
- Инструкции по установке
- Описание всех скриптов
- Примеры использования
- Настройка и конфигурация
- Решение проблем
- Советы и рекомендации

---

### 6. **QUICK_START_RU.txt** (11KB)
**Описание:** Краткое руководство по быстрому старту
**Содержание:**
- Быстрая установка
- Основные команды
- Примеры использования
- Чеклист перед запуском
- Решение проблем

---

## 📊 Существующие скрипты

### Сущности:
- **236.lua** - Сущность 236
- **A10** - Сущность A10
- **A60** - Сущность A60
- **Admiration** - Сущность Admiration
- **Boomer** - Сущность Boomer
- **Depth** - Сущность Depth
- **Grundge.lua** - Сущность Grundge
- **New A-60.lua** - Обновленная A-60
- **Nightmare rush.lua** - Nightmare Rush
- **Red face.lua** - Red Face
- **Silent.lua** - Silent
- **Struggle.lua** - Struggle

### Системные скрипты:
- **Dark hotel.lua** - Система темного отеля
- **The dark hotel2.lua** - Темный отель v2
- **Doors nightmare mode V4.lua** - Nightmare Mode V4
- **Doors nightmare mode V5** - Nightmare Mode V5

### Текстовые файлы:
- **Entity2.txt** - Описание сущности
- **Rebound.txt** - Информация о Rebound
- **TextP.txt** - Текстовые данные
- **TextD.lua** - Текстовый скрипт D
- **TextL.lua** - Текстовый скрипт L
- **Text.lua** - Основной текстовый скрипт

### Спавнеры:
- **SPAWN ENTITY SILENT.lua** - Спавнер Silent
- **Script spawn Grundge.lua** - Спавнер Grundge
- **Spawn Red face.lua** - Спавнер Red Face

---

## 🎯 Рекомендуемый порядок использования

### Для начинающих:
1. Прочитайте **QUICK_START_RU.txt**
2. Загрузите **Main_Loader.lua**
3. Экспериментируйте с **Advanced_Lighting_System.lua**

### Для продвинутых:
1. Изучите **README_RU.md**
2. Настройте **MultiEntity_Manager.lua**
3. Создайте свою сущность на основе **CustomEntity_Shadow.lua**

### Для экспертов:
1. Комбинируйте все системы
2. Создавайте кастомные сценарии
3. Модифицируйте существующие скрипты

---

## 📦 Структура проекта

```
/vercel/sandbox/
├── 🆕 Новые скрипты
│   ├── CustomEntity_Shadow.lua
│   ├── MultiEntity_Manager.lua
│   ├── Advanced_Lighting_System.lua
│   └── Main_Loader.lua
│
├── 📚 Документация
│   ├── README_RU.md
│   ├── QUICK_START_RU.txt
│   └── FILE_LIST.md (этот файл)
│
├── 👾 Сущности
│   ├── 236.lua
│   ├── A10/
│   ├── A60/
│   ├── Admiration/
│   ├── Boomer/
│   ├── Depth/
│   └── ... (другие сущности)
│
├── 🎮 Режимы игры
│   ├── Doors nightmare mode V4.lua
│   ├── Doors nightmare mode V5/
│   ├── Dark hotel.lua
│   └── The dark hotel2.lua
│
└── 🔧 Утилиты
    ├── Спавнеры
    ├── Текстовые скрипты
    └── Конфигурации
```

---

## 🔗 Связи между скриптами

### Main_Loader.lua
- Загружает все модули
- Управляет системами
- Предоставляет API

### Advanced_Lighting_System.lua
- Используется сущностями
- Интегрируется с Main_Loader
- Предоставляет глобальные функции

### CustomEntity_Shadow.lua
- Может использовать LightingSystem
- Работает независимо
- Совместим с MultiEntity_Manager

### MultiEntity_Manager.lua
- Управляет всеми сущностями
- Использует систему логирования
- Интегрируется с Main_Loader

---

## 💡 Советы по использованию

### Комбинирование скриптов:
```lua
-- Загрузка всех систем
loadstring(game:HttpGet("PATH/Main_Loader.lua"))()
loadstring(game:HttpGet("PATH/Advanced_Lighting_System.lua"))()

-- Использование
_G.LightingSystem.SetMode("Dark", 2)
loadstring(game:HttpGet("PATH/CustomEntity_Shadow.lua"))()
```

### Создание сценария:
```lua
-- Загрузка менеджера
loadstring(game:HttpGet("PATH/MultiEntity_Manager.lua"))()

-- Настройка освещения
_G.LightingSystem.SetMode("Mystic", 3)

-- Автоматический спавн сущностей
-- (настраивается в MultiEntity_Manager.lua)
```

---

## 📈 Размеры файлов

| Файл | Размер | Тип |
|------|--------|-----|
| Main_Loader.lua | 13KB | Система |
| README_RU.md | 12KB | Документация |
| QUICK_START_RU.txt | 11KB | Документация |
| Advanced_Lighting_System.lua | 9.8KB | Система |
| CustomEntity_Shadow.lua | 9.2KB | Сущность |
| MultiEntity_Manager.lua | 5.2KB | Система |

---

## 🎨 Категории скриптов

### 🟢 Готовые к использованию:
- CustomEntity_Shadow.lua
- Advanced_Lighting_System.lua
- Main_Loader.lua
- MultiEntity_Manager.lua

### 🟡 Требуют настройки:
- MultiEntity_Manager.lua (конфигурация сущностей)
- Main_Loader.lua (выбор модулей)

### 🔵 Для изучения:
- README_RU.md
- QUICK_START_RU.txt
- FILE_LIST.md

---

## 🔄 Обновления

### Версия 1.0 (Текущая)
- ✅ Создана кастомная сущность Shadow
- ✅ Добавлена система освещения
- ✅ Реализован менеджер сущностей
- ✅ Создан главный загрузчик
- ✅ Написана полная документация

### Планируется в версии 1.1:
- 🔜 Больше кастомных сущностей
- 🔜 Расширенная система звуков
- 🔜 Система сохранений
- 🔜 Мультиплеерная синхронизация

---

## 📞 Поддержка

Для получения помощи:
1. Прочитайте **README_RU.md**
2. Проверьте **QUICK_START_RU.txt**
3. Изучите примеры в документации
4. Проверьте консоль на ошибки

---

## ⚠️ Важные замечания

1. **Безопасность:** Всегда тестируйте в приватном сервере
2. **Производительность:** Не загружайте слишком много скриптов
3. **Совместимость:** Проверяйте версию executor
4. **Обновления:** Следите за новыми версиями

---

## 🌟 Рекомендации

### Новичкам:
- Начните с **QUICK_START_RU.txt**
- Используйте **Main_Loader.lua**
- Экспериментируйте с освещением

### Опытным пользователям:
- Изучите **README_RU.md**
- Настройте **MultiEntity_Manager.lua**
- Создайте свои сущности

### Экспертам:
- Модифицируйте существующие скрипты
- Создавайте кастомные сценарии
- Комбинируйте все системы

---

**Версия:** 1.0  
**Дата:** 2025  
**Автор:** Blackbox AI  

**Приятной игры! 🎮**
