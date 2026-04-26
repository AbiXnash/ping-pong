--- @class Ball
--- @field x number
--- @field y number
--- @field radius number
local Ball = {}
Ball.__index = Ball

function Ball.new(x, y, radius)
	local self = setmetatable({}, Ball.__index)
	self.x = x
	self.y = y
	self.radius = radius
	return self
end

function Ball:reset(x, y)
	self.x = x
	self.y = y
	self.speedX = 1
	self.speedY = 1
end

function Ball:draw()
	love.graphics.circle('fill', self.x, self.y, self.radius)
end

return Ball

