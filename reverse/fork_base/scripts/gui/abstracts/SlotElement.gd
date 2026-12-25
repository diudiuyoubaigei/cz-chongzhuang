class_name SlotElement

extends TextureButton









@onready var slot_container: Tooltip = $"Container"


@onready var note_texture: TextureRect = $"Container/Note"


@onready var icon_texture: TextureRect = $"Container/Icon"


@onready var count_label: Label = $"Container/Label"


@onready var _o92ac9fb9: HBoxContainer = $"Container/Enchantments"


@onready var durability_bar: TextureProgressBar = $"Container/Durability"



@onready var untradeable_icon: TextureRect = get_node_or_null("Container/Untradeable") as TextureRect



@onready var broken_tint: ColorRect = get_node_or_null("Container/Broken Tint") as ColorRect
@onready var broken_icon: TextureRect = get_node_or_null("Container/Broken") as TextureRect






@export var keep_name: bool = false


var index: int = -1


var scaling: float = 1


var inventory_index: int = -1


var locked: bool = false


var reserved: bool = false



var reserved_count: int = 0




var key: String = ""


var count: int = -1


var rarity: Modules.ItemRarity = Modules.ItemRarity.Common


var noted: bool = false


var text: String = ""


var durability: int = -1




var tab: int = 0


var edible: bool = false


var _o44bd966e: bool = false


var interactable: bool = false


var charges: int = 0


var adventuring: bool = false


var untradeable: bool = false


var equipment_type: int = -1


var display_name: String = ""


var description: String = ""


var attack_stats: Dictionary = Utils._o59605080()


var defense_stats: Dictionary = Utils._o59605080()


var bonuses: Dictionary = Utils._o1851f924()


var enchantments: Dictionary = {}



var trophy: Dictionary = {}


var pet_stamp: Dictionary = {}



var gift: Dictionary = {}


var _o40ec057b: Array = []


var requirements: Dictionary = Utils._o4da7c365()


var _o82664b57: Vector2 = _od464ca2a


var _o798a4b68: bool = false


var container_type: Modules.ContainerType = Modules.ContainerType.Inventory


var _oc9c2301c: bool = false




var hold_timer: Timer = Timer.new()




var _o60192836: Texture2D = preload("res://images/sprites/noted2.png")


var _o4f8a6baf: PackedScene = preload("res://resources/slot_enchant_element.tscn")


var _o0201fd37: ShaderMaterial = preload("res://shaders/greyscale.tres")


var _oe1f66c8f: Texture2D = preload("res://images/interface/misc/green_bar.png")
var _o0aaed9e4: Texture2D = preload("res://images/interface/misc/yellow_bar.png")
var _oeb8a0573: Texture2D = preload("res://images/interface/misc/red_bar.png")






const _od464ca2a: Vector2 = Vector2(16, 16)


const _oe6c8aab6: float = 0.4






signal lock_toggled(bool)


signal drag_position(container_type: Modules.ContainerType)


signal drag_and_drop(from: Variant, to: int, from_container: Modules.ContainerType, to_container: Modules.ContainerType)






func _ready() -> void :
	add_child(hold_timer)
	hold_timer.one_shot = true
	hold_timer.timeout.connect(_o1e4c49e0)

	if not keep_name:
		name = str(container_type) + str(index)

	_o93e6121e()



	_o42fc4943()

	icon_texture.texture = null
	count_label.text = ""
	note_texture.hide()


	focus_entered.connect(handle_focus_entered)
	focus_exited.connect(_oe5f7372d)







func handle_focus_entered() -> void :
	if slot_container:
		slot_container.display_from_focus(self)


func _oe5f7372d() -> void :
	if slot_container:
		slot_container.dismiss()


func _o4dba87a2(carrying: bool) -> void :
	modulate.a = _oe6c8aab6 if carrying else 1.0




func _o97031f06(status: bool) -> void :
	icon_texture.material = _o0201fd37 if status else null


func _o68835b94(new_key: String = "", new_count: int = -1, new_enchantments: Dictionary = {}, noted_state = false, locked_state = false, trophy_stamp: Dictionary = {}, bait_charges: int = 0, pet_perks: Dictionary = {}, gift_stamp: Dictionary = {}) -> void :
	unreserve()

	key = new_key
	count = new_count
	enchantments = new_enchantments
	noted = noted_state
	locked = locked_state
	trophy = trophy_stamp
	charges = bait_charges
	pet_stamp = pet_perks
	gift = gift_stamp

	text = ""


	if count >= 1000:
		text += "\n" + tr("TOTAL") + ": " + str(count)

	if not enchantments.is_empty():
		text += Utils._o9d91f2ae(enchantments, key)

	_o96770834()
	update()


func _o96770834() -> void :
	var item_definition: Dictionary = Utils._o18db31c8(key)

	rarity = item_definition.rarity if "rarity" in item_definition else Modules.ItemRarity.Common
	edible = item_definition.edible if "edible" in item_definition else false
	_o44bd966e = true if "equipmentType" in item_definition else false
	interactable = item_definition.interactable if "interactable" in item_definition else false
	adventuring = item_definition.adventuring if "adventuring" in item_definition else false
	untradeable = item_definition.untradeable if "untradeable" in item_definition else false
	equipment_type = int(item_definition.equipmentType) if "equipmentType" in item_definition else -1
	display_name = item_definition.name if "name" in item_definition else ""
	description = item_definition.description if "description" in item_definition else ""
	attack_stats = item_definition.attackStats if "attackStats" in item_definition else Utils._o59605080()
	defense_stats = item_definition.defenseStats if "defenseStats" in item_definition else Utils._o59605080()
	bonuses = item_definition.bonuses if "bonuses" in item_definition else Utils._o1851f924()
	_o40ec057b = Utils._oa8a8eaf8(key)
	requirements = Utils._o1e91d186(item_definition.requirements) if "requirements" in item_definition else Utils._o4da7c365()




	if noted:
		var base_name: String = display_name



		display_name = tr("misc:NOTED_NAME").replace("{{name}}", base_name)
		description = tr("misc:NOTED_ITEM").replace("{{name}}", base_name)

	text = display_name + text


	var untradeable_text: String = Utils._oeb14d728(key)

	if not untradeable_text.is_empty():
		text += "\n" + untradeable_text

	var stamp_text: String = Utils._oa84e9c36(pet_stamp)


	if not stamp_text.is_empty():
		text += "\n" + stamp_text

	var gift_text: String = Utils._o97c085d9(gift)


	if not gift_text.is_empty():
		text += "\n" + gift_text

	_o93e6121e()


func _o37e51998(info: Dictionary = {}) -> void :
	durability = info.durability if "durability" in info else -1
	tab = info.tab if "tab" in info else 0
	inventory_index = info.inventory_index if "inventory_index" in info else -1

	_o2b5a44c7()


func _oe2e7f680(slot: SlotElement) -> void :
	index = slot.index
	container_type = slot.container_type
	key = slot.key
	count = slot.count
	charges = slot.charges
	pet_stamp = slot.pet_stamp
	gift = slot.gift
	rarity = slot.rarity
	noted = slot.noted
	text = slot.text
	tab = slot.tab
	edible = slot.edible
	_o44bd966e = slot._o44bd966e
	interactable = slot.interactable
	adventuring = slot.adventuring
	equipment_type = slot.equipment_type
	display_name = slot.display_name
	description = slot.description
	attack_stats = slot.attack_stats
	defense_stats = slot.defense_stats
	bonuses = slot.bonuses
	locked = slot.locked
	enchantments = slot.enchantments
	_o40ec057b = slot._o40ec057b
	untradeable = slot.untradeable
	durability = slot.durability

	update()
	_o2b5a44c7()


func update() -> void :
	update_slot_textures()
	_o1f151afe()
	_o93e6121e()
	_o42fc4943()
	update_note_and_icon()
	update_visibility()
	_o62d2c125()
	_o6327f10b()

	if container_type == Modules.ContainerType.Inventory:
		toggle_lock_checkbox(Modules.GameSettings.slot_locking)
		_o98a42960(locked and Modules.GameSettings.slot_locking)


func update_slot_textures():
	var textures: Dictionary = Resources._oa6534d5c(rarity, key)

	texture_normal = textures.normal
	texture_hover = textures.hover
	texture_pressed = textures.pressed





	if texture_focused:
		texture_focused = texture_hover


func _o1f151afe():
	var remaining: int = _obcafe21a()

	if remaining > 1:

		var condensed: bool = Modules.GameSettings.font_size >= 2
		count_label.text = Utils._o1d4231fd(remaining, condensed)
		_odd343852()
	elif charges > 0:


		count_label.text = str(charges)
		_odd343852()
	else:
		count_label.text = ""


func _odd343852():
	var remaining: int = _obcafe21a()

	if remaining > 9999999:
		count_label.add_theme_color_override("font_color", Color("#38ffac"))
	elif remaining > 999999:
		count_label.add_theme_color_override("font_color", Color("#ffac38"))
	else:
		count_label.add_theme_color_override("font_color", Color("#bcb639"))






func _o6327f10b() -> void :


	if key == "":
		slot_container.set_text("")
		return

	if container_type == Modules.ContainerType.Bank:
		text += _o3f2c79a0()



		var worn: Dictionary = StateHub.equipment._o43968dbb(equipment_type) if equipment_type >= 0 else {}

		if Utils._oaaa10845(attack_stats):
			text += "\n\n" + Utils._o0ec8d398(tr("ATTACK_STATS"), attack_stats, worn.get("attack_stats", {}))

		if Utils._oaaa10845(defense_stats):
			text += "\n\n" + Utils._o0ec8d398(tr("DEFENSE_STATS"), defense_stats, worn.get("defense_stats", {}))

		if Utils._oaaa10845(bonuses):
			text += "\n\n" + Utils._o51bbdcf8(bonuses, worn.get("bonuses", {}))


		var properties: String = Utils._o2bd740f4(Utils._o18db31c8(key), key)

		if not properties.is_empty():
			text += "\n\n" + properties

		if not enchantments.is_empty():
			text += "\n\n" + Utils._o43913d66(enchantments, key).strip_edges()

		var set_bonus: String = Utils._o175d55c9(_o40ec057b)

		if not set_bonus.is_empty():
			text += "\n\n" + set_bonus
	elif container_type == Modules.ContainerType.Inventory:
		slot_container.set_text("")
		return

	slot_container.centre_text = not text.contains("\n")
	slot_container.set_text(text.strip_edges())





func _o3f2c79a0() -> String:
	var text_lines: String = ""

	text_lines += _oa9997451(requirements.skill, requirements.level)
	text_lines += _oa9997451(requirements.second_skill, requirements.second_level)

	return "" if text_lines.is_empty() else "\n" + text_lines





func _oa9997451(skill: int, level: int) -> String:
	if skill < 0 or skill >= Modules.Skills.size():
		return ""

	var colour: String = Utils._o48767fa7(skill, level)
	var skill_name: String = tr(str(Modules.Skills.keys()[skill]).to_upper() + "_NAME")

	return "\n[color=" + colour + "]" + tr("REQUIRES_LEVEL") % [skill_name, level] + "[/color]"


func _o93e6121e():
	for enchantment in _o92ac9fb9.get_children():
		enchantment.queue_free()

	if enchantments.size() > 0:
		for id in enchantments:
			var enchantment = enchantments[id]
			var level = enchantment.level if "level" in enchantment else 0

			_o157185a4(int(id), level)


func _o157185a4(id: int, level: int) -> void :
	if not EnchantData._o7b35eb6e(id):
		return Log.warning("Could not find enchantment with ID: " + str(id), "Slot")

	var enchant_element: SlotEnchantElement = _o4f8a6baf.instantiate()

	_o92ac9fb9.add_child(enchant_element)
	enchant_element.update(id, level)


func _o42fc4943() -> void :
	if untradeable_icon:
		untradeable_icon.visible = key != "" and untradeable


func update_note_and_icon():
	note_texture.visible = noted
	icon_texture.size = _od464ca2a if noted else _o82664b57


func update_visibility():
	if _o798a4b68:
		visible = key != ""


func _o20bf80b6(state: bool) -> void :
	toggle_lock_state(state)
	lock_toggled.emit(state)


func _o2b5a44c7(percentage: int = durability) -> void :
	durability_bar.visible = percentage > 0
	durability_bar.value = percentage

	_o75fc57a5(key != "" and percentage == 0)

	if percentage <= 45:
		durability_bar.texture_progress = _oeb8a0573
	elif percentage <= 75:
		durability_bar.texture_progress = _o0aaed9e4
	elif percentage <= 100:
		durability_bar.texture_progress = _oe1f66c8f




func _o75fc57a5(broken: bool) -> void :

	if broken_tint:
		broken_tint.visible = broken

	if broken_icon:
		broken_icon.visible = broken


	if not locked:
		icon_texture.material = _o0201fd37 if broken else null


func _o62d2c125():
	if key == "":
		icon_texture.texture = null
		count_label.text = ""
	else:
		icon_texture.texture = Resources.get_item_icon(key, count)

	icon_texture.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE)





func is_slot_element() -> bool:
	return true


func _o89c6edc6() -> bool:
	return key != "" and durability == 0


func is_empty() -> bool:
	return icon_texture.texture == null


func is_locked() -> bool:
	if not Modules.GameSettings.slot_locking:
		return false

	return locked




func _o1e4c49e0() -> void :
	mouse_filter = Control.MOUSE_FILTER_STOP





func _o9c1c6209(data: Variant) -> bool:
	var source: int = data.get("from_container", -1)

	return source == Modules.ContainerType.Spell\
	or source == Modules.ContainerType.Ability\
	or source == Modules.ContainerType.Divinity




func toggle_lock_checkbox(status: bool) -> void :
	$"Container/Locked".visible = false if key == "" or not Modules.GameSettings.slot_locking else status


func toggle_lock_state(status: bool) -> void :
	locked = status and not is_empty()

	_o98a42960(locked)



func _o98a42960(status: bool) -> void :
	if is_empty():
		status = false

	$"Container/Locked".set_pressed_no_signal(status)

	if status:
		modulate = Color(1, 1, 1, 0.5)
		icon_texture.material = _o0201fd37
	else:
		modulate = Color(1, 1, 1, 1)
		icon_texture.material = _o0201fd37 if _o89c6edc6() else null
		slot_container.modulate = Color(0.5, 0.5, 0.5, 0.5) if _o8f62534e() else Color(1, 1, 1, 1)



func _obcafe21a() -> int:
	return count - reserved_count


func _o8f62534e() -> bool:
	return reserved and reserved_count == 0







func _ofa41f7ba(amount: int = 0) -> void :
	reserved = true
	reserved_count = amount if amount > 0 and amount < count else 0

	_o1f151afe()

	if locked:
		return

	slot_container.modulate = Color(0.5, 0.5, 0.5, 0.5) if reserved_count == 0 else Color(1, 1, 1, 1)


func unreserve() -> void :
	reserved = false
	reserved_count = 0

	_o1f151afe()

	if locked:
		return

	slot_container.modulate = Color(1, 1, 1, 1)


func handle_locked_toggled(toggled_on: bool) -> void :
	if not _oc9c2301c:
		lock_toggled.emit(toggled_on)
		return


	$"Container/Locked".set_pressed_no_signal( not toggled_on)

	toggle_lock_state(toggled_on)

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.SlotLock, {
		"fromIndex_short" = index
	})




func _get_drag_data(_at_position: Vector2) -> Variant:
	if Finger._o11ffa47b() and not hold_timer.is_stopped():
		return null

	if is_empty():
		return null

	if locked:
		return null

	var control: Control = Control.new()

	control.scale = Vector2(scaling, scaling)
	control.modulate.a = 0.75
	control.z_index = 2

	slot_container.close()

	control.add_child(slot_container.duplicate(0))
	set_drag_preview(control)

	slot_container.close()

	return {
		from = index, 
		from_container = container_type
	}






func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	drag_position.emit(container_type)

	if not "from" in data:
		return false

	if _o9c1c6209(data):
		return container_type == Modules.ContainerType.Hotbar

	return true


func _drop_data(_at_position: Vector2, data: Variant) -> void :
	slot_container.close()
	drag_and_drop.emit(data.from, index, data.from_container, container_type)
