class_name Joystick

extends Sprite2D











@onready var touch: TouchScreenButton = $"TouchScreenButton"






@export var input_up: String = "up"


@export var input_down: String = "down"


@export var input_left: String = "left"


@export var input_right: String = "right"



@export_range(0, 1) var deadzone: float = 0.2


@export var zero_at_touch: bool = true




@export var activation_area: Control






@export var interaction_margin: float = 16.0



@export_range(0, 1) var idle_opacity: float = 0.4
@export_range(0, 1) var active_opacity: float = 1.0


var radius: Vector2 = Vector2(16, 16)



var _o9b008cac: int = 20


var ongoing_drag: int = -1


var _o7893eb0b: int = 20


var threshold: int = 16


var is_pressed = false


var _o874c5f5d: Vector2 = Vector2.ZERO



var input_enabled: bool = false







const _o802c28b3: int = -2


const _oa2b68fc6: float = 8.0



const _od0be343c: float = 0.004






func _ready() -> void :
	touch.position = Vector2.ZERO - radius
	_o874c5f5d = position

	_o3a8261b4()




func _o3a8261b4() -> void :
	input_enabled = is_visible_in_tree() and Modules.GameSettings.virtual_joystick


func reset_drag() -> void :
	ongoing_drag = -1
	is_pressed = false
	position = _o874c5f5d
	touch.position = Vector2.ZERO - radius


	set_physics_process(true)

	_ob52e92c5(Vector2.ZERO)
	handle_release()


func _o0ad46775() -> Vector2:
	return touch.position + radius


func get_value() -> Vector2:
	if _o0ad46775().length() > threshold:
		return _o0ad46775().normalized()

	return Vector2.ZERO






func get_analog_value() -> Vector2:
	const _0: float = 0.1
	var _1: Vector2 = _o0ad46775()
	var _2: float = minf(_1.length() / float(_o9b008cac), 1.0)

	if _2 < _0:
		return Vector2.ZERO



	var _3: float = (_2 - _0) / (1.0 - _0)
	return _1.normalized() * _3




func is_active() -> bool:
	return ongoing_drag != -1



func get_active_touch_index() -> int:
	return ongoing_drag


func handle_release() -> void :
	Input.action_release(input_up)
	Input.action_release(input_down)
	Input.action_release(input_left)
	Input.action_release(input_right)


func _ob52e92c5(_4: Vector2) -> void :


	if _4.x > deadzone:
		Input.action_release(input_left)
		Input.action_press(input_right)
	elif _4.x < - deadzone:
		Input.action_release(input_right)
		Input.action_press(input_left)
	else:
		Input.action_release(input_left)
		Input.action_release(input_right)

	if _4.y > deadzone:
		Input.action_release(input_up)
		Input.action_press(input_down)
	elif _4.y < - deadzone:
		Input.action_release(input_down)
		Input.action_press(input_up)
	else:
		Input.action_release(input_up)
		Input.action_release(input_down)




func update_joystick(_5: Vector2) -> void :
	var _6: float = _o9b008cac * global_scale.x
	var _7: Vector2 = _5 - global_position


	if _7.length() > _6:
		_7 = _7.normalized() * _6


	touch.global_position = (global_position + _7) - radius * global_scale

	_ob52e92c5(_o0ad46775().normalized() * minf(_o0ad46775().length() / float(_o9b008cac), 1.0))



func _od43f8396() -> Rect2:
	if is_instance_valid(activation_area):
		return activation_area.get_global_rect()

	var _8: Node = get_parent()

	if _8 is Control:
		return (_8 as Control).get_global_rect()

	return Rect2()



func _o732f65e2(_9: Vector2) -> bool:
	var _10: Rect2 = _od43f8396()

	if _10.has_area():
		return _10.has_point(_9)

	return (_9 - global_position).length() <= _o9b008cac * global_scale.x











func is_in_deadzone(_11: Vector2) -> bool:

	if not is_visible_in_tree():
		return false

	var _12: Rect2 = _od43f8396()

	if _12.has_area():
		return _12.grow(interaction_margin).has_point(_11)

	return (_11 - global_position).length() <= _o9b008cac * global_scale.x + interaction_margin






func _notification(_13: int) -> void :
	if _13 != NOTIFICATION_VISIBILITY_CHANGED:
		return

	_o3a8261b4()


	if not is_node_ready() or is_visible_in_tree():
		return

	reset_drag()



func _input(_14: InputEvent) -> void :



	if not input_enabled:
		return

	var _15: Vector2 = Vector2.ZERO
	var _16: int = 0
	var _17: bool = false
	var _18: bool = false
	var _19: bool = false

	if _14 is InputEventScreenTouch:
		_15 = _14.position
		_16 = _14.get_index()
		_17 = _14.is_pressed()
		_19 = not _14.is_pressed()
	elif _14 is InputEventScreenDrag:
		_15 = _14.position
		_16 = _14.get_index()
		_18 = true
	elif _14 is InputEventMouseButton and _14.button_index == MOUSE_BUTTON_LEFT:
		_15 = _14.position
		_16 = _o802c28b3
		_17 = _14.pressed
		_19 = not _14.pressed
	elif _14 is InputEventMouseMotion and (_14.button_mask & MOUSE_BUTTON_MASK_LEFT):
		_15 = _14.position
		_16 = _o802c28b3
		_18 = true
	else:
		return



	if _17:
		if ongoing_drag == -1 and _o732f65e2(_15):
			ongoing_drag = _16
			is_pressed = true
			global_position = _15


			set_physics_process(true)

			update_joystick(_15)
	elif _18 and _16 == ongoing_drag:
		update_joystick(_15)
	elif _19 and _16 == ongoing_drag:
		reset_drag()


func _physics_process(_20: float) -> void :

	var _21: float = active_opacity if is_pressed else idle_opacity
	modulate.a = lerpf(modulate.a, _21, minf(_oa2b68fc6 * _20, 1.0))

	var _22: Vector2 = Vector2.ZERO - radius

	if ongoing_drag == -1:
		var _23 = _22 - touch.position
		touch.position += _23 * _o7893eb0b * _20 * 2




	if absf(modulate.a - _21) > _od0be343c:
		return

	if touch.position.distance_to(_22) > _od0be343c:
		return

	modulate.a = _21
	touch.position = _22

	set_physics_process(false)
