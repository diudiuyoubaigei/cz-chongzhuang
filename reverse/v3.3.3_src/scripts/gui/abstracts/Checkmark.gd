class_name Checkmark

extends TextureButton
















@export var unchecked_texture: Texture2D
@export var unchecked_hover_texture: Texture2D


@export var checked_texture: Texture2D
@export var checked_hover_texture: Texture2D



@export var active_texture: Texture2D



@export var unchecked_disabled_texture: Texture2D
@export var checked_disabled_texture: Texture2D


var last_pressed: bool = false
var _o77f100ce: bool = false
var _o29bbfe00: bool = false






var holding: bool = false











func _ready() -> void :
	toggled.connect(handle_toggled)



	mouse_entered.connect(refresh_texture.bind(true))
	mouse_exited.connect(refresh_texture.bind(false))

	button_down.connect(_o6e0ca59e.bind(true))
	button_up.connect(_o6e0ca59e.bind(false))



	set_notify_transform(true)

	refresh_texture()




func _o6e0ca59e(_0: bool) -> void :
	holding = _0

	refresh_texture()


func handle_toggled(_1: bool) -> void :
	refresh_texture()








func refresh_texture(_2: bool = is_hovered()) -> void :
	last_pressed = button_pressed
	_o77f100ce = _2 and _oa8a92a2b()
	_o29bbfe00 = holding

	var _3: Texture2D = _o63925a5a()

	texture_normal = _3
	texture_hover = _3
	texture_pressed = _3


	texture_disabled = checked_disabled_texture if button_pressed else unchecked_disabled_texture








func _oa8a92a2b() -> bool:
	return is_visible_in_tree() and get_global_rect().has_point(get_global_mouse_position())






func _o63925a5a() -> Texture2D:
	var _4: bool = _o77f100ce and not Modules._o8fc0f70e



	if _o29bbfe00 and _4 and active_texture != null:
		return active_texture

	if button_pressed:
		return checked_hover_texture if _4 else checked_texture

	return unchecked_hover_texture if _4 else unchecked_texture









func _notification(_5: int) -> void :
	if _5 == NOTIFICATION_DRAW:

		if button_pressed != last_pressed or holding != _o29bbfe00:
			refresh_texture.call_deferred()


	elif _5 == NOTIFICATION_VISIBILITY_CHANGED and is_visible_in_tree():
		refresh_texture()


	elif _5 == NOTIFICATION_TRANSFORM_CHANGED and _o77f100ce and not _oa8a92a2b():
		refresh_texture(false)
