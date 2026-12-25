class_name ContainerNode

extends Menu










var grid: Control


var scroll: ScrollContainer


var secondary_scroll: ScrollContainer


var container_type: Modules.ContainerType = Modules.ContainerType.Inventory


var selected_tab: int = 0




var scrolling_up: bool = false


var scrolling_down: bool = false


var use_secondary_scroll: bool = false


var _o70458e84: bool = true


var neighbours_queued: bool = false


var search_query: String = ""




var queue_loading: bool = false


var _o16feef2a: bool = false


var slot_queue: Array = []


var queued_slots: Dictionary = {}


var _o98629833: int = 3 if Modules._o8fc0f70e else 1


var _od00a0a1c: int = 0


var hold_timer: Timer = Timer.new()


var last_select_index: int = -1
var _odd2a4c19: int = 0
var last_select_confirmed: bool = false




var slot_element: PackedScene = preload("res://resources/slot_element.tscn")


var hotbar_element: PackedScene = preload("res://resources/hotbar/hotbar_element.tscn")






const _o652fedec: Array[int] = [
	Modules.ContainerType.Spell, Modules.ContainerType.Ability, Modules.ContainerType.Divinity
]



const _o2798fec1: int = 500



const _o68c52f66: int = 3000






signal updated(type: Modules.ContainerType, key: String)


signal pressed(type: Modules.ContainerType, index: int)


signal right_click(type: Modules.ContainerType, index: int)


signal double_click(type: Modules.ContainerType, index: int)


signal ctrl_click(type: Modules.ContainerType, index: int)






func _enter_tree() -> void :


	process_while_hidden = true

	add_child(hold_timer)
	hold_timer.one_shot = true
	hold_timer.timeout.connect(_o3863e64a)




func _o74ba09fb(add_to_grid: bool = true, hide_empty_slots: bool = false, scaling: float = 1, disabled: bool = false) -> SlotElement:
	if not grid:
		Log.warning("ContainerNode: The grid container is not set for this container node.", "Container")
		return null

	var slot: SlotElement = slot_element.instantiate() as SlotElement if container_type != Modules.ContainerType.Hotbar else hotbar_element.instantiate() as SlotElement

	if not slot:
		Log.warning("ContainerNode: Failed to instantiate slot element for container type: " + str(container_type), "Container")
		return null

	slot.scaling = scaling
	slot.container_type = container_type
	slot._o798a4b68 = hide_empty_slots
	slot.index = grid.get_child_count()

	if not disabled:
		slot.pressed.connect( func() -> void : handle_slot(slot.container_type, slot.index))

		if _o70458e84:
			slot.drag_position.connect(_o8a44023f)
			slot.drag_and_drop.connect(_o6328883b)
			slot.gui_input.connect(_od28dffb2.bind(slot))

	if hide_empty_slots:
		slot.hide()

	if add_to_grid:
		grid.add_child(slot)

		_o2dbefefc()

	return slot







func _o2dbefefc() -> void :
	if neighbours_queued:
		return

	neighbours_queued = true

	_o3b2d1486.call_deferred()


func _o3b2d1486() -> void :
	neighbours_queued = false

	if grid:
		bind_grid_neighbours(grid.get_child_count())





func bind_grid_neighbours(count: int, target: Control = null) -> void :
	super.bind_grid_neighbours(count, target if target != null else grid)




func begin_item_move(index: int, known_slot: SlotElement = null) -> void :
	if _oe83dddee():
		return


	var slot: SlotElement = known_slot if is_instance_valid(known_slot) else _o7d86b3e3(container_type, index)

	if not slot or slot.is_empty():
		return



	var carried_key: String = slot.key if container_type in _o652fedec else ""

	ItemCarry.lift(container_type, index, self, carried_key, slot)

	slot._o4dba87a2(true)


	UIManager._o0d00a788()

	_off4b123d(slot)



	if container_type in _o652fedec:
		focus_hotbar()





func focus_hotbar() -> void :
	if not InputDeviceManager._ode4fd6e0():
		return

	_o3bedf3ce.call_deferred()


func _o3bedf3ce() -> void :
	for extra in UIManager.focus_extras:
		if not is_instance_valid(extra):
			continue

		var target: Control = UIManager._o1b24f247(extra)

		if target:
			target.grab_focus()
			return







func complete_item_move(index: int) -> void :
	var source_container: int = ItemCarry.container_type
	var source_index: int = ItemCarry.index
	var source: Variant = ItemCarry.source()

	_o6bb46475()

	if source_index == index and source_container == container_type:
		return

	_o6328883b(source, index, source_container, container_type)


func _o6bb46475() -> void :
	if not _oe83dddee():
		return


	if is_instance_valid(ItemCarry.slot):
		ItemCarry.slot._o4dba87a2(false)
	else:
		var origin: Node = ItemCarry.get_origin()

		if origin:
			var slot: SlotElement = origin._o7d86b3e3(ItemCarry.container_type, ItemCarry.index)

			if slot:
				slot._o4dba87a2(false)

	ItemCarry.clear()


	UIManager._o0d00a788()


func _oe83dddee() -> bool:
	return ItemCarry.is_active()







func _off4b123d(slot: SlotElement) -> void :
	if not InputDeviceManager._ode4fd6e0():
		return

	var interface: Node = get_parent()

	while is_instance_valid(interface) and not interface.has_method("handle_volatile_banner"):
		interface = interface.get_parent()

	if not is_instance_valid(interface):
		return

	var place: String = InputDeviceManager._oc11e5cab("ui_accept")
	var cancel: String = InputDeviceManager._oc11e5cab("ui_cancel")

	interface.handle_volatile_banner(tr("CARRY_HINT") % [slot.display_name, place, cancel], "#d6c47a", 4)










func handle_slot_pad_action(index: int, slot: SlotElement, event: InputEvent) -> bool:
	if event.is_action_pressed("ui_pick_up"):
		if _oe83dddee():
			complete_item_move(index)
		else:
			begin_item_move(index, slot)

		return true

	if _oe83dddee() and event.is_action_pressed("ui_accept"):
		complete_item_move(index)
		return true

	if event.is_action_pressed("ui_context"):
		handle_slot(container_type, index)
		return true

	return false


func shift_slot(from_index: int, to_index: int) -> void :
	var min_idx: int = min(from_index, to_index)
	var max_idx: int = max(from_index, to_index)
	var prefix: String = str(container_type)


	for i in range(min_idx, max_idx + 1):
		var node: Node = grid.get_node_or_null(prefix + str(i))
		if node: node.name = "tmp_" + str(i)

	var from_node: Node = grid.get_node_or_null("tmp_" + str(from_index))

	if not from_node:
		for i in range(min_idx, max_idx + 1):
			var node: Node = grid.get_node_or_null("tmp_" + str(i))
			if node: node.name = prefix + str(i)
		return

	grid.move_child(from_node, to_index)

	for i in range(min_idx, max_idx + 1):
		var child: SlotElement = grid.get_child(i) as SlotElement
		child.name = prefix + str(i)
		child.index = i


func sort() -> void :
	pass




func set_slot(info: Dictionary, slot: SlotElement = null) -> void :

	if int(info.get("index", -1)) == last_select_index:
		last_select_confirmed = true

	if not _o16feef2a:
		queued_slots[int(info.index)] = info
		return

	if not grid:
		return Log.warning("The grid container is not set for this container node.", "Container")

	if not "index" in info:
		return Log.warning("The index is not set for this slot.", "Container")

	var index = int(info.index)

	if index < 0 or index >= grid.get_child_count():
		return Log.warning("The index is out of bounds for the grid container.", "Container")

	var identifier = str(container_type) + str(index)
	var child: SlotElement = grid.get_node(identifier) as SlotElement if not slot else slot as SlotElement

	if not child:
		return Log.warning("Could not find the slot at the specified index.", "Container")

	child.index = index


	if not "key" in info or info.key == "" or not "count" in info or int(info.count) == -1:
		updated.emit(container_type, child.key)
		child._o37e51998()
		return child._o68835b94()

	var count = int(info.count)
	var noted = info.key.contains("_noted")




	var item_key: String = info.key.replace("_noted", "") if noted else info.key

	var locked = info.locked if "locked" in info else false

	child._o68835b94(item_key, count, info.enchantments, noted, locked, info.get("trophy", {}), info.get("charges", 0), info.get("pet_stamp", {}), info.get("gift", {}))
	child._o37e51998(info)

	updated.emit(container_type, item_key)

	if container_type == Modules.ContainerType.Bank:
		child.visible = child.tab == selected_tab

		if search_query != "":
			child.visible = child.visible and (child.display_name.to_lower().contains(search_query) or info.key.contains(search_query))


func handle_slot(type: Modules.ContainerType, index: int) -> void :
	pressed.emit(type, index)







func _ode8608e5(index: int, from_client_count: bool) -> bool:

	if not from_client_count:
		return false

	var elapsed: int = Time.get_ticks_msec() - _odd2a4c19

	if index == last_select_index:

		if elapsed < _o2798fec1:
			return true


		if not last_select_confirmed and elapsed < _o68c52f66:
			return true

	last_select_index = index
	_odd2a4c19 = Time.get_ticks_msec()
	last_select_confirmed = false

	return false


func _obb391281(slots: Array) -> void :
	if slots.size() > 0 and typeof(slots[0]) == TYPE_INT and slots[0] == -1:
		return

	_o16feef2a = true
	last_select_confirmed = true

	if slots.size() == 0:
		slot_queue = []

		for child in grid.get_children():
			if child.index in queued_slots:
				set_slot(queued_slots[child.index])
				queued_slots.erase(child.index)
			else:
				if not child.is_empty():
					child._o68835b94()

		if queued_slots.size() > 0:
			handle_queued_slots()

		return

	if queue_loading:
		slot_queue = slots
		return

	var parsed_indicies: Array[int] = []

	for i in slots.size():
		parsed_indicies.append(int(slots[i].index))

		var slot = slots[i]
		var index = int(slot.index)

		if not "key" in slot:
			continue

		if index in queued_slots:
			set_slot(queued_slots[index])
			queued_slots.erase(index)
		else:
			set_slot(slot)

	for child in grid.get_children():
		if not parsed_indicies.has(child.index):
			child._o68835b94()

	if queued_slots.size() > 0:
		handle_queued_slots()




func _o6328883b(from: Variant, to: int, from_container: Modules.ContainerType, to_container: Modules.ContainerType) -> void :
	scrolling_up = false
	scrolling_down = false

	var container_node = container_type if container_type == Modules.ContainerType.Bank or container_type == Modules.ContainerType.Decoration or container_type == Modules.ContainerType.BoatHold or container_type == Modules.ContainerType.PetPack else from_container


	if from_container != Modules.ContainerType.Hotbar and to_container != Modules.ContainerType.Hotbar\
	and from_container != Modules.ContainerType.Ability and to_container != Modules.ContainerType.Ability\
	and from_container != Modules.ContainerType.Spell and to_container != Modules.ContainerType.Spell:
		release_hold(_o7d86b3e3(container_node, from))

	if from_container == to_container:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Swap, {
			"type_byte" = from_container, 
			"fromContainer_byte" = from_container, 
			"fromIndex_short" = from, 
			"toIndex_short" = to, 
			"insert_bool" = _o72aa2864()
		})
	elif from_container == Modules.ContainerType.Hotbar:
		if to_container == Modules.ContainerType.Hotbar:
			Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Swap, {
				"type_byte" = Modules.ContainerType.Hotbar, 
				"fromContainer_byte" = Modules.ContainerType.Hotbar, 
				"fromIndex_short" = from, 
				"toIndex_short" = to
			})
	elif from_container == Modules.ContainerType.Inventory and to_container == Modules.ContainerType.Hotbar:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.AssignHotbar, {
			"fromContainer_byte" = Modules.ContainerType.Inventory, 
			"fromIndex_short" = from, 
			"toIndex_short" = to
		})
	elif from_container in _o652fedec and to_container == Modules.ContainerType.Hotbar:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.AssignHotbar, {
			"fromContainer_byte" = from_container, 
			"fromKey_string" = from, 
			"toIndex_short" = to
		})
	elif from_container == Modules.ContainerType.BoatHold or to_container == Modules.ContainerType.BoatHold:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
			"type_byte" = Modules.ContainerType.BoatHold, 
			"fromContainer_byte" = from_container, 
			"toContainer_byte" = to_container, 
			"index_short" = from, 
			"toIndex_short" = to, 
			"count_int" = 1, 
			"tab_byte" = 0, 
			"noteEnabled_bool" = false, 
			"insert_bool" = _o72aa2864()
		})
	elif from_container == Modules.ContainerType.PetPack or to_container == Modules.ContainerType.PetPack:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
			"type_byte" = Modules.ContainerType.PetPack, 
			"fromContainer_byte" = from_container, 
			"toContainer_byte" = to_container, 
			"index_short" = from, 
			"toIndex_short" = to, 
			"count_int" = 1, 
			"tab_byte" = 0, 
			"noteEnabled_bool" = false, 
			"insert_bool" = _o72aa2864()
		})
	elif from_container == Modules.ContainerType.Decoration or to_container == Modules.ContainerType.Decoration:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
			"type_byte" = Modules.ContainerType.Decoration, 
			"fromContainer_byte" = from_container, 
			"toContainer_byte" = to_container, 
			"index_short" = from, 
			"toIndex_short" = to, 
			"count_int" = 1, 
			"tab_byte" = 0, 
			"noteEnabled_bool" = false, 
			"insert_bool" = _o72aa2864()
		})
	else:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
			"type_byte" = Modules.ContainerType.Bank, 
			"fromContainer_byte" = from_container, 
			"toContainer_byte" = to_container, 
			"index_short" = from, 
			"toIndex_short" = to, 
			"count_int" = 1, 
			"tab_byte" = selected_tab, 
			"noteEnabled_bool" = false, 
			"insert_bool" = _o72aa2864()
		})


func _o8a44023f(slot_container_type: Modules.ContainerType) -> void :
	use_secondary_scroll = slot_container_type != container_type and container_type != Modules.ContainerType.Ability

	if not scroll:
		return

	if use_secondary_scroll and not secondary_scroll:
		return

	var scroll_node: ScrollContainer = secondary_scroll if use_secondary_scroll else scroll
	var mouse_position = scroll_node.get_local_mouse_position()

	if mouse_position.y < 20:
		scrolling_up = true
	elif mouse_position.y > scroll_node.size.y - 20:
		scrolling_down = true
	else:
		scrolling_up = false
		scrolling_down = false




func _od28dffb2(input: InputEvent, slot: SlotElement) -> void :

	if slot.has_focus() and handle_slot_pad_action(slot.index, slot, input):
		slot.accept_event()
		return




	if container_type == Modules.ContainerType.Inventory and input is InputEventMouseButton\
	and input.pressed and input.ctrl_pressed\
	and input.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
		ctrl_click.emit(slot.container_type, slot.index)


		slot.accept_event()
		return

	if input is InputEventMouseButton and input.button_index == MOUSE_BUTTON_RIGHT and input.pressed:
		right_click.emit(slot.container_type, slot.index)
	elif input is InputEventMouseButton and input.double_click:
		double_click.emit(slot.container_type, slot.index)



	if not Finger._o7ee905de(input):
		if slot.is_empty():
			return

		if input is InputEventMouseButton and not input.button_index == MOUSE_BUTTON_RIGHT:
			if input.button_index == MOUSE_BUTTON_WHEEL_DOWN or input.button_index == MOUSE_BUTTON_WHEEL_UP:
				apply_mouse_filter(Control.MOUSE_FILTER_PASS)
			else:
				apply_mouse_filter(Control.MOUSE_FILTER_IGNORE)
		return

	if input is InputEventMouseButton:
		if input.pressed:
			hold_timer.start(0.3)
			slot.hold_timer.start(0.3)
		else:
			release_hold(slot)


func _o3863e64a() -> void :
	if scroll:
		scroll.release_focus()

	apply_mouse_filter(Control.MOUSE_FILTER_IGNORE)


func handle_queued_slots() -> void :
	for slot in queued_slots:
		set_slot(queued_slots[slot])

	queued_slots.clear()



func _o7d86b3e3(node_container_type: Modules.ContainerType, index: int) -> SlotElement:
	return grid.get_node_or_null(str(node_container_type) + str(index)) as SlotElement


func _o0a9639d3(index: int, status: bool) -> void :
	var slot: SlotElement = _o7d86b3e3(container_type, index)

	if slot:
		slot.toggle_lock_state(status)




func get_count(key: String, noted = false) -> int:
	var total: int = 0

	if key.ends_with("_noted"):
		key = key.replace("_noted", "")

	for slot in grid.get_children():
		if slot.key == key and slot.noted == noted:
			total += slot.count

	return total


func _of080ff9c(key: String, count: int) -> bool:
	for slot in grid.get_children():
		if slot.key == key and slot.count >= count and not slot.noted:
			return true

	return false


func release_hold(slot: SlotElement) -> void :
	reset_scroll()

	if slot:
		slot.hold_timer.stop()
		slot.mouse_filter = Control.MOUSE_FILTER_PASS


func reset_scroll() -> void :
	scrolling_down = false
	scrolling_up = false

	hold_timer.stop()

	if scroll:
		scroll.release_focus()

	apply_mouse_filter(Control.MOUSE_FILTER_PASS)


func _o72aa2864() -> bool:
	return false


func clear() -> void :
	for child in grid.get_children():
		if child.is_empty():
			continue

		child._o68835b94()

	Log.info("Successfully cleared all the container node slots.", "Container")


func _o51ebb4f5() -> void :
	for child in grid.get_children():
		if child is SlotElement:
			child._o1f151afe()


func apply_mouse_filter(filter: int) -> void :
	if scroll:
		scroll.mouse_filter = filter as Control.MouseFilter

	if secondary_scroll:
		secondary_scroll.mouse_filter = filter as Control.MouseFilter








func _notification(what: int) -> void :
	if what == NOTIFICATION_DRAG_END:
		reset_scroll()

	if what == NOTIFICATION_VISIBILITY_CHANGED and not is_visible_in_tree() and ItemCarry.get_origin() == self:
		ItemCarry.cancel()


func _process(_delta: float) -> void :

	if slot_queue.is_empty() and not scrolling_up and not scrolling_down:
		return

	if queue_loading and slot_queue.size() > 0 and _od00a0a1c == 0:
		for i in range(32):
			if slot_queue.size() == 0:
				break

			set_slot(slot_queue.pop_front())

		if slot_queue.size() == 0:
			handle_queued_slots()
			sort()

	if not scroll:
		return

	if use_secondary_scroll and not secondary_scroll:
		return

	var scroll_node: ScrollContainer = secondary_scroll if use_secondary_scroll else scroll




	if (scrolling_up or scrolling_down) and not scroll_node.get_global_rect().has_point(scroll_node.get_global_mouse_position()):
		scrolling_up = false
		scrolling_down = false



	if scrolling_up:
		scroll_node.scroll_vertical -= _o98629833
	elif scrolling_down:
		scroll_node.scroll_vertical += _o98629833
