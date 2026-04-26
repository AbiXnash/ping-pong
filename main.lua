local push = require("push")

local WINDOW_WIDTH = 1280
local WINDOW_HEIGHT = 720

local VIRTUAL_WIDTH = 432
local VIRTUAL_HEIGHT = 243

local BACKGROUND_COLOR = { 59 / 255, 52 / 255, 35 / 255 }

local FONT_PIXEL = 6

local KEY_ESCAPE = "escape"
local FONT = 'pixel_font.ttf'

local PADDLE_WIDTH = 5
local PADDLE_HEIGHT = 20
local BALL_RADIUS = 6

local PADDLE_LEFT_X = 10
local PADDLE_LEFT_Y = 10
local PADDLE_RIGHT_X = VIRTUAL_WIDTH - 15
local PADDLE_RIGHT_Y = VIRTUAL_HEIGHT - PADDLE_HEIGHT - 8

local Ball = {
	x = VIRTUAL_WIDTH / 2,
	y = VIRTUAL_HEIGHT / 2,
	radius = BALL_RADIUS,
}

local PaddleLeft = {
	x = PADDLE_LEFT_X,
	y = PADDLE_LEFT_Y,
	width = PADDLE_WIDTH,
	height = PADDLE_HEIGHT,
}

local PaddleRight = {
	x = PADDLE_RIGHT_X,
	y = PADDLE_RIGHT_Y,
	width = PADDLE_WIDTH,
	height = PADDLE_HEIGHT,
}

local largeFont

function love.load()
	love.graphics.setDefaultFilter("nearest", "nearest")
	love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT, {
		fullscreen = true,
		vsync = true,
		resizable = false,
	})
	push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, { upscale = "normal" })
	largeFont = love.graphics.newFont(FONT, 32)
end

function love.keypressed(key)
	if key == KEY_ESCAPE then
		love.event.quit()
	end
end

function love.draw()
	push:start()
	love.graphics.clear(BACKGROUND_COLOR)
	love.graphics.setFont(largeFont)

	love.graphics.printf("Hello there!!", 0, VIRTUAL_HEIGHT / 2 - FONT_PIXEL, VIRTUAL_WIDTH, "center")

	love.graphics.rectangle('fill', PaddleLeft.x, PaddleLeft.y, PaddleLeft.width, PaddleLeft.height)
	love.graphics.rectangle('fill', PaddleRight.x, PaddleRight.y, PaddleRight.width, PaddleRight.height)

	love.graphics.circle('fill', Ball.x, Ball.y, Ball.radius)

	push:finish()
end
