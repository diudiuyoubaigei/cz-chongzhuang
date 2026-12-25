@tool
extends Node2D

class GutEyeball:
	extends Node2D

	var _should_draw_laser = false
	var _o0fe65f01 = Vector2.ZERO
	var _laser_timer: Timer = null
	var _color_tween: Tween
	var _size_tween: Tween

	var sprite: Sprite2D = null
	var default_position = Vector2(0, 0)
	var _o1c311ada = 25
	var _o7d44b6ad = Vector2(0, 0)
	var default_color = Color(0.31, 0.31, 0.31)
	var _color = default_color:
		set(_0):
			_color = _0
			queue_redraw()
	var color = _color:
		set(_1):
			_start_color_tween(_color, _1)
		get(): return _color
	var _o12229555 = 70
	var _size = _o12229555:
		set(_2):
			_size = _2
			queue_redraw()
	var size = _size:
		set(_3):
			_start_size_tween(_size, _3)
		get(): return _size


	func _init(_4):
		sprite = _4
		default_position = sprite.position
		_o7d44b6ad = sprite.position


		position = sprite.position
		sprite.get_parent().add_child(self)
		sprite.visible = false


	func _ready():
		_laser_timer = Timer.new()
		_laser_timer.wait_time = 0.1
		_laser_timer.one_shot = true
		add_child(_laser_timer)
		_laser_timer.timeout.connect( func(): _should_draw_laser = false)


	func _process(_5):
		if (_should_draw_laser):
			queue_redraw()


	func _start_color_tween(_6, _7):
		if (_color_tween != null and _color_tween.is_running()):
			_color_tween.kill()
		_color_tween = create_tween()
		_color_tween.tween_property(self, "_color", _7, 0.3).from(_6)
		_color_tween.play()


	func _start_size_tween(_8, _9):
		if (_size_tween != null and _size_tween.is_running()):
			_size_tween.kill()
		_size_tween = create_tween()
		_size_tween.tween_property(self, "_size", _9, 0.3).from(_8)
		_size_tween.play()


	var _o8298afe2 = 20.0
	func _draw() -> void :
		draw_circle(Vector2.ZERO, size, color, true, -1, true)
		if (_should_draw_laser):
			var _10 = (_o0fe65f01 - global_position) * 2
			var _11 = _o8298afe2 * (float(size) / float(_o12229555))
			draw_line(Vector2.ZERO, _10, color, _11)
			draw_line(Vector2.ZERO, _10, Color(1, 1, 1, 0.5), _11 * 0.8)




	func _o98d0e323(_12):
		var _13 = position.direction_to(_12)
		var _14 = position.distance_to(_12)
		position = _o7d44b6ad + (_13 * min(_14, _o1c311ada))
		position.x = clamp(position.x, _o7d44b6ad.x - _o1c311ada, _o7d44b6ad.x + _o1c311ada)
		position.y = clamp(position.y, _o7d44b6ad.y - _o1c311ada, _o7d44b6ad.y + _o1c311ada)


	func reset():
		color = default_color
		size = _o12229555


	func _oacd17393(_15):
		_should_draw_laser = true
		_o0fe65f01 = _15
		_laser_timer.start()


	func _o298ed02f():
		_should_draw_laser = false





var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")



@export var active = false:
	set(_16):
		active = _16
		if ( !active and is_inside_tree()):
			left_eye.position = left_eye.default_position
			_o2e844d26.position = _o2e844d26.default_position

@export var disabled = false:
	set(_17):
		disabled = _17
		if (disabled and is_inside_tree()):
			left_eye.position = left_eye.default_position
			_o2e844d26.position = _o2e844d26.default_position
			left_eye.reset()
			_o2e844d26.reset()
			modulate = Color.GRAY
			$BaseLogo.texture = _od642ee54
		else:
			$BaseLogo.texture = _ob4a79744
			modulate = Color.WHITE

@onready var _o194ed6e4 = $ResetTimer
@onready var _o18501727 = $FaceButton
@onready var left_eye: GutEyeball = GutEyeball.new($BaseLogo / LeftEye)
@onready var _o2e844d26: GutEyeball = GutEyeball.new($BaseLogo / RightEye)

var _od642ee54 = load("res://addons/gut/images/GutIconV2_no_shine.png")
var _ob4a79744 = load("res://addons/gut/images/GutIconV2_base.png")
var _is_in_edited_scene = false

signal pressed

func _debug_ready():
	position = Vector2(500, 500)
	active = true


func _ready():
	_is_in_edited_scene = GutEditorGlobals._o2c4e6cec(self)

	if (get_parent() == get_tree().root):
		_debug_ready()

	disabled = disabled
	active = active
	left_eye._o7d44b6ad.x -= 20
	_o2e844d26._o7d44b6ad.x += 10
	_o18501727.modulate.a = 0.0


func _process(_18):
	if (active and !disabled and !_is_in_edited_scene):
		left_eye._o98d0e323(get_local_mouse_position())
		_o2e844d26._o98d0e323(get_local_mouse_position())





func _on_reset_timer_timeout() -> void :
	left_eye.reset()
	_o2e844d26.reset()


func _on_face_button_pressed() -> void :
	pressed.emit()





func _oc521847d(_19, _20 = _19):
	if (disabled or _is_in_edited_scene):
		return
	left_eye.size = left_eye._o12229555 * _19
	_o2e844d26.size = _o2e844d26._o12229555 * _20
	_o194ed6e4.start()


func _o6403f26d():
	if (disabled or _is_in_edited_scene):
		return
	left_eye.size = left_eye._o12229555
	_o2e844d26.size = _o2e844d26._o12229555


func _o0c3ed4ec(_21, _22 = _21):
	if (disabled or _is_in_edited_scene):
		return
	left_eye.color = _21
	_o2e844d26.color = _22
	_o194ed6e4.start()


func _o6fb35b5b():
	if (disabled or _is_in_edited_scene):
		return
	left_eye.color = left_eye.default_color
	_o2e844d26.color = _o2e844d26.default_color
