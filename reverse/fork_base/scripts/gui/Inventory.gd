class_name Inventory

extends ContainerNode









@onready var frame: NinePatchRect = $"Frame"


@onready var action_menu: ActionMenu = $"Action Menu"


@onready var buttons_frame: NinePatchRect = $"Frame/Buttons Frame"


@onready var _ob3d4ced4: GridContainer = $"Frame/Buttons Frame/Buttons"


@onready var _o72ad9e05: Button = $"Frame/Buttons Frame/Buttons/Dump"


@onready var _of3f98ac6: Button = $"Frame/Buttons Frame/Buttons/Custom"


@onready var input_menu: AmountPopup = $"Frame/Input Menu"



@onready var drop_amount_popup: AmountPopup = $"Action Menu/Drop Amount"







var active_context: Node = null


var _o4847c848: int



var equipments: Array[Dictionary] = []


var selected_slot: SlotElement


var transfer_amount: int = 1
var x_amount: bool = false
var all_amount: bool = false
var all_but_one_amount: bool = false


var _odf1fabb7: int = -1



var last_drop_amount: int = 1


var _o09e26393: int = 1






signal slot_selected(index: int, count: int)


signal deposit_all_requested()






func _ready() -> void :
	container_type = Modules.ContainerType.Inventory

	_o69457450()


	focus_companion = true


	action_menu.close()
	buttons_frame.hide()
	input_menu.close()

	_of3f98ac6.text = str(int(Modules.GameSettings.custom_amount))


	grid = $"Frame/Scroll/Grid"
	scroll = $"Frame/Scroll"


	ControlFlash._oaaafe6f3(grid)



	LessonTargets._o7ff80223(scroll)
	LessonTargets._o7ff80223(action_menu)


	LessonTargets._o7ff80223(buttons_frame)


	pressed.connect(update_action)


	register_popups([input_menu, drop_amount_popup])

	input_menu.accepted.connect(handle_accept_pressed)
	drop_amount_popup.accepted.connect(_o75489487)


	action_menu.drop_amount_requested.connect(_oc2c61dc9)
	action_menu.destroy_confirmation_requested.connect(_oca316dc3)
	action_menu.visibility_changed.connect(_o7041e727)


	double_click.connect(handle_double_click)


	right_click.connect(_o50c62ff6)


	ctrl_click.connect(_oa4da6163)


	for i in Modules._o9e538697.INVENTORY_SIZE:
		var slot: SlotElement = _o74ba09fb(true, false, 1.25)

		if not slot:
			continue


		slot._oc9c2301c = true








func _o69457450() -> void :
	layout_direction = Control.LAYOUT_DIRECTION_LTR

	for box in get_children():
		for child in box.get_children():
			if child is Control:
				(child as Control).layout_direction = Control.LAYOUT_DIRECTION_LOCALE


func toggle() -> void :
	super.toggle()

	if selected_slot:
		selected_slot.toggle_mode = false
		selected_slot.set_pressed_no_signal(false)
		selected_slot = null

	action_menu.close()
	_oe7810e8c()


func _o83bca781(status: bool) -> void :
	for child in grid.get_children():
		child.toggle_lock_checkbox(status)


		if not status:
			child._o98a42960(false)








func set_slot(info: Dictionary, slot: SlotElement = null) -> void :
	super.set_slot(info, slot)


	if not action_menu.visible or int(info.get("index", -1)) != action_menu.selected_index:
		return

	var index: int = action_menu.selected_index
	var current: SlotElement = slot if slot else grid.get_child(index) as SlotElement



	if not current.is_empty() and current.key == action_menu.selected_key:

		action_menu.selected_index = -1
		_o312872ef(index, current)
		return

	if is_instance_valid(selected_slot):
		selected_slot.toggle_mode = false
		selected_slot.set_pressed_no_signal(false)
		selected_slot = null

	action_menu.close()
	_oe7810e8c()





func _o936512f9() -> void :
	action_menu.close()

	if InputDeviceManager._ode4fd6e0() and is_instance_valid(selected_slot):
		selected_slot.grab_focus()


func close(_unused = null) -> void :
	super.close()
	action_menu.close()
	_oe7810e8c()





func _oe7810e8c() -> void :
	input_menu.close()
	drop_amount_popup.close()

	retract_confirmation()



func _o66bfd648(new_equipments: Array[Dictionary]) -> void :
	equipments = new_equipments





func _o79cbab49(item_key: String) -> SlotElement:
	for child in grid.get_children():
		var slot: SlotElement = child as SlotElement

		if slot and slot.key == item_key:
			return slot

	return null








func _o2d5bd6ba(item_key: String) -> bool:
	for equipment in equipments:
		if "key" in equipment and equipment.key == item_key:
			return true

	return false


func _o764174c4() -> void :
	for slot in grid.get_children():
		if slot.edible:
			update_action(Modules.ContainerType.Inventory, slot.index)
			handle_double_click(Modules.ContainerType.Inventory, slot.index, true)
			break



func update_action(_type: Modules.ContainerType, index: int, bypass_double_click: bool = false) -> void :

	if Time.get_ticks_msec() - _o4847c848 < 200:
		return


	var slot: SlotElement = grid.get_child(index) as SlotElement

	if slot.is_empty() or slot.is_locked():
		return


	if active_context:

		if _ode8608e5(index, all_amount or all_but_one_amount):
			return

		if x_amount:
			display_prompt(index)
		elif all_amount:
			var total: int = _o1581f5e5(slot.key)
			slot_selected.emit(index, total)
		elif all_but_one_amount:
			var remaining: int = _o1581f5e5(slot.key) - 1


			if remaining > 0:
				slot_selected.emit(index, remaining)
		else:
			slot_selected.emit(index, transfer_amount)
		return


	if selected_slot and selected_slot.index != index:
		selected_slot.toggle_mode = false
		selected_slot.set_pressed_no_signal(false)


	selected_slot = slot


	slot.toggle_mode = true
	slot.set_pressed_no_signal(true)


	drop_amount_popup.close()

	_o312872ef(index, slot)

	if Modules.GameSettings.left_click_interact and not bypass_double_click:
		handle_double_click(_type, index)


func _o312872ef(index: int, slot: SlotElement) -> void :
	set_action_menu_properties(slot)



	var equipment: Dictionary = _oe26a6b89(slot.equipment_type)
	var compare_attack_stats: Dictionary = {}
	var compare_defense_stats: Dictionary = {}
	var compare_bonus: Dictionary = {}

	if "attack_stats" in equipment and "defense_stats" in equipment and "bonuses" in equipment:
		compare_attack_stats = equipment.attack_stats
		compare_defense_stats = equipment.defense_stats
		compare_bonus = equipment.bonuses

	action_menu.update(index, slot, compare_attack_stats, compare_defense_stats, compare_bonus)


func _o401624f0() -> bool:
	return visible and action_menu.visible





func _o3bdfec19() -> bool:
	return visible and drop_amount_popup.visible


func _oaf76981e() -> bool:
	return super () or _o3bdfec19()


func _o3bad6ae1() -> bool:
	return super () or _o3bdfec19()


func set_action_menu_properties(slot: SlotElement) -> void :

	action_menu.edible = slot.edible
	action_menu._o44bd966e = slot._o44bd966e
	action_menu.interactable = slot.interactable
	action_menu._o1afc2d2e = "hook" in Utils._o18db31c8(slot.key)
	action_menu.adventuring = slot.adventuring
	action_menu.untradeable = slot.untradeable
	action_menu.selected_key = slot.key
	action_menu.equipment_type = slot.equipment_type


	action_menu.attack_stats = slot.attack_stats
	action_menu.defense_stats = slot.defense_stats
	action_menu.bonuses = slot.bonuses
	action_menu.enchantments = slot.enchantments
	action_menu._o40ec057b = slot._o40ec057b













func handle_double_click(_type: Modules.ContainerType, index: int, ignore_context: bool = false) -> void :
	if active_context and not ignore_context:
		return

	var action: String = action_menu._o99914516()


	if action != "equip" and action != "eat" and action != "interact":
		return

	var slot: SlotElement = grid.get_child(index) as SlotElement

	if slot.is_empty() or slot.is_locked():
		return


	set_action_menu_properties(slot)

	action_menu._o40b744cc()

	action_menu.selected_index = index


	action_menu._o0fe3a137(action)

	_o4847c848 = Time.get_ticks_msec()


func _o50c62ff6(_type: Modules.ContainerType, index: int) -> void :

	if active_context:
		var slot: SlotElement = grid.get_child(index) as SlotElement

		if slot.is_empty() or slot.is_locked():
			return

		display_prompt(index)
		return


	if not Modules.GameSettings.left_click_interact:
		return

	update_action(_type, index, true)


func _oa4da6163(_type: Modules.ContainerType, index: int) -> void :
	var slot: SlotElement = grid.get_child(index) as SlotElement

	if slot.is_empty() or slot.is_locked():
		return



	set_action_menu_properties(slot)

	action_menu._oc75806db(index, slot.count)


func _oe26a6b89(type: int) -> Dictionary:
	for equipment in equipments:
		if equipment.type == type:
			return equipment

	return {}


func get_locked_slots() -> Array[int]:
	var locked_slots: Array[int] = []

	for slot in grid.get_children():
		if slot.is_locked():
			locked_slots.append(slot.index)

	return locked_slots


func _o1581f5e5(key: String) -> int:
	var total: int = 0

	for child in grid.get_children():
		if child.key == key and not child.is_empty() and not child.is_locked():
			total += child.count

	return max(total, 1)


func _o849919dd() -> int:
	var empty: int = 0

	for child in grid.get_children():
		if child.is_empty():
			empty += 1

	return empty


func _o13062d8d() -> bool:
	return drop_amount_popup.visible or input_menu.visible


func _o7b65b3ba(context: Node) -> void :
	active_context = context


	action_menu.close()


	if selected_slot:
		selected_slot.toggle_mode = false
		selected_slot.set_pressed_no_signal(false)
		selected_slot = null


	if context and context.supports_amount_buttons:
		buttons_frame.show()
		_o72ad9e05.visible = context._o30384def



		apply_amount_button(context._ofb0e8288)
	else:
		buttons_frame.hide()
		input_menu.close()



		_oec538ea8()


func clear_context() -> void :
	active_context = null


	buttons_frame.hide()
	input_menu.close()


func _oc4ad1091() -> int:
	var filled_slots: int = 0

	for slot in grid.get_children():
		if slot.key != "":
			filled_slots = filled_slots + 1

	return filled_slots





func _o8885adf3(index: int, amount: int = 0) -> void :
	var slot: SlotElement = grid.get_child(index) as SlotElement

	if slot and not slot.is_empty():
		slot._ofa41f7ba(amount)



func _od86fe15e(index: int, count: int) -> Array[int]:
	var source: SlotElement = grid.get_child(index) as SlotElement

	if not source or source.is_empty():
		return []

	var key: String = source.key
	var reserved: Array[int] = []
	var accumulated: int = 0

	for child in grid.get_children():
		if accumulated >= count:
			break

		if child.key == key and not child.is_empty() and not child.is_locked():
			child._ofa41f7ba()
			reserved.append(child.index)
			accumulated += child.count

	return reserved


func _obea7a630(index: int) -> void :
	var slot: SlotElement = grid.get_child(index) as SlotElement

	if slot:
		slot.unreserve()


func _oecb4c6db() -> void :
	for slot in grid.get_children():
		if slot.reserved:
			slot.unreserve()


func display_prompt(index: int) -> void :
	var slot: SlotElement = grid.get_child(index) as SlotElement

	if not slot or slot.is_empty():
		return

	_odf1fabb7 = index


	var input_field_count: int = int(input_menu.input_field.text)
	var last_count: int = input_field_count if input_field_count < slot.count else slot.count


	input_menu.set_title("INPUT_AMOUNT")
	input_menu.open()


	if active_context and active_context.has_method("get_input_max_count"):
		input_menu._of684e766(active_context.get_input_max_count(slot), last_count)
	else:
		input_menu._of684e766(slot.count, last_count)


	if not Modules._o8fc0f70e:
		TextEntry.request(input_menu.input_field, "ENTER_AMOUNT")


func clear_buttons() -> void :
	x_amount = false
	all_amount = false
	all_but_one_amount = false

	for child in _ob3d4ced4.get_children():
		if child is Button and child.toggle_mode:
			child.set_pressed_no_signal(false)







func apply_amount_button(button_name: String) -> void :
	var button: Button = _ob3d4ced4.get_node_or_null(button_name) as Button



	if button == null:
		if button_name != "1":
			apply_amount_button("1")

		return

	clear_buttons()

	match button_name:
		"X": x_amount = true
		"All": all_amount = true
		"All But One": all_but_one_amount = true
		"Custom": transfer_amount = Modules.GameSettings.custom_amount
		_: transfer_amount = int(button_name)

	button.set_pressed_no_signal(true)




func select_amount_button(button_name: String) -> void :
	apply_amount_button(button_name)

	if active_context:
		active_context._ofb0e8288 = button_name









func _o143c5fe1(amount: int) -> void :
	Modules.GameSettings.custom_amount = amount
	Storage.save(Modules.GameSettings, true)
	_of3f98ac6.text = str(amount)


	if _of3f98ac6.button_pressed:
		transfer_amount = amount


func _oec538ea8() -> void :
	apply_amount_button("1")


func handle_one_pressed() -> void :
	select_amount_button("1")


func handle_five_pressed() -> void :
	select_amount_button("5")


func handle_ten_pressed() -> void :
	select_amount_button("10")


func handle_custom_pressed() -> void :
	select_amount_button("Custom")


func handle_x_pressed() -> void :
	select_amount_button("X")


func handle_all_pressed() -> void :
	select_amount_button("All")


func handle_all_but_one_pressed() -> void :
	select_amount_button("All But One")


func handle_deposit_all_pressed() -> void :
	deposit_all_requested.emit()


func handle_accept_pressed() -> void :
	var formatted_amount: String = Utils._ob31cb750(input_menu.input_field.text)

	if not formatted_amount.is_valid_int():
		return

	var amount: int = int(formatted_amount)

	if amount < 1:
		input_menu.close()
		return

	_o143c5fe1(amount)

	slot_selected.emit(_odf1fabb7, amount)

	input_menu.close()




func _oc2c61dc9(maximum: int) -> void :
	var storing: bool = action_menu.amount_action == TabletConstants._o2b1826c2



	_o09e26393 = maximum if storing else mini(last_drop_amount, maximum)

	drop_amount_popup.set_title("ACTION_STORE" if storing else "INPUT_AMOUNT")
	drop_amount_popup.open()
	drop_amount_popup._of684e766(maximum, _o09e26393)



	if InputDeviceManager._ode4fd6e0():
		drop_amount_popup._ob3ba77c6()
	elif not Modules._o8fc0f70e:
		TextEntry.request(drop_amount_popup.input_field, "ENTER_AMOUNT")


func _o75489487() -> void :
	var formatted_amount: String = Utils._ob31cb750(drop_amount_popup.input_field.text)


	if not formatted_amount.is_valid_int():
		return

	var amount: int = int(formatted_amount)


	if amount >= 1 and amount != _o09e26393 and action_menu.amount_action.is_empty():
		last_drop_amount = amount



	drop_amount_popup.close()

	action_menu._odd194e20(amount)








func _oca316dc3(index: int, drop_count: int) -> void :

	var to_card: Vector2 = action_menu.get_rect().get_center() - notification_popup.size / 2.0

	notification_popup.frame_offset_x = to_card.x
	notification_popup.frame_offset_y = to_card.y

	ask_confirmation(tr("DESTROY_DROP_INFO"), action_menu._o6d185216.bind(index, drop_count))


func _o806562b0() -> void :
	super._o806562b0()

	notification_popup.frame_offset_x = 0.0
	notification_popup.frame_offset_y = 0.0



func _ob4169e0e() -> void :
	super._ob4169e0e()

	dim_around_popups(action_menu, _o8efdd8d0 if _o036b8348() else _o6a98f8eb)





func _o7041e727() -> void :

	if action_menu.visible:
		return

	drop_amount_popup.close()


func _input(event: InputEvent) -> void :
	if not visible or not active_context:
		return


	if get_viewport().gui_get_focus_owner() is LineEdit:
		return

	if active_context._o30384def and event.is_action_pressed("loot_all"):
		handle_deposit_all_pressed()
