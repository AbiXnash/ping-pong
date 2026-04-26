---
-- @file main.lua
-- @description Main entry point for Ping Pong game
-- @author Ping Pong Game
-- @release 1.0.0
-- @usage Run with LÖVE2D: love .

local push = require("push")
local GameSettings = require("game")
local Utils = require("utils")
local Ball = require("ball")
local Paddle = require("paddle")
local Score = require("score")

---
-- Key constant for exiting the game
-- @string
local KEY_ESCAPE = "escape"

---
-- Font file for rendering text
-- @string
local FONT = 'pixel_font.ttf'

---
-- Radius of the ball in pixels
-- @number
local BALL_RADIUS = 3

---
-- Font size for score display
-- @number
local LARGE_FONT_SIZE = 32

--- Game settings instance
local gameSettings = GameSettings.new()

--- Utils instance
local utils = Utils.new()

--- Score instance
local score = Score.new()

--- Left paddle entity
local paddleLeft

--- Right paddle entity
local paddleRight

--- Ball entity
local ball

--- Font for rendering
local largeFont

---
-- Called once at game start
-- Sets up window, renders at virtual resolution, and initializes game entities
function love.load()
	love.graphics.setDefaultFilter("nearest", "nearest")

	math.randomseed(os.time())

	love.window.setMode(gameSettings:getWindowWidth(), gameSettings:getWindowHeight(), {
		fullscreen = true,
		vsync = true,
		resizable = false,
	})

	push:setupScreen(gameSettings:getVirtualWidth(), gameSettings:getVirtualHeight(), gameSettings:getWindowWidth(),
		gameSettings:getWindowHeight(), { upscale = "normal" })
	largeFont = love.graphics.newFont(FONT, LARGE_FONT_SIZE)

	local leftX = 10
	local rightX = gameSettings:getVirtualWidth() - 15

	paddleLeft = Paddle.new(leftX, 10, Paddle.PADDLE_WIDTH, Paddle.PADDLE_HEIGHT)
	paddleRight = Paddle.new(rightX, gameSettings:getVirtualHeight() - Paddle.PADDLE_HEIGHT - 8, Paddle.PADDLE_WIDTH,
		Paddle.PADDLE_HEIGHT)

	paddleLeft:setBoundary(gameSettings:getVirtualHeight())
	paddleRight:setBoundary(gameSettings:getVirtualHeight())

	ball = Ball.new(utils.half(gameSettings:getVirtualWidth()), utils.half(gameSettings:getVirtualHeight()),
		BALL_RADIUS)
	ball:setBoundary(gameSettings:getVirtualWidth(), gameSettings:getVirtualHeight())
end

---
-- Called when a key is pressed
-- @string key The key that was pressed
function love.keypressed(key)
	if key == KEY_ESCAPE then
		love.event.quit()
	end
end

---
-- Called every frame
-- Handles input and updates game entity positions
-- @number dt Delta time since last frame (seconds)
function love.update(dt)
	if love.keyboard.isDown('w') then
		paddleLeft:moveUp(dt)
	end

	if love.keyboard.isDown('s') then
		paddleLeft:moveDown(dt)
	end

	if love.keyboard.isDown('up') then
		paddleRight:moveUp(dt)
	end

	if love.keyboard.isDown('down') then
		paddleRight:moveDown(dt)
	end

	ball:update(dt)
end

---
-- Called every frame after update
-- Renders all game entities to screen
function love.draw()
	push:start()

	love.graphics.clear(gameSettings:getBackgroundColor())

	love.graphics.setFont(largeFont)

	love.graphics.printf(tostring(score:getPlayer1Score()), 0,
		utils.half(gameSettings:getVirtualHeight()) - utils.half(LARGE_FONT_SIZE),
		utils.half(gameSettings:getVirtualWidth()),
		"center")
	love.graphics.printf(tostring(score:getPlayer2Score()), utils.half(gameSettings:getVirtualWidth()),
		utils.half(gameSettings:getVirtualHeight()) - utils.half(LARGE_FONT_SIZE),
		utils.half(gameSettings:getVirtualWidth()),
		"center")

	paddleLeft:draw()
	paddleRight:draw()

	ball:draw()

	push:finish()
end