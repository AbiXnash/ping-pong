# Ping Pong

A classic Pong game built with LÖVE2D (Lua). Work in progress: the paddles and ball move and the scores are drawn,
but paddle hits and scoring aren't wired up yet.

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
| Right Paddle | Arrow Up | Arrow Down |
| Quit Game | Escape | - |

## Game Features

- Two-player local play on one keyboard
- Ball physics with bouncing off the top and bottom walls
- Score display for both players (`score.lua` tracks the scores; nothing awards points yet)
- A 1280×720 window drawn at a 432×243 virtual resolution with the [push](https://github.com/Ulydev/push) library, using
  a pixel font
- `Paddle:moveTo(y)` is ready for mouse control, but isn't hooked up yet

## Project Structure

```
.
├── main.lua       # Game entry point: window, input, update and draw
├── ball.lua       # Ball entity
├── paddle.lua     # Paddle entity
├── score.lua      # Score management
├── game.lua       # Game settings (window and virtual size, colours, padding)
├── gameState.lua  # Game state enum (play, over)
├── utils.lua      # Utility functions
├── push.lua       # Virtual resolution library (MIT)
├── pixel_font.ttf # Font
└── README.md
```

`.luarc.json` sets up lua-language-server for LÖVE.
