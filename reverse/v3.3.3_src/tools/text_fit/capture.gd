extends SceneTree






















var modules: Node


var utils: Node


var options: Dictionary = {}


var stage: Control






const _oac6a8570: Vector2i = Vector2i(800, 450)


const _o0fd70c40: int = 6


const _ob803214e: int = 3


const _o491f1f69: int = 30


const _o3ab1ae84: int = 1
const _o7ed76618: String = "en"


const _od6e6caca: String = "res://scenes/gui/gui.tscn"


const _odf4c30c1: String = "gui__hud"


const _oaa779414: int = 20


const _o9ac53529: Array[String] = ["Action Buttons", "Quest Tracker", "Skill Tracker", "Party Tracker", "Chatbox", "HUD"]


const _o13d5dc6c: String = "Top Buttons"


const _o128d8c1c: Color = Color(0.16, 0.16, 0.2, 1)






func run() -> void :
	for _0 in OS.get_cmdline_user_args():
		var _1: PackedStringArray = _0.trim_prefix("--").split("=", true, 1)

		options[_1[0]] = _1[1] if _1.size() > 1 else "true"

	modules = root.get_node("Modules")
	utils = root.get_node("Utils")

	root.content_scale_mode = Window.CONTENT_SCALE_MODE_DISABLED
	root.size = _oac6a8570


	root.always_on_top = true

	var _2: String = options.get("locale", _o7ed76618)
	var _3: int = int(options.get("font-setting", str(_o3ab1ae84)))

	modules.GameSettings.font_size = _3
	modules._o702d64c5(_2)
	utils.apply_font_size(_3)

	var _4: ColorRect = ColorRect.new()

	_4.color = _o128d8c1c
	_4.size = Vector2(_oac6a8570)
	root.add_child(_4)

	stage = Control.new()
	stage.name = "TextFitStage"
	stage.size = Vector2(_oac6a8570)
	root.add_child(stage)

	var _5: String = options.get("out", "")

	if options.has("gui"):
		DirAccess.make_dir_recursive_absolute(_5)

		await _o3e7524b4(_5.path_join(options.get("name", _odf4c30c1) + ".png"))

		quit(0)
		return

	var _6: PackedStringArray = FileAccess.get_file_as_string(options.get("list", "")).strip_edges().split("\n")

	DirAccess.make_dir_recursive_absolute(_5)

	for _7 in range(int(options.get("start", "0")), _6.size()):
		print("TEXT_FIT BEGIN %d %s" % [_7, _6[_7]])

		await _oeec205bf(_6[_7].strip_edges(), _5)

		print("TEXT_FIT END %d" % _7)

	quit(0)





func _oeec205bf(_8: String, _9: String) -> void :
	var _10: PackedScene = load(_8) as PackedScene


	if _10 == null:
		return

	var _11: Node = _10.instantiate()


	if not _11 is Control:
		_11.free()
		return

	var _12: Control = _11 as Control
	var _13: String = _8.trim_prefix("res://").trim_suffix(".tscn").replace("/", "__")

	stage.add_child(_12)
	_12.visible = true


	if _12.has_method("update_font_size"):
		_12.call("update_font_size")

	for _14 in _o0fd70c40:
		await process_frame

	await _o37ed7911(_9.path_join(_13 + "__00.png"))

	var _15: int = 0

	for _16 in _o33b8e3ab(_12):

		if _15 >= _o491f1f69 or not is_instance_valid(_16) or not _16.is_inside_tree():
			continue

		_15 += 1
		_16.visible = true

		for _17 in _ob803214e:
			await process_frame

		await _o37ed7911(_9.path_join("%s__%02d.png" % [_13, _15]))


		if is_instance_valid(_16):
			_16.visible = false


	if is_instance_valid(_12):
		_12.queue_free()

	await process_frame




func _o3e7524b4(_18: String) -> void :
	var _19: PackedScene = load(_od6e6caca) as PackedScene

	if _19 == null:
		print("TEXT_FIT GUI FAILED to load")
		return

	var _20: Node = _19.instantiate()

	stage.add_child(_20)

	for _21 in _oaa779414:
		await process_frame

	_o62515cbd(_20)

	for _22 in _oaa779414:
		await process_frame

	await _o37ed7911(_18)

	_20.queue_free()

	await process_frame




func _o62515cbd(_23: Node) -> void :
	var _24: Control = _23.get_node_or_null("Control") as Control

	if _24 == null:
		print("TEXT_FIT GUI no Control node")
		return

	for _25 in _o9ac53529:
		var _26: Control = _24.get_node_or_null(_25) as Control

		if _26 == null:
			print("TEXT_FIT GUI missing " + _25)
			continue

		_26.visible = true

	var _27: Node = _24.get_node_or_null(_o13d5dc6c)

	if _27 != null:
		for _28 in _27.get_children():
			if _28 is CanvasItem:
				(_28 as CanvasItem).visible = true

	var _29: Node = _24.get_node_or_null("Chatbox")

	if _29 != null and _29.has_method("display"):
		_29.call("display")

	var _30: Node = _24.get_node_or_null("HUD")

	if _30 != null and _30.has_method("update_health"):
		_30.call("update_health", 80, 100)




func _o37ed7911(_31: String) -> void :
	await RenderingServer.frame_post_draw

	root.get_texture().get_image().save_png(_31)





func _o33b8e3ab(_32: Control) -> Array[Control]:
	var _33: Array[Control] = []

	for _34 in _32.find_children("*", "Control", true, false):
		var _35: Control = _34 as Control
		var _36: Node = _35.get_parent()


		if _35.visible or not _36 is Control or not (_36 as Control).is_visible_in_tree():
			continue

		if _o97dfc1cc(_35):
			_33.append(_35)

	return _33





func _o97dfc1cc(_37: Control) -> bool:
	var _38: Array[Node] = [_37]

	_38.append_array(_37.find_children("*", "Control", true, false))

	for _39 in _38:

		if (_39 is Label or _39 is Button or _39 is RichTextLabel) and not str(_39.get("text")).strip_edges().is_empty():
			return true

	return false


func _initialize() -> void :
	run.call_deferred()
