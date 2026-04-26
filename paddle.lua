---
-- @file paddle.lua
-- @description Paddle entity for Ping Pong game
-- @author Ping Pong Game
-- @module Paddle
-- @release 1.0.0

local game = require("game")
local utils = require("utils")

---
-- Speed of the paddle in pixels per second
-- @number
local PADDLE_SPEED = 200

---
-- Paddle dimensions enum
-- @table
local PaddleConstants = {
	PADDLE_WIDTH = 5,
	PADDLE_HEIGHT = 20
}

--- @class Paddle
--- @field x number Current x position of the paddle
--- @field y number Current y position of the paddle
--- @field width number Width of the paddle
--- @field height number Height of the paddle
--- @field boundaryHeight number Height of the game boundary
local Paddle = {}
Paddle.__index = Paddle

---
-- Creates a new Paddle instance
-- @number x Initial x position
-- @number y Initial y position
-- @number width Width of the paddle
-- @number height Height of the paddle
-- @return Paddle
function Paddle.new(x, y, width, height)
	local self = setmetatable({}, Paddle.__index)
	self.x = x
	self.y = y
	self.width = width
	self.height = height
	return self
end

---
-- Sets the boundary height for collision detection
-- @number boundaryHeight Height of the game boundary
function Paddle:setBoundary(boundaryHeight)
	self.boundaryHeight = boundaryHeight
end

---
-- Moves the paddle up based on PADDLE_SPEED
-- @number dt Delta time since last frame
function Paddle:moveUp(dt)
	self.y = math.max(game.GAME_PADDING, self.y - dt * PADDLE_SPEED)
end

---
-- Moves the paddle down based on PADDLE_SPEED
-- @number dt Delta time since last frame
function Paddle:moveDown(dt)
	local maxY = self.boundaryHeight - self.height
	self.y = math.min(maxY - game.GAME_PADDING, self.y + dt * PADDLE_SPEED)
end

---
-- Moves the paddle directly to a specific y position (mouse control)
-- The position is clamped within boundary limits
-- @number y Target y position
function Paddle:moveTo(y)
	local minY = game.GAME_PADDING
	local maxY = self.boundaryHeight - self.height - game.GAME_PADDING
	self.y = math.max(minY, math.min(y, maxY))
end

---
-- Gets the current x position of the paddle
-- @return number
function Paddle:getX()
	return self.x
end

---
-- Gets the current y position of the paddle
-- @return number
function Paddle:getY()
	return self.y
end

---
-- Gets the width of the paddle
-- @return number
function Paddle:getWidth()
	return self.width
end

---
-- Gets the height of the paddle
-- @return number
function Paddle:getHeight()
	return self.height
end

---
-- Draws the paddle on screen
function Paddle:draw()
	love.graphics.rectangle('fill', self.x, self.y, self.width, self.height)
end

--- Export constants as module attributes
Paddle.PADDLE_WIDTH = PaddleConstants.PADDLE_WIDTH
Paddle.PADDLE_HEIGHT = PaddleConstants.PADDLE_HEIGHT

return Paddle