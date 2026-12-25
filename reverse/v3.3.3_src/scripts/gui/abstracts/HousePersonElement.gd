class_name HousePersonElement

extends Button














@onready var container: HBoxContainer = $"Container"


@onready var _o17ef24e2: TextureRect = $"Container/Role"


@onready var name_label: Label = $"Container/Name"


@onready var tag_label: Label = $"Container/Tag"


@onready var kick_button: TextureButton = $"Container/Kick"






var username: String = ""


var role: String = ""


var owner_view: bool = false


var motion: Tween = null






const _o0abdfb56: String = "owner"
const _o91d62db1: String = "roommate"
const ROLE_VISITOR: String = "visitor"


const _obc8687a3: Dictionary = {
	_o0abdfb56: preload("res://images/interface/icons/owner_crown.png"), 
	_o91d62db1: preload("res://images/interface/icons/roommate.png"), 
	ROLE_VISITOR: preload("res://images/interface/icons/visitor.png")
}


const _oa24633d6: Dictionary = {
	_o0abdfb56: "HOUSING_ROLE_OWNER", 
	_o91d62db1: "HOUSING_ROLE_ROOMMATE", 
	ROLE_VISITOR: ""
}


const _o1490fcfb: String = "HOUSING_ROLE_YOU"


const _o8584c55f: Color = Color(0.961, 0.835, 0.212, 1.0)
const _o2d445c20: Color = Color(0.6, 0.9, 0.6, 1.0)
const _o56c6a070: Color = Color(0.75, 0.75, 0.75, 1.0)


const _o2da3d8f7: float = 16.0
const _o3192ef03: float = 0.22
const _o1e9425c7: float = 0.16


const _oac3ff06f: Color = Color(1.35, 1.35, 1.35, 1)






signal kick_requested(username: String)






func _ready() -> void :
	kick_button.pressed.connect(_o0d815c7e)
	kick_button.mouse_entered.connect(_of13d6eeb.bind(true))
	kick_button.mouse_exited.connect(_of13d6eeb.bind(false))






func update(_0: String, _1: String, _2: String) -> void :
	username = _0
	name_label.text = _1 if not _1.is_empty() else Utils._o8a5fe642(_0)

	_oa0a52ab7(_2)




func _oa0a52ab7(_3: String) -> void :
	role = _3
	_o17ef24e2.texture = _obc8687a3.get(role, _obc8687a3[ROLE_VISITOR])


	if _o1a4064a1():
		tag_label.text = tr(_o1490fcfb)
		tag_label.add_theme_color_override("font_color", _o2d445c20)
	else:
		tag_label.text = tr(str(_oa24633d6.get(role, "")))
		tag_label.add_theme_color_override("font_color", _o8584c55f if role == _o0abdfb56 else _o56c6a070)

	tag_label.visible = not tag_label.text.is_empty()

	_oe54f21c0()




func _of6adfca1(_4: bool) -> void :
	owner_view = _4

	_oe54f21c0()


func _oe54f21c0() -> void :
	kick_button.visible = owner_view and not _o1a4064a1() and role == ROLE_VISITOR


func _o0d815c7e() -> void :
	kick_requested.emit(username)




func _of13d6eeb(_5: bool) -> void :
	kick_button.modulate = _oac3ff06f if _5 else Color.WHITE


func _o1a4064a1() -> bool:
	return username.to_lower() == Modules.USERNAME



func arrive() -> void :
	if Modules.GameSettings.reduced_effects or not is_inside_tree():
		return

	var _6: float = custom_minimum_size.y
	var _7: float = container.offset_left
	var _8: float = container.offset_right

	clip_contents = true
	custom_minimum_size.y = 0.0
	container.modulate.a = 0.0



	container.offset_left = _7 - _o2da3d8f7
	container.offset_right = _8 - _o2da3d8f7

	motion = create_tween().set_parallel().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	motion.tween_property(self, "custom_minimum_size:y", _6, _o3192ef03)
	motion.tween_property(container, "offset_left", _7, _o3192ef03)
	motion.tween_property(container, "offset_right", _8, _o3192ef03)
	motion.tween_property(container, "modulate:a", 1.0, _o3192ef03)
	motion.chain().tween_callback(set_clip_contents.bind(false))


func leave() -> void :
	if motion:
		motion.kill()


	disabled = true

	if Modules.GameSettings.reduced_effects or not is_inside_tree():
		queue_free()
		return

	clip_contents = true

	motion = create_tween().set_parallel().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	motion.tween_property(self, "modulate:a", 0.0, _o1e9425c7)
	motion.tween_property(self, "custom_minimum_size:y", 0.0, _o1e9425c7)
	motion.chain().tween_callback(queue_free)
