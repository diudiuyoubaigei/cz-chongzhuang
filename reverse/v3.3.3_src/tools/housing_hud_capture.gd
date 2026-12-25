extends SceneTree
















var capture_dir: String = ""


var problems: Array[String] = []


var panels: Dictionary = {}


var viewport: SubViewport



var gui: Node
var hud: Node


var platform: Variant






const _o55eff250: Dictionary = {
	"16x9": Vector2(800, 450), 
	"19.5x9": Vector2(975, 450), 
	"4x3": Vector2(800, 600), 
	"21x9": Vector2(1050, 450)
}


const _od4f6fcf5: Array[float] = [1.0, 1.2, 1.5]


const _odbb3eba5: int = 2


const _o0fd70c40: int = 600






func run_capture() -> void :
	for _0 in OS.get_cmdline_user_args():

		if _0.begins_with("--capture="):
			capture_dir = _0.trim_prefix("--capture=")


	if capture_dir.is_empty():
		push_error("pass -- --capture=<dir>")
		quit(1)
		return

	DirAccess.make_dir_recursive_absolute(capture_dir)

	viewport = SubViewport.new()
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	viewport.size_2d_override_stretch = true
	viewport.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST

	root.add_child(viewport)

	platform = load("res://scripts/constants/Platform.gd")
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate()

	viewport.add_child(gui)

	hud = gui.housing_hud

	await settle()

	for _1 in _o55eff250:
		for _2 in _od4f6fcf5:
			await shoot(_1, _2, true)

	await shoot("16x9", 1.0, false)

	var _3: FileAccess = FileAccess.open(capture_dir.path_join("panels.json"), FileAccess.WRITE)

	_3.store_string(JSON.stringify(panels, "\t"))
	_3.close()

	print("")

	for _4 in problems:
		print("PROBLEM ", _4)

	print("%d problems" % problems.size())

	quit(1 if problems.size() > 0 else 0)






func shoot(_5: String, _6: float, _7: bool) -> void :
	var _8: Vector2 = _o55eff250[_5]
	var _9: String = "%s_%s_%s" % [_5, str(_6), "touch" if _7 else "desktop"]

	platform._o8fc0f70e = _7

	viewport.size = Vector2i(_8 * _odbb3eba5)
	viewport.size_2d_override = Vector2i(_8)

	await settle()

	gui.zoom_scaling = _6
	gui.update_zoom_scaling()

	hud._o1abd56e3("Someone", true, false)
	hud.set_build_mode(true)
	hud.handle_gui_scale_changed()
	hud._o7e0609ac(1)

	await settle()

	var _10: Rect2 = hud.frame.get_global_rect()

	await save(_9 + "_resting", _10)

	hud._o2f4e81d8("decoration", "Oak Table", 1)

	await settle()

	var _11: Rect2 = hud.frame.get_global_rect()

	await save(_9 + "_placing", _11)

	print("%s: panel %.0f x %.0f at rest, %.0f x %.0f placing (design units)" % [_9, _10.size.x, _10.size.y, _11.size.x, _11.size.y])

	_ob4b69571(_9, _8, _10, _11)

	hud.clear_mode_override()
	hud.set_build_mode(false)







func _ob4b69571(_12: String, _13: Vector2, _14: Rect2, _15: Rect2) -> void :
	var _16: Rect2 = Rect2(Vector2.ZERO, _13).grow(0.5)

	if not is_equal_approx(_14.size.y, _15.size.y):
		problems.append("%s: the panel is %.1f tall placing, %.1f at rest" % [_12, _15.size.y, _14.size.y])

	if not _16.encloses(_15):
		problems.append("%s: the panel runs off the screen (%s)" % [_12, _15])

	var _17: Array[Control] = []

	for _18 in hud.footer.find_children("*", "BaseButton", true, false):
		if (_18 as Control).is_visible_in_tree():
			_17.append(_18 as Control)

	var _19: Rect2 = _15.grow(0.5)

	for _20 in _17.size():
		var _21: Rect2 = _17[_20].get_global_rect()

		if not _19.encloses(_21):
			problems.append("%s: %s is outside the frame" % [_12, _17[_20].name])

		for _22 in range(_20 + 1, _17.size()):
			var _23: Rect2 = _21.intersection(_17[_22].get_global_rect())

			if _23.size.x > 0.5 and _23.size.y > 0.5:
				problems.append("%s: %s overlaps %s" % [_12, _17[_20].name, _17[_22].name])





func save(_24: String, _25: Rect2) -> void :
	await process_frame


	RenderingServer.force_draw()

	viewport.get_texture().get_image().save_png(capture_dir.path_join(_24 + ".png"))

	panels[_24] = [_25.position.x * _odbb3eba5, _25.position.y * _odbb3eba5, _25.size.x * _odbb3eba5, _25.size.y * _odbb3eba5]


func settle() -> void :
	for _26 in 8:
		await process_frame

	var _27: int = 0

	while hud != null and hud.is_building and _27 < _o0fd70c40:
		await process_frame

		_27 += 1

	if _27 >= _o0fd70c40:
		push_warning("the catalog was still building after %d frames" % _o0fd70c40)


	for _28 in 30:
		await process_frame


func _initialize() -> void :
	run_capture.call_deferred()
