class_name Hotbar

extends ContainerNode













@onready var _oe6760dcc: Control = $"Layer Badges"
@onready var _o580953a2: Control = $"Layer Badges/Hotbar Badge"
@onready var _o1c1fcb3f: Label = $"Layer Badges/Hotbar Badge/Label"
@onready var _o15d6f546: Control = $"Layer Badges/Utility Badge"
@onready var _o98cfad53: Label = $"Layer Badges/Utility Badge/Label"






var _o43de030e: int = 0


var _oeb42f717: bool = false


var _o83c19239: bool = false




var cooldowns: Dictionary = {}


var active_divinities: Dictionary = {}


var _o3e569412: PackedScene = preload("res://resources/teaching/slot_ring.tscn")






const _o483af430: float = 2.0


const _o2de3e841: String = "hotbar:food"


const _o45cfc007: Color = Color(1.35, 1.3, 0.85, 1.0)


const _o25213c77: float = 0.45
const _o3ba96e93: float = 1.0






func _ready() -> void :
	container_type = Modules.ContainerType.Hotbar




	grid = $"Slots"

	_o45e5053b()
	_o451d457a()


	InputDeviceManager.device_changed.connect(_o30c05478)




func _o45e5053b() -> void :
	for index in grid.get_child_count():
		var slot: HotbarElement = grid.get_child(index)

		slot.container_type = container_type
		slot.scaling = _o483af430
		slot.index = index

		slot._o403c02b2(index)


		LessonTargets.register("hotbar:%d" % (index + 1), slot)



		slot.pressed.connect( func() -> void : handle_slot(slot.container_type, slot.index))
		slot.pressed.connect(handle_slot_pressed.bind(index))

		if _o70458e84:
			slot.drag_position.connect(_o8a44023f)
			slot.drag_and_drop.connect(_o6328883b)
			slot.gui_input.connect(_od28dffb2.bind(slot))

	bind_grid_neighbours(grid.get_child_count())


func _o30c05478(_new_device: int) -> void :
	for index in grid.get_child_count():
		grid.get_child(index)._o403c02b2(index)

	_o451d457a()





func _o451d457a() -> void :
	var on_pad: bool = InputDeviceManager._ode4fd6e0() and not Modules._o8fc0f70e

	_oe6760dcc.visible = on_pad

	if not on_pad:
		return

	_o1c1fcb3f.text = InputDeviceManager._oc11e5cab("hotbar_page_1")
	_o98cfad53.text = InputDeviceManager._oc11e5cab("hotbar_page_2")








func _o19f6756c(active: bool) -> void :
	if _oeb42f717 == active:
		return

	_oeb42f717 = active

	modulate = _o45cfc007 if active else Color.WHITE
	_o580953a2.modulate.a = _o3ba96e93 if active else _o25213c77

	for slot in grid.get_children():
		slot._od28b7196(active)







func _oefddebfe(active: bool) -> void :
	if _o83c19239 == active:
		return

	_o83c19239 = active

	_o15d6f546.modulate.a = _o3ba96e93 if active else _o25213c77


func handle_update(info: Dictionary) -> void :

	if not "key" in info or not "index" in info:
		return

	var element = grid.get_child(info.index) as SlotElement




	var occupant_changed: bool = element.key != info.key or ("type" in info and element.type != info.type)

	if occupant_changed:
		element.clear_cooldown()


	if "type" in info:
		element.type = info.type


	element._o68835b94(info.key)






	if occupant_changed and element.type in [Modules.HotbarSlotType.Ability, Modules.HotbarSlotType.Spell]:
		var remaining: int = _o73a9dbde(info.key)

		if remaining > 0:
			element._o0907f51e(remaining)

	element._o403c02b2(int(info.index))


	if element.key != "":
		LessonTargets.register("hotbar:%s" % element.key, element)

	if element.edible:
		LessonTargets.register(_o2de3e841, element)


	if "greyed" in info:
		element._o97031f06(info.greyed)



		if element.type == Modules.HotbarSlotType.Divinity:
			element._o90a0098f(_o3761fc28(element.key, info.greyed))


func _ob0b57495(index: int) -> void :

	if index == -1 or index > grid.get_child_count() - 1:
		return


	var element = grid.get_child(index)


	element._o68835b94()
	element._o403c02b2(index)


func _od578bdbf(index: int, state: bool) -> void :

	if index == -1 or index > grid.get_child_count() - 1:
		return


	var element: SlotElement = grid.get_child(index)


	element._o97031f06(state)


func _off4c60ea(index: int) -> void :
	handle_slot_pressed(index)



func handle_slot_pressed(index: int) -> void :
	var element: HotbarElement = grid.get_child(index)


	ControlFlash.stop(element)


	StateHub.lessons.report("key:hotbar_%d" % (index + 1))

	if element.type == Modules.HotbarSlotType.Ability and element.key != "":
		StateHub.lessons.report("ability_used:%s" % element.key)

		AbilityCatalog.cast(element.key)
	else:

		if element.edible:
			StateHub.lessons.report("item_eaten")

		_o165f04a2(index)



func _od1b0062b(info: Dictionary) -> void :
	if not "key" in info or not "duration" in info:
		return

	var duration: int = int(floor(int(info.duration) / 10))
	var spell: HotbarElement = _o689e5c32(info.key)



	_o14d8725d(info.key, duration * 1000)


	if spell:
		spell._o0907f51e(duration)




func _o7f820a83(info: Dictionary) -> void :
	if not "key" in info or not "remaining_ms" in info:
		return

	var ability: HotbarElement = _o689e5c32(info.key)
	var remaining_ms: int = int(info.remaining_ms)




	if remaining_ms <= 0:
		cooldowns.erase(info.key)

		if ability:
			ability.clear_cooldown()

		return



	_o14d8725d(info.key, remaining_ms)



	if ability:
		ability._o0907f51e(int(ceil(remaining_ms / 1000.0)))



func _ocdc1dac4(info: Dictionary) -> void :
	if not "key" in info or not "duration_ms" in info:
		return

	var ability: HotbarElement = _o689e5c32(info.key)

	if ability:
		ability._o4de93ab5(int(info.duration_ms))


func _od042b162(info: Dictionary) -> void :

	if not "key" in info or not "status" in info:
		return



	if info.status:
		active_divinities[info.key] = true
	else:
		active_divinities.erase(info.key)

	var element: HotbarElement = _o689e5c32(info.key)


	if element:
		element._o90a0098f(_o3761fc28(element.key, false))






func _o3761fc28(key: String, greyed: bool) -> String:

	if greyed:
		return "disabled"

	return "pressed" if key in active_divinities else "normal"


func _o165f04a2(index: int) -> void :

	if Time.get_ticks_msec() - _o43de030e < 300:
		return


	if index == -1:
		return

	_o43de030e = Time.get_ticks_msec()

	Network.send(Packets.Hotbar, Opcodes.Hotbar.Select, {
		"index_short" = index
	})



func _o4d545da6(slots: Array) -> void :
	for hotbar_slot in slots:
		handle_update(hotbar_slot)





func _o14d8725d(key: String, duration_ms: int) -> void :
	if duration_ms <= 0:
		return

	cooldowns[key] = Time.get_ticks_msec() + duration_ms





func _o73a9dbde(key: String) -> int:
	if not key in cooldowns:
		return 0

	var remaining: int = cooldowns[key] - Time.get_ticks_msec()


	if remaining <= 0:
		cooldowns.erase(key)

		return 0

	return int(ceil(remaining / 1000.0))



func resync_cooldowns() -> void :
	for element in grid.get_children():

		if element.key != "" and element.type in [Modules.HotbarSlotType.Ability, Modules.HotbarSlotType.Spell]:
			element._o665f4f5b(_o73a9dbde(element.key))





func _ob74eacbd(index: int) -> void :
	if index < 0 or index >= grid.get_child_count():
		return

	var element: HotbarElement = grid.get_child(index)

	element.add_child(_o3e569412.instantiate())

	ControlFlash.pulse(element)



func _oc07f4180() -> void :
	for element in grid.get_children():
		ControlFlash.stop(element as Control)


func _o689e5c32(key: String) -> HotbarElement:


	for child in grid.get_children():
		if child.key == key:
			return child

	return null


func _notification(what: int) -> void :
	if is_node_ready() and (what == NOTIFICATION_APPLICATION_RESUMED or what == NOTIFICATION_APPLICATION_FOCUS_IN):
		resync_cooldowns()
