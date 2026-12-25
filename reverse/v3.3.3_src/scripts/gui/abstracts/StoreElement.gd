class_name StoreElement

extends Button








@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Name"


@onready var amount_label: Label = $"Container/Amount"


@onready var price_label: Label = $"Container/Price"






var currency: String = ""


var key: String = ""



var store_key: String = ""


var display_name: String = ""


var count: int = -1


var price: int = 5


var description: String = ""


var skin: String = ""


var item_type: Modules.Equipment = Modules.Equipment.WeaponSkin


var unlock_level: int = -1


var locked: bool = false


var layered: bool = false


var offset_y: int = 0


var attack_stats: Dictionary = Utils._o59605080()


var defense_stats: Dictionary = Utils._o59605080()


var bonuses: Dictionary = Utils._o1851f924()


var requirements: Dictionary = Utils._o4da7c365()


var favour_locked: bool = false


var required_tier_name: String = ""


var source_category: int = -1






const _o6326423e: Color = Color(0.4, 0.4, 0.4, 1.0)






func update(_0: Dictionary) -> void :
	if not "key" in _0:
		return Log.warning("No key identifier provided for store element.", "Store")

	key = _0.key

	if "count" in _0:
		count = int(_0.count)

	if "price" in _0:
		price = _0.price

	if "unlock_level" in _0:
		unlock_level = _0.unlock_level

	var _1: Dictionary = Utils._o18db31c8(key)

	if "name" in _1:
		display_name = _1.name

	if "description" in _1:
		description = _1.description


	if not str(_0.get("description", "")).is_empty():
		description = _0.description

	if "attackStats" in _1:
		attack_stats = _1.attackStats

	if "defenseStats" in _1:
		defense_stats = _1.defenseStats

	if "bonuses" in _1:
		bonuses = _1.bonuses

	if "requirements" in _1:
		requirements = Utils._o1e91d186(_1.requirements)

	if "equipmentType" in _1:
		item_type = int(_1.equipmentType) as Modules.Equipment

	if "layered" in _1:
		layered = _1.layered

	if "offsetY" in _1:
		offset_y = _1.offsetY

	if "skin" in _1:
		skin = _1.skin

	name_label.text = display_name
	amount_label.text = "" if count == -1 else "x" + str(count)
	price_label.text = str(price) + currency[0]

	if count == -1:
		amount_label.hide()

	item_icon.texture = Resources.get_item_icon(key, count)
	amount_label.visible = not locked

	favour_locked = _0.get("favour_locked", false)
	required_tier_name = _0.get("required_tier_name", "")
	source_category = _0.get("source_category", -1)

	if favour_locked:
		modulate = _o6326423e
		price_label.text = tr("ADVENTURING_STORE_ITEM_LOCKED") % [required_tier_name]
		amount_label.visible = false
	elif locked:
		modulate = _o6326423e
		name_label.text = display_name
		price_label.text = tr("STORE_ITEM_LOCKED") % [str(unlock_level)]
	elif count == 0:

		modulate = _o6326423e
	else:
		modulate = Color.WHITE
