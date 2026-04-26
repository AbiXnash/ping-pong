# Ping Pong

A classic Pong game built with LÖVE2D (Lua).

## Requirements

- [LÖVE2D](https://love2d.org/) (version 11.x or higher)

## How to Run

```bash
love .
```

## Controls

| Player | Up | Down |
|--------|-----|------|
| Left Paddle | W | S |
| Right Paddle | Arrow Up / Mouse | Arrow Down / Mouse |
| Quit Game | Escape | - |

## Game Features

- Two-player support (local multiplayer)
- Mouse control for right paddle
- Keyboard controls for both paddles
- Ball physics with wall bouncing
- Score tracking
- Virtual resolution scaling via push library

## Project Structure

```
.
├── main.lua      # Game entry point
├── ball.lua     # Ball entity
├── paddle.lua  # Paddle entity
├── score.lua   # Score management
├── game.lua    # Game settings
├── utils.lua   # Utility functions
└── README.md
```