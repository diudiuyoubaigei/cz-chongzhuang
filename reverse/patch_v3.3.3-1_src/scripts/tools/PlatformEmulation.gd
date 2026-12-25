class_name PlatformEmulation

extends RefCounted

























static var platform: String = ""


static var keyboard_height: int = 0


static var safe_insets: Vector4i = Vector4i.ZERO
static var _o61e857a1: bool = false


static var dpi: int = 0






const _oa2e5acc0: String = "--agent-platform"
const TOUCH_FLAG: String = "--agent-touch"
const _o46257f8e: String = "--agent-keyboard-height"
const _o9c852350: String = "--agent-safe-area"
const _o9896ccd4: String = "--agent-dpi"


const _oa2edefc2: Array[String] = ["ios", "android", "desktop"]








static func _o5ad69b7f() -> Dictionary:
	var options: Dictionary = parse(OS.get_cmdline_args() + OS.get_cmdline_user_args())

	apply(options)

	return options






static func parse(arguments: PackedStringArray) -> Dictionary:
	var options: Dictionary = {}

	for argument in arguments:
		var flag: String = argument.get_slice("=", 0)
		var value: String = argument.substr(flag.length() + 1)

		match flag:
			TOUCH_FLAG:
				options["touch"] = true
			_oa2e5acc0:
				if _oa2edefc2.has(value.to_lower()):
					options["platform"] = value.to_lower()
				else:
					Log.error("Unknown " + _oa2e5acc0 + " \"" + value + "\"; expected one of " + str(_oa2edefc2) + ".", "Agent")
			_o46257f8e, _o9896ccd4:
				if value.is_valid_int() and value.to_int() > 0:
					options["keyboard_height" if flag == _o46257f8e else "dpi"] = value.to_int()
				else:
					Log.error(flag + " takes a positive whole number of pixels, not \"" + value + "\".", "Agent")
			_o9c852350:
				var edges: PackedStringArray = value.split(",")

				if edges.size() == 4 and Array(edges).all( func(edge: String) -> bool: return edge.strip_edges().is_valid_int()):
					options["safe_area"] = Vector4i(edges[0].strip_edges().to_int(), edges[1].strip_edges().to_int(), edges[2].strip_edges().to_int(), edges[3].strip_edges().to_int())
				else:
					Log.error(_o9c852350 + " takes left,top,right,bottom in pixels, not \"" + value + "\".", "Agent")

	return options





static func apply(options: Dictionary) -> void :
	if options.get("touch", false):
		Platform._o8fc0f70e = true

	if options.has("platform"):
		platform = str(options.platform)

		var phone: bool = platform != "desktop"

		Platform._o8fc0f70e = phone
		Platform._o239d60dc = platform == "ios"
		Platform._o0f1d47ce = platform == "android"


		Input.emulate_touch_from_mouse = phone

	if options.has("keyboard_height"):
		keyboard_height = int(options.keyboard_height)

	if options.has("safe_area"):
		safe_insets = options.safe_area
		_o61e857a1 = true

	if options.has("dpi"):
		dpi = int(options.dpi)

	if not options.is_empty():
		Log.info("Emulating " + str(options) + ".", "Agent")


static func reset() -> void :
	platform = ""
	keyboard_height = 0
	safe_insets = Vector4i.ZERO
	_o61e857a1 = false
	dpi = 0


static func _ocb644c0a() -> bool:
	return keyboard_height > 0 or DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD)




static func _odf97ed24() -> int:
	if keyboard_height <= 0:
		return DisplayServer.virtual_keyboard_get_height() if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD) else 0

	var tree: SceneTree = Engine.get_main_loop() as SceneTree
	var focused: Control = tree.root.gui_get_focus_owner() if tree != null else null

	return keyboard_height if focused is LineEdit or focused is TextEdit else 0



static func _o9f6aa4fa() -> Rect2i:
	if not _o61e857a1:
		return DisplayServer.get_display_safe_area()

	var size: Vector2i = DisplayServer.window_get_size()

	return Rect2i(safe_insets.x, safe_insets.y, size.x - safe_insets.x - safe_insets.z, size.y - safe_insets.y - safe_insets.w)


static func _oe6f19113() -> int:
	return dpi if dpi > 0 else DisplayServer.screen_get_dpi()
