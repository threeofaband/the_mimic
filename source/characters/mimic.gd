extends Player

func _init():
	id = "themimic:mimic"
	max_health = 26
	health = 26
	starting_spells = ["themimic:translation_guide"]

func get_gender():
	if is_trans():
		return Gender.FEMALE
	else:
		return Gender.UNKNOWN
