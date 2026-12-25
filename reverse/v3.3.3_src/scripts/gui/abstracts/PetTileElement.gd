class_name PetTileElement

extends Button










@onready var container: Tooltip = $"Container"


@onready var slot: NinePatchRect = $"Container/Slot"
@onready var item_icon: TextureRect = $"Container/Slot/Icon"
@onready var lock_icon: TextureRect = $"Container/Slot/Lock"


@onready var name_label: Label = $"Container/Lines/Name"
@onready var detail_label: Label = $"Container/Lines/Detail Row/Detail"


@onready var _o02e95044: TextureRect = $"Container/Lines/Detail Row/Lead"
@onready var _o740bdc65: TextureRect = $"Container/Lines/Detail Row/Hungry"






var key: String = ""



var _o5a2a3c79: int = PetHandler._o45c397c3


var mode: TileMode = TileMode.FREE


var scene_styles: Dictionary = {}






enum TileMode{PET, FREE, LOCKED}


const _o140bb262: Color = Color(1, 1, 1, 1)
const _o9084c6b3: Color = Color(1, 0.85, 0.4, 1)



const _o54c0fd06: StyleBox = preload("res://styles/list/list_item_disabled.tres")


const _o9d4f99d6: Array[String] = ["normal", "hover", "pressed", "focus"]






func _ready() -> void :
	for state in _o9d4f99d6:
		scene_styles[state] = get_theme_stylebox(state)








func _o59422602(entry: Dictionary, id: int, lead: bool, hungry: bool, tooltip: String) -> void :
	key = str(entry.get("key", ""))
	_o5a2a3c79 = id
	mode = TileMode.PET

	_o932ea71b(false)

	slot.texture = Resources._o2f5f2a1b(int(Utils._o18db31c8(key + Utils._o963865ed).get("rarity", 0)))
	item_icon.texture = Resources.get_item_icon(key + Utils._o963865ed)
	lock_icon.visible = false

	name_label.text = Utils._o96694261(key, str(entry.get("name", "")))
	name_label.modulate = _o140bb262


	if ProfilePets._o700b9953(entry):
		detail_label.text = tr("PETS_LEVEL_SHORT") % int(entry.get("level", 1))
	else:
		detail_label.text = tr("PETS_NOT_REGISTERED_SHORT")

	_o02e95044.visible = lead
	_o740bdc65.visible = hungry

	container.set_text(tooltip)




func _o70b2025f(help_key: String) -> void :
	key = ""
	_o5a2a3c79 = PetHandler._o45c397c3
	mode = TileMode.FREE
	button_pressed = false

	_o932ea71b(false)

	slot.texture = Resources._o2f5f2a1b(Modules.ItemRarity.Common)
	item_icon.texture = null
	lock_icon.visible = false

	name_label.text = tr("PETS_TILE_FREE")
	name_label.modulate = _o140bb262
	detail_label.text = tr(help_key)

	_o02e95044.visible = false
	_o740bdc65.visible = false

	container.set_text("")




func _oe9f7babf(tier_key: String) -> void :
	key = ""
	_o5a2a3c79 = PetHandler._o45c397c3
	mode = TileMode.LOCKED
	button_pressed = false

	_o932ea71b(true)

	slot.texture = Resources._o2f5f2a1b(Modules.ItemRarity.Common)
	item_icon.texture = null
	lock_icon.visible = true

	name_label.text = tr(tier_key)
	name_label.modulate = _o9084c6b3
	detail_label.text = tr("MEMBERSHIP")

	_o02e95044.visible = false
	_o740bdc65.visible = false

	container.set_text(tr("PETS_TILE_LOCKED_TOOLTIP") % tr(tier_key))




func _o932ea71b(locked: bool) -> void :
	for state in _o9d4f99d6:

		add_theme_stylebox_override(state, _o54c0fd06 if locked else scene_styles[state])
