class_name PetPerkRow

extends HBoxContainer













@onready var slot: TextureButton = $"Slot"
@onready var icon: TextureRect = $"Slot/Icon"
@onready var lock_icon: TextureRect = $"Slot/Lock"


@onready var plate: PanelContainer = $"Plate"


@onready var name_label: Label = $"Plate/Row/Name"
@onready var _ocd95bb9a: Label = $"Plate/Row/Effect"


@onready var _oe4c71be5: Label = $"Plate/Row/Built In"






var index: int = 0


var _oed4a6fa6: String = ""


var mode: SlotMode = SlotMode.OPEN


var editable: bool = false


var built_in: bool = false



var inventory: ContainerNode = null


var slot_tooltip: Tooltip
var _od5646f52: Tooltip






enum SlotMode{PERK, OPEN, LOCKED}


const RARITY_COLOURS: Array[Color] = [Color(1, 1, 1, 1), Color(0.35, 0.71, 1, 1), Color(1, 0.64, 0.23, 1)]


const _oef04e9de: Array[Modules.ItemRarity] = [Modules.ItemRarity.Common, Modules.ItemRarity.Rare, Modules.ItemRarity.Legendary]


const _o83e3756b: Color = Color(0.3, 0.8, 0.3, 1)
const _obe43e846: Color = Color(0.72, 0.72, 0.72, 1)


const _o1c73e358: Color = Color(0.55, 0.55, 0.55, 1)


const _o01e4cef3: int = 9









signal charm_dropped(slot_index: int, inventory_index: int)






func _ready() -> void :
	slot_tooltip = Tooltip.attach(slot, "Tooltip")
	_od5646f52 = Tooltip.attach(plate, "Tooltip")

	slot_tooltip.max_words_per_line = _o01e4cef3
	_od5646f52.max_words_per_line = _o01e4cef3

	for target in [slot, plate, slot_tooltip, _od5646f52]:
		(target as Control).set_drag_forwarding(Callable(), _o91614b18, _off9626ff)











func _o0c139f21(slot_index: int, key: String, active: bool, tooltip: String, own: bool, fixed: bool = false, 
		note: String = "") -> void :
	var definition: Dictionary = Utils._o1f615253(key)
	var rarity: int = clampi(int(definition.get("rarity", Enums.PetPerkRarity.Basic)), 0, RARITY_COLOURS.size() - 1)
	var beds: Dictionary = Resources._oa6534d5c(_oef04e9de[rarity])

	index = slot_index
	_oed4a6fa6 = key
	mode = SlotMode.PERK
	editable = own
	built_in = fixed

	_o3e917223(beds)

	icon.texture = Resources.get_item_icon(key)
	icon.modulate = Color.WHITE if active else _o1c73e358
	lock_icon.visible = false


	name_label.text = tr(str(definition.get("name", "PETS_PERK_RETIRED")))
	name_label.modulate = RARITY_COLOURS[rarity] if active else _o1c73e358
	_ocd95bb9a.text = ProfilePets._o37a9cde0(definition) if note.is_empty() else note
	_ocd95bb9a.modulate = _obe43e846 if active and note.is_empty() else _o1c73e358
	_ocd95bb9a.visible = true
	_oe4c71be5.visible = fixed

	set_tooltip(tooltip)





func _ob881ec3d(slot_index: int, own: bool) -> void :
	index = slot_index
	_oed4a6fa6 = ""
	mode = SlotMode.OPEN
	editable = own
	built_in = false

	_o3e917223(Resources._oa6534d5c(Modules.ItemRarity.Common))

	icon.texture = null
	lock_icon.visible = false

	name_label.text = tr("PETS_SLOT_OPEN" if own else "PETS_SLOT_EMPTY")
	name_label.modulate = _o83e3756b if own else _obe43e846
	_ocd95bb9a.visible = false
	_oe4c71be5.visible = false

	set_tooltip("")





func _oe9f7babf(slot_index: int, level: int) -> void :
	index = slot_index
	_oed4a6fa6 = ""
	mode = SlotMode.LOCKED
	editable = false
	built_in = false

	_o3e917223(Resources._oa6534d5c(Modules.ItemRarity.Common))

	icon.texture = null
	lock_icon.visible = true

	name_label.text = tr("PETS_SLOT_LOCKED") % level
	name_label.modulate = _obe43e846
	_ocd95bb9a.visible = false
	_oe4c71be5.visible = false

	set_tooltip("")




func _o3e917223(beds: Dictionary) -> void :
	slot.texture_normal = beds.normal
	slot.texture_hover = beds.hover
	slot.texture_pressed = beds.pressed
	slot.texture_focused = beds.hover




func set_tooltip(text: String) -> void :
	slot_tooltip.set_text(text)
	_od5646f52.set_text(text)






func _o91614b18(_at_position: Vector2, data: Variant) -> bool:

	if not editable or mode == SlotMode.LOCKED or built_in:
		return false


	if inventory == null or not data is Dictionary or not data.has("from")\
	or int(data.get("from_container", -1)) != Modules.ContainerType.Inventory:
		return false

	var from: int = int(data.from)


	if from < 0 or from >= inventory.grid.get_child_count():
		return false

	return not ProfilePets._o3df3c0e3((inventory.grid.get_child(from) as SlotElement).key).is_empty()





func _off9626ff(_at_position: Vector2, data: Variant) -> void :
	charm_dropped.emit(index, int(data.from))
