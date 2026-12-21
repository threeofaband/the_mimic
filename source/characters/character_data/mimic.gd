extends CharacterData

func get_icon_texture(_trans: bool) -> Texture2D:
	return load("res://mods/themimic/arte/characters/mimic_icons.png")

func get_icon_hv_frames(_trans:=true) -> Vector2i:
	return Vector2i(1, 2)
	
func get_icon_frame_coords(trans:=true) -> Vector2i:
	return Vector2i(0,int(trans))
	
func get_character_select_spell()->String:
	return "themimic:translation_guide"
