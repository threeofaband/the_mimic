extends Mod

const ID = "themimic"
const PREFIX = ID + ":"

const SPELLS = {
	TRANSLATION_GUIDE = PREFIX + "translation_guide",
	NOTATED_TRANSLATION_GUIDE = PREFIX + "notated_translation_guide",
}

func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(Callbacks.REGISTER_SPELLS.MOD, register_spells)
	helper.add_callback(Callbacks.REGISTER_CHARACTERS.MOD,register_characters,0)

func register_spells() -> void:
	var spell_ids: Array[String] = []
	spell_ids.assign(SPELLS.values())
	SpellRegistry.register(self, spell_ids)

func register_characters():
	CharacterRegistry.register(self, ["themimic:mimic"], load("res://mods/themimic/source/characters/character_data/mimic.gd"))
	CharacterRegistry.get_data("themimic:mimic").set_flag("selectable")

func _init() -> void:
	print("The Mimic mod initialized")

func _post_mods_loaded() -> void:
	print("The Mimic (Mods)")
	
