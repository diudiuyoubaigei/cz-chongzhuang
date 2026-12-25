extends GutTest












var gui: GUI
var menu: OptionMenu






func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	menu = gui.option_menu

	await wait_process_frames(4)


func _oeed349b0() -> void :
	menu._o11a04eb1 = 0

	menu._o7f7d39a2("Tester", [{"label": "OPTION_WALK_HERE", "callback": Callable()}])

	await wait_process_frames(2)


func _o56922948() -> void :
	menu.display([], 1, true)

	await wait_process_frames(2)

	assert_false(menu.visible, "a display with no entities shows nothing")


func _o571a1b39() -> void :
	await _oeed349b0()

	assert_true(menu.visible, "the menu is up on its row")

	menu._o11a04eb1 = 0
	menu.display([], 1, true)

	await wait_process_frames(2)

	assert_false(menu.visible, "the cleared menu is hidden")
	assert_eq(menu._o352e0633(), 0, "and holds no rows")


func _obeb4c8d9() -> void :
	var entity: Entity = Entity.new()

	entity.free()

	menu.display([entity], 1, true)

	await wait_process_frames(2)

	assert_false(menu.visible, "a click on something gone shows nothing")


func _o754c88e0() -> void :
	await _oeed349b0()

	menu.close()

	assert_false(menu.visible, "the frame goes with its rows")



func _o8d1725db() -> void :
	var decoration: Decoration = autofree(Decoration.new()) as Decoration

	decoration.key = "flower_1"
	decoration.type = Modules.EntityType.Decoration
	decoration.instance = "decoration-1"

	menu._o11a04eb1 = 0
	menu.display([decoration], 1, true)

	await wait_process_frames(2)

	assert_true(menu.visible, "the menu opens")
	assert_gt(menu._o352e0633(), 0, "with the decoration's verbs on it")
