class_name ChatPlayerElement

extends TextureButton











@onready var _o0e9aa4cc: Label = $"Label"


@onready var unread_element: TextureRect = $"Unread"


@onready var _od8f2e5b9: Label = $"Unread/Amount"






var username: String = ""


var display_name: String = ""


var unread_amount: int = 0






signal context_requested(contact: ChatPlayerElement)






func _ready() -> void :

	LongPress.watch(self, _o804758e6.unbind(1))


func update(_0: String, _1: String = "") -> void :
	username = _0.to_lower()
	display_name = _1 if _1 != "" else Utils._o8a5fe642(username)
	_o0e9aa4cc.text = display_name


func set_unread(_2: int) -> void :
	unread_amount = _2
	_od8f2e5b9.text = str(unread_amount)
	_od875459b()


func _o475d748f() -> void :
	set_unread(unread_amount + 1)
	_od875459b()


func _oaeb4a52f() -> void :
	set_unread(0)
	_od875459b()


func _od875459b() -> void :
	if unread_amount > 0:
		unread_element.show()
	else:
		unread_element.hide()


func names_person() -> bool:
	return not username.is_empty()


func _o804758e6() -> void :
	context_requested.emit(self)



func _o605d491b() -> Vector2:
	var _3: Rect2 = get_global_rect()

	return Vector2(_3.position.x, _3.end.y)



func _gui_input(_4: InputEvent) -> void :

	if has_focus() and _4.is_action_pressed("ui_context"):
		context_requested.emit(self)
		accept_event()

		return


	if _4 is InputEventMouseButton and _4.pressed and _4.button_index == MOUSE_BUTTON_RIGHT:
		context_requested.emit(self)
		accept_event()
