local push = require("push")

local WINDOW_WIDTH = 1280
local WINDOW_HEIGHT = 720

local VIRTUAL_WIDTH = 432
local VIRTUAL_HEIGHT = 243

local RED = 59
local GREEN = 52
local BLUE = 35

local FONT_PIXEL = 6

local KEY_ESCAPE = "escape"
local FONT = 'pixel_font.ttf'

function love.load()
	love.graphics.setDefaultFilter("nearest", "nearest")
	love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT, {
		fullscreen = true,
		vsync = true,
		resizable = false,
	})
	push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, { upscale = "normal" })
end

function love.keypressed(key)
	if key == KEY_ESCAPE then
		love.event.quit()
	end
end

function love.draw()
	local largeFont = love.graphics.newFont(FONT, 32)
	-- local smallFont = love.graphics.newFont(FONT, 8)

	push:start()
	love.graphics.clear(RED / 255, GREEN / 255, BLUE / 255)
	love.graphics.setFont(largeFont)
	love.graphics.printf("Hello there!!", 0, VIRTUAL_HEIGHT / 2 - FONT_PIXEL, VIRTUAL_WIDTH, "center")
	push:finish()
end
