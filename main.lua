--- imports
local push = require("push")
local GameSettings = require("game")
local Utils = require("utils")
local Ball = require("ball")
local Paddle = require("paddle")
local Score = require("score")

--- constants
local KEY_ESCAPE = "escape"
local FONT = 'pixel_font.ttf'

local BALL_RADIUS = 3
local LARGE_FONT_SIZE = 32

--- INITIALIZE GAME
local gameSettings = GameSettings.new()
local utils = Utils.new()
local score = Score.new()

local paddleLeft
local paddleRight
local ball

local largeFont

function love.load()
	-- this is important for the image, font scaling and quality
	love.graphics.setDefaultFilter("nearest", "nearest")

	-- set up the game settings
	love.window.setMode(gameSettings:getWindowWidth(), gameSettings:getWindowHeight(), {
		fullscreen = true,
		vsync = true,
		resizable = false,
	})
	--
	-- set up the game window
	push:setupScreen(gameSettings:getVirtualWidth(), gameSettings:getVirtualHeight(), gameSettings:getWindowWidth(),
		gameSettings:getWindowHeight(), { upscale = "normal" })
	largeFont = love.graphics.newFont(FONT, LARGE_FONT_SIZE)

	-- initial paddle and ball position loading
	local leftX = 10
	local rightX = gameSettings:getVirtualWidth() - 15

	-- paddles meta
	paddleLeft = Paddle.new(leftX, 10, Paddle.PADDLE_WIDTH, Paddle.PADDLE_HEIGHT)
	paddleRight = Paddle.new(rightX, gameSettings:getVirtualHeight() - Paddle.PADDLE_HEIGHT - 8, Paddle.PADDLE_WIDTH,
		Paddle.PADDLE_HEIGHT)

	paddleLeft:setBoundary(gameSettings:getVirtualHeight())
	paddleRight:setBoundary(gameSettings:getVirtualHeight())

	-- ball meta
	ball = Ball.new(utils.half(gameSettings:getVirtualWidth()), utils.half(gameSettings:getVirtualHeight()),
		BALL_RADIUS)
end

function love.keypressed(key)
	if key == KEY_ESCAPE then
		love.event.quit()
	end
end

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
end

function love.draw()
	push:start()

	-- It is called before the draw
	-- Clears the screen or active Canvas to the specified color.
	love.graphics.clear(gameSettings:getBackgroundColor())

	-- set the font for the game
	love.graphics.setFont(largeFont)

	-- Draws formatted text, with word wrap and alignment.
	-- we show the score
	love.graphics.printf(tostring(score:getPlayer1Score()), 0,
		utils.half(gameSettings:getVirtualHeight()) - utils.half(LARGE_FONT_SIZE),
		utils.half(gameSettings:getVirtualWidth()),
		"center")
	love.graphics.printf(tostring(score:getPlayer2Score()), utils.half(gameSettings:getVirtualWidth()),
		utils.half(gameSettings:getVirtualHeight()) - utils.half(LARGE_FONT_SIZE),
		utils.half(gameSettings:getVirtualWidth()),
		"center")

	-- draw the paddles
	paddleLeft:draw()
	paddleRight:draw()
	--
	-- draw ball
	ball:draw()

	push:finish()
end
