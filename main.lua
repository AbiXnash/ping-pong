local push = require("push")
local GameSettings = require("game")
local Utils = require("utils")
local Ball = require("ball")
local Paddle = require("paddle")
local Score = require("score")

local KEY_ESCAPE = "escape"
local FONT = 'pixel_font.ttf'

local PADDLE_WIDTH = 5
local PADDLE_HEIGHT = 20
local BALL_RADIUS = 3
local LARGE_FONT_SIZE = 32

local gameSettings = GameSettings.new()
local utils = Utils.new()
local score = Score.new()

local paddleLeft
local paddleRight
local ball

local largeFont

function love.load()
	love.graphics.setDefaultFilter("nearest", "nearest")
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
	paddleLeft = Paddle.new(leftX, 10, PADDLE_WIDTH, PADDLE_HEIGHT)
	paddleRight = Paddle.new(rightX, gameSettings:getVirtualHeight() - PADDLE_HEIGHT - 8, PADDLE_WIDTH, PADDLE_HEIGHT)
	ball = Ball.new(utils.half(gameSettings:getVirtualWidth()), utils.half(gameSettings:getVirtualHeight()), BALL_RADIUS)
end

function love.keypressed(key)
	if key == KEY_ESCAPE then
		love.event.quit()
	end
end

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
