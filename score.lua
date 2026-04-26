---
-- @file score.lua
-- @description Score management for Ping Pong game
-- @author Ping Pong Game
-- @module Score
-- @release 1.0.0

--- @class Score
--- @field player1 number Score for player 1 (left paddle)
--- @field player2 number Score for player 2 (right paddle)
local Score = {}
Score.__index = Score

---
-- Creates a new Score instance with both players at 0
-- @return Score
function Score.new()
	local self = setmetatable({}, Score.__index)
	self.player1 = 0
	self.player2 = 0
	return self
end

---
-- Adds a point to the specified player
-- @number player Player number (1 or 2)
function Score:addPoint(player)
	if player == 1 then
		self.player1 = self.player1 + 1
	elseif player == 2 then
		self.player2 = self.player2 + 1
	end
end

---
-- Resets both player scores to 0
function Score:reset()
	self.player1 = 0
	self.player2 = 0
end

---
-- Gets player 1's current score
-- @return number
function Score:getPlayer1Score()
	return self.player1
end

---
-- Gets player 2's current score
-- @return number
function Score:getPlayer2Score()
	return self.player2
end

return Score