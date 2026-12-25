extends GutTest














var gui: GUI


var saved_gui_scale: int = 0






const _o1b4a26cc: int = 3





func _o7594f807() -> void :
	saved_gui_scale = Modules.GameSettings.gui_scale

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

func _o8d502f94() -> void :
	Modules.GameSettings.gui_scale = saved_gui_scale


func _o3f199c53() -> Array[Menu]:
	var menus: Array[Menu] = []

	for key in gui.interfaces:
		var menu: Menu = gui.interfaces[key] as Menu

		if menu != null and menu.get_frame() != null and menu._of0fef1f8(menu.get_frame()):
			menus.append(menu)

	return menus




func _od87b5bbb(menu: Menu) -> Rect2:
	return menu.get_frame().get_global_rect()

func _ob273e305() -> void :
	await wait_process_frames(2)

	var housing: Menu = gui.housing

	assert_eq(housing._occe7e0a3(), 1.0, "the house panel fits a 16:9 screen at the normal scale")
	assert_almost_eq(housing._oba231ad7(), Utils._odd8e7250(), 0.001, "so it is drawn at the interface scale")

func _o87a9fd68() -> void :
	Modules.GameSettings.gui_scale = _o1b4a26cc
	gui.handle_gui_scale(_o1b4a26cc)

	await wait_process_frames(3)

	var menus: Array[Menu] = _o3f199c53()

	assert_gt(menus.size(), 10, "the sweep reaches the centred panels")



	for menu in menus:
		var frame: Rect2 = _od87b5bbb(menu)
		var fit: float = menu._occe7e0a3()

		assert_between(fit, Menu._oec815297, 1.0, "%s is never drawn past the floor or above the scale" % menu.name)


		if fit > Menu._oec815297:
			assert_true(menu.get_viewport_rect().encloses(frame), "%s is wholly on screen (%s)" % [menu.name, frame])


func _oc5df1a66() -> void :
	Modules.GameSettings.gui_scale = _o1b4a26cc
	gui.handle_gui_scale(_o1b4a26cc)

	await wait_process_frames(3)

	var housing: Menu = gui.housing

	assert_lt(housing._occe7e0a3(), 1.0, "the house panel is drawn down at the Large scale")
	assert_true(housing.get_viewport_rect().encloses(_od87b5bbb(housing)), "and is wholly on screen")
