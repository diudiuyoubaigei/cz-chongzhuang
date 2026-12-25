class_name DivinityAltar

extends Menu









@onready var _o03cfe7df: TextureButton = $"Frame/Container/Content/Right/Buttons/Slot"


@onready var select_slot_icon: TextureRect = $"Frame/Container/Content/Right/Buttons/Slot/Icon"
@onready var select_slot_enchantments: HBoxContainer = $"Frame/Container/Content/Right/Buttons/Slot/Enchantments"
@onready var select_amount: Label = $"Frame/Container/Content/Right/Buttons/Amount"


@onready var _of41baf4e: VBoxContainer = $"Frame/Container/Content/Right/Skill Selection"


@onready var _ob61ae324: HBoxContainer = $"Frame/Container/Content/Right/Skill Selection/Skills"


@onready var skill_label: Label = $"Frame/Container/Content/Right/Skill Selection/Selected"






var inventory: ContainerNode


var selected_index: int = -1



var _o0cf314a7: Array = [Modules.Skills.Health, Modules.Skills.Defense, Modules.Skills.Divinity]


var selected_skill: Modules.Skills = Modules.Skills.Divinity


var selected_skill_element: AbilitySlotElement


var ability_slot_element: PackedScene = preload("res://resources/ability_slot_element.tscn")


var _o878055a4: Texture = preload("res://resources/abilities/ability_slot.tres")
var _o552fcf5b: Texture = preload("res://resources/abilities/ability_slot_hover.tres")
var _o6f10c6b3: Texture = preload("res://resources/abilities/ability_slot_pressed.tres")






const _o75045d17: float = 0.25






func _ready() -> void :
	for _0 in _o0cf314a7:
		var _1: AbilitySlotElement = ability_slot_element.instantiate() as AbilitySlotElement


		_ob61ae324.add_child(_1)
		_o3c56c99f(_1, _0)

	_oaac5502e()





func _o3c56c99f(_2: AbilitySlotElement, _3: Modules.Skills) -> void :
	_2.toggle_mode = true
	_2.texture_normal = _o878055a4
	_2.texture_hover = _o552fcf5b
	_2.texture_pressed = _o6f10c6b3


	_2.draggable = false

	if _3 in Resources._o85e94027:
		_2.icon.texture = Resources._o85e94027[_3]


		_2.icon.anchor_left = _o75045d17
		_2.icon.anchor_top = _o75045d17
		_2.icon.anchor_right = 1.0 - _o75045d17
		_2.icon.anchor_bottom = 1.0 - _o75045d17

	if _3 == selected_skill:
		_2.set_pressed_no_signal(true)
		selected_skill_element = _2

	_2.pressed.connect(_o02913d8b.bind(_3, _2))



func update_slot_textures(_4: Modules.ItemRarity = Modules.ItemRarity.Common, _5: String = "") -> void :
	var _6: Dictionary = Resources._oa6534d5c(_4, _5)

	_o03cfe7df.texture_normal = _6.normal
	_o03cfe7df.texture_hover = _6.hover
	_o03cfe7df.texture_pressed = _6.pressed


func _oe80316f6() -> void :
	for _7 in select_slot_enchantments.get_children():
		_7.queue_free()



func handle_select(_8: int) -> void :
	reset_selected_item()

	selected_index = _8


	var _9: SlotElement = inventory.grid.get_child(_8) as SlotElement


	if _9:
		select_slot_icon.texture = _9.icon_texture.texture
		select_amount.text = str(_9.count)

		update_slot_textures(_9.rarity, _9.key)


		for _10 in _9._o92ac9fb9.get_children():
			select_slot_enchantments.add_child(_10.duplicate())


		_9._ofa41f7ba()


func _oce8466ad(_11: ContainerNode) -> void :
	inventory = _11


func open() -> void :

	handle_selected_slot()

	_o832accc2()

	show()



func _o832accc2() -> void :
	var _12: bool = Utils._o821b3e4e()

	_of41baf4e.visible = _12


	if not _12:
		select_skill(Modules.Skills.Divinity)




func select_skill(_13: Modules.Skills) -> void :
	var _14: int = _o0cf314a7.find(_13)

	if _14 == -1:
		return

	_o02913d8b(_13, _ob61ae324.get_child(_14) as AbilitySlotElement)





func _o02913d8b(_15: Modules.Skills, _16: AbilitySlotElement) -> void :
	if selected_skill_element:
		selected_skill_element.set_pressed_no_signal(false)

	selected_skill_element = _16
	_16.set_pressed_no_signal(true)
	selected_skill = _15

	_oaac5502e()


func _oaac5502e() -> void :
	skill_label.text = tr("ALTAR_OFFERING_TO") % [tr(Modules._occbfc01c[selected_skill].to_upper() + "_NAME")]


func close(_17 = null) -> void :
	handle_selected_slot()
	super.close()


func reset_selected_item() -> void :

	if selected_index == -1:
		return

	if inventory:
		var _18: SlotElement = inventory.grid.get_child(selected_index)
		if _18:
			_18.unreserve()


func _ob80d8660(_19: int, _20: int = 1) -> void :
	var _21: SlotElement = inventory.grid.get_child(_19) as SlotElement

	if not _21 or _21.is_empty() or _21.is_locked():
		return

	Network.send(Packets.Divinity, Opcodes.Divinity.Select, {
		"index_byte" = _19
	})


func handle_offer() -> void :

	if selected_index == -1:
		return

	Network.send(Packets.Divinity, Opcodes.Divinity.Confirm, {
		"index_byte" = selected_index, 
		"skill_byte" = selected_skill
	})


	handle_selected_slot()

	hide()



func handle_selected_slot() -> void :
	inventory._oecb4c6db()

	selected_index = -1
	select_slot_icon.texture = null
	select_amount.text = ""
	_oe80316f6()
	update_slot_textures()
