extends SceneTree



























var stage: Node2D = null


var rows: Array = []






const _ofa33b5ba: String = "res://scenes/entities/player_animation.tscn"


const COUNTS: Array = [0, 1, 4, 16, 46]


const _o0fd70c40: int = 20


const _ob69df243: int = 40


const _o74317edb: Vector2 = Vector2(96.0, 72.0)


const LOADOUT: Dictionary = {
	"Legs": "res://images/sprites/player/legs/legs_1.png", 
	"Chest": "res://images/sprites/player/chest/chest_10_blue.png", 
	"Legplates": "res://images/sprites/player/legplates/amethystlegplates.png", 
	"Chestplate": "res://images/sprites/player/chestplate/amethystchestplate.png", 
	"Helmet": "res://images/sprites/player/helmet/amethysthelm.png", 
	"Boots": "res://images/sprites/player/boots/amethystboots.png", 
	"Cape": "res://images/sprites/player/cape/anubisrays.png", 
	"Shield": "res://images/sprites/player/shield/bronzeshield.png", 
	"Weapon": "res://images/sprites/player/weapon/adamantitesworth.png", 
}


const _oa8903afc: String = "res://images/sprites/player/chest/chest_10_blue.png"






func _init() -> void :
	await process_frame

	if not ResourceLoader.exists(_ofa33b5ba):
		print("BENCH character scene missing: " + _ofa33b5ba)
		quit()
		return

	var _0: PackedScene = load(_ofa33b5ba) as PackedScene

	if _0 == null:
		print("BENCH character scene failed to load")
		quit()
		return


	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0

	print("BENCH driver=%s viewport=%s" % [
		RenderingServer.get_video_adapter_name(), str(root.get_visible_rect().size)])

	for _1 in ["bare", "equipped", "atlased", "unified", "atlas"]:
		for _2 in COUNTS:
			await _o588fb12c(_0, _1, _2)

	report()
	quit()


func _o588fb12c(_3: PackedScene, _4: String, _5: int) -> void :
	build_stage(_3, _4, _5)

	for _6 in range(_o0fd70c40):
		await process_frame

	var _7: int = 0
	var _8: int = 0
	var _9: int = Time.get_ticks_usec()

	for _10 in range(_ob69df243):
		await process_frame

		_7 += RenderingServer.get_rendering_info(
			RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME)
		_8 += RenderingServer.get_rendering_info(
			RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME)

	var _11: int = Time.get_ticks_usec() - _9

	var _12: Dictionary = {
		"loadout": _4, 
		"count": _5, 
		"draws": float(_7) / float(_ob69df243), 
		"items": float(_8) / float(_ob69df243), 
		"frame_ms": float(_11) / float(_ob69df243) / 1000.0, 
	}

	rows.append(_12)


	print("BENCH case %-9s %3d -> draws=%.1f items=%.1f frame=%.3fms"
		%[_12.loadout, _12.count, _12.draws, _12.items, _12.frame_ms])

	tear_down()


func build_stage(_13: PackedScene, _14: String, _15: int) -> void :
	tear_down()

	stage = Node2D.new()
	root.add_child(stage)

	var _16: int = 8
	var _17: Dictionary = _oe863ee8b(_14)

	for _18 in range(_15):
		var _19: Node2D = _13.instantiate() as Node2D



		strip_scripts(_19)

		_19.position = Vector2(
			float(_18 % _16) * _o74317edb.x + _o74317edb.x * 0.5, 
			float(_18 / _16) * _o74317edb.y + _o74317edb.y * 0.5)

		_o48328451(_19, _17, _14 == "unified")

		stage.add_child(_19)


func strip_scripts(_20: Node) -> void :
	_20.set_script(null)

	for _21 in _20.get_children():
		strip_scripts(_21)


func _oe863ee8b(_22: String) -> Dictionary:
	var _23: Dictionary = {}

	if _22 == "bare":
		return _23

	if _22 == "atlas":
		return _o2c897f55()

	if _22 == "atlased" or _22 == "unified":
		var _24: Texture2D = load(_oa8903afc) as Texture2D

		for _25 in LOADOUT:
			_23[_25] = _24

		return _23

	for _26 in LOADOUT:
		_23[_26] = load(LOADOUT[_26]) as Texture2D

	return _23






func _o2c897f55() -> Dictionary:
	var _27: Array = []
	var _28: int = 0
	var _29: int = 0

	for _30 in LOADOUT:
		var _31: Image = (load(LOADOUT[_30]) as Texture2D).get_image()

		_31.convert(Image.FORMAT_RGBA8)
		_27.append(_31)

		_28 += _31.get_width()
		_29 = maxi(_29, _31.get_height())

	var _32: Image = Image.create_empty(_28, _29, false, Image.FORMAT_RGBA8)
	var _33: Dictionary = {}
	var _34: int = 0
	var _35: int = 0

	for _36 in LOADOUT:
		var _37: Image = _27[_35]

		_32.blit_rect(_37, Rect2i(Vector2i.ZERO, _37.get_size()), Vector2i(_34, 0))

		_34 += _37.get_width()
		_35 += 1

	var _38: ImageTexture = ImageTexture.create_from_image(_32)

	_34 = 0
	_35 = 0

	for _39 in LOADOUT:
		var _40: Image = _27[_35]
		var _41: AtlasTexture = AtlasTexture.new()

		_41.atlas = _38
		_41.region = Rect2(float(_34), 0.0, float(_40.get_width()), float(_40.get_height()))
		_41.filter_clip = true

		_33[_39] = _41

		_34 += _40.get_width()
		_35 += 1

	return _33





func _o48328451(_42: Node2D, _43: Dictionary, _44: bool = false) -> void :
	if _43.is_empty():
		return

	var _45: Texture2D = _43[LOADOUT.keys()[0]]

	for _46 in _42.find_children("*", "Sprite2D", true, false):
		var _47: Sprite2D = _46 as Sprite2D

		if _43.has(_47.name):
			_47.texture = _43[_47.name]
			_47.hframes = 4
			_47.vframes = 12
			_47.frame = 1

			continue

		if _44 and _47.texture != null:
			_47.texture = _45


func tear_down() -> void :
	if stage == null:
		return

	root.remove_child(stage)
	stage.free()

	stage = null


func report() -> void :
	print("BENCH loadout   chars   draws    items   frame_ms   draws/char")

	var _48: Dictionary = {}

	for _49 in rows:
		if _49.count == 0:
			_48[_49.loadout] = _49.draws

	for _50 in rows:
		var _51: float = 0.0

		if _50.count > 0:
			_51 = (_50.draws - _48.get(_50.loadout, 0.0)) / float(_50.count)

		print("BENCH %-9s %5d %7.1f %8.1f %9.3f %11.2f" % [
			_50.loadout, _50.count, _50.draws, _50.items, _50.frame_ms, _51])

	var _52: float = _o94a3b975("equipped", COUNTS[COUNTS.size() - 1])
	var _53: float = _o94a3b975("atlased", COUNTS[COUNTS.size() - 1])

	print("BENCH ---")
	print("BENCH at %d characters: equipped=%.1f draws, atlased=%.1f draws, atlasing saves %.1f (%.0f%%)"
		%[COUNTS[COUNTS.size() - 1], _52, _53, _52 - _53, 
			100.0 * (_52 - _53) / maxf(1.0, _52)])


func _o94a3b975(_54: String, _55: int) -> float:
	for _56 in rows:
		if _56.loadout == _54 and _56.count == _55:
			return _56.draws

	return 0.0
