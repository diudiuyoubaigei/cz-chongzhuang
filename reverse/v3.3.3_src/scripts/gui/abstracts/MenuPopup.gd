class_name MenuPopup

extends Control


























@onready var frame: NinePatchRect = $"Frame"


@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var close_button: TextureButton = $"Frame/Container/Header/Elements/Close Button"



@onready var pane: NinePatchRect = get_node_or_null("Frame/Container/Content") as NinePatchRect



@onready var body: VBoxContainer = $"Frame/Container/Content/Body" if pane != null else $"Frame/Container/Content"











@export var frame_size: Vector2 = Vector2.ZERO:
	set(_0):
		frame_size = _0

		if is_node_ready():
			apply_frame_size()






@export var button_width: int = 0:
	set(_1):
		button_width = _1

		if is_node_ready():
			apply_button_width()



@export var green_accept: bool = false:
	set(_2):
		green_accept = _2

		if is_node_ready():
			apply_green_accept()



@export var light_dismiss: bool = false



static var _o13775ba2: Vector2i = Vector2i(-1, -1)







signal accepted



signal declined






func _ready() -> void :
	close_button.pressed.connect(_od34d7f92)


	set_process_input(light_dismiss)

	apply_frame_size()
	apply_button_width()
	apply_green_accept()

	var _3: PopupButtons = _oca25c803()


	if _3 == null:
		return

	_3.accepted.connect(handle_accepted)
	_3.declined.connect(handle_declined)


func apply_frame_size() -> void :
	if frame_size == Vector2.ZERO:
		return

	frame.offset_left = - frame_size.x / 2.0
	frame.offset_right = frame_size.x / 2.0
	frame.offset_top = - frame_size.y / 2.0
	frame.offset_bottom = frame_size.y / 2.0


func apply_button_width() -> void :
	var _4: PopupButtons = _oca25c803()


	if button_width <= 0 or _4 == null:
		return

	_4.button_width = button_width


func apply_green_accept() -> void :
	var _5: PopupButtons = _oca25c803()


	if _5 != null:
		_5.green_accept = green_accept





func _oca25c803() -> PopupButtons:
	for _6 in body.find_children("*", "HBoxContainer", true, false):
		if _6 is PopupButtons:
			return _6

	return null



func open() -> void :
	show()


func close() -> void :
	hide()




func set_title(_7: String) -> void :
	title_label.text = _7


func handle_accepted() -> void :
	accepted.emit()


func handle_declined() -> void :
	close()

	declined.emit()


func _od34d7f92() -> void :
	handle_declined()


static func _ob6e169ca() -> bool:
	return Utils._o81461437(_o13775ba2)




func _input(_8: InputEvent) -> void :
	if not light_dismiss or not is_visible_in_tree() or not _8.is_action_pressed("close"):
		return

	_o13775ba2 = Utils._o0839447c()

	get_viewport().set_input_as_handled()
	handle_declined()






func _gui_input(_9: InputEvent) -> void :
	var _10: InputEventMouseButton = _9 as InputEventMouseButton


	if not light_dismiss or _10 == null or not _10.pressed or not _10.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
		return

	accept_event()
	handle_declined()
