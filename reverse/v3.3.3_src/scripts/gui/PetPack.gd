class_name PetPack

extends ContainerNode
















@onready var frame: NinePatchRect = $"Frame"
@onready var _oe811f60f: VBoxContainer = $"Frame/Container"




@onready var _o9640c28a: ScrollContainer = $"Frame/Container/Scroll"


@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var _o694fccd3: Label = $"Frame/Container/Footer/Counter"
@onready var _o72ad9e05: Button = $"Frame/Container/Footer/Deposit All"






var inventory: ContainerNode


var _o5a2a3c79: int = PetHandler._o45c397c3


var total_size: int = 0
var current_items: int = 0






const _o4ea8783e: float = 3.0


const _o98c85a6d: float = 12.0


const _oe48160d9: float = 4.0







func _ready() -> void :
	container_type = Modules.ContainerType.PetPack

	focus_companion = true
	_o30384def = true

	grid = $"Frame/Container/Scroll/Grid"
	scroll = _o9640c28a

	_o72ad9e05.pressed.connect(_o5cacb5b5)





func load(slot_count: int, _tab_count: int = 1) -> void :
	total_size = slot_count

	set_current_items(0)


	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()

	for i in range(slot_count):
		create_empty_slot()


func display() -> void :
	var entry: Dictionary = StateHub.pets.get(_o5a2a3c79, {})

	title_label.text = Utils._o96694261(str(entry.get("key", "")), str(entry.get("name", "")))

	super.open()

	dock.call_deferred()



func dock() -> void :

	if not visible or inventory == null:
		return

	var inventory_frame: Control = inventory.get_node("Frame") as Control
	var scale_factor: float = _oba231ad7()
	var room: float = inventory_frame.global_position.y / scale_factor - _o4ea8783e - _oe48160d9

	_o9640c28a.custom_minimum_size.y = 0.0

	var chrome: float = _oe811f60f.get_combined_minimum_size().y + _o98c85a6d

	_o9640c28a.custom_minimum_size.y = clampf(room - chrome, 0.0, grid.get_combined_minimum_size().y)

	var height: float = chrome + _o9640c28a.custom_minimum_size.y

	frame.size = Vector2(inventory_frame.size.x, height)
	frame.global_position = inventory_frame.global_position - Vector2(0, (height + _o4ea8783e) * scale_factor)


func close(_unused = null) -> void :

	if not visible:
		return

	super.close()


func clear() -> void :
	super.clear()

	set_current_items(0)




func set_current_items(count: int) -> void :
	current_items = count

	_o694fccd3.text = str(current_items) + " / " + str(total_size)


func create_empty_slot() -> void :
	var index: int = grid.get_child_count()
	var slot: SlotElement = _o74ba09fb(true, false) as SlotElement


	if not slot:
		return

	slot.pressed.connect(handle_slot_press.bind(container_type, index, Modules.ContainerType.Inventory))





func set_slot(info: Dictionary, slot: SlotElement = null) -> void :
	var child: SlotElement = grid.get_node_or_null(str(container_type) + str(int(info.index))) as SlotElement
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







func handle_slot_press(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType, count: int = 0) -> void :
	var slot: SlotElement = _o4636296b(from_container, index)


	if slot == null or slot.is_empty() or slot.is_locked():
		return


	if _ode8608e5(index, true):
		return

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte" = container_type, 
		"fromContainer_byte" = from_container, 
		"toContainer_byte" = to_container, 
		"index_short" = index, 
		"toIndex_short" = -1, 
		"count_int" = count if count > 0 else maxi(slot.count, 1), 
		"tab_byte" = 0, 
		"noteEnabled_bool" = false
	})





func _ob80d8660(index: int, _count: int = 1) -> void :
	handle_slot_press(Modules.ContainerType.Inventory, index, container_type)


func _o5cacb5b5() -> void :

	if inventory == null:
		return

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte" = container_type, 
		"tab_byte" = 0, 
		"lockedSlots_short_array" = inventory.get_locked_slots()
	})





func _o4636296b(from_container: Modules.ContainerType, index: int) -> SlotElement:

	if from_container == container_type:
		return grid.get_node_or_null(str(container_type) + str(index)) as SlotElement


	if inventory == null or index < 0 or index >= inventory.grid.get_child_count():
		return null

	return inventory.grid.get_child(index) as SlotElement




func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory

	(inventory.get_node("Frame") as Control).item_rect_changed.connect(dock)
