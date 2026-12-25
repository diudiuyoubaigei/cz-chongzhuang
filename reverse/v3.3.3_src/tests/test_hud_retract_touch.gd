extends GutTest













var gui: GUI
var saved_touch: bool = false
var _odb933d0a: bool = false






const _o2f298c29: float = 0.01






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_odb933d0a = Modules.GameSettings.hud_retracted

	Modules.GameSettings.hud_retracted = false


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules.GameSettings.hud_retracted = _odb933d0a

	await wait_process_frames(4)




func make_gui(touch: bool) -> void :
	Platform._o8fc0f70e = touch

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(6)




func _o94f85b8e(retracted: bool) -> void :
	gui.hud.is_retracted = retracted
	gui.hud.apply_retraction(false)


func _o78c6e14f() -> Rect2:
	return gui.hud.retract_button.get_global_rect()


func _ob6190012() -> void :
	await make_gui(true)

	_o94f85b8e(true)

	var screen: Rect2 = get_viewport().get_visible_rect()

	assert_almost_eq(_o78c6e14f().end.y, screen.end.y - HUD._o9a086f13, _o2f298c29, "the handle sits a margin above the edge")
	assert_true(screen.encloses(_o78c6e14f()), "all of it is on screen")


func _oc8ea32db() -> void :
	await make_gui(true)

	var resting: Rect2 = _o78c6e14f()

	_o94f85b8e(true)

	var first: Rect2 = _o78c6e14f()

	_o94f85b8e(false)

	assert_eq(_o78c6e14f(), resting, "restoring puts the handle back")

	_o94f85b8e(true)

	assert_eq(_o78c6e14f(), first, "the second retraction matches the first")


func _o8da2fee0() -> void :
	await make_gui(false)

	_o94f85b8e(true)

	assert_gt(_o78c6e14f().end.y, get_viewport().get_visible_rect().end.y, "its lowest pixels hang below the edge")


func _o22b4ddf5() -> void :
	assert_almost_eq(HUD._oc0731f79(1170, 1107, 450.0), 24.23, 0.01, "an iPhone held sideways keeps 63 of 1170 pixels")
	assert_eq(HUD._oc0731f79(1080, 1080, 450.0), 0.0, "a display with no strip")
	assert_eq(HUD._oc0731f79(720, 1415, 450.0), 0.0, "a desktop window, whose safe area is the screen")
	assert_eq(HUD._oc0731f79(0, 0, 450.0), 0.0, "no window to measure")
	assert_eq(HUD._oc0731f79(1080, 0, 450.0), 0.0, "a display that reports no safe area")
