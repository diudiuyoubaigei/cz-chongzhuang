class_name PetDenPopup

extends MenuPopup















@onready var count_label: Label = $"Frame/Container/Header/Elements/Count"


@onready var scroll: ScrollContainer = $"Frame/Container/Content/Body/Scroll"
@onready var list: VBoxContainer = $"Frame/Container/Content/Body/Scroll/Sections/List"



@onready var _o0faed388: PanelContainer = $"Frame/Container/Content/Body/Scroll/Sections/Bag Header"
@onready var _o95d2cc79: VBoxContainer = $"Frame/Container/Content/Body/Scroll/Sections/Bag List"
@onready var _ocbad4b96: PopupRow = $"Frame/Container/Content/Body/Scroll/Sections/Bag Empty"


@onready var _o9217f45e: PopupRow = $"Frame/Container/Content/Body/Scroll/Sections/Adopt Empty"






var row_scene: PackedScene = preload("res://resources/profile/pet_den_row.tscn")



var keeper: bool = false
var _ofa8a7b38: int = Enums.PetKeeperView.Register






signal summon_requested(id: int)


signal rest_requested(id: int)


signal bond_requested(id: int)


signal register_requested(id: int)





signal register_item_requested(key: String, index: int)





signal bond_item_requested(key: String, index: int)


signal adopt_requested(id: int)













func display(den: Dictionary, cap: int, held: Dictionary, bag: Array[Dictionary] = []) -> void :
	var out: int = ProfilePets._oe4d48b82(den)

	set_title(_o6a3000ef())
	count_label.text = tr("PETS_DEN_COUNT") % [den.size(), out, cap]

	clear_rows(list)

	for entry in den.values():

		if not _o88bea6f6(entry):
			continue

		var row: PetDenRow = row_scene.instantiate() as PetDenRow
		var id: int = int(entry.get("id", PetHandler._o45c397c3))
		var summoned: bool = int(entry.get("summon_index", -1)) >= 0

		list.add_child(row)
		row.display(entry, get_status(entry), get_actions(entry, out, cap, held))


		if summoned:
			row._o588ff071.pressed.connect(rest_requested.emit.bind(id))
		else:
			row._o588ff071.pressed.connect(summon_requested.emit.bind(id))

		row._o25f72630.pressed.connect(bond_requested.emit.bind(id))


		if ProfilePets._o700b9953(entry):
			row.keeper_button.pressed.connect(adopt_requested.emit.bind(id))
		else:
			row.keeper_button.pressed.connect(register_requested.emit.bind(id))

	_o1e95bded(bag, den)

	_o9217f45e.visible = keeper and _ofa8a7b38 == Enums.PetKeeperView.Adopt and list.get_child_count() == 0




func _o6a3000ef() -> String:

	if not keeper:
		return "PETS_DEN"

	return "PETS_KEEPER_ADOPT" if _ofa8a7b38 == Enums.PetKeeperView.Adopt else "PETS_KEEPER_REGISTER"






func _o88bea6f6(entry: Dictionary) -> bool:

	if not keeper:
		return true

	return ProfilePets._oe642a13d(entry, _ofa8a7b38)





func _o1e95bded(bag: Array[Dictionary], den: Dictionary) -> void :
	clear_rows(_o95d2cc79)

	var offered: bool = keeper and _ofa8a7b38 == Enums.PetKeeperView.Register

	_o0faed388.visible = offered
	_o95d2cc79.visible = offered and not bag.is_empty()
	_ocbad4b96.visible = offered and bag.is_empty()


	if not offered:
		return

	for item in bag:
		var row: PetDenRow = row_scene.instantiate() as PetDenRow
		var item_key: String = str(item.get("key", ""))
		var species: String = item_key.trim_suffix(Utils._o963865ed)
		var index: int = int(item.get("index", 0))

		_o95d2cc79.add_child(row)
		row._o733c076a(item_key, item.get("stamp", {}), _od4cea052(species), _o4e92a929(item_key, den))
		row._o588ff071.pressed.connect(register_item_requested.emit.bind(species, index))
		row._o25f72630.pressed.connect(bond_item_requested.emit.bind(species, index))





func clear_rows(rows: VBoxContainer) -> void :
	for child in rows.get_children():
		rows.remove_child(child)
		child.queue_free()




func get_status(entry: Dictionary) -> String:
	var summon_index: int = int(entry.get("summon_index", -1))


	if summon_index == 0:
		return "PETS_STATUS_LEAD"


	if summon_index > 0:
		return "PETS_STATUS_OUT"

	return "PETS_STATUS_RESTING"














func get_actions(entry: Dictionary, out: int, cap: int, held: Dictionary) -> Dictionary:
	var key: String = str(entry.get("key", ""))
	var pet_name: String = Utils._o96694261(key, str(entry.get("name", "")))
	var item_name: String = tr(str(Utils._o18db31c8(key + Utils._o963865ed).get("name", key)))
	var registered: bool = ProfilePets._o700b9953(entry)
	var summoned: bool = int(entry.get("summon_index", -1)) >= 0
	var packed: bool = int(entry.get("pack_used", 0)) > 0
	var spare: bool = held.has(key + Utils._o963865ed)
	var primary: Dictionary = {"enabled": true, "tooltip": ""}


	if not registered:
		primary = {"enabled": true, "tooltip": tr("PETS_DEFAULT_REST_TOOLTIP") % pet_name}

	elif summoned and packed:
		primary = {"enabled": false, "tooltip": tr("PETS_PACK_NOT_EMPTY") % pet_name}

	elif not summoned and out >= cap:
		primary = {"enabled": true, "tooltip": tr("PETS_SUMMON_FULL") % cap}

	return {
		"primary": primary, 
		"bond": {
			"enabled": spare, 
			"tooltip": (tr("PETS_BOND_TOOLTIP") % [item_name, pet_name]) if spare else (tr("PETS_BOND_NONE") % item_name)
		}, 
		"keeper": get_keeper_action(entry) if keeper else {}
	}






func get_keeper_action(entry: Dictionary) -> Dictionary:
	var pet_name: String = Utils._o96694261(str(entry.get("key", "")), str(entry.get("name", "")))


	if not ProfilePets._o700b9953(entry):
		return {"text": "PETS_REGISTER", "enabled": true, "tooltip": tr("PETS_REGISTER_TOOLTIP") % pet_name}


	if int(entry.get("pack_used", 0)) > 0:
		return {"text": "PETS_ADOPT", "enabled": true, "tooltip": tr("PETS_ADOPT_PACK") % pet_name}

	return {
		"text": "PETS_ADOPT", "enabled": true, 
		"tooltip": tr("PETS_ADOPT_TOOLTIP") % [pet_name, Utils._odaa9ab7d(ProfilePets._oc5f994ec)]
	}





func _od4cea052(species: String) -> Dictionary:
	return {"enabled": true, "tooltip": tr("PETS_REGISTER_TOOLTIP") % Utils._o3b7d4d2d(species)}







func _o4e92a929(item_key: String, den: Dictionary) -> Dictionary:
	var species: String = item_key.trim_suffix(Utils._o963865ed)
	var targets: Array[Dictionary] = _o3ad16f23(den, species)


	if targets.is_empty():
		return {}

	var item_name: String = tr(str(Utils._o18db31c8(item_key).get("name", item_key)))
	var pet_name: String = Utils._o3b7d4d2d(species)


	if targets.size() == 1:
		pet_name = Utils._o96694261(species, str(targets[0].get("name", "")))

	return {"enabled": true, "tooltip": tr("PETS_BOND_TOOLTIP") % [item_name, pet_name]}





func _oa5183c14(species: String) -> void :
	var first: Button = null

	for child in list.get_children():
		var row: PetDenRow = child as PetDenRow


		if row.key != species or not row._o25f72630.visible:
			continue

		ControlFlash.press(row._o25f72630)


		if first == null:
			first = row._o25f72630


	if first == null:
		return

	scroll.ensure_control_visible(first)
	first.grab_focus()





static func _o3ad16f23(den: Dictionary, species: String) -> Array[Dictionary]:
	var targets: Array[Dictionary] = []

	for entry in den.values():

		if str(entry.get("key", "")) == species and ProfilePets._o700b9953(entry):
			targets.append(entry)

	return targets
