---
-- @file game.lua
-- @description Game settings and configuration for Ping Pong game
-- @author Ping Pong Game
-- @module GameSettings
-- @release 1.0.0

--- @class GameSettings
--- @field windowWidth number Width of the game window in pixels
--- @field windowHeight number Height of the game window in pixels
--- @field virtualWidth number Virtual width for rendering (used with push library)
--- @field virtualHeight number Virtual height for rendering (used with push library)
--- @field backgroundColor number[] RGB color values for background (normalized 0-1)
local GameSettings = {}
GameSettings.__index = GameSettings

---
-- Padding around the game boundary to prevent elements from touching edges
-- @number
GameSettings.GAME_PADDING = 5

---
-- Creates a new GameSettings instance with default values
-- @return GameSettings
function GameSettings.new()
	local self = setmetatable({}, GameSettings.__index)
	self.windowWidth = 1280
	self.windowHeight = 720
	self.virtualWidth = 432
	self.virtualHeight = 243
	self.backgroundColor = { 40 / 255, 45 / 255, 52 / 255 }
	return self
end

---
-- Gets the background color for the game
-- @return number[]
function GameSettings:getBackgroundColor()
	return self.backgroundColor
end

---
-- Gets the window width
-- @return number
function GameSettings:getWindowWidth()
	return self.windowWidth
end

---
-- Gets the window height
-- @return number
function GameSettings:getWindowHeight()
	return self.windowHeight
end

---
-- Gets the virtual width for rendering
-- @return number
function GameSettings:getVirtualWidth()
	return self.virtualWidth
end

---
-- Gets the virtual height for rendering
-- @return number
function GameSettings:getVirtualHeight()
	return self.virtualHeight
end

---
-- Calculates half of a given value
-- @number value The value to halve
-- @return number
function GameSettings:half(value)
	return value / 2
end

return GameSettings