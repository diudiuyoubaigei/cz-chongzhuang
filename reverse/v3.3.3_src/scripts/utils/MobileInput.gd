extends Control









@export var modify_gui: bool = false


@export var override_control: Control


@export var y_offset: int = 0


var _oecb332f8: Vector2


var active: bool = Modules._o8fc0f70e


var toggled: bool = false


var _o0b9d7333: bool = false


var _o4833cf2a: float = 0



var default_position: Vector2 = Vector2.ZERO






func _ready() -> void :
	if not DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
		active = false

	_o0b9d7333 = true

	handle_hiding()


	set_process(false)

	if not active:
		return

	focus_entered.connect(handle_focus_entered)
	focus_exited.connect(_oe5f7372d)


func handle_focus_entered() -> void :
	set_process(true)


func _oe5f7372d() -> void :
	set_process(false)

	handle_hiding()


func _o2b136e48() -> Control:
	if override_control:
		return override_control

	if modify_gui:
		return get_tree().current_scene.interface.control



	return get_tree().current_scene as Control


func handle_showing() -> void :
	if toggled:
		return

	var _0: Control = _o2b136e48()

	if _0 == null:
		return

	default_position = _0.position
	_0.position.y = - get_screen_position().y / 2 - (size.y * 2) - y_offset + default_position.y

	toggled = true
	_o0b9d7333 = false


func handle_hiding() -> void :
	if _o0b9d7333:
		return

	var _1: Control = _o2b136e48()

	if _1 != null:
		_1.position = default_position


		var _2: DraggableTracker = _1.get_parent() as DraggableTracker

		if _2 != null and _2.placed:
			_2._o766beee9()

	_o0b9d7333 = true
	toggled = false


func _process(_3: float) -> void :
	if DisplayServer.virtual_keyboard_get_height() == 0:
		handle_hiding()
	else:
		handle_showing()
