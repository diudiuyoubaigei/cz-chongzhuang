class_name PetFormationPopup

extends MenuPopup
















@onready var list: VBoxContainer = $"Frame/Container/Content/Body/Columns/Scroll/List"


@onready var preview: PetFormationPreview = $"Frame/Container/Content/Body/Columns/Preview/Stage/Bed"



@onready var arrange_slots: HBoxContainer = $"Frame/Container/Content/Body/Columns/Preview/Arrange/Lines/Row/Slots"
@onready var _o41673e67: Tooltip = $"Frame/Container/Content/Body/Columns/Preview/Arrange/Lines/Row/Random"
@onready var _o1da32940: Label = $"Frame/Container/Content/Body/Columns/Preview/Arrange/Lines/Row/Random/Label"
@onready var _o500af14a: Checkmark = $"Frame/Container/Content/Body/Columns/Preview/Arrange/Lines/Row/Random/Check"
@onready var _o838c9fd4: Label = $"Frame/Container/Content/Body/Columns/Preview/Arrange/Lines/Help"


@onready var detail_name: Label = $"Frame/Container/Content/Body/Columns/Preview/Detail/Lines/Name"
@onready var _od59b217b: Label = $"Frame/Container/Content/Body/Columns/Preview/Detail/Lines/Help"
@onready var detail_status: Label = $"Frame/Container/Content/Body/Columns/Preview/Detail/Lines/Status"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var selected: String = PetFormation.TRAIL
var worn: String = PetFormation.TRAIL
var owned: Array[String] = []


var pet_ids: Array[int] = []



var _o0b7e2532: Array[Dictionary] = []
var picked: int = PetHandler._o45c397c3
var random: bool = false


var row_scene: PackedScene = preload("res://resources/profile/pet_formation_row.tscn")
var _o6bc26a64: PackedScene = preload("res://resources/profile/pet_arrange_slot.tscn")






const _of3fdb585: Texture2D = preload("res://images/sprites/items/token.png")






signal formation_chosen(key: String)


signal unlock_requested(key: String)



signal arrange_requested(random_on: bool, first: int, second: int)






func _ready() -> void :
	super._ready()

	accepted.connect(handle_accept_pressed)
	_o500af14a.toggled.connect(_o66977175)

	_o41673e67.set_text(tr("PETS_ARRANGE_RANDOM_TOOLTIP"))







func _o6796efb9(current: String, owned_keys: Array[String], pets: Array[Dictionary], random_on: bool) -> void :
	picked = PetHandler._o45c397c3

	display(current, owned_keys, pets, random_on)
	open()








func display(current: String, owned_keys: Array[String], pets: Array[Dictionary], random_on: bool) -> void :
	var formations: Dictionary = Utils._ob74447c1()

	worn = current if formations.has(current) else PetFormation.TRAIL
	owned = owned_keys.duplicate()
	_o0b7e2532 = pets.duplicate()
	random = random_on
	pet_ids.clear()

	for entry in _o0b7e2532:
		pet_ids.append(int(entry.id))


	selected = selected if visible and formations.has(selected) else worn


	if not picked in pet_ids or random:
		picked = PetHandler._o45c397c3


	if not PetFormation.TRAIL in owned:
		owned.push_front(PetFormation.TRAIL)

	build_rows(formations)
	_ob4c1cfc7()
	refresh()





func build_rows(formations: Dictionary) -> void :
	for child in list.get_children():
		list.remove_child(child)
		child.queue_free()

	for key in formations:
		var row: PetFormationRow = row_scene.instantiate() as PetFormationRow
		var definition: Dictionary = formations[key]
		var yours: bool = str(key) in owned

		list.add_child(row)
		row.display(str(key), _o05298d50(str(key), definition), _o86640c40(str(key), definition), yours, 
			str(key) == worn, get_status_line(str(key), definition))
		row.pressed.connect(_o4ad0108a.bind(str(key)))

	UIManager._ocede837d(self)



func _ob4c1cfc7() -> void :
	for child in arrange_slots.get_children():
		arrange_slots.remove_child(child)
		child.queue_free()

	for spot in _o0b7e2532.size():
		var entry: Dictionary = _o0b7e2532[spot]
		var key: String = str(entry.key)
		var id: int = int(entry.id)
		var slot: PetArrangeSlot = _o6bc26a64.instantiate() as PetArrangeSlot
		var pet_name: String = Utils._o96694261(key, str(entry.get("name", "")))

		arrange_slots.add_child(slot)
		slot.display(key, id, spot, int(entry.get("summon_index", -1)) == 0, 
			tr("PETS_ARRANGE_SPOT") % [spot + 1, pet_name])
		slot.pressed.connect(_od7af33e6.bind(id))
		slot.pet_dropped.connect(_o1546e696.bind(id))
		slot.drag_released.connect(_o66dfe59c.unbind(1))
		slot.gui_input.connect(_oa9970514.bind(slot))

	UIManager._ocede837d(self)



func refresh() -> void :
	var definition: Dictionary = PetFormation._oa2d2261a(Utils._ob74447c1(), selected)

	for row in list.get_children():
		(row as PetFormationRow).set_pressed_no_signal((row as PetFormationRow).key == selected)


	if not pet_ids.is_empty() and preview.definition == definition and _o728bb36c(preview.pet_ids, pet_ids):
		preview.set_order(pet_ids)
	else:
		preview.display(definition, _o0b7e2532)

	detail_name.text = _o05298d50(selected, definition)
	_od59b217b.text = _o93b2e448(selected)
	detail_status.text = get_status_line(selected, definition)
	detail_status.modulate = _oe1be21de(selected)


	buttons.accept_text = "PETS_FORMATION_WEAR" if is_owned(selected) else "PETS_FORMATION_UNLOCK"


	buttons.accept_button.icon = null if is_owned(selected) else _of3fdb585


	buttons._o0df99a29(selected != worn)

	_o5613c172()



func _o5613c172() -> void :
	for slot in arrange_slots.get_children():
		(slot as PetArrangeSlot)._o8b3f5bcd(random)
		(slot as PetArrangeSlot)._o2f184447((slot as PetArrangeSlot)._o5a2a3c79 == picked)

	_o500af14a.set_pressed_no_signal(random)
	_o500af14a.refresh_texture()

	preview._o5d41fff6 = picked
	preview.queue_redraw()

	_o838c9fd4.text = _oeb159fe1()




func _o4ad0108a(key: String) -> void :
	selected = key

	refresh()





func _od7af33e6(id: int) -> void :

	if random or _o0b7e2532.size() < 2:
		return


	if picked == PetHandler._o45c397c3:
		picked = id

	elif picked == id:
		picked = PetHandler._o45c397c3

	else:
		arrange_requested.emit(false, picked, id)
		picked = PetHandler._o45c397c3

	_o5613c172()






func _oa9970514(event: InputEvent, slot: PetArrangeSlot) -> void :

	if not event.is_action_pressed("ui_pick_up"):
		return

	slot.accept_event()

	_od7af33e6(slot._o5a2a3c79)





func _o1546e696(source: PetArrangeSlot, id: int) -> void :

	if random or source._o5a2a3c79 == id:
		return

	picked = PetHandler._o45c397c3

	arrange_requested.emit(false, source._o5a2a3c79, id)
	_o5613c172()




func _o66977175(random_on: bool) -> void :
	random = random_on
	picked = PetHandler._o45c397c3

	arrange_requested.emit(random_on, PetHandler._o45c397c3, PetHandler._o45c397c3)
	_o5613c172()



func handle_accept_pressed() -> void :

	if not is_owned(selected):
		unlock_requested.emit(selected)

		return


	if selected == worn:
		return

	formation_chosen.emit(selected)
	close()




func _o66dfe59c() -> bool:

	if picked == PetHandler._o45c397c3:
		return false

	picked = PetHandler._o45c397c3

	_o5613c172()

	return true


func _o2616622a() -> Control:
	for row in list.get_children():

		if (row as PetFormationRow).key == selected:
			return row

	return buttons.decline_button




func is_owned(key: String) -> bool:
	return key in owned





func _o86640c40(key: String, definition: Dictionary) -> String:

	if key == worn:
		return tr("PETS_FORMATION_WORN")


	if is_owned(key):
		return tr("PROFILE_OWNED")

	return tr("PETS_FORMATION_PRICE") % _o3a76dd40(definition)






func get_status_line(key: String, definition: Dictionary) -> String:

	if key == worn:
		return tr("PETS_FORMATION_WORN_HELP")


	if is_owned(key):
		return tr("PETS_FORMATION_OWNED_HELP")

	var price: String = tr("PETS_FORMATION_PRICE") % _o3a76dd40(definition)


	if bool(definition.get("seasonal", false)):
		return price + ". " + tr("PETS_FORMATION_SEASONAL")

	return price


func _oeb159fe1() -> String:

	if _o0b7e2532.is_empty():
		return tr("PETS_ARRANGE_NONE")


	if random:
		return tr("PETS_ARRANGE_RANDOM_HELP")


	if _o0b7e2532.size() < 2:
		return tr("PETS_ARRANGE_ONE")


	if picked != PetHandler._o45c397c3:
		var entry: Dictionary = _o0b7e2532[pet_ids.find(picked)]

		return tr("PETS_ARRANGE_PICKED") % Utils._o96694261(str(entry.key), str(entry.get("name", "")))

	return tr("PETS_ARRANGE_HELP")




func _oe1be21de(key: String) -> Color:

	if key == worn:
		return PetFormationRow._occb5d959

	return PetFormationRow._oc16f3e94 if is_owned(key) else PetFormationRow._o857f67cd





static func _o728bb36c(first: Array[int], second: Array[int]) -> bool:
	var left: Array[int] = first.duplicate()
	var right: Array[int] = second.duplicate()

	left.sort()
	right.sort()

	return left == right





static func _o05298d50(key: String, definition: Dictionary) -> String:
	var line: String = _oa8c23ab2(key)
	var worded: String = TranslationServer.translate(line)


	if worded == line:
		return str(definition.get("name", key.capitalize()))

	return worded




static func _o93b2e448(key: String) -> String:
	var line: String = _oa8c23ab2(key) + "_HELP"
	var worded: String = TranslationServer.translate(line)

	return "" if worded == line else worded




static func _oa8c23ab2(key: String) -> String:
	return "PETS_FORMATION_" + key.to_upper()




static func _o3a76dd40(definition: Dictionary) -> int:
	return int(definition.get("price", PetFormation._o0a985f29))
