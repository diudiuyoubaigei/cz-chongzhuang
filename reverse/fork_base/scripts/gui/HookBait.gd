class_name HookBait

extends Menu


























@onready var frame: NinePatchRect = $"Frame"


@onready var _ofc10a35e: NinePatchRect = $"Frame/Container/Content/Panel/Body/Slot"
@onready var _od7652317: TextureRect = $"Frame/Container/Content/Panel/Body/Slot/Icon"


@onready var name_label: Label = $"Frame/Container/Content/Panel/Body/Details/Name"


@onready var _obce7ed76: Label = $"Frame/Container/Content/Panel/Body/Details/Loaded"


@onready var _od56ad022: Label = $"Frame/Container/Content/Panel/Body/Details/Hint"


@onready var _o2b66e927: Label = $"Frame/Container/Content/Footer/Elements/Takes"


@onready var remove_button: Button = $"Frame/Container/Content/Footer/Elements/Remove"




@onready var remove_confirm: MenuPopup = $"Remove Confirm"


@onready var _oa4ea0e53: Label = $"Remove Confirm/Frame/Container/Content/Body/Info/Label"



@onready var _o1606a6b0: PopupButtons = $"Remove Confirm/Frame/Container/Content/Body/Buttons"






var inventory: ContainerNode



var baits: Array[Dictionary] = []


var index: int = -1






func _ready() -> void :
	supports_amount_buttons = true

	UIEvents.hook_bait_requested.connect(_o9d025b0e)


	back_overlays = [remove_confirm]


	register_popups([remove_confirm])

	remove_confirm.set_title("REMOVE")
	_o1606a6b0._o1c05e338("CONFIRM", "CANCEL")
	remove_confirm.accepted.connect(handle_confirm_pressed)




func _oce8466ad(_0: ContainerNode) -> void :
	inventory = _0



	if not inventory.updated.is_connected(_o775d1dd7):
		inventory.updated.connect(_o775d1dd7)




func _o9d025b0e(_1: Dictionary) -> void :
	index = int(_1.get("index", -1))


	if _oda134fd0().is_empty():
		index = -1

		return

	open()


func open() -> void :
	refresh()

	super.open()


func close(_2 = null) -> void :
	if not visible:
		return

	remove_confirm.close()

	if inventory:
		inventory._oecb4c6db()

	index = -1

	super.close()





func _o775d1dd7(_3: Modules.ContainerType, _4: String) -> void :
	if visible:
		refresh()





func refresh() -> void :
	build_baits()

	var _5: Dictionary = _oda134fd0()

	if _5.is_empty():
		close()

		return

	var _6: SlotElement = _o43968dbb()
	var _7: Dictionary = Utils._o18db31c8(_6.key)
	var _8: String = String(_5.get("bait", ""))

	_od7652317.texture = Resources.get_item_icon(_6.key)
	name_label.text = _7.get("name", _6.key)

	_ofc10a35e.texture = Resources._o2f5f2a1b(_6.rarity, _6.key)

	_obce7ed76.text = tr("HOOK_BAIT_LOADED") % [_6.charges, int(_5.get("capacity", 0))]
	_od56ad022.text = tr("HOOK_BAIT_HINT")
	var _9: String = _oe6e9948d(_5)


	_o2b66e927.text = tr("HOOK_BAIT_TAKES") % _9
	_o2b66e927.visible = not _9.is_empty()

	remove_button.visible = not _8.is_empty()

	refresh_reservations(_5)





func build_baits() -> void :
	if not baits.is_empty():
		return

	for _10 in Utils.item_definitions:
		var _11: Dictionary = Utils.item_definitions[_10]

		if "bait" in _11:
			baits.append({
				"key": _10, 
				"name": _11.get("name", _10), 
				"tier": int(_11.bait.get("tier", 0))
			})


	baits.sort_custom( func(_12, _13): return _12.tier < _13.tier)




func refresh_reservations(_14: Dictionary) -> void :
	if not inventory:
		return

	for _15 in inventory.grid.get_children():
		var _16: SlotElement = _15 as SlotElement

		if not _16:
			continue

		if _o033a9547(_14, _16.key):
			_16._ofa41f7ba()
		else:
			_16.unreserve()





func _ob80d8660(_17: int, _18: int = 1) -> void :
	var _19: SlotElement = inventory.grid.get_child(_17) as SlotElement

	if not _19 or _19.is_empty() or _19.is_locked():
		return


	if _o0f351ed8(_19.key):
		index = _17

		refresh()

		return

	var _20: Dictionary = _oda134fd0()

	if _20.is_empty():
		close()

		return

	Network.send(Packets.Fishing, Opcodes.Fishing.Bait, {
		"index_short" = index, 
		"bait_string" = _19.key, 
		"amount_short" = _18
	})






func get_input_max_count(_21: SlotElement) -> int:
	var _22: int = inventory.get_count(_21.key, false)

	return min(_22, _o84628250())


func handle_remove_pressed() -> void :
	var _23: Dictionary = _oda134fd0()

	if _23.is_empty() or String(_23.get("bait", "")).is_empty():
		return

	var _24: Dictionary = Utils._o18db31c8(String(_23.bait))

	_oa4ea0e53.text = tr("HOOK_BAIT_REMOVE_PROMPT") % [_o43968dbb().charges, _24.get("name", _23.bait)]

	remove_confirm.open()


func handle_confirm_pressed() -> void :
	remove_confirm.close()

	if index < 0:
		return

	Network.send(Packets.Fishing, Opcodes.Fishing.Strip, {"index_short" = index})




func _o43968dbb() -> SlotElement:
	if not inventory or index < 0 or index >= inventory.grid.get_child_count():
		return null

	return inventory.grid.get_child(index) as SlotElement




func _oda134fd0() -> Dictionary:
	var _25: SlotElement = _o43968dbb()

	if not _25 or _25.is_empty():
		return {}

	return _ob9955030(_25.key)





func _ob9955030(_26: String) -> Dictionary:
	var _27: Dictionary = Utils._o18db31c8(_26)

	if "hook" not in _27 or not _27.hook is Dictionary:
		return {}

	return _27.hook





func _o0f351ed8(_28: String) -> bool:
	return not _ob9955030(_28).is_empty()












func _o033a9547(_29: Dictionary, _30: String) -> bool:
	if baits.is_empty() or _o0f351ed8(_30):
		return false

	return not accepts(_29, _30)







func accepts(_31: Dictionary, _32: String) -> bool:
	var _33: Dictionary = Utils._o18db31c8(_32)

	if "bait" not in _33:
		return false

	var _34: int = int(_31.get("tier", 0))



	if _34 > 0 and int(_33.bait.get("tier", 0)) > _34:
		return false

	var _35: String = String(_31.get("bait", ""))


	return _35.is_empty() or _32 == _35




func _o84628250() -> int:
	var _36: SlotElement = _o43968dbb()
	var _37: Dictionary = _oda134fd0()

	if not _36 or _37.is_empty():
		return 0

	return max(0, int(_37.get("capacity", 0)) - _36.charges)





func _oe6e9948d(_38: Dictionary) -> String:
	var _39: Array[String] = []

	for _40 in baits:
		if accepts(_38, String(_40.key)):
			_39.append(String(_40.name))

	return ", ".join(_39)


func _exit_tree() -> void :
	if UIEvents.hook_bait_requested.is_connected(_o9d025b0e):
		UIEvents.hook_bait_requested.disconnect(_o9d025b0e)
