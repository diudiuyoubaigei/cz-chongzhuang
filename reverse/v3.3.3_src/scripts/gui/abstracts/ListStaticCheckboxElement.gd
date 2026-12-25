class_name ListStaticCheckboxElement

extends ListStaticElement













@onready var checkmark: Checkmark = $"Row/Checkmark"







@export var presses_anywhere: bool = false






signal ticked(key: Variant, granted: bool)






func _ready() -> void :
	super._ready()

	checkmark.toggled.connect(handle_toggled)


	if presses_anywhere:
		mouse_filter = Control.MOUSE_FILTER_STOP

		gui_input.connect(_o18b9c298)
		mouse_entered.connect(checkmark.refresh_texture.bind(true))
		mouse_exited.connect(checkmark.refresh_texture.bind(false))







func _ob046165a(_0: bool) -> void :
	checkmark.set_pressed_no_signal(_0)
	checkmark.refresh_texture()


func _o976519b6() -> bool:
	return checkmark.button_pressed





func set_editable(_1: bool) -> void :
	checkmark.disabled = not _1




func handle_toggled(_2: bool) -> void :
	ticked.emit(key, _2)





func _o18b9c298(_3: InputEvent) -> void :
	var _4: InputEventMouseButton = _3 as InputEventMouseButton


	if _4 == null or _4.button_index != MOUSE_BUTTON_LEFT or checkmark.disabled:
		return

	accept_event()

	if not _4.pressed and Rect2(Vector2.ZERO, size).has_point(_4.position):
		checkmark.button_pressed = not checkmark.button_pressed
