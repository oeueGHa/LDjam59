[English](#english-version)

## LDjam59

Игра на Godot 4.6, созданная для Ludum Dare 59. Управляйте поездом, нанимайте рабочих и бойцов, собирайте ресурсы и отбивайтесь от волн врагов.

![Игровой процесс](screenshot1.png)
![Игровой процесс](screenshot2.png)
![Игровой процесс](screenshot3.png)

### Управление

| Действие | Клавиши |
|---|---|
| Призвать рабочего или бойца | ЛКМ |
| Движение камеры | W, A, S, D / стрелки |
| Зум камеры | Колесо мыши, +, − |
| Переключить режим мыши | Esc |
| Выход из игры | Esc (когда курсор свободен) |

### Особенности

- Поезд с головой и прицепными вагонами (базовые, порождение/мать, башни)
- Рабочие собирают ресурсы (`coal`, `catnip`) и несут их на поезд
- Бойцы атакуют врагов, при смерти могут призвать командос
- Волны врагов (шахиды, пушка шахида, элитные враги)
- Управление движением поезда (вперёд / стоп / назад)
- Камера с панорамой и зумом
- Интерфейс с ресурсами, магазином вагонов и призывом юнитов
- Главное меню и экран конца игры

### Движок

Godot 4.6

### Запуск

Локально: клонируйте репозиторий, откройте `project.godot` в Godot 4.6 и нажмите Play (главная сцена: `res://systems/menu/menu.tscn`).

### Структура проекта

- `assets/` — спрайты, звуки, шрифт и интерфейс
- `autoload/` — синглетон Globals
- `objects/` — вагоны, юниты, враги, ресурсы
- `systems/` — меню, экран конца игры, спавн врагов, интерфейс
- `addons/` — редакторный плагин Todo_Manager

### Авторы

Игра сделана для Ludum Dare 59. Автор: Artin The Coder. Шрифт: `HemkoepItemLCD-Regular.otf`.

---

## English version

## LDjam59

Game made for Ludum Dare 59. Manage a train, hire workers and brawlers, gather resources, and defend against waves of enemies.

![Gameplay](screenshot1.png)
![Gameplay](screenshot2.png)
![Gameplay](screenshot3.png)

### Controls

| Action | Keys |
|---|---|
| Summon worker or brawler | LMB |
| Move camera | W, A, S, D / Arrows |
| Zoom camera | Mouse wheel, +, − |
| Toggle mouse mode | Esc |
| Quit game | Esc (when cursor is free) |

### Features

- Train with head wagon and attachable wagons (basic, spawner/mother, turret)
- Workers gather resources (`coal`, `catnip`) and deliver them to the train
- Brawlers attack enemies and may spawn commandos on death
- Enemy waves (shahid suicide bombers, shahid canon/slingshot, elite units)
- Train movement control (forward / stop / reverse)
- Camera pan and zoom
- UI with resources, wagon shop and unit summon buttons
- Main menu and end screen

### Engine

Godot 4.6

### Run

To run locally, clone the repo, open `project.godot` in Godot 4.6, and press Play (main scene: `res://systems/menu/menu.tscn`).

### Project Structure

- `assets/` — sprites, sounds, font and UI
- `autoload/` — Globals autoload singleton
- `objects/` — wagons, units, enemies, resources
- `systems/` — menu, end screen, enemy spawning, UI
- `addons/` — Todo_Manager editor plugin

### Credits

Made for Ludum Dare 59. Author: Artin The Coder. Font: `HemkoepItemLCD-Regular.otf`.
