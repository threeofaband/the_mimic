extends "res://source/autoload/globals.gd"

const CHARACTERS2 = {
	MIMIC = "mimic"
}

const CRIT_CHANCE2 = {
	CHARACTERS2.MIMIC: {
		MIN = 0.02, 
		MAX = 1.0, 
		DIVIDE_BY = 2.0, 
		MINIMUM_WORD_LENGTH = 4, 
		BONUS_PER_LETTER = 0.005, 
		WILDCARD = false, 
	}, 
}
