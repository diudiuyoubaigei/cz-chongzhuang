class_name BugReportDetail

extends Control










@onready var id_label: Label = $"Content/Meta/Id"


@onready var _of7ec0c03: Label = $"Content/Top/Type"


@onready var status_label: Label = $"Content/Meta/Status"


@onready var _o817713fa: Label = $"Content/Meta/Info"



@onready var description_row: PanelContainer = $"Content/Thread/List/Description"
@onready var _obc93ad36: Label = $"Content/Thread/List/Description/Content/Header/Author"
@onready var _o2278cb39: Label = $"Content/Thread/List/Description/Content/Header/Date"
@onready var description_label: Label = $"Content/Thread/List/Description/Content/Body"


@onready var _o85372762: ScrollContainer = $"Content/Thread"


@onready var _o44a36d0f: VBoxContainer = $"Content/Thread/List"


@onready var _o1a69e70d: LineEdit = $"Content/Reply/Input"


@onready var delete_button: Button = $"Content/Top/Delete"






var _of362d506: PackedScene = preload("res://resources/bug_report_message_element.tscn")


var delete_confirming: bool = false


var follow_newest: bool = false


var unarmed_styles: Dictionary = {}






const _o12de6ec5: int = 8


const _o1bfec663: String = " · "


const _o69729341: int = 1000



const _o0652e1fc: Dictionary = {
	"normal": preload("res://styles/simple_buttons/button_red.tres"), 
	"hover": preload("res://styles/simple_buttons/button_red_hover.tres"), 
	"pressed": preload("res://styles/simple_buttons/button_red_pressed.tres"), 
	"focus": preload("res://styles/simple_buttons/button_red_pressed.tres")
}






signal back_pressed


signal reply_submitted(body: String)


signal delete_requested







func _ready() -> void :
	for slot in _o0652e1fc:
		unarmed_styles[slot] = delete_button.get_theme_stylebox(slot)

	_o1a69e70d.text_submitted.connect(_oa45ae655)
	_o85372762.get_v_scroll_bar().changed.connect(_oe2f49e86)
	_o85372762.get_v_scroll_bar().scrolling.connect(stop_following)
	_o85372762.gui_input.connect(_o1dc40a26)


func setup(detail: Dictionary) -> void :
	id_label.text = tr("BUG_REPORT_ID") % [str(detail.id).substr(0, _o12de6ec5)]
	_of7ec0c03.text = tr("BUG_TYPE_" + detail.type.to_upper())
	status_label.text = tr("BUG_STATUS_" + detail.status.to_upper())
	status_label.add_theme_color_override("font_color", BugReportElement._o4580e828(detail.status))
	_o817713fa.text = _oc2b48a4e(detail)

	_obc93ad36.text = Modules.DISPLAY_NAME
	_o2278cb39.text = Time.get_date_string_from_unix_time(int(detail.created_at / _o69729341))
	description_label.text = detail.description

	for row in _o44a36d0f.get_children():

		if row == description_row:
			continue

		row.queue_free()

	for message in detail.messages:
		create_message_row(message)

	_o1a69e70d.clear()
	_o562f23e6()


	follow_newest = true
	scroll_to_newest()


func scroll_to_newest() -> void :
	if not follow_newest:
		return

	var bar: VScrollBar = _o85372762.get_v_scroll_bar()

	_o85372762.scroll_vertical = int(maxf(bar.max_value - bar.page, 0.0))


func _oe2f49e86() -> void :
	scroll_to_newest()


func stop_following() -> void :
	follow_newest = false




func _o1dc40a26(event: InputEvent) -> void :

	if event is InputEventMouseButton or event is InputEventScreenDrag or event is InputEventScreenTouch:
		stop_following()


func _oc2b48a4e(detail: Dictionary) -> String:
	var parts: Array = []

	if detail.severity != "":
		parts.append(tr("BUG_SEVERITY_" + detail.severity.to_upper()))

	if int(detail.points) > 0:
		parts.append("+" + str(detail.points))

	parts.append(Time.get_date_string_from_unix_time(int(detail.created_at / _o69729341)))

	return _o1bfec663.join(parts)


func create_message_row(message: Dictionary) -> void :
	var element: BugReportMessageElement = _of362d506.instantiate() as BugReportMessageElement

	_o44a36d0f.add_child(element)

	element.setup(message)


func handle_back_pressed() -> void :
	back_pressed.emit()


func handle_send_pressed() -> void :
	var body: String = _o1a69e70d.text.strip_edges()

	if body.is_empty():
		return

	_o1a69e70d.clear()
	reply_submitted.emit(body)


func _oa45ae655(_new_text: String) -> void :
	handle_send_pressed()


func handle_delete_pressed() -> void :
	if not delete_confirming:
		delete_confirming = true
		delete_button.text = tr("BUG_REPORT_DELETE_CONFIRM")

		for slot in _o0652e1fc:
			delete_button.add_theme_stylebox_override(slot, _o0652e1fc[slot])

		return

	_o562f23e6()
	delete_requested.emit()


func _o562f23e6() -> void :
	delete_confirming = false
	delete_button.text = tr("BUG_REPORT_DELETE")

	for slot in unarmed_styles:
		delete_button.add_theme_stylebox_override(slot, unarmed_styles[slot])
