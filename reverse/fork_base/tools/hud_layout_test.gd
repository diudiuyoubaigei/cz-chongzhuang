extends SceneTree





















var _o2b8d966a: Vector2

var screen: Control
var sidebar: Control




var slot: RefCounted
var failures: int = 0
var checks: int = 0



var stored_layout: Dictionary = {}


var _o2453beb7: Rect2





const _o48bdfbfd: String = "res://scenes/gui/elements/sidebar.tscn"


const _od6e6caca: String = "res://scenes/gui/gui.tscn"

const _offcde2ed: String = "res://scenes/gui/elements/action_buttons.tscn"
const _od361a14f: String = "res://resources/style_element.tscn"


const _oa9c56767: Array[Vector2] = [Vector2(800, 600), Vector2(800, 533), Vector2(800, 500), 
	Vector2(800, 450), Vector2(975, 450), Vector2(1000, 450), Vector2(1050, 450)]


const _ocd8c3721: Array[float] = [0.8, 1.0, 1.2, 1.5]


const _oaefba398: int = 4


const _o9f2e07b4: bool = false





func run_tests() -> void :
	await _o3b35e00f()

	_o2453beb7 = slot.rect()

	_o08a2a55d("boot")
	await _o2c6ee5c6("drag to the left edge", -1)
	await _o2c6ee5c6("drag to the right edge", 1)
	await _o2c6ee5c6("back to the left edge", -1)
	await _o837d490d()
	await _o84b2ce6f()
	await _o3cda898b()
	await _oca638415()
	await _oe9a7e474()
	await _oced5242b()
	await _o4d3f5cea()
	await _oe842f9e0()
	await _o14c7891e()

	_o3d177df6()

	print("")
	print("%d checks, %d failed" % [checks, failures])

	quit(1 if failures > 0 else 0)


func _o3b35e00f() -> void :
	screen = Control.new()
	root.add_child(screen)

	screen.set_anchors_preset(Control.PRESET_FULL_RECT, true)

	await process_frame

	_o2b8d966a = screen.get_viewport_rect().size

	print("screen %.0f x %.0f" % [_o2b8d966a.x, _o2b8d966a.y])

	var _0: Node = root.get_node_or_null("Modules")

	if _0 != null:
		stored_layout = _0.GameSettings.hud_layout.duplicate(true)

	var _1: PackedScene = load(_o48bdfbfd)

	sidebar = _1.instantiate()
	screen.add_child(sidebar)

	sidebar.set_anchors_preset(Control.PRESET_FULL_RECT, true)

	await process_frame
	await process_frame

	slot = load("res://scripts/gui/base/HudSlot.gd").new("sidebar", sidebar.container, true, 
		sidebar.buttons)


func _o668ea90e(_2: Vector2) -> void :
	trace("  before drag")

	slot._o907f72c8()
	slot._of99d9295(true)

	trace("  after adopt")

	slot.node.position = slot.settle(_2 - slot._o97b45244())

	slot._of99d9295(false)
	slot.capture(slot.node.position)

	trace("  after capture")



	await process_frame
	trace("  frame 1")
	await process_frame
	trace("  frame 2")
	await process_frame
	trace("  frame 3")


func trace(_3: String) -> void :
	if not _o9f2e07b4:
		return

	var _4: Control = sidebar.container

	print("%-16s row box %.1f (offsets %.1f..%.1f)  cached %.1f  buttons %.1f at %.1f  pivot %.1f" % [
		_3, _4.size.x, _4.offset_left, _4.offset_right, sidebar.container_width, 
		sidebar.buttons.size.x, sidebar.buttons.position.x, _4.pivot_offset.x])

func check(_5: String, _6: bool, _7: String) -> void :
	checks += 1

	if _6:
		print("  ok    %s -- %s" % [_5, _7])

		return

	failures += 1

	print("  FAIL  %s -- %s" % [_5, _7])


func _o08a2a55d(_8: String) -> void :
	var _9: Rect2 = slot.rect()

	print("%s: column [%.1f, %.1f] x [%.1f, %.1f]  handle %s  side %d  row width %.1f" % [
		_8, _9.position.x, _9.end.x, _9.position.y, _9.end.y, 
		"right" if sidebar._o7573ca23.get_index() > sidebar.buttons.get_index() else "left", 
		sidebar.handle_side, sidebar.container.size.x])


func _o2c6ee5c6(_10: String, _11: int) -> void :
	var _12: float = 0.0 if _11 < 0 else _o2b8d966a.x - slot._ob112cad6().x

	await _o668ea90e(Vector2(_12, 400.0))
	_o08a2a55d(_10)

	var _13: Rect2 = slot.rect()

	check(_10, absf(_13.position.x - (0.0 if _11 < 0 else _o2b8d966a.x - _13.size.x)) <= 0.5, 
		"column flush with the %s edge (left %.1f, right %.1f)" % [
			"left" if _11 < 0 else "right", _13.position.x, _13.end.x])

	check(_10, _13.position.x >= -0.5 and _13.end.x <= _o2b8d966a.x + 0.5, 
		"column on screen (0 .. %.0f)" % _o2b8d966a.x)

	check(_10, sidebar.handle_side == _11, 
		"handle side %d, wanted %d" % [sidebar.handle_side, _11])

	var _14: bool = sidebar._o7573ca23.get_index() > sidebar.buttons.get_index() if _11 < 0\
	else sidebar._o7573ca23.get_index() < sidebar.buttons.get_index()

	check(_10, _14, "handle on the outer side of the column")

	var _15: Rect2 = Rect2(slot.node.position + slot.node.pivot_offset * (Vector2.ONE - slot.node.scale), 
		slot.node.size * slot.node.scale)

	check(_10, _15.position.x >= -0.5 and _15.end.x <= _o2b8d966a.x + 0.5, 
		"whole row on screen too (%.1f .. %.1f)" % [_15.position.x, _15.end.x])


func _o837d490d() -> void :
	for _16 in 5:
		await _o668ea90e(Vector2(0.0, 300.0))
		await _o668ea90e(Vector2(_o2b8d966a.x - slot._ob112cad6().x, 300.0))

	var _17: Rect2 = slot.rect()

	check("repeats", absf(_17.end.x - _o2b8d966a.x) <= 0.5, 
		"ten crossings later, still flush right (%.1f)" % _17.end.x)

	check("repeats", absf(sidebar.container_width - 39.0) <= 0.5, 
		"row still measures %.1f" % sidebar.container_width)


func _o84b2ce6f() -> void :
	var _18: float = sidebar.container_width

	await _o668ea90e(Vector2(_o2b8d966a.x * 0.5, 200.0))

	check("float", sidebar.handle_side == 0, "no docked edge (side %d)" % sidebar.handle_side)

	check("float", is_equal_approx(sidebar._o7573ca23.modulate.a, 0.0), 
		"handle faded out (alpha %.2f)" % sidebar._o7573ca23.modulate.a)

	check("float", sidebar._o7573ca23.visible and absf(sidebar.container_width - _18) <= 0.5, 
		"row keeps its width (%.1f -> %.1f)" % [_18, sidebar.container_width])

	check("float", sidebar._o7573ca23.disabled, "handle inert while floating")



func _o4d3f5cea() -> void :
	await _o668ea90e(Vector2(0.0, 300.0))

	slot.reset()

	await process_frame
	await process_frame
	await process_frame

	_o08a2a55d("after reset all")

	var _19: Rect2 = slot.rect()

	check("reset", _19.position.distance_to(_o2453beb7.position) <= 0.5, 
		"column back where the scene rests it (%s, authored %s)" % [_19.position, _o2453beb7.position])

	check("reset", absf(_19.end.x - _o2453beb7.end.x) <= 0.5, 
		"right edge back against the screen (%.1f, authored %.1f)" % [_19.end.x, _o2453beb7.end.x])

	check("reset", _19.position.x >= -0.5 and _19.end.x <= _o2b8d966a.x + 0.5, 
		"column on screen (%.1f .. %.1f)" % [_19.position.x, _19.end.x])

	check("reset", sidebar.handle_side == 1, 
		"handle back on the inner side (side %d)" % sidebar.handle_side)

	check("reset", absf(sidebar.container.scale.x - 1.5) <= 0.01, 
		"drawn at its default size (%.2f)" % sidebar.container.scale.x)



func _oe842f9e0() -> void :
	var _20: Control = Control.new()

	screen.add_child(_20)

	_20.set_anchors_preset(Control.PRESET_TOP_LEFT, true)
	_20.size = Vector2(100.0, 40.0)
	_20.position = Vector2(300.0, 300.0)

	await process_frame

	var _21: RefCounted = load("res://scripts/gui/base/HudSlot.gd").new("test_cluster", _20)

	_21._o907f72c8()

	check("plain", _21._o97b45244() == Vector2.ZERO, 
		"measures itself, so no inset (%s)" % _21._o97b45244())

	for _22 in [Vector2.ZERO, Vector2(_o2b8d966a.x - 100.0, _o2b8d966a.y - 40.0)]:
		_21.node.position = _21.settle(_22 - _21._o97b45244())
		_21.capture(_21.node.position)

		await process_frame

		var _23: Rect2 = _21.rect()

		check("plain", _23.position.distance_to(_22) <= 0.5, 
			"lands on the corner asked for (%s wanted %s)" % [_23.position, _22])

	for _24 in [200, 100]:
		_21.set_scale(_24)

		await process_frame

		var _25: Rect2 = _21.rect()

		check("plain %d%%" % _24, _25.position.x >= -0.5 and _25.end.x <= _o2b8d966a.x + 0.5
			and _25.position.y >= -0.5 and _25.end.y <= _o2b8d966a.y + 0.5, 
			"stays on screen scaled (%s)" % _25)

	_21.reset()





func _o3d177df6() -> void :
	slot.reset()

	var _26: Node = root.get_node_or_null("Modules")
	var _27: Node = root.get_node_or_null("Storage")

	if _26 == null or _27 == null:
		return

	_26.GameSettings.hud_layout = stored_layout

	_27.save(_26.GameSettings, true)


func _ode9649f7() -> void :
	if sidebar.hide_tween != null and sidebar.hide_tween.is_running():
		await sidebar.hide_tween.finished

	await process_frame
	await process_frame


func _o3cda898b() -> void :
	await _o668ea90e(Vector2(0.0, 300.0))

	var _28: Rect2 = slot.rect()

	sidebar.set_hidden(true)

	await _ode9649f7()

	check("hide", slot.rect().end.x < _28.position.x + 1.0, 
		"column parked off screen (right edge %.1f)" % slot.rect().end.x)

	sidebar.set_hidden(false)

	await _ode9649f7()

	check("hide", absf(slot.rect().position.x - _28.position.x) <= 0.5, 
		"column back where it was (%.1f -> %.1f)" % [_28.position.x, slot.rect().position.x])


func _oca638415() -> void :
	for _29 in [100, 200, 150]:
		slot.set_scale(_29)

		await process_frame
		await process_frame

		await _o668ea90e(Vector2(_o2b8d966a.x - slot._ob112cad6().x, 300.0))

		var _30: Rect2 = slot.rect()

		check("scale %d%%" % _29, absf(_30.end.x - _o2b8d966a.x) <= 0.5, 
			"flush right at %d%% (right %.1f, width %.1f)" % [_29, _30.end.x, _30.size.x])

		check("scale %d%%" % _29, _30.position.x >= -0.5, "on screen (left %.1f)" % _30.position.x)


func _oe9a7e474() -> void :
	var _31: Rect2 = slot.rect()

	sidebar.handle_retract_pressed()

	await process_frame
	await process_frame

	var _32: Rect2 = slot.rect()

	check("retract", absf(_32.position.x - _31.position.x) <= 0.5, 
		"left edge held (%.1f -> %.1f)" % [_31.position.x, _32.position.x])

	check("retract", sidebar.handle_side != 0, 
		"still docked (side %d)" % sidebar.handle_side)

	sidebar.handle_retract_pressed()

	await process_frame
	await process_frame

	var _33: Rect2 = slot.rect()

	check("unretract", absf(_33.position.x - _31.position.x) <= 0.5, 
		"left edge back (%.1f -> %.1f)" % [_31.position.x, _33.position.x])


func _oced5242b() -> void :
	var _34: Rect2 = slot.rect()

	slot.apply()

	await process_frame
	await process_frame

	var _35: Rect2 = slot.rect()

	check("restore", absf(_35.position.x - _34.position.x) <= 0.5, 
		"column back where it was (%.1f -> %.1f)" % [_34.position.x, _35.position.x])

	check("restore", _35.position.x >= -0.5 and _35.end.x <= _o2b8d966a.x + 0.5, 
		"column on screen (%.1f .. %.1f)" % [_35.position.x, _35.end.x])



func _o14c7891e() -> void :
	var _36: Control = Control.new()

	root.add_child(_36)

	var _37: Dictionary = _of463142b(_36, ["Control/Top Buttons", "Control/FPS"])
	var _38: Control = _37["Control/Top Buttons"]
	var _39: Control = _37["Control/FPS"]


	_38.get_node("Zoom In").visible = true
	_38.get_node("Zoom Out").visible = true

	var _40: Control = (load(_offcde2ed) as PackedScene).instantiate()

	_36.add_child(_40)


	_40.visible = true

	var _41: float = float(root.get_node("Modules")._o9e538697.UI_TOUCH_OFFSET)

	for _42 in [0.0, _41]:
		_38.position.x -= _42
		_40.position.x -= _42

		for _43 in _oa9c56767:
			for _44 in _ocd8c3721:
				await _o8e9f54ff(_36, _38, _39, _40, _43, _44, _42)

		_38.position.x += _42
		_40.position.x += _42

	await _ocf405989(_36, _38, _40)

	_36.queue_free()


func _o8e9f54ff(_45: Control, _46: Control, _47: Control, _48: Control, _49: Vector2, 
		_50: float, _51: float) -> void :

	_45.scale = Vector2(_50, _50)
	_45.size = _49 / _50
	_45.position = Vector2.ZERO

	var _52: String = ""
	var _53: int = 0

	for _54 in [false, true]:

		_46.get_node("Pickup Pet").visible = _54
		_46.get_node("Housing Button").visible = _54

		for _55 in range(1, _oaefba398 + 1):
			fill_styles(_48.styles, _55)

			await process_frame
			await process_frame

			_48._ob84980bc(_46, _45.get_global_rect())

			await process_frame
			await process_frame

			_53 += 1


			if _52.is_empty():
				_52 = _o16cd0129(_46, _47, _48.styles, _45.get_global_rect(), _55)

	var _56: String = "styles %dx%d @%.1f%s" % [_49.x, _49.y, _50, " inset" if _51 > 0.0 else ""]

	check(_56, _52.is_empty(), _52 if not _52.is_empty()
		else "%d layouts hang from the first button, clear of the bar and the FPS readout, on screen" % _53)





func _o16cd0129(_57: Control, _58: Control, _59: Control, _60: Rect2, _61: int) -> String:
	var _62: float = INF
	var _63: float = - INF

	for _64 in _57.get_children():
		if (_64 as Control).visible:
			_62 = minf(_62, (_64 as Control).get_global_rect().position.x)
			_63 = maxf(_63, (_64 as Control).get_global_rect().end.y)

	var _65: Rect2 = _59.get_global_rect()
	var _66: Rect2 = (_59.get_child(0) as Control).get_global_rect()

	for _67 in _59.get_children():
		_66 = _66.merge((_67 as Control).get_global_rect())

	if _65.position.y < _63 - 0.5:
		return "%d styles overlap the bar (row top %.1f, bar bottom %.1f)" % [_61, _65.position.y, _63]

	if absf(_65.position.x - _62) > 0.5:
		return "%d styles start at %.1f, the first button at %.1f" % [_61, _65.position.x, _62]

	if not _60.grow(0.5).encloses(_65):
		return "%d styles leave the screen (%s in %s)" % [_61, _65, _60]

	if absf(_66.size.x - _65.size.x) > 0.5:
		return "%d styles leave an empty end (box %.1f wide, buttons %.1f)" % [_61, _65.size.x, _66.size.x]

	if _65.intersects(_58.get_global_rect()):
		return "%d styles cover the FPS readout (%s, readout %s)" % [_61, _65, _58.get_global_rect()]

	return ""


func _ocf405989(_68: Control, _69: Control, _70: Control) -> void :

	_68.scale = Vector2.ONE
	_68.size = _o2b8d966a
	_68.position = Vector2.ZERO

	fill_styles(_70.styles, 3)

	await process_frame
	await process_frame

	_70._ob84980bc(_69, _68.get_global_rect())

	await process_frame

	var _71: Rect2 = _70.styles.get_global_rect()
	var _72: RefCounted = load("res://scripts/gui/base/HudSlot.gd").new("attack_styles", _70.styles)

	_72._o907f72c8()
	_72.node.position = _72.settle(_72._o2daa6189().position + Vector2(40.0, 200.0) - _72._o97b45244())
	_72.capture(_72.node.position)

	await process_frame

	var _73: Rect2 = _70.styles.get_global_rect()

	check("styles reset", _73.position.distance_to(_71.position) > 1.0, 
		"dragged off the dock first (%s, docked %s)" % [_73.position, _71.position])


	_72.reset()
	_70._ob84980bc(_69, _68.get_global_rect())

	await process_frame
	await process_frame

	var _74: Rect2 = _70.styles.get_global_rect()

	check("styles reset", _74.position.distance_to(_71.position) <= 0.5
		and absf(_74.size.x - _71.size.x) <= 0.5, 
		"back on the dock (%s, docked %s)" % [_74, _71])


func fill_styles(_75: HBoxContainer, _76: int) -> void :
	for _77 in _75.get_children():
		_75.remove_child(_77)
		_77.free()

	var _78: PackedScene = load(_od361a14f)

	for _79 in _76:
		_75.add_child(_78.instantiate())









func _of463142b(_80: Control, _81: Array[String]) -> Dictionary:
	var _82: SceneState = (load(_od6e6caca) as PackedScene).get_state()
	var _83: Dictionary = {}

	for _84 in _82.get_node_count():
		var _85: String = str(_82.get_node_path(_84)).trim_prefix("./")
		var _86: Node = _80 if _85 in _81 else _83.get(_85.get_base_dir())


		if _86 == null or _82.get_node_type(_84).is_empty():
			continue

		var _87: Node = ClassDB.instantiate(_82.get_node_type(_84))

		_87.name = _82.get_node_name(_84)

		for _88 in _82.get_node_property_count(_84):
			var _89: StringName = _82.get_node_property_name(_84, _88)


			if _89 != &"script":
				_87.set(_89, _82.get_node_property_value(_84, _88))

		_86.add_child(_87)
		_83[_85] = _87

	return _83

func _initialize() -> void :
	run_tests.call_deferred()
