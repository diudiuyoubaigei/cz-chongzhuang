class_name EnchanterSlot

extends TextureButton










@onready var container: Tooltip = $"Container"


@onready var icon: TextureRect = $"Container/Icon"


@onready var count_label: Label = $"Container/Count"


@onready var badges: HBoxContainer = $"Container/Enchantments"






var key: String = ""


var _o82805ee6: PackedScene = preload("res://resources/slot_enchant_element.tscn")






func _ready() -> void :
	clear()




func display(slot: Dictionary) -> void :
	key = str(slot.get("key", ""))


	if key.is_empty():
		return clear()

	var count: int = int(slot.get("count", 1))
	var definition: Dictionary = Utils._o18db31c8(key)
	var enchantments: Dictionary = slot.get("enchantments", {})

	icon.texture = Resources.get_item_icon(key, count)
	count_label.text = Utils._o1d4231fd(count) if count > 1 else ""

	_o81a64458(int(definition.get("rarity", Modules.ItemRarity.Common)))
	_o0c00eca3(enchantments)

	var text: String = str(definition.get("name", key)) + Utils._o9d91f2ae(enchantments, key)

	container.centre_text = not text.contains("\n")
	container.set_text(text)


func clear() -> void :
	key = ""
	icon.texture = null
	count_label.text = ""

	_o81a64458(Modules.ItemRarity.Common)
	_o0c00eca3({})

	container.set_text("")


func is_empty() -> bool:
	return key.is_empty()




func _o81a64458(rarity: int) -> void :
	var textures: Dictionary = Resources._oa6534d5c(rarity, key)

	texture_normal = textures.normal
	texture_hover = textures.hover
	texture_pressed = textures.pressed
	texture_focused = textures.hover




func _o0c00eca3(enchantments: Dictionary) -> void :
	for child in badges.get_children():
		badges.remove_child(child)
		child.queue_free()

	for id in EnchantData._o93a5fe67(enchantments):
		var badge: SlotEnchantElement = _o82805ee6.instantiate()

		badges.add_child(badge)
		badge.update(id, EnchantData._ocb2bb598(EnchantData.get_entry(enchantments, id)))
