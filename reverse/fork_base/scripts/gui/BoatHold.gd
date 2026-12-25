class_name BoatHold

extends ContainerNode





















@onready var frame: NinePatchRect = $"Container"
@onready var _o694fccd3: Label = $"Container/Container/Header/Elements/Counter"


@onready var input_menu: AmountPopup = $"Container/Input Menu"






var inventory: ContainerNode


var total_size: int = 0
var current_items: int = 0



var max_stack_size: int = 0


var selected_from_container: Modules.ContainerType
var _o2e15eb83: int
var _o0b961161: Modules.ContainerType






func _ready() -> void :
	container_type = Modules.ContainerType.BoatHold

	supports_amount_buttons = true
	_o30384def = true

	grid = $"Container/Container/Content/Storage/Frame/Scroll/Grid"
	scroll = $"Container/Container/Content/Storage/Frame/Scroll"


	register_popups([input_menu])


	input_menu.accepted.connect(handle_accept_pressed)






func load(slot_count: int, _tab_count: int = 1, stack_size: int = 0) -> void :
	total_size = slot_count
	max_stack_size = stack_size

	set_current_items(0)


	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()

	for i in range(slot_count):
		create_empty_slot()


func display() -> void :
	input_menu.close()

	reset_scroll()
	set_current_items(0)

	super.open()


func close(_unused = null) -> void :
	if not visible:
		return

	input_menu.close()
	reset_scroll()

	super.close()


func clear() -> void :
	super.clear()

	set_current_items(0)


func set_current_items(count: int) -> void :
	current_items = count

	_o694fccd3.text = str(current_items) + "/" + str(total_size)


func create_empty_slot() -> void :
	var index: int = grid.get_child_count()
	var slot: SlotElement = _o74ba09fb(true, false) as SlotElement

	if not slot:
		return

	slot.pressed.connect(handle_slot_press.bind(container_type, index, Modules.ContainerType.Inventory))


func set_slot(info: Dictionary, slot: SlotElement = null) -> void :
	var child: SlotElement = grid.get_node(str(container_type) + str(int(info.index)))
	var was_empty: bool = child.is_empty() if child else false

	super.set_slot(info, slot)

	if not child:
		return


	if was_empty and not child.is_empty():
		set_current_items(current_items + 1)
	elif not was_empty and child.is_empty():
		set_current_items(current_items - 1)


func _obb391281(slots: Array) -> void :
	super._obb391281(slots)

	var count: int = 0

	for child in grid.get_children():
		if not child.is_empty():
			count += 1

	set_current_items(count)







func handle_slot_press(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType, count = null) -> void :
	if from_container == Modules.ContainerType.Inventory:
		var held: SlotElement = inventory.grid.get_child(index)

		if held.is_locked():
			return

	if not count and inventory.x_amount:
		display_prompt(from_container, index, to_container)
		return


	if not count and from_container == container_type:
		var stored: SlotElement = grid.get_node(str(container_type) + str(index))

		if inventory.all_amount and stored:
			count = stored.count


		if inventory.all_but_one_amount:
			if not stored or stored.count <= 1:
				return

			count = stored.count - 1


		if _ode8608e5(index, inventory.all_amount or inventory.all_but_one_amount):
			return

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte" = container_type, 
		"fromContainer_byte" = from_container, 
		"toContainer_byte" = to_container, 
		"index_short" = index, 
		"toIndex_short" = -1, 
		"count_int" = count if count else inventory.transfer_amount, 
		"tab_byte" = 0, 
		"noteEnabled_bool" = false
	})


func display_prompt(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType) -> void :
	selected_from_container = from_container
	_o2e15eb83 = index
	_o0b961161 = to_container


	var slot: SlotElement = grid.get_node(str(container_type) + str(index)) if from_container == container_type else inventory.grid.get_child(index)

	if not slot:
		return

	var typed: int = int(input_menu.input_field.text)


	input_menu.set_title("INPUT_AMOUNT")
	input_menu.open()
	input_menu._of684e766(slot.count, typed if typed < slot.count else slot.count)


	if not Modules._o8fc0f70e:
		TextEntry.request(input_menu.input_field, "ENTER_AMOUNT")


func handle_gui_input(event: InputEvent, from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType) -> void :
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		display_prompt(from_container, index, to_container)


func _ob80d8660(index: int, count: int = 1) -> void :
	handle_slot_press(Modules.ContainerType.Inventory, index, container_type, count)


func _o5cacb5b5() -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte" = container_type, 
		"tab_byte" = 0, 
		"lockedSlots_short_array" = inventory.get_locked_slots()
	})


func handle_accept_pressed() -> void :
	var formatted: String = Utils._ob31cb750(input_menu.input_field.text)

	if not formatted.is_valid_int():
		return

	var amount: int = int(formatted)

	if amount < 1:
		input_menu.close()
		return

	handle_slot_press(selected_from_container, _o2e15eb83, _o0b961161, amount)

	input_menu.close()


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory
