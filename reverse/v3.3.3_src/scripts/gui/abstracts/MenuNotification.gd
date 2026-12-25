class_name MenuNotification

extends Control















@onready var frame: NinePatchRect = $"Frame"


@onready var message_label: RichTextLabel = $"Frame/Container/Content/Body/Message/Text"



@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"







@export var frame_size: Vector2 = Vector2(340, 156):
	set(_0):
		frame_size = _0

		if is_node_ready():
			apply_layout()


@export_range(-600.0, 600.0, 1.0) var frame_offset_x: float = 0.0:
	set(_1):
		frame_offset_x = _1

		if is_node_ready():
			apply_layout()


@export_range(-400.0, 400.0, 1.0) var frame_offset_y: float = 0.0:
	set(_2):
		frame_offset_y = _2

		if is_node_ready():
			apply_layout()




@export var button_width: int = 0:
	set(_3):
		button_width = _3

		if is_node_ready():
			apply_button_width()




var shift_offset: float = 0.0



var pending_accept: Callable = Callable()


var _o02caec24: Callable = Callable()






signal dismissed



signal accepted


signal alternated


signal declined






func _ready() -> void :
	buttons.accepted.connect(handle_accepted)
	buttons.alternated.connect(_ob0243243)
	buttons.declined.connect(handle_declined)


	visibility_changed.connect(handle_visibility_changed)

	apply_layout()
	apply_button_width()



func apply_layout() -> void :
	frame.offset_left = - frame_size.x / 2.0 + frame_offset_x - shift_offset
	frame.offset_right = frame_size.x / 2.0 + frame_offset_x - shift_offset
	frame.offset_top = - frame_size.y / 2.0 + frame_offset_y
	frame.offset_bottom = frame_size.y / 2.0 + frame_offset_y


func apply_button_width() -> void :

	if button_width <= 0:
		return

	buttons.button_width = button_width




func _o1c7ea4fd(_4: float) -> void :
	shift_offset = _4


	position.x = _4

	if is_node_ready():
		apply_layout()









func display(_5: String, _6: String = "") -> void :
	pending_accept = Callable()
	_o02caec24 = Callable()

	buttons._o1c05e338("OK", "CANCEL")
	buttons.alternate_text = ""
	buttons._o57c9e3a5(false)

	_of73205a1(_5, _6)















func ask(_7: String, _8: Callable = Callable(), _9: String = "OK", 
		_10: String = "CANCEL", _11: Callable = Callable(), _12: String = "") -> void :
	pending_accept = _8
	_o02caec24 = _11

	buttons._o1c05e338(_9, _10)
	buttons.alternate_text = _12
	buttons._o57c9e3a5(true)

	_of73205a1(_7)





func _of73205a1(_13: String, _14: String = "") -> void :
	var _15: String = Utils._o67e8cf1d(Utils._o21becd7d(_13))


	if not _14.is_empty():
		_15 = "[color=#%s]%s[/color]" % [Color.from_string(_14, Color.WHITE).to_html(false), _15]

	message_label.text = "[center]%s[/center]" % _15

	show()


func handle_accepted() -> void :
	var _16: Callable = pending_accept


	pending_accept = Callable()

	accepted.emit()

	dismiss()

	if _16.is_valid():
		_16.call()


func _ob0243243() -> void :
	var _17: Callable = _o02caec24


	_o02caec24 = Callable()

	alternated.emit()

	dismiss()

	if _17.is_valid():
		_17.call()


func handle_declined() -> void :
	declined.emit()

	dismiss()


func dismiss() -> void :
	hide()






func handle_visibility_changed() -> void :

	if visible:
		return

	pending_accept = Callable()
	_o02caec24 = Callable()

	dismissed.emit()
