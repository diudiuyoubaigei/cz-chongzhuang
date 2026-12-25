class_name FriendRequestElement

extends PanelContainer














@onready var name_label: Label = $"Container/Info/Name"


@onready var detail_label: Label = $"Container/Info/Detail"


@onready var accept_button: TextureButton = $"Container/Actions/Accept"


@onready var decline_button: TextureButton = $"Container/Actions/Decline"






var key: String = ""


var display_name: String = ""


var outgoing: bool = false


var awaiting: bool = false


var _o79af1a3a: Timer







const _oc2ed46be: = Color(1, 1, 1, 0.4)



const _ob4542090: = 3.0






signal resolved(character_id: String, action: int)


signal answer_expired(character_id: String)


signal context_requested(character_id: String, position: Vector2)






func _ready() -> void :
	accept_button.pressed.connect(handle_accept_pressed)
	decline_button.pressed.connect(_odf348b60)


	accept_button.gui_input.connect(_oa74f2f76)
	decline_button.gui_input.connect(_oa74f2f76)

	_o79af1a3a = Timer.new()
	_o79af1a3a.one_shot = true
	_o79af1a3a.wait_time = _ob4542090
	_o79af1a3a.timeout.connect(_of3e0a88b)

	add_child(_o79af1a3a)

	LongPress.watch(self, _o804758e6)




func populate(_0: Dictionary) -> void :
	key = str(_0.get("username", "")).to_lower()
	outgoing = bool(_0.get("outgoing", false))

	var _1: Array = _0.get("past_names", [])

	display_name = Utils._o359220a7(str(_0.get("display_name", "")), _1, key)
	name_label.text = display_name


	var _2: String = _o48b1a1e7(_1)

	detail_label.visible = _2 != ""

	if detail_label.visible:
		detail_label.text = tr("PREVIOUS_NAME") % _2

	accept_button.visible = not outgoing




func _o48b1a1e7(_3: Array) -> String:
	for _4 in _3:
		var _5: String = Utils._o8a5fe642(_4)

		if _5.to_lower() != display_name.to_lower():
			return _5

	return ""



func mark_awaiting() -> void :
	awaiting = true

	accept_button.disabled = true
	decline_button.disabled = true

	accept_button.modulate = _oc2ed46be
	decline_button.modulate = _oc2ed46be

	_o79af1a3a.start()



func _of3e0a88b() -> void :
	awaiting = false

	accept_button.disabled = false
	decline_button.disabled = false

	accept_button.modulate = Color.WHITE
	decline_button.modulate = Color.WHITE

	answer_expired.emit(key)


func handle_accept_pressed() -> void :
	mark_awaiting()

	resolved.emit(key, Modules.RequestAction.Accept)


func _odf348b60() -> void :
	mark_awaiting()

	resolved.emit(key, Modules.RequestAction.Cancel if outgoing else Modules.RequestAction.Decline)




func _o804758e6(_6: Vector2) -> void :
	context_requested.emit(key, _6)



func _o605d491b() -> Vector2:
	return global_position + Vector2(size.x * 0.5, size.y)





func _oa74f2f76(_7: InputEvent) -> void :

	if not _7.is_action_pressed("ui_context"):
		return

	context_requested.emit(key, _o605d491b())

	get_viewport().set_input_as_handled()


func _gui_input(_8: InputEvent) -> void :

	if _8 is InputEventMouseButton and _8.pressed and _8.button_index == MOUSE_BUTTON_RIGHT:
		context_requested.emit(key, _8.global_position)
