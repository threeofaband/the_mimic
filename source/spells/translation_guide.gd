extends TileModifierSpell

func set_status_tooltips():
	status_tooltips = ["lambda_sigma_psi", TileEffect.NUMBER]

# I don't think I need all this butttt it works
func _spell_init():
	selectable_regions = [Selection.LEFT_RIGHT]
func get_region_offset(region: TileRegion) -> int:
	if region == TileRegion.LEFT: return -1
	return 1
func get_selected_offset() -> int:
	return get_region_offset(selected_tile_region)
func is_tile_selectable(tile: Tile) -> bool:
	var try: bool = false
	if tile.has_status(TileStatus.MYSTERY) or not tile.has_face() or not tile.is_single_letter(false) or not tile.is_face_modifiable(): return false
	if try: return super.is_tile_selectable(tile)
	if tile.has_status(TileStatus.CURSED): return false
	return super.is_tile_selectable(tile)
func get_tile_selectable_tile_regions(tile: Tile) -> Array[TileRegion]:
	var k: Array[TileRegion] = []
	if not tile.is_single_letter(false): return k
	var face: String = tile.face
	var can_number: bool = not get_numpad_number(face).is_empty()
	for i in get_selectable_tile_regions():
		if get_region_offset(i) == -1 or can_number:
			k.append(i)
	return k

# actual spell stuff.
func apply_greek(tile: Tile, is_preview: bool) -> void :
	var greek_letter: String = "λ" if Letters.get_face_value(tile.face) == 1 else "Σ" if Letters.get_face_value(tile.face) == 2 else "Ψ"
	tile.set_face(greek_letter)
	if has_curse(CURSE.CURSED):
		tile.add_status(TileStatus.CURSED)
	if not is_preview:
		tile.add_poofcloud(Color("204dcee0"), Color("0e3292d0"), false)
		AudioManager.play_sound(Sounds.SPELLS.STICK)
func get_numpad_number(face: String) -> String:
	for i in range(2, 10):
		var key: = str(i)
		if Letters.NUMPAD_CHARACTERS.get(key, []).has(face):
			return key
	return "Why the hell is there no number"
func apply_number(tile: Tile, is_preview: bool) -> void :
	var number: = get_numpad_number(tile.face)
	if number.is_empty(): return
	tile.set_face(number)
	if has_curse(CURSE.CURSED):
		tile.add_status(TileStatus.CURSED)
	if not is_preview:
		AudioManager.play_sound(Sounds.SPELLS.STICK)
		tile.add_poofcloud(Color("204dcee0"), Color("0e3292d0"), false)
func apply_to_tile(tile: Tile, _real_tile: Tile, is_preview: bool, _is_preview_update: bool) -> void :
	if get_selected_offset() == -1:
		apply_greek(tile, is_preview)
	else:
		apply_number(tile, is_preview)

# character passives are currently horrifying and it's just better to shove them in here
# life is ten times easier when you can do things no one will ever find out about 
func turn_end():
	super()
	var preview_tiles = tile_board.get_preview_tiles()
	var roll = rng.spell.randf()
	var target_amount = 1
	if roll < 0.10:
		target_amount = 0
	elif roll < 0.25:
		target_amount = 2
	elif roll < 0.35:
		target_amount = 3
	var amount = min(target_amount, preview_tiles.size())
	for i in range(amount):
		var queued_tile: TileInfo = rng.spell.pick_random(preview_tiles)
		preview_tiles.erase(queued_tile)
		queued_tile.add_status(TileStatus.CURSED)
