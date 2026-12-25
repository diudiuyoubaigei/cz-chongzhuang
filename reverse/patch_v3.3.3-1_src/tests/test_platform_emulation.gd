extends GutTest











var saved_touch: bool = false
var _o9c4e2697: bool = false
var _o3e2febad: bool = false
var _o41d4ad37: bool = false






const _o2ffb6b5b: Script = preload("res://scripts/utils/MobileInput.gd")






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_o9c4e2697 = Platform._o239d60dc
	_o3e2febad = Platform._o0f1d47ce
	_o41d4ad37 = Input.emulate_touch_from_mouse


func _o8d502f94() -> void :
	PlatformEmulation.reset()

	Platform._o8fc0f70e = saved_touch
	Platform._o239d60dc = _o9c4e2697
	Platform._o0f1d47ce = _o3e2febad
	Input.emulate_touch_from_mouse = _o41d4ad37


func _oe5e4c091() -> void :
	var options: Dictionary = PlatformEmulation.parse(PackedStringArray([
		"--agent", "--agent-channel-port=7791", "--agent-platform=iOS", "--agent-keyboard-height=320", 
		"--agent-safe-area=132, 0,132,63", "--agent-dpi=460", "--agent-touch"
	]))

	assert_eq(options.get("platform"), "ios", "the platform, in any case")
	assert_eq(options.get("keyboard_height"), 320, "the keyboard")
	assert_eq(options.get("safe_area"), Vector4i(132, 0, 132, 63), "the edges, spaces allowed")
	assert_eq(options.get("dpi"), 460, "the density")
	assert_true(options.get("touch", false), "the old touch switch")


func _o75f84e85() -> void :
	var options: Dictionary = PlatformEmulation.parse(PackedStringArray(["--agent", "--agent-channel-port=7791"]))

	PlatformEmulation.apply(options)

	assert_true(options.is_empty(), "nothing read")
	assert_eq(Platform._o8fc0f70e, saved_touch, "the touch flag is the run's own")
	assert_eq(Input.emulate_touch_from_mouse, _o41d4ad37, "and so is the engine's touch emulation")
	assert_eq(PlatformEmulation._oe6f19113(), DisplayServer.screen_get_dpi(), "the screen gives its density")
	assert_eq(PlatformEmulation._o9f6aa4fa(), DisplayServer.get_display_safe_area(), "the display its safe area")
	assert_eq(PlatformEmulation._ocb644c0a(), DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD), "and its keyboard")


func _o5415fdcb() -> void :
	var options: Dictionary = PlatformEmulation.parse(PackedStringArray([
		"--agent-platform=windows", "--agent-dpi=lots", "--agent-keyboard-height=-5", "--agent-safe-area=1,2,3"
	]))

	assert_true(options.is_empty(), "none of them read")
	assert_push_error("--agent-platform", "the platform is logged")
	assert_push_error("--agent-dpi", "the density is logged")
	assert_push_error("--agent-keyboard-height", "the keyboard is logged")
	assert_push_error("--agent-safe-area", "the edges are logged")


func _oe372b3b2() -> void :
	PlatformEmulation.apply({"platform": "ios"})

	assert_true(Platform._o8fc0f70e, "touch")
	assert_true(Platform._o239d60dc, "iOS")
	assert_false(Platform._o0f1d47ce, "not Android")
	assert_true(Input.emulate_touch_from_mouse, "a pointer press arrives as a touch")

	PlatformEmulation.apply({"platform": "android"})

	assert_true(Platform._o0f1d47ce, "Android")
	assert_false(Platform._o239d60dc, "no longer iOS")


func _o780fc0dc() -> void :
	PlatformEmulation.apply({"touch": true})

	assert_true(Platform._o8fc0f70e, "the old switch turns touch on alone")

	PlatformEmulation.apply({"platform": "desktop"})

	assert_false(Platform._o8fc0f70e, "not touch")
	assert_false(Platform._o239d60dc or Platform._o0f1d47ce, "neither phone")
	assert_false(Input.emulate_touch_from_mouse, "a mouse again")


func _ob45960c4() -> void :
	var field: LineEdit = LineEdit.new()

	add_child_autofree(field)
	PlatformEmulation.apply({"keyboard_height": 320})

	assert_true(PlatformEmulation._ocb644c0a(), "the run has a keyboard")
	assert_eq(PlatformEmulation._odf97ed24(), 0, "down with nothing focused")

	field.grab_focus()

	assert_eq(PlatformEmulation._odf97ed24(), 320, "up while typing")

	field.release_focus()

	assert_eq(PlatformEmulation._odf97ed24(), 0, "down again")



func _o98ad5812() -> void :
	PlatformEmulation.apply({"keyboard_height": 320})

	var field: Control = _o2ffb6b5b.new() as Control

	field.active = true
	add_child_autofree(field)

	assert_true(field.active, "it keeps lifting")


func _o9ad45220() -> void :
	var size: Vector2i = DisplayServer.window_get_size()

	PlatformEmulation.apply({"safe_area": Vector4i(132, 10, 100, 63)})

	assert_eq(PlatformEmulation._o9f6aa4fa(), Rect2i(132, 10, size.x - 232, size.y - 73))


func _of203e740() -> void :
	Platform._o8fc0f70e = true

	PlatformEmulation.apply({"dpi": 160})

	var baseline: float = Utils._o1315b135()

	PlatformEmulation.apply({"dpi": 480})

	assert_eq(PlatformEmulation._oe6f19113(), 480, "the density read")


	if DisplayServer.window_get_size().x * DisplayServer.window_get_size().y == 0:
		return

	assert_gt(Utils._o1315b135(), baseline, "a denser phone gets a larger interface")
