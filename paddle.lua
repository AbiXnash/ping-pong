--- @class Paddle
--- @field x number
--- @field y number
--- @field width number
--- @field height number

local game = require("game")

local PADDLE_SPEED = 200

local Paddle = {
	PADDLE_WIDTH = 5,
	PADDLE_HEIGHT = 20
}

Paddle.__index = Paddle


function Paddle.new(x, y, width, height)
	local self = setmetatable({}, Paddle.__index)
	self.x = x
	self.y = y
	self.width = width
	self.height = height
	return self
end

function Paddle:setBoundary(boundaryHeight)
	self.boundaryHeight = boundaryHeight
end

function Paddle:moveUp(dt)
	self.y = math.max(game.GAME_PADDING, self.y - dt * PADDLE_SPEED)
end

function Paddle:moveDown(dt)
	local maxY = self.boundaryHeight - self.height
	self.y = math.min(maxY - game.GAME_PADDING, self.y + dt * PADDLE_SPEED)
end

function Paddle:draw()
	love.graphics.rectangle('fill', self.x, self.y, self.width, self.height)
end

return Paddle
