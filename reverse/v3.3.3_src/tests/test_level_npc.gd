extends GutTest














var saved_definition: Variant = null






const NPC_KEY: String = "agent"
const ANIMATION_KEY: String = "npc_animation_test_level_tree"
const STORE_KEY: String = "winterlight"


const COLUMNS: int = 4
const ROWS: int = 5
const _o168731c9: Vector2i = Vector2i(64, 112)








func _o7594f807() -> void :
	saved_definition = Utils.npc_definitions.get(NPC_KEY)

	Utils.animations[ANIMATION_KEY] = {
		"horizontal_frames": COLUMNS, 
		"vertical_frames": ROWS, 
		"animations": [{"idle_down": COLUMNS}]
	}

	Utils.npc_definitions[NPC_KEY] = {
		"name": "Test Tree", 
		"animation": ANIMATION_KEY, 
		"levelStore": STORE_KEY
	}

	StateHub.store.clear()


func _o8d502f94() -> void :
	Utils.animations.erase(ANIMATION_KEY)
	Utils.npc_definitions.erase(NPC_KEY)


	if saved_definition != null:
		Utils.npc_definitions[NPC_KEY] = saved_definition

	StateHub.store.clear()






func _oad0ab8a4(_0: String = NPC_KEY) -> NPC:
	var _1: NPC = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC

	add_child_autofree(_1)

	_1._o97410544({
		"instance": "1-" + _0, 
		"key": _0, 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": 0, 
		"width": 4, 
		"height": 1
	})

	_1.animation.base_sprite.texture = _o5a3f919e()

	return _1


func _o5a3f919e() -> Texture2D:
	var _2: Image = Image.create(COLUMNS * _o168731c9.x, ROWS * _o168731c9.y, false, Image.FORMAT_RGBA8)

	for _3 in ROWS:
		_2.fill_rect(Rect2i(0, _3 * _o168731c9.y, COLUMNS * _o168731c9.x, _o168731c9.y), Color.from_hsv(float(_3) / ROWS, 0.6, 0.9))

	return ImageTexture.create_from_image(_2)





func broadcast(_4: String, _5: int) -> void :
	StateHub.store.apply({
		"opcode": Opcodes.Store.Global, 
		"key": _4, 
		"global_points": 0, 
		"global_level": _5, 
		"next_level_points": 0, 
		"prev_level_points": 0, 
		"contributors": []
	})




func _ob1d0acb2(_6: NPC) -> int:
	var _7: Animation = _6.animation.animation.get_animation("idle_down")
	var _8: int = -2

	for _9 in _7.track_get_key_count(0):
		var _10: int = floori(float(_7.track_get_key_value(0, _9)) / COLUMNS)


		if _8 != -2 and _10 != _8:
			return -1

		_8 = _10

	return _8




func _o59a81e7a(_11: NPC) -> Vector2i:
	var _12: int = _11.animation.base_sprite.frame

	return Vector2i(_12 % COLUMNS, floori(float(_12) / COLUMNS))




func _o29b6ac75() -> void :
	var _13: NPC = _oad0ab8a4()

	assert_eq(_13.level_store, STORE_KEY, "the definition's levelStore is read")
	assert_eq(_13._o80f6589c(0), 0, "an unreported level draws the first look")
	assert_eq(_13._o80f6589c(1), 0, "level 1 draws row 0")
	assert_eq(_13._o80f6589c(3), 2, "level 3 draws row 2")
	assert_eq(_13._o80f6589c(5), 4, "level 5 draws the last row")
	assert_eq(_13._o80f6589c(9), 4, "a level past the sheet stays on the last row")


func _o51b5e179() -> void :
	broadcast(STORE_KEY, 4)

	var _14: NPC = _oad0ab8a4()

	assert_eq(_ob1d0acb2(_14), 3, "the idle loop runs in row 3")
	assert_eq(_o59a81e7a(_14).y, 3, "and the frame on screen is in it")


func _o010a3b6e() -> void :
	broadcast(STORE_KEY, 2)

	var _15: NPC = _oad0ab8a4()
	var _16: Animation = _15.animation.animation.get_animation("idle_down")
	var _17: Array = []

	for _18 in _16.track_get_key_count(0):
		_17.append(int(_16.track_get_key_value(0, _18)))

	assert_eq(_17, [4, 5, 6, 7], "row 1, columns 0 to 3")
	assert_eq(_16.loop_mode, Animation.LOOP_LINEAR, "looping")




func _ode670c59() -> void :
	var _19: NPC = _oad0ab8a4()

	assert_eq(_ob1d0acb2(_19), 0, "the first look before any level")

	_19.animation.base_sprite.frame = 2

	broadcast(STORE_KEY, 3)

	assert_eq(_ob1d0acb2(_19), 2, "the loop moved to row 2")
	assert_eq(_o59a81e7a(_19), Vector2i(2, 2), "the frame on screen moved with it, same column")

	broadcast(STORE_KEY, 5)

	assert_eq(_ob1d0acb2(_19), 4, "and on to the last look")


func _ofcc3a52c() -> void :
	var _20: NPC = _oad0ab8a4()

	broadcast("valentines", 4)

	assert_eq(_ob1d0acb2(_20), 0, "still the first look")


func _o6636816e() -> void :
	Utils.npc_definitions[NPC_KEY].erase("levelStore")

	var _21: NPC = _oad0ab8a4()

	broadcast(STORE_KEY, 3)

	assert_eq(_21.level_store, "", "no store followed")
	assert_eq(_ob1d0acb2(_21), 0, "the sheet stays on its first row")
