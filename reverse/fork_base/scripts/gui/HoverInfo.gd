class_name HoverInfo

extends Menu









@onready var frame: NinePatchRect = $"Frame"
@onready var name_label: Label = $"Frame/Name"
@onready var health_label: Label = $"Frame/Health"
@onready var health_bar: ProgressBar = $"Frame/Health Bar"
@onready var timer: Timer = $"Frame/Timer"






var active_instance: String = ""


var in_combat: bool = false






func _ready() -> void :
	Cursor.on_entity_hover.connect(_oac6ca207)


func _o5f5e1b69(_0: String) -> bool:
	return frame.visible and name_label.text == _0



func _oac6ca207(_1: String, _2: int, _3: int, _4 = false, _5 = null) -> void :
	if not Modules.GameSettings.hover_info:
		frame.hide()
		return


	if _1 == "":
		if not in_combat:
			frame.hide()
		return


	if in_combat:
		return

	_oe4ba1cdd(_1, _2, _3)

	if _5 != null:
		frame.global_position = _5.position

	frame.show()
	show()


func update_hover(_6: String, _7: int, _8: int) -> void :
	if not frame.visible or name_label.text != _6:
		return

	if _7 > 0 and _8 > 0:
		health_label.text = str(_7) + " / " + str(_8)
		health_bar.max_value = _8
		health_bar.value = _7



func _off93953d(_9: String, _10: int, _11: int, _12: String) -> void :
	if not Modules.GameSettings.hover_info:
		frame.hide()
		return

	if _12:
		active_instance = _12

	in_combat = true

	_oe4ba1cdd(_9, _10, _11)


	if _10 < 1:
		timer.start(2)
		frame.show()
		show()
		return


	timer.start(10)

	frame.show()
	show()


func _oe4ba1cdd(_13: String, _14: int, _15: int) -> void :
	name_label.text = _13

	if _15 > 0:
		health_label.text = str(max(_14, 0)) + " / " + str(_15)
		health_bar.max_value = _15
		health_bar.value = max(_14, 0)
		health_label.show()
		health_bar.show()
	else:
		health_label.hide()
		health_bar.hide()


func timer_timeout() -> void :
	in_combat = false
	active_instance = ""
	frame.hide()


func handle_frame_gui_input(_16: InputEvent) -> void :
	if _16 is InputEventMouseButton and _16.button_index == MOUSE_BUTTON_LEFT and _16.pressed:
		if active_instance:
			timer.start(10)
			Cursor.on_entity_click.emit(active_instance, Vector2.ZERO)





func _o4bb1408c(_17: bool) -> void :
	if _17:
		return

	clear()

	hide()


func clear() -> void :
	in_combat = false
	active_instance = ""
	name_label.text = ""
	health_label.text = ""
	health_bar.value = 0
	health_bar.max_value = 0
	timer.stop()
	frame.hide()
