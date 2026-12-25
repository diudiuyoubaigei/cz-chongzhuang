class_name Crafting

extends ListInterface



















@onready var _o388eb121: TextureRect = $"Frame/Container/Header/Elements/Skill Icon"


@onready var skill_label: Label = $"Frame/Container/Header/Elements/Skill Level"


@onready var experience_label: Label = $"Frame/Container/Header/Elements/Experience"


@onready var _o48370570: HBoxContainer = $"Frame/Container/Header/Elements/Skill Gains"




@onready var _o09949a5b: VBoxContainer = $"Frame/Container/Content/Categories/Scroll/List"




@onready var _o9d4729a5: HBoxContainer = $"Frame/Container/Content/Recipe Pane/Quantity Buttons"




@onready var result_icon: TextureRect = $"Frame/Container/Content/Detail Frame/Detail Inner/Result/Item/Icon"


@onready var _oa2cd6193: Label = $"Frame/Container/Content/Detail Frame/Detail Inner/Result/Name"


@onready var _o769b0a4c: Label = $"Frame/Container/Content/Detail Frame/Detail Inner/Result/Item/Result Amount"


@onready var _o4e72adfb: VBoxContainer = $"Frame/Container/Content/Detail Frame/Detail Inner/Scroll/Requirements"


@onready var _o5c5578c1: Button = $"Frame/Container/Content/Detail Frame/Detail Inner/Accept"


@onready var recipe_scroll: ScrollContainer = $"Frame/Container/Content/Recipe Pane/Recipes/Scroll"


@onready var _o2efe725a: HBoxContainer = $"Frame/Container/Content/Detail Frame/Detail Inner/Lectern"
@onready var lectern_toggle: Checkmark = $"Frame/Container/Content/Detail Frame/Detail Inner/Lectern/CheckBox"






var selected_node: CraftingSlotElement = null


var selected_item: String = ""


var selected_count: int = 1


var skill_type: Modules.Skills


var _o9921f526: int = 1


var _oa7591109: int = 1


var crafting_type: Modules.Skills


var _o8790963e: Dictionary = {}


var categories: Array = []


var progress_tween: Tween


var last_category: Button


var _o00415913: String = ""



var asked_key: String = ""
var asked_count: int = 1


var _o8cf72cb9: int = 1


var picked: bool = false


var _o270614b0: PackedScene = preload("res://resources/crafting/crafting_requirement_element.tscn")


var _o8197b499: PackedScene = preload("res://resources/teleport_element.tscn")






const _odcee2bc9: String = "crafting:recipe"


const _ofd5a529b: String = "crafting:confirm"


const _oa230dd18: String = "crafting:quantity"


const _o329942e7: String = "interface:crafting_picked"


const _od90f0e15: String = "interface:crafting_one"


const _o5677aa18: String = "crafting:crafted"


const _ob55520eb: String = "crafting:count"


const _ocec49276: String = "crafting:quest_recipe"



const _obe0ecbe1: Array[Enums.QuestStageTask] = [
	Enums.QuestStageTask.Cooking, Enums.QuestStageTask.Smelting, Enums.QuestStageTask.Smithing, 
	Enums.QuestStageTask.Crafting, Enums.QuestStageTask.Chiseling, Enums.QuestStageTask.Fletching, 
	Enums.QuestStageTask.Milling, Enums.QuestStageTask.Alchemy
]







func _ready() -> void :
	list_container = $"Frame/Container/Content/Recipe Pane/Recipes/Scroll/Items"
	row_scene = preload("res://resources/crafting/crafting_slot_element.tscn")
	queue_loading = true

	super._ready()

	_o1ca9bd65()




func _o1ca9bd65() -> void :
	LessonTargets.register(_odcee2bc9, recipe_scroll)
	LessonTargets.register(_ofd5a529b, _o5c5578c1)
	LessonTargets.register(_oa230dd18, _o9d4729a5)
	LessonTargets._o28395965(_o329942e7, _o09166752)
	LessonTargets._o28395965(_od90f0e15, _o82c6a188)




func _o09166752() -> bool:

	if not asked_key.is_empty():
		return picked and selected_item == asked_key

	return picked and not selected_item.is_empty()



func _o82c6a188() -> bool:

	if asked_key.is_empty():
		return true


	if selected_item != asked_key:
		return false

	return ceili(float(asked_count) / maxi(_o8cf72cb9, 1)) <= 1



func _o22449625() -> String:
	asked_count = 1

	for quest_key in StateHub.quest_stages.stages:
		for objective in StateHub.quest_stages._o6b9b2f68(quest_key, "objectives", []):

			if not int((objective as Dictionary).get("task", 0)) in _obe0ecbe1:
				continue

			for key in (objective as Dictionary).get("keys", []):

				if rows_by_key.has(str(key)):
					asked_count = int((objective as Dictionary).get("count", 1))

					return str(key)

	return ""



func _obcc9fdf9() -> void :
	asked_key = _o22449625()

	var row: Control = _o7e45072e(asked_key) as Control


	LessonTargets.register(_odcee2bc9, row if row != null else recipe_scroll)


	if row != null:
		recipe_scroll.ensure_control_visible(row)

		StateHub.lessons.report(_ocec49276)


func display(type: Modules.Skills, previews: Array) -> void :
	show()


	picked = false

	if type == crafting_type:
		update_level_requirement()


		_obcc9fdf9()
		_o9ebf2bdb()

		return

	_o3b8e41ec()
	_o86b2c9c4()

	asked_key = ""



	crafting_type = type
	skill_type = type
	_o5c5578c1.text = Utils._oef90e7e2(type)


	_o2efe725a.visible = type == Modules.Skills.Magic


	experience_label.text = ""
	experience_label.hide()



	clear()

	var items: Array = []

	for preview in previews:
		items.append({"key": str(preview.key), "level": preview.level, "category": preview.category})

	set_items(items)





func handle_lectern_toggled(toggled_on: bool) -> void :
	lectern_toggle.set_pressed_no_signal( not toggled_on)
	lectern_toggle.refresh_texture()

	Network.send(Packets.Settings, Opcodes.Settings.LecternToMap)


func create_category(category: String) -> void :
	var element: TeleportElement = _o8197b499.instantiate()

	_o09949a5b.add_child(element)
	element._o7bf6b2bd(category)
	element.toggle_mode = true
	element.pressed.connect(_o0387ac3b.bind(category, element))

	categories.append(category)


	if category == "All":
		last_category = element
		_o00415913 = "All"
		element.set_pressed_no_signal(true)



func _o7f317cad() -> Modules.Skills:
	if skill_type == Modules.Skills.Magic and Utils._o821b3e4e():
		return Modules.Skills.Crafting

	return Utils._ofcda6cf5(skill_type)


func _oa8b71f8f(requirements: Array, level: int) -> void :
	for child in _o4e72adfb.get_children():
		child.queue_free()

	var display_skill: Modules.Skills = _o7f317cad()

	_o388eb121.texture = Resources._o85e94027[display_skill]
	skill_label.text = tr("CRAFTING_SKILL_LEVEL") % [level, Utils._o830c29c2(display_skill)]


	skill_label.add_theme_color_override("font_color", Color(Utils._o48767fa7(display_skill, level)))


	_o388eb121.show()
	skill_label.show()

	for requirement in requirements:
		var slot: CraftingSlotElement = _o270614b0.instantiate() as CraftingSlotElement

		_o4e72adfb.add_child(slot)
		slot.update(requirement.key)

		var item_definition: Dictionary = Utils._o18db31c8(requirement.key)

		slot.set_item_name(item_definition.name)
		slot.set_amount(requirement.count)






func _o1f8c2157(skills: Array) -> void :
	for child in _o48370570.get_children():
		child.queue_free()

	_o48370570.visible = not skills.is_empty()

	for entry in skills:

		if Utils._o821b3e4e() and Utils._o86271237(int(entry.skill)):
			continue

		var gain: String = tr("EXPERIENCE_GAIN") % [int(entry.experience)]

		if int(entry.skill) == _o7f317cad():
			experience_label.text = gain
			experience_label.show()
			continue

		var icon: TextureRect = _o388eb121.duplicate() as TextureRect

		icon.texture = Resources._o85e94027[int(entry.skill)]
		icon.show()
		_o48370570.add_child(icon)

		var label: Label = experience_label.duplicate() as Label

		label.custom_minimum_size = Vector2.ZERO
		label.text = gain
		label.show()
		_o48370570.add_child(label)


func update_level_requirement() -> void :
	if _oa7591109 == _o9921f526:
		return

	_oa7591109 = _o9921f526

	for child in list_container.get_children():
		child._o4bd221c7(child.level > _o9921f526)




func populate_row(row: Node, data: Dictionary) -> void :
	var slot: CraftingSlotElement = row as CraftingSlotElement

	slot.update(data.key)

	var item_definition: Dictionary = Utils._o18db31c8(data.key)

	slot.set_item_name(item_definition.name)
	slot.level = int(data.level)

	if slot.level > _o9921f526:
		slot._o4bd221c7(true)


	var category = data.category.capitalize() if not data.category.is_empty() else "Misc"

	slot.category = category

	if not categories.has(category):
		create_category(category)

	slot.visible = true if _o00415913 == "All" else _o00415913 == category



func _o4ad0108a(row_key: String) -> void :
	var slot: CraftingSlotElement = _o7e45072e(row_key) as CraftingSlotElement

	if slot:
		picked = true

		_of3cff5f3(slot, row_key)


		slot.set_pressed_no_signal(true)



func finish_reconcile() -> void :
	super.finish_reconcile()

	_obcc9fdf9()
	_o9ebf2bdb()


func _o9ebf2bdb() -> void :
	var key: String = _o9e18c6f7()
	var slot: CraftingSlotElement = _o7e45072e(key) as CraftingSlotElement

	if slot == null or slot == selected_node:
		return

	_of3cff5f3(slot, key)
	slot.set_pressed_no_signal(true)





func _o9e18c6f7() -> String:
	if has_key(asked_key):
		return asked_key

	var last: String = str(_o8790963e.get(crafting_type, ""))

	if has_key(last):
		return last

	return "" if rows_by_key.is_empty() else str(rows_by_key.keys()[0])


func _o728f6447() -> void :
	for child in _o9d4729a5.get_children():
		(child as TextureButton).set_pressed_no_signal(false)


func handle_select(info: Dictionary) -> void :
	selected_item = info.key

	_oa8b71f8f(info.requirements, info.level)



	if "experience" in info and _o7f317cad() == Utils._ofcda6cf5(skill_type):
		experience_label.text = tr("EXPERIENCE_GAIN") % [int(info.experience)]
		experience_label.show()
	else:
		experience_label.text = ""
		experience_label.hide()

	_o1f8c2157(info.get("skills", []))

	result_icon.texture = Resources.get_item_icon(info.key)

	var item_definition: Dictionary = Utils._o18db31c8(info.key)

	_oa2cd6193.text = item_definition.name
	_o769b0a4c.text = "x" + str(info.result) if info.result > 1 else ""
	_o8cf72cb9 = int(info.result)
	_o8790963e[crafting_type] = info.key



func handle_quantity(button_index: int = 0, amount: int = 1) -> void :
	selected_count = amount


	if amount > 1:
		StateHub.lessons.report(_ob55520eb)

	_o728f6447()

	var button = _o9d4729a5.get_child(button_index)

	if button:
		(button as TextureButton).set_pressed_no_signal(true)


func _of3cff5f3(slot: CraftingSlotElement, key: String) -> void :

	if not has_key(key):
		return

	if selected_node and is_instance_valid(selected_node):
		selected_node.set_pressed_no_signal(false)

	selected_node = slot

	Network.send(Packets.Crafting, Opcodes.Crafting.Select, {
		"key_string" = key
	})


func handle_confirm() -> void :
	StateHub.lessons.report(_o5677aa18)

	hide()

	Network.send(Packets.Crafting, Opcodes.Crafting.Craft, {
		"key_string" = selected_item, 
		"count_short" = selected_count
	})


func _o0387ac3b(category: String, element: Button) -> void :
	if last_category:
		last_category.set_pressed_no_signal(false)

	last_category = element
	_o00415913 = category

	for child in list_container.get_children():
		var slot = child as CraftingSlotElement

		if category == "All":
			slot.visible = true
		else:
			slot.visible = slot.category == category


func _o86b2c9c4() -> void :
	categories = []

	for child in _o09949a5b.get_children():
		child.queue_free()

	create_category("All")


func _o3b8e41ec() -> void :
	result_icon.texture = null
	_oa2cd6193.text = ""
	_o769b0a4c.text = ""
	_o388eb121.texture = null
	skill_label.text = ""


	_o388eb121.hide()
	skill_label.hide()
	_o48370570.hide()

	for child in _o4e72adfb.get_children():
		child.queue_free()
