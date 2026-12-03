# Save The Ball 🎮

**Save The Ball** is a simple 2D survival game developed using **Lua and LÖVE2D (Love2D)**.

The objective is simple: control the player using your mouse and survive as long as possible while avoiding enemies that chase you. As time passes, more enemies appear, making the game increasingly challenging.

## 🕹️ Gameplay

- Control the player by moving your mouse.
- Avoid enemies that continuously chase the player.
- Survive as long as possible to achieve a higher score.
- Enemies spawn over time, increasing the difficulty.
- The game ends when an enemy touches the player.
- Replay the game or return to the main menu after losing.

## ✨ Features

- Mouse-based player movement.
- Enemy spawning from random screen edges.
- Enemy tracking and movement mechanics.
- Survival-based scoring system.
- Main menu with Play, Settings, and Exit options.
- Game-over screen with Replay, Menu, and Exit options.
- Modular code structure using separate Lua files.

## 🛠️ Technologies Used

- **Programming Language:** Lua
- **Game Framework:** LÖVE2D (Love2D)
- **Version Control:** Git
- **Repository Hosting:** GitHub

## 📂 Project Structure

```text
Save-The-Ball/
│
├── main.lua
├── Enemy.lua
├── Button.lua
└── README.md
```

### File Description

| File         | Description                                                                                      |
| ------------ | ------------------------------------------------------------------------------------------------ |
| `main.lua`   | Contains the main game loop, player, game states, scoring, and rendering logic.                  |
| `Enemy.lua`  | Handles enemy creation, random spawning positions, movement, collision detection, and rendering. |
| `Button.lua` | Implements reusable buttons for menu navigation and user interaction.                            |
| `README.md`  | Project documentation.                                                                           |

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed:

- [Lua](https://www.lua.org/)
- [LÖVE2D](https://love2d.org/)

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/Pavan-Adapa/Save-The-Ball.git
```

**2. Navigate to the project directory**

```bash
cd Save-The-Ball
```

**3. Run the game**

Open the project folder with LÖVE2D or execute:

```bash
love .
```

## 🎯 Controls

| Control           | Action              |
| ----------------- | ------------------- |
| Mouse Movement    | Move the player     |
| Left Mouse Button | Select menu buttons |

## 📈 Future Improvements

Some features planned for future development:

- [ ] Implement a fully functional Settings menu.
- [ ] Add pause and resume functionality.
- [ ] Improve enemy spawning and difficulty progression.
- [ ] Add different enemy types.
- [ ] Add sound effects and background music.
- [ ] Implement high-score tracking.
- [ ] Improve game graphics and animations.

## 👨‍💻 Author

**Pavan Adapa**

GitHub: [@Pavan-Adapa](https://github.com/Pavan-Adapa)

## 📜 License

This project is open for learning, experimentation, and improvement. A formal open-source license can be added when one is selected.

---

⭐ If you find this project interesting, consider giving the repository a star!
