extends "res://source/spells/red_letter.gd"

# ...and SPELL_UPGRADES is a const!!! yay!!!
var custom_upgrades: Dictionary = SPELL_UPGRADES.merged({
	"translation_guide": "notated_translation_guide"
})

# this is so bad. I cannot stress how bad this is
# let's just pray no one else is stupid enough to change red letter this way until an update makes this easier
# ...especially whoever's using the nonmaintained framework
func get_spell_convert_from_id(spell: Spell) -> String:
	if spell.id in custom_upgrades:
		return spell.id
	elif spell.secret_id in custom_upgrades:
		return spell.secret_id
	else:
		return ""
func track_red_letter_upgrades_found() -> void:
	var save := SaveManager.get_save()
	for other_spell in Game.player.get_spells():
		if other_spell.just_added:
			continue
		var other_convert_from_id := get_spell_convert_from_id(other_spell)
		if other_convert_from_id != "":
			save.track_spell_found(custom_upgrades[other_convert_from_id], Game.difficulty)
func upgrade_spell(spell: Spell) -> void:
	var convert_from_id := get_spell_convert_from_id(spell)
	if convert_from_id == "":
		return

	if AchievementManager.should_track_stats():
		track_red_letter_upgrades_found()
		SaveManager.get_save().track_spell_taken(custom_upgrades[convert_from_id], Game.difficulty)

	spell.transform_spell(custom_upgrades[convert_from_id], not convert_from_id in Globals.GIFTS)
