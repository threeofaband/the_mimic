extends "res://mods/themimic/source/spells/translation_guide.gd"

func is_tile_selectable(tile: Tile) -> bool:
	var try: bool = true
	if tile.has_status(TileStatus.MYSTERY) or not tile.has_face() or not tile.is_single_letter(false) or not tile.is_face_modifiable(): return false
	if try: return super.is_tile_selectable(tile)
	if tile.has_status(TileStatus.CURSED): return false
	return super.is_tile_selectable(tile)
