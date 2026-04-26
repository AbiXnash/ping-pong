--- @enum GameState

local utils = require('utils')

local GameState = utils.createEnum({
	PLAY = 'play',
	OVER = 'over'
})
