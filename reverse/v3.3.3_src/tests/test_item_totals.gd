extends GutTest











var gui: GUI


var saved_fade_duration: float = 0.0






const _oa11e4608: String = "arrowbronze"
const _oc9600977: String = "stick"






func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	gui.inventory._obb391281([])






func _o88f5aacd(index: int, key: String, count: int) -> Dictionary:
	return {"index": index, "key": key, "count": count, "tab": 0, "locked": false, "durability": -1, "enchantments": {}}




func _o869e21cd(index: int) -> ActionMenu:
	var slot: SlotElement = gui.inventory.grid.get_child(index) as SlotElement
	var menu: ActionMenu = gui.inventory.action_menu

	gui.inventory.set_action_menu_properties(slot)
	menu.update(index, slot)

	return menu


func _o8bb8b0ed() -> void :
	gui.inventory.set_slot(_o88f5aacd(1, _oa11e4608, 4321))

	var menu: ActionMenu = _o869e21cd(1)
	var total: String = tr("TOTAL") + ": 4321"

	assert_true(menu.stats_container.visible, "arrows show the stats grid")
	assert_true(menu._o26f8826b.visible, "with the properties cell")
	assert_string_contains(menu._o0ffeb9e2.text, total, "which names the total")

	menu.close()


func _od7abd4b1() -> void :
	gui.inventory.set_slot(_o88f5aacd(2, _oc9600977, 1500))

	var menu: ActionMenu = _o869e21cd(2)

	assert_true(menu.description_label.visible, "sticks show the description")
	assert_string_contains(menu.description_label.text, tr("TOTAL") + ": 1500", "with the total under it")

	menu.close()


func _o7c8decb3() -> void :
	gui.inventory.set_slot(_o88f5aacd(3, _oa11e4608, 1))

	var menu: ActionMenu = _o869e21cd(3)

	assert_false(menu._o0ffeb9e2.text.contains(tr("TOTAL") + ":"), "no total for one")

	menu.close()


func _obfa5a6de() -> void :
	gui.inventory.set_slot(_o88f5aacd(4, _oa11e4608, 9999))
	gui.inventory.set_slot(_o88f5aacd(5, _oa11e4608, 999))

	var big: SlotElement = gui.inventory.grid.get_child(4) as SlotElement
	var small: SlotElement = gui.inventory.grid.get_child(5) as SlotElement

	assert_string_contains(big.text, tr("TOTAL") + ": 9999", "a big stack is named exactly")
	assert_false(small.text.contains(tr("TOTAL") + ":"), "a stack the label shows whole needs no line")
