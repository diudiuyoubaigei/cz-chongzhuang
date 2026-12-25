class_name EquipmentDisplay

extends Control































var _o4f8a6baf: PackedScene = preload("res://resources/slot_enchant_element.tscn")


var _o29e71839: Texture2D = preload("res://images/interface/misc/green_bar.png")
var _o2cc56536: Texture2D = preload("res://images/interface/misc/yellow_bar.png")
var _o37c66b45: Texture2D = preload("res://images/interface/misc/red_bar.png")


var _o0201fd37: ShaderMaterial = preload("res://shaders/greyscale.tres")






const _o9ae43890: int = 45


const _ob17fb443: int = 75


const _o4209d053: Color = Color(1.0, 0.45, 0.45, 1.0)











func _o39b89ba1(slot: Control, key: String) -> void :
	var icon: TextureRect = slot.get_node_or_null("Icon") as TextureRect

	if not icon:
		return

	icon.texture = Resources.get_item_icon(key) if key != "" else null










func _o2b5a44c7(slot: Control, percentage: int, has_item: bool = true) -> void :
	var icon: TextureRect = slot.get_node_or_null("Icon") as TextureRect


	if icon:
		var broken: bool = has_item and percentage == 0

		icon.material = _o0201fd37 if broken else null
		icon.modulate = _o4209d053 if broken else Color.WHITE

	var bar: TextureProgressBar = slot.get_node_or_null("Durability") as TextureProgressBar


	if not bar:
		return

	bar.visible = percentage > 0
	bar.value = percentage

	if percentage <= _o9ae43890:
		bar.texture_progress = _o37c66b45
	elif percentage <= _ob17fb443:
		bar.texture_progress = _o2cc56536
	else:
		bar.texture_progress = _o29e71839








func _o93e6121e(slot: Control, enchantments: Dictionary) -> void :
	var container: Control = slot.get_node_or_null("Enchantments") as Control

	if not container:
		return

	for icon in container.get_children():
		icon.queue_free()

	for id in enchantments:
		var enchantment = enchantments[id]
		var level: int = enchantment.level if "level" in enchantment else 0

		_o157185a4(container, int(id), level)







func _o157185a4(container: Control, id: int, level: int) -> void :
	if not EnchantData._o7b35eb6e(id):
		return Log.warning("EquipmentDisplay: could not find enchantment with id " + str(id), "Equipment")

	var icon: SlotEnchantElement = _o4f8a6baf.instantiate()

	container.add_child(icon)
	icon.update(id, level)
