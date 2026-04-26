--- @class Score
--- @field player1 number
--- @field player2 number
local Score = {}
Score.__index = Score

function Score.new()
	local self = setmetatable({}, Score.__index)
	self.player1 = 0
	self.player2 = 0
	return self
end

function Score:addPoint(player)
	if player == 1 then
		self.player1 = self.player1 + 1
	elseif player == 2 then
		self.player2 = self.player2 + 1
	end
end

function Score:reset()
	self.player1 = 0
	self.player2 = 0
end

function Score:getPlayer1Score()
	return self.player1
end

function Score:getPlayer2Score()
	return self.player2
end

return Score

