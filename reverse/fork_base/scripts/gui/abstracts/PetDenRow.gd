class_name PetDenRow

extends PanelContainer













@onready var slot: NinePatchRect = $"Container/Slot"
@onready var icon: TextureRect = $"Container/Slot/Icon"


@onready var name_label: Label = $"Container/Lines/Name"
@onready var detail_label: Label = $"Container/Lines/Detail"


@onready var status_label: Label = $"Container/Status"



@onready var _o588ff071: Button = $"Container/Primary"
@onready var _o25f72630: Button = $"Container/Bond"
@onready var keeper_button: Button = $"Container/Keeper"






var key: String = ""


var _o5a2a3c79: int = PetHandler._o45c397c3


var _o2319862c: bool = false


var primary_tooltip: Tooltip
var _oa067d3cf: Tooltip
var _o51b449f0: Tooltip






const _o7f2a8171: Color = Color(1, 0.85, 0.4, 1)
const _oa1c6d8df: Color = Color(0.3, 0.8, 0.3, 1)
const _o10715b29: Color = Color(0.72, 0.72, 0.72, 1)







func _ready() -> void :
	primary_tooltip = Tooltip.attach(_o588ff071, "Tooltip")
	_oa067d3cf = Tooltip.attach(_o25f72630, "Tooltip")
	_o51b449f0 = Tooltip.attach(keeper_button, "Tooltip")







func display(entry: Dictionary, status: String, actions: Dictionary) -> void :
	var registered: bool = ProfilePets._o700b9953(entry)

	key = str(entry.get("key", ""))
	_o5a2a3c79 = int(entry.get("id", PetHandler._o45c397c3))
	_o2319862c = int(entry.get("summon_index", -1)) >= 0

	_o3072a9b8(key + Utils._o963865ed)

	name_label.text = Utils._o96694261(key, str(entry.get("name", "")))


	if registered:
		detail_label.text = tr("PETS_DEN_SPECIES") % [int(entry.get("level", 1)), Utils._o3b7d4d2d(key)]
	else:
		detail_label.text = tr("PETS_NOT_REGISTERED_SHORT")

	status_label.visible = true
	status_label.text = tr(status)
	status_label.modulate = _oe1be21de(status)

	_o588ff071.text = "PETS_REST" if _o2319862c else "PETS_SUMMON"


	_o25f72630.visible = registered

	_o3037cb41(_o588ff071, primary_tooltip, actions.get("primary", {}))
	_o3037cb41(_o25f72630, _oa067d3cf, actions.get("bond", {}))
	_o91f41287(actions.get("keeper", {}))








func _o733c076a(item_key: String, stamp: Dictionary, register: Dictionary, bond: Dictionary) -> void :
	var perks: String = Utils._oa84e9c36(stamp)

	key = item_key.trim_suffix(Utils._o963865ed)
	_o5a2a3c79 = PetHandler._o45c397c3
	_o2319862c = false

	_o3072a9b8(item_key)

	name_label.text = Utils._o3b7d4d2d(key)
	detail_label.text = tr("PETS_STAMP_NONE") if perks.is_empty() else perks

	status_label.visible = false
	_o25f72630.visible = not bond.is_empty()
	keeper_button.visible = false

	_o588ff071.text = "PETS_REGISTER"

	_o3037cb41(_o588ff071, primary_tooltip, register)
	_o3037cb41(_o25f72630, _oa067d3cf, bond)




func _o3072a9b8(item_key: String) -> void :
	slot.texture = Resources._o2f5f2a1b(int(Utils._o18db31c8(item_key).get("rarity", 0)))
	icon.texture = Resources.get_item_icon(item_key)




func _o91f41287(state: Dictionary) -> void :
	keeper_button.visible = not state.is_empty()


	if state.is_empty():
		return

	keeper_button.text = str(state.get("text", "PETS_ADOPT"))

	_o3037cb41(keeper_button, _o51b449f0, state)






func _o3037cb41(button: Button, tooltip: Tooltip, state: Dictionary) -> void :
	button.disabled = not bool(state.get("enabled", false))
	tooltip.set_text(str(state.get("tooltip", "")))




func _oe1be21de(status: String) -> Color:
	match status:

		"PETS_STATUS_LEAD":
			return _o7f2a8171


		"PETS_STATUS_OUT":
			return _oa1c6d8df

	return _o10715b29
