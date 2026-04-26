--- @class Paddle
--- @field x number
--- @field y number
--- @field width number
--- @field height number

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

function Paddle:moveUp(dt)
	self.y = self.y - dt * 100
end

function Paddle:moveDown(dt)
	self.y = self.y + dt * 100
end

function Paddle:draw()
	love.graphics.rectangle('fill', self.x, self.y, self.width, self.height)
end

return Paddle
