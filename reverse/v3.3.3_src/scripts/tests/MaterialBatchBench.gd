extends SceneTree






















var stage: Node2D = null


var rows: Array = []






const _od4ab208f: Dictionary = {
	"tree": "res://scenes/entities/tree.tscn", 
	"bush": "res://scenes/entities/bush.tscn", 
}


const COUNTS: Array = [0, 8, 30]


const _o0fd70c40: int = 20


const _ob69df243: int = 40


const _o74317edb: Vector2 = Vector2(96.0, 72.0)






func _init() -> void :
	await process_frame

	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0

	print("BENCH driver=%s" % RenderingServer.get_video_adapter_name())

	for _0 in _od4ab208f:
		var _1: PackedScene = load(_od4ab208f[_0]) as PackedScene

		if _1 == null:
			print("BENCH %s failed to load" % _0)
			continue

		for _2 in ["authored", "shared", "onepage"]:
			for _3 in COUNTS:
				await _o588fb12c(_0, _1, _2, _3)

	report()
	quit()


func _o588fb12c(_4: String, _5: PackedScene, _6: String, _7: int) -> void :
	build_stage(_5, _6, _7)

	for _8 in range(_o0fd70c40):
		await process_frame

	var _9: int = 0
	var _10: int = 0

	for _11 in range(_ob69df243):
		await process_frame

		_9 += RenderingServer.get_rendering_info(
			RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME)
		_10 += RenderingServer.get_rendering_info(
			RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME)

	var _12: Dictionary = {
		"scene": _4, 
		"loadout": _6, 
		"count": _7, 
		"draws": float(_9) / float(_ob69df243), 
		"items": float(_10) / float(_ob69df243), 
	}

	rows.append(_12)

	print("BENCH case %-5s %-9s %3d -> draws=%.1f items=%.1f"
		%[_12.scene, _12.loadout, _12.count, _12.draws, _12.items])

	tear_down()


func build_stage(_13: PackedScene, _14: String, _15: int) -> void :
	tear_down()

	stage = Node2D.new()
	root.add_child(stage)

	var _16: int = 8
	var _17: Dictionary = {}

	for _18 in range(_15):
		var _19: Node2D = _13.instantiate() as Node2D



		strip_scripts(_19)

		_19.position = Vector2(
			float(_18 % _16) * _o74317edb.x + _o74317edb.x * 0.5, 
			float(_18 / _16) * _o74317edb.y + _o74317edb.y * 0.5)

		if _14 == "shared":
			share_materials(_19, _17)
		elif _14 == "onepage":
			share_textures(_19)

		stage.add_child(_19)


func strip_scripts(_20: Node) -> void :
	_20.set_script(null)

	for _21 in _20.get_children():
		strip_scripts(_21)





func share_materials(_22: Node2D, _23: Dictionary) -> void :
	for _24 in _22.find_children("*", "Sprite2D", true, false):
		var _25: Sprite2D = _24 as Sprite2D

		if _25.material == null:
			continue

		if not _23.has(_25.name):
			_23[_25.name] = _25.material

			continue

		_25.material = _23[_25.name]





func share_textures(_26: Node2D) -> void :
	var _27: Texture2D = null

	for _28 in _26.find_children("*", "Sprite2D", true, false):
		var _29: Sprite2D = _28 as Sprite2D

		if _29.texture == null:
			continue

		if _27 == null:
			_27 = _29.texture

			continue

		_29.texture = _27


func tear_down() -> void :
	if stage == null:
		return

	root.remove_child(stage)
	stage.free()

	stage = null


func report() -> void :
	print("BENCH scene loadout   count   draws    items   draws/instance")

	var _30: Dictionary = {}

	for _31 in rows:
		if _31.count == 0:
			_30[_31.scene + _31.loadout] = _31.draws

	for _32 in rows:
		var _33: float = 0.0

		if _32.count > 0:
			_33 = (_32.draws - _30.get(_32.scene + _32.loadout, 0.0)) / float(_32.count)

		print("BENCH %-5s %-9s %5d %7.1f %8.1f %15.2f"
			%[_32.scene, _32.loadout, _32.count, _32.draws, _32.items, _33])

	print("BENCH ---")

	var _34: int = COUNTS[COUNTS.size() - 1]

	for _35 in _od4ab208f:
		var _36: float = _o94a3b975(_35, "authored", _34)
		var _37: float = _o94a3b975(_35, "shared", _34)
		var _38: float = _o94a3b975(_35, "onepage", _34)

		print("BENCH %s at %d: authored=%.1f, shared-material=%.1f (saves %.1f), one-page=%.1f (saves %.1f)"
			%[_35, _34, _36, _37, _36 - _37, _38, _36 - _38])


func _o94a3b975(_39: String, _40: String, _41: int) -> float:
	for _42 in rows:
		if _42.scene == _39 and _42.loadout == _40 and _42.count == _41:
			return _42.draws

	return 0.0
