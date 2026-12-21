extends NobodyBoss

var MIMIC_COMMON_LETTERS: Array[String] = [ "g", "u", "d", "c", "l", "o", "t", "n", "r", "a", "i", "s", "e",  ]

func _get_health_scaling():
	return Enemies.NOBODY_HEALTH_SCALING[Globals.CHARACTERS.LEXICOGRAPHER]

func _init():
	super._init()

	next_move = "mimic_a"

	moves = {
		mimic_a = {
			next = "mimic_b"
		}, 
		mimic_b = {
			damage = {
				0: 5, 
				1: 7,
				2: 9, 
				3: 12
			}, 
			next = {
				0: "mimic_c", 
				2: "mimic_d", 
			}, 
		}, 
		mimic_c = {
			next = "mimic_d", 
		}, 
		mimic_d = {
			next = "mimic_a"
		}, 
	}


func display_intent():
	if next_move == "mimic_a":
		add_intent(Intents.EXPAND_BOARD, {size_x = 5, size_y = 4})
	elif next_move == "mimic_b":

		add_intent(Intents.ATTACK, {damage = moves.mimic_b.damage})
		add_intent(Intents.CURSE_BOARD, {size_x = 6, size_y = 4})
	elif next_move == "mimic_d":
		add_intent(Intents.SHRINK_BOARD, {size_x = 4, size_y = 4})


func mimic_a():
	await animate_attack()
	await tile_board.set_size(5, 4)
	await wait_for_idle()


func mimic_b():
	await animate_attack()
	hit_player(moves.mimic_b.damage)

	var expand_mode = TileBoard.ExpandMode.BOTTOM_LEFT
	await tile_board.set_size(4, 4, null, null, false, 0.33, TileBoard.ExpandMode.CENTER)
	expand_mode = TileBoard.ExpandMode.CENTER

	for i in 4:
		var a: = TileInfo.new()
		a.add_status(TileStatus.BLEED)
		a.set_face(rng.move.pick_random(MIMIC_COMMON_LETTERS))
		tile_board.queue.insert_queued_tile_at(a, Vector2i(-1, 0))
		var b: = TileInfo.new()
		b.add_status(TileStatus.BLEED)
		b.set_face(rng.move.pick_random(MIMIC_COMMON_LETTERS))
		tile_board.queue.insert_queued_tile_at(b, Vector2i(4, 0))

	await tile_board.set_size(6, 4, 1, null, false, 0.33, expand_mode)
	dooming_columns.clear()
	await wait_for_idle()


func mimic_c() -> void :
	await Game.timeout(0.5)


func mimic_d() -> void :
	await animate_attack()
	await tile_board.set_size(4, 4, 1, null, false, 0.33, TileBoard.ExpandMode.CENTER)
	dooming_columns.clear()
	await wait_for_idle()


func unique_end_player_action() -> void :
	if next_move == "mimic_b":
		dooming_columns = [4]
	elif next_move == "mimic_d":
		dooming_columns = [4, 5]
