class_name ActionMenu

extends Control













@onready var name_label: Label = $"Container/Name"
@onready var rarity_label: Label = $"Container/Rarity"
@onready var stats_container: ScrollContainer = $"Container/Stats"
@onready var _o7caebbde: GridContainer = $"Container/Stats/Grid"



@onready var _of8fc49fa: MarginContainer = $"Container/Stats/Grid/Attack"
@onready var attack_stats_label: RichTextLabel = $"Container/Stats/Grid/Attack/Text"
@onready var _obaef1bfa: MarginContainer = $"Container/Stats/Grid/Defense"
@onready var _o6ae7abc7: RichTextLabel = $"Container/Stats/Grid/Defense/Text"
@onready var _o64f95c6d: MarginContainer = $"Container/Stats/Grid/Bonuses"
@onready var _oe0a6f3d4: RichTextLabel = $"Container/Stats/Grid/Bonuses/Text"
@onready var _o26f8826b: MarginContainer = $"Container/Stats/Grid/Properties"
@onready var _o0ffeb9e2: RichTextLabel = $"Container/Stats/Grid/Properties/Text"
@onready var _o07045bf8: MarginContainer = $"Container/Stats/Grid/Enchantments"
@onready var _o8f61da7d: RichTextLabel = $"Container/Stats/Grid/Enchantments/Text"
@onready var _o4710edf6: MarginContainer = $"Container/Stats/Grid/Set Bonus"
@onready var set_bonus_label: RichTextLabel = $"Container/Stats/Grid/Set Bonus/Text"
@onready var description_label: RichTextLabel = $"Container/Description"


@onready var buttons: HBoxContainer = $"Container/Buttons"


@onready var requirement_label: Label = $"Container/Requirement"


@onready var _of2a50958: Label = $"Container/Untradeable"


@onready var _oa0b16d1e: Label = $"Container/Broken"







var edible: bool = false
var _o44bd966e: bool = false
var interactable: bool = false
var adventuring: bool = false
var untradeable: bool = false


var broken: bool = false


var _o1afc2d2e: bool = false


var selected_key: String = ""
var selected_index: int = -1
var equipment_type: int = -1
var count = 1
var enchantments: Dictionary = {}


var attack_stats: Dictionary = Utils._o59605080()
var defense_stats: Dictionary = Utils._o59605080()
var bonuses: Dictionary = Utils._o1851f924()
var _o40ec057b: Array = []


var _oeb1ed3c5: int = 0



var amount_action: String = ""


var action_button: PackedScene = preload("res://resources/action_button.tscn")






const _o3102f925: String = "Tooltip"


const _ocff4c740: Dictionary = {
	"bait": "HOOK_BAIT", 
	"summon": "PETS_SUMMON", 
	"wield": "WIELD", 
	TabletConstants._o2b1826c2: "ACTION_STORE"
}


const _o16c80903: String = "inventory:item_use:%s"



const _o6921ea16: String = "inventory:equip:%s"







signal drop_amount_requested(maximum: int)



signal destroy_confirmation_requested(index: int, drop_count: int)





func _ready() -> void :


	stats_container.get_v_scroll_bar().visibility_changed.connect(_ofad79e4c)


func close() -> void :
	hide()

	selected_key = ""
	selected_index = -1


func update(index: int, slot: SlotElement, compare_attack: Dictionary = {}, compare_defense: Dictionary = {}, compare_bonuses: Dictionary = {}) -> void :

	if index == selected_index:
		hide()

		selected_index = -1
		return

	selected_index = index
	count = slot.count

	broken = slot._o89c6edc6()


	if broken:
		name_label.text = tr("ITEM_BROKEN_NAME").replace("{{name}}", slot.display_name)
	elif slot.durability > 0:
		name_label.text = slot.display_name + " (" + str(slot.durability) + "%)"
	else:
		name_label.text = slot.display_name
	rarity_label.text = tr(Modules._o37a56d1b[slot.rarity])



	if enchantments.size() > 0:
		rarity_label.text = tr("ENCHANTED") if slot.rarity == Modules.ItemRarity.Common else tr("ENCHANTED_RARITY") % rarity_label.text

	if slot.rarity in Modules._oe81e8a0e:
		rarity_label.add_theme_color_override("font_color", Modules._oe81e8a0e[slot.rarity])


	if slot.rarity == Modules.ItemRarity.Common and enchantments.size() == 0:
		rarity_label.hide()
	else:
		rarity_label.show()

	var properties_text: String = Utils._o2bd740f4(Utils._o18db31c8(slot.key), slot.key)



	if not Utils._oa8669682(attack_stats, defense_stats, bonuses) and enchantments.is_empty():
		stats_container.hide()

		description_label.show()

		var description_text: String = Utils._o21becd7d(Utils._odcfe439f(slot.key, slot.description)) + _oc45c0d95(slot) + _o5fcab0da(slot) + _o6228af8a(slot) + _oae975245(slot)


		if count > 1:
			description_text += "\n\n" + _oc0d12a77()

		description_label.text = "[center]" + description_text + "[/center]"
	else:
		description_label.hide()

		stats_container.show()


		_of8fc49fa.visible = Utils._oaaa10845(attack_stats)
		_obaef1bfa.visible = Utils._oaaa10845(defense_stats)
		_o64f95c6d.visible = Utils._oaaa10845(bonuses)

		if count > 1:
			properties_text += ("\n" if not properties_text.is_empty() else "") + _oc0d12a77()

		_o26f8826b.visible = not properties_text.is_empty() or not slot.gift.is_empty()
		_o07045bf8.visible = enchantments.size() > 0

		attack_stats_label.text = Utils._o0ec8d398(tr("ATTACK_STATS"), attack_stats, compare_attack)
		_o6ae7abc7.text = Utils._o0ec8d398(tr("DEFENSE_STATS"), defense_stats, compare_defense)
		_oe0a6f3d4.text = Utils._o51bbdcf8(bonuses, compare_bonuses)
		_o0ffeb9e2.text = (properties_text + _oae975245(slot)).strip_edges()
		_o8f61da7d.text = Utils._o43913d66(enchantments, slot.key)


		_o4710edf6.visible = not _o40ec057b.is_empty()
		set_bonus_label.text = Utils._o175d55c9(_o40ec057b)

		fit_stats_grid()




	_of2a50958.visible = slot.untradeable


	_oa0b16d1e.visible = broken and _o44bd966e

	if slot.requirements.skill == -1 and slot.requirements.second_skill == -1:
		requirement_label.text = ""
	else:

		var text: String = tr("ITEM_REQUIREMENT") % [slot.requirements.level, Utils._o830c29c2(slot.requirements.skill)]

		if slot.requirements.second_skill != -1:
			text = tr("ITEM_REQUIREMENT_TWO") % [slot.requirements.level, Utils._o830c29c2(slot.requirements.skill), 
				slot.requirements.second_level, Utils._o830c29c2(slot.requirements.second_skill)]

		requirement_label.text = text


		requirement_label.add_theme_color_override("font_color", Color(Utils._of1a99818(slot.requirements)))


	_o40b744cc()

	show()








func fit_stats_grid() -> void :
	var cells: Array[RichTextLabel] = [attack_stats_label, _o6ae7abc7, _oe0a6f3d4, _o0ffeb9e2, 
		_o8f61da7d, set_bonus_label]

	set_stats_wrap(cells, TextServer.AUTOWRAP_OFF)



	var scroll_bar: VScrollBar = stats_container.get_v_scroll_bar()
	var needed: float = _o7caebbde.get_combined_minimum_size().x

	if scroll_bar.visible:
		needed += scroll_bar.get_combined_minimum_size().x

	if needed > _o81e3eac2():
		set_stats_wrap(cells, TextServer.AUTOWRAP_WORD_SMART)





func set_stats_wrap(cells: Array[RichTextLabel], mode: TextServer.AutowrapMode) -> void :
	for cell in cells:
		cell.autowrap_mode = mode
		cell.update_minimum_size()



func _o81e3eac2() -> float:
	var content: Control = stats_container.get_parent_control()

	return size.x * (content.anchor_right - content.anchor_left) + content.offset_right - content.offset_left


func _ofad79e4c() -> void :
	fit_stats_grid()


func _oc0d12a77() -> String:
	return "[color=#bcb639]" + tr("TOTAL") + ": " + str(count) + "[/color]"








func _oc45c0d95(slot: SlotElement) -> String:
	var stamp: String = Utils._o57b55461(slot.trophy)

	return "" if stamp.is_empty() else "\n\n" + stamp








func _o5fcab0da(slot: SlotElement) -> String:
	var bait: String = Utils._oc8562a19(slot.key, slot.charges)

	return "" if bait.is_empty() else "\n\n" + bait






func _o6228af8a(slot: SlotElement) -> String:
	var perks: String = Utils._oa84e9c36(slot.pet_stamp)

	return "" if perks.is_empty() else "\n\n" + perks





func _oae975245(slot: SlotElement) -> String:
	var line: String = Utils._o97c085d9(slot.gift)

	return "" if line.is_empty() else "\n\n[color=" + Utils._o0b74c7f5 + "]" + line + "[/color]"




func _obb6cc386(type: String) -> ActionButton:
	for child in buttons.get_children():
		var button: ActionButton = child as ActionButton

		if button and button.type == type:
			return button

	return null


func create_button(type: String = "drop_one") -> ActionButton:
	var button: ActionButton = action_button.instantiate() as ActionButton

	button.type = type

	button.pressed.connect(_o0fe3a137.bind(type))

	var label: String = _ocff4c740.get(type, EntityListElement._off630529.get(type, ""))


	if not label.is_empty():
		Tooltip.attach(button, _o3102f925).set_text(label)

	return button



func _o40b744cc() -> void :

	var focused_type: String = _oa1543aa5()


	_oba85e9ac()


	if _o44bd966e and not broken:
		var equip_button: ActionButton = create_button(Modules._oa5ebe96e.Equip)
		var tool: bool = Utils._o67e8aa85(selected_key) != -1


		if tool:
			equip_button.textures = Resources._o31a0d6d3

		buttons.add_child(equip_button)


		if tool:
			add_toolbelt_buttons()


	if edible:
		buttons.add_child(create_button(Modules._oa5ebe96e.Eat))

	if interactable:
		buttons.add_child(create_button(Modules._oa5ebe96e.Interact))


	if StateHub.tablets._o37a72fef(selected_key):
		add_store_button()

		var use_button: ActionButton = _obb6cc386(Modules._oa5ebe96e.Interact)


		if use_button != null:
			Tooltip.attach(use_button, _o3102f925).set_text("TABLETS_TELEPORT")


	if _o1afc2d2e:
		buttons.add_child(create_button(Modules._oa5ebe96e.Bait))


	if _o8b72bffa():
		add_summon_button()
	else:

		buttons.add_child(create_button())


		if count > 1:
			buttons.add_child(create_button(Modules._oa5ebe96e.DropMany))

	_o37bc2b58(focused_type)

	_oc3a08054()



func _oc3a08054() -> void :

	if selected_key.is_empty() or buttons.get_child_count() == 0:
		return

	LessonTargets.register(_o16c80903 % selected_key, buttons.get_child(0) as Control)

	var equip_button: ActionButton = _obb6cc386(Modules._oa5ebe96e.Equip)


	if equip_button != null:
		LessonTargets.register(_o6921ea16 % selected_key, equip_button)


func _oa1543aa5() -> String:
	var focus_owner: Control = get_viewport().gui_get_focus_owner()


	if focus_owner is ActionButton and focus_owner.get_parent() == buttons:
		return (focus_owner as ActionButton).type

	return ""



func add_toolbelt_buttons() -> void :
	var wield_button: ActionButton = create_button(Modules._oa5ebe96e.Wield)

	buttons.add_child(wield_button)

	Tooltip.attach(_obb6cc386(Modules._oa5ebe96e.Equip), _o3102f925).set_text("TOOLBELT_EQUIP")



func add_store_button() -> void :
	var store_button: ActionButton = create_button(TabletConstants._o2b1826c2)

	store_button.textures = Resources._o7298761d

	buttons.add_child(store_button)



func add_summon_button() -> void :
	var summon_button: ActionButton = create_button(Modules._oa5ebe96e.Summon)

	buttons.add_child(summon_button)









func _o37bc2b58(preferred_type: String = "") -> void :
	if not InputDeviceManager._ode4fd6e0() or buttons.get_child_count() == 0:
		return




	var children: Array[Node] = buttons.get_children()
	var button_count: int = children.size()

	for index in button_count:
		var button: ActionButton = children[index] as ActionButton

		button.focus_mode = Control.FOCUS_ALL

		FocusHover.attach(button)





		button.focus_neighbor_left = children[(index - 1 + button_count) % button_count].get_path()
		button.focus_neighbor_right = children[(index + 1) % button_count].get_path()
		button.focus_previous = button.focus_neighbor_left
		button.focus_next = button.focus_neighbor_right
		button.focus_neighbor_top = button.get_path()
		button.focus_neighbor_bottom = button.get_path()

	var landing: ActionButton = _obb6cc386(preferred_type) if not preferred_type.is_empty() else null


	if landing == null:
		landing = buttons.get_child(0) as ActionButton

	landing.grab_focus.call_deferred()


func _oba85e9ac() -> void :
	for child in buttons.get_children():
		buttons.remove_child(child)

		child.queue_free()




func _o0fe3a137(menu_action: String) -> void :

	if menu_action == Modules._oa5ebe96e.DropMany:
		amount_action = ""

		drop_amount_requested.emit(count)

		return


	if menu_action == TabletConstants._o2b1826c2:
		handle_store()

		return



	if menu_action == Modules._oa5ebe96e.Bait:
		UIEvents.hook_bait_requested.emit({"index": selected_index})

		close()

		return


	if Time.get_ticks_msec() - _oeb1ed3c5 < 400:
		return


	if menu_action == Modules._oa5ebe96e.DropOne:

		if _o8b72bffa():
			send_select(selected_index, Modules._oa5ebe96e.Summon)

		elif untradeable:
			destroy_confirmation_requested.emit(selected_index, 1)
			return
		else:
			Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Remove, {
				"type_byte" = Modules.ContainerType.Inventory, 
				"fromIndex_short" = selected_index, 
				"value_int" = 1
			})
	else:
		send_select(selected_index, menu_action)


	hide()

	selected_index = -1


	_oeb1ed3c5 = Time.get_ticks_msec()


func handle_store() -> void :
	if count > 1:
		amount_action = TabletConstants._o2b1826c2

		drop_amount_requested.emit(count)

		return

	_ofdb46ee4(1)




func _ofdb46ee4(store_count: int) -> void :
	store_count = mini(store_count, count)

	if store_count < 1:
		return

	TabletState._oe45ec591(selected_index, store_count)

	if store_count >= count:
		hide()

		selected_index = -1





func send_select(index: int, menu_action: String) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte" = Modules.ContainerType.Inventory, 
		"fromContainer_byte" = Modules.ContainerType.Inventory, 
		"toContainer_byte" = Modules.ContainerType.Inventory, 
		"fromIndex_short" = index, 
		"toIndex_short" = -1, 
		"action_string" = menu_action
	})






func handle_action_drop_many(index: int, drop_count: int) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Remove, {
		"type_byte" = Modules.ContainerType.Inventory, 
		"fromIndex_short" = index, 
		"value_int" = drop_count
	})







func _oc75806db(index: int, stack_count: int) -> void :

	if _o8b72bffa():
		send_select(index, Modules._oa5ebe96e.Summon)

		return


	if not untradeable:
		handle_action_drop_many(index, stack_count)

		return

	destroy_confirmation_requested.emit(index, stack_count)







func _odd194e20(drop_count: int) -> void :

	if drop_count > count:
		drop_count = count


	if amount_action == TabletConstants._o2b1826c2:
		amount_action = ""

		_ofdb46ee4(drop_count)

		return


	if _o8b72bffa():
		send_select(selected_index, Modules._oa5ebe96e.Summon)
		hide()

		selected_index = -1

		return


	if untradeable:
		destroy_confirmation_requested.emit(selected_index, drop_count)
		return


	handle_action_drop_many(selected_index, drop_count)


	if drop_count >= count:
		hide()

		selected_index = -1




func _o8b72bffa() -> bool:
	return Utils._o8b72bffa(selected_key)








func _o6d185216(index: int, drop_count: int) -> void :
	handle_action_drop_many(index, drop_count)
	hide()
	selected_index = -1


func _o99914516() -> String:

	if buttons.get_child_count() == 0:
		return ""

	return buttons.get_child(0).type
