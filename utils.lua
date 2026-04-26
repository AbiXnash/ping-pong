---
-- @file utils.lua
-- @description Utility functions for Ping Pong game
-- @author Ping Pong Game
-- @module Utils
-- @release 1.0.0

--- @class Utils
--- Utility functions container
local Utils = {}
Utils.__index = Utils

---
-- Creates a read-only enum table
-- @table tbl Table with enum key-value pairs
-- @return table
function Utils.createEnum(tbl)
	return setmetatable({}, {
		__index = tbl,
		__newindex = function()
			error("Attempt to modify a read-only enum!", 2)
		end,
		__metatable = false
	})
end

---
-- Creates a new Utils instance
-- @return Utils
function Utils.new()
	local self = setmetatable({}, Utils.__index)
	return self
end

---
-- Calculates half of a given value
-- @number value The value to halve
-- @return number
function Utils.half(value)
	return value / 2
end

return Utils