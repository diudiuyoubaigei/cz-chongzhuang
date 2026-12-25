class_name ExperienceLamp

extends Menu








@onready var title: Label = $"Frame/Container/Content/Title"


@onready var skills: GridContainer = $"Frame/Container/Content/Skills"






var selected_skill: Modules.Skills = Modules.Skills.Health


var last_selected_element: AbilitySlotElement


var ability_slot_element: PackedScene = preload("res://resources/ability_slot_element.tscn")


var _o878055a4: Texture = preload("res://resources/abilities/ability_slot.tres")
var _o552fcf5b: Texture = preload("res://resources/abilities/ability_slot_hover.tres")
var _o6f10c6b3: Texture = preload("res://resources/abilities/ability_slot_pressed.tres")


var skill_elements: Dictionary = {}



var built: bool = false






const _o75045d17: float = 0.25






func _oc9f06fa9() -> void :
	for _0 in Modules._occbfc01c:
		if Utils._oae716bb4(_0):
			continue

		var _1: AbilitySlotElement = ability_slot_element.instantiate()

		skills.add_child(_1)
		skill_elements[_0] = _1
		_1.toggle_mode = true



		_1.texture_normal = _o878055a4
		_1.texture_hover = _o552fcf5b
		_1.texture_pressed = _o6f10c6b3
		_1.draggable = false

		if _0 in Resources._o85e94027:
			_1.icon.texture = Resources._o85e94027[_0]


			_1.icon.anchor_left = _o75045d17
			_1.icon.anchor_top = _o75045d17
			_1.icon.anchor_right = 1.0 - _o75045d17
			_1.icon.anchor_bottom = 1.0 - _o75045d17

		if _0 == selected_skill:
			_1.set_pressed_no_signal(true)
			last_selected_element = _1

		_1.pressed.connect(_o4750b076.bind(_0, _1))


func display(_2: Modules.ExpLampType) -> void :
	if not built:
		built = true

		_oc9f06fa9()

	_od26b14f2()

	title.text = tr("SELECT_SKILL_GAIN") if _2 == Modules.ExpLampType.Positive else tr("SELECT_SKILL_LOSS")
	show()



func _od26b14f2() -> void :
	var _3: bool = Utils._o821b3e4e()

	for _4 in skill_elements:
		skill_elements[_4].visible = not (_3 and Utils._o86271237(_4))


	if _3 and Utils._o86271237(selected_skill):
		var _5: Modules.Skills = _oa2d0cfc6()

		_o4750b076(_5, skill_elements[_5])


func _oa2d0cfc6() -> Modules.Skills:
	for _6 in Modules._occbfc01c:

		if _6 in skill_elements and not Utils._o86271237(_6):
			return _6

	return selected_skill


func _o4750b076(_7: Modules.Skills, _8: AbilitySlotElement) -> void :
	if last_selected_element:
		last_selected_element.set_pressed_no_signal(false)

	last_selected_element = _8
	_8.set_pressed_no_signal(true)
	selected_skill = _7


func handle_confirm() -> void :
	Network.send(Packets.ExperienceLamp, -1, {
		"skill_byte" = selected_skill
	})

	hide()
