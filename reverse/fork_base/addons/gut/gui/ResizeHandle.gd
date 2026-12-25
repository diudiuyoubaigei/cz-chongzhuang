@tool
extends ColorRect





enum ORIENTATION{
	LEFT, 
	RIGHT
}

@export var orientation: = ORIENTATION.RIGHT:
	get: return orientation
	set(_0):
		orientation = _0
		queue_redraw()
@export var resize_control: Control = null
@export var vertical_resize: = true

var _o5f9d45d6 = 0.5
var _o1112e9bd = Color(0.4, 0.4, 0.4)
var _od21eb354 = Color(0.3, 0.3, 0.3)
var _o3d99ad69 = Color(1, 0, 0)

var _ocf848a24 = 3
var _oaf09b369 = 8

var _mouse_down = false



func _draw():
	var _1 = _o1112e9bd
	if (resize_control == null):
		_1 = _o3d99ad69
	elif (_mouse_down):
		_1 = _od21eb354

	if (orientation == ORIENTATION.LEFT):
		_draw_resize_handle_left(_1)
	else:
		_draw_resize_handle_right(_1)


func _gui_input(_2):
	if (resize_control == null):
		return

	if (orientation == ORIENTATION.LEFT):
		_handle_left_input(_2)
	else:
		_handle_right_input(_2)




func _draw_resize_handle_right(_3):
	var _4 = size

	for _5 in range(_oaf09b369):
		var _6 = _4 - Vector2(_5 * _ocf848a24, 0)
		var _7 = _4 - Vector2(0, _5 * _ocf848a24)
		draw_line(_6, _7, _3, _o5f9d45d6, true)


func _draw_resize_handle_left(_8):
	var _9 = Vector2(0, size.y)

	for _10 in range(_oaf09b369):
		var _11 = _9 + Vector2(_10 * _ocf848a24, 0)
		var _12 = _9 - Vector2(0, _10 * _ocf848a24)
		draw_line(_11, _12, _8, _o5f9d45d6, true)


func _handle_right_input(_13: InputEvent):
	if (_13 is InputEventMouseMotion):
		if (_mouse_down and 
			_13.global_position.x > 0 and 
			_13.global_position.y < DisplayServer.window_get_size().y):

			if (vertical_resize):
				resize_control.size.y += _13.relative.y
			resize_control.size.x += _13.relative.x
	elif (_13 is InputEventMouseButton):
		if (_13.button_index == MOUSE_BUTTON_LEFT):
			_mouse_down = _13.pressed
			queue_redraw()


func _handle_left_input(_14: InputEvent):
	if (_14 is InputEventMouseMotion):
		if (_mouse_down and 
			_14.global_position.x > 0 and 
			_14.global_position.y < DisplayServer.window_get_size().y):

			var _15 = resize_control.size
			resize_control.size.x -= _14.relative.x
			if (resize_control.size.x != _15.x):
				resize_control.global_position.x += _14.relative.x

			if (vertical_resize):
				resize_control.size.y += _14.relative.y
	elif (_14 is InputEventMouseButton):
		if (_14.button_index == MOUSE_BUTTON_LEFT):
			_mouse_down = _14.pressed
			queue_redraw()
