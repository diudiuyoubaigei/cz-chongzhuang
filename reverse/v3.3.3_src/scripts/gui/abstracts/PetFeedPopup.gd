class_name PetFeedPopup

extends MenuPopup











@onready var icon: TextureRect = $"Frame/Container/Content/Body/Head/Row/Slot/Icon"
@onready var name_label: Label = $"Frame/Container/Content/Body/Head/Row/Lines/Name"
@onready var _od35f32e9: StatBarElement = $"Frame/Container/Content/Body/Head/Row/Lines/Satiety"
@onready var amount_label: Label = $"Frame/Container/Content/Body/Head/Row/Lines/Amount"
@onready var _o25fadf9e: Label = $"Frame/Container/Content/Body/Head/Row/Percent"


@onready var list: VBoxContainer = $"Frame/Container/Content/Body/List"
@onready var _o8a19e3f8: PopupRow = $"Frame/Container/Content/Body/Empty"






var row_scene: PackedScene = preload("res://resources/profile/pet_food_row.tscn")


var _o5a2a3c79: int = PetHandler._o45c397c3








signal feed_requested(food: String)







func _ready() -> void :
	super._ready()

	ProfilePets._o91a22875(_od35f32e9)






func display(entry: Dictionary, foods: Array[Dictionary]) -> void :
	var satiety: int = int(entry.get("satiety", 0))
	var satiety_max: int = maxi(int(entry.get("satiety_max", 0)), 1)
	var full: bool = satiety >= satiety_max
	var key: String = str(entry.get("key", ""))
	var pet_name: String = Utils._o96694261(key, str(entry.get("name", "")))

	_o5a2a3c79 = int(entry.get("id", PetHandler._o45c397c3))

	set_title(tr("PETS_FEED_TITLE") % pet_name)

	icon.texture = Resources.get_item_icon(key + Utils._o963865ed)
	name_label.text = pet_name
	_o25fadf9e.text = ProfilePets._o2118f45e(entry)
	_o25fadf9e.modulate = ProfilePets._o2098451d(entry)


	amount_label.text = ProfilePets._o3c9abba9(entry)
	amount_label.visible = not amount_label.text.is_empty()

	_od35f32e9.update(satiety, satiety_max, false)


	for child in list.get_children():
		list.remove_child(child)
		child.queue_free()

	for food in foods:
		var row: PetFoodRow = row_scene.instantiate() as PetFoodRow
		var tooltip: String = ""

		list.add_child(row)


		if full:
			tooltip = tr("PETS_FULL") % pet_name

		elif int(food.well_fed) > 0:
			tooltip = tr("PETS_WELL_FED_TOOLTIP") % Utils._oae91a6b2(int(food.well_fed))

		row.display(food.key, int(food.count), _o37a9cde0(food), not full, tooltip)
		row._oc889667b.pressed.connect(feed_requested.emit.bind(str(food.key)))

	list.visible = not foods.is_empty()
	_o8a19e3f8.visible = foods.is_empty()





func _o37a9cde0(food: Dictionary) -> String:

	if int(food.well_fed) > 0:
		return tr("PETS_FOOD_FILLS")

	return tr("PETS_FOOD_SATIETY") % int(food.satiety)
