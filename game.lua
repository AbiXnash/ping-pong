--- @class GameSettings
--- @field windowWidth number
--- @field windowHeight number
--- @field virtualWidth number
--- @field virtualHeight number
--- @field backgroundColor number[]
local GameSettings = {
	GAME_PADDING = 5
}
GameSettings.__index = GameSettings

function GameSettings.new()
	local self = setmetatable({}, GameSettings.__index)
	self.windowWidth = 1280
	self.windowHeight = 720
	self.virtualWidth = 432
	self.virtualHeight = 243
	self.backgroundColor = { 40 / 255, 45 / 255, 52 / 255 }
	return self
end

function GameSettings:getBackgroundColor()
	return self.backgroundColor
end

function GameSettings:getWindowWidth()
	return self.windowWidth
end

function GameSettings:getWindowHeight()
	return self.windowHeight
end

function GameSettings:getVirtualWidth()
	return self.virtualWidth
end

function GameSettings:getVirtualHeight()
	return self.virtualHeight
end

function GameSettings:half(value)
	return value / 2
end

return GameSettings
