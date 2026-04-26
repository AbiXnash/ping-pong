--- @class Utils
--- Utility functions for Ping Pong Game
local Utils = {}
Utils.__index = Utils

function Utils.new()
	local self = setmetatable({}, Utils.__index)
	return self
end

function Utils.half(value)
	return value / 2
end

return Utils