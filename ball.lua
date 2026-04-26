---
-- @file ball.lua
-- @description Ball entity for Ping Pong game
-- @author Ping Pong Game
-- @module Ball
-- @release 1.0.0

local game = require("game")

--- @class Ball
--- @field x number Current x position of the ball
--- @field y number Current y position of the ball
--- @field radius number Radius of the ball
--- @field speedX number Horizontal speed of the ball
--- @field speedY number Vertical speed of the ball
--- @field boundaryWidth number Width of the game boundary
--- @field boundaryHeight number Height of the game boundary
local Ball = {}
Ball.__index = Ball

---
-- Base speed of the ball in pixels per second
-- @number
local BALL_SPEED = 100

---
-- Creates a new Ball instance
-- @number x Initial x position
-- @number y Initial y position
-- @number radius Radius of the ball
-- @return Ball
function Ball.new(x, y, radius)
	local self = setmetatable({}, Ball.__index)
	self.x = x
	self.y = y
	self.radius = radius
	self.speedX = BALL_SPEED
	self.speedY = BALL_SPEED
	return self
end

---
-- Sets the boundary dimensions for collision detection
-- @number width Width of the game boundary
-- @number height Height of the game boundary
function Ball:setBoundary(width, height)
	self.boundaryWidth = width
	self.boundaryHeight = height
end

---
-- Resets the ball to a specific position with default speed
-- @number x Target x position
-- @number y Target y position
function Ball:reset(x, y)
	self.x = x
	self.y = y
	self.speedX = BALL_SPEED
	self.speedY = BALL_SPEED
end

---
-- Updates the ball position based on current speed and delta time
-- Also handles wall collision (top and bottom boundaries)
-- @number dt Delta time since last frame
function Ball:update(dt)
	self.x = self.x + self.speedX * dt
	self.y = self.y + self.speedY * dt

	local topBoundary = game.GAME_PADDING
	local bottomBoundary = self.boundaryHeight - game.GAME_PADDING

	if self.y - self.radius <= topBoundary or self.y + self.radius >= bottomBoundary then
		self.speedY = -self.speedY
	end
end

---
-- Draws the ball on screen
function Ball:draw()
	love.graphics.circle('fill', self.x, self.y, self.radius)
end

---
-- Gets the current x position of the ball
-- @return number
function Ball:getX()
	return self.x
end

---
-- Gets the current y position of the ball
-- @return number
function Ball:getY()
	return self.y
end

---
-- Gets the radius of the ball
-- @return number
function Ball:getRadius()
	return self.radius
end

---
-- Flips the horizontal direction of the ball
function Ball:flipSpeedX()
	self.speedX = -self.speedX
end

---
-- Gets the current horizontal speed of the ball
-- @return number
function Ball:getSpeedX()
	return self.speedX
end

return Ball