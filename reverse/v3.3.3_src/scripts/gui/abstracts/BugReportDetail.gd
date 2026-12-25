class_name BugReportDetail

extends Control









@onready var id_label: Label = $"Content/Top/Id"


@onready var _of7ec0c03: Label = $"Content/Type"


@onready var _o817713fa: Label = $"Content/Meta"


@onready var description_label: Label = $"Content/Thread/List/Description"


@onready var _o85372762: ScrollContainer = $"Content/Thread"


@onready var _o44a36d0f: VBoxContainer = $"Content/Thread/List"


@onready var reply_input: LineEdit = $"Content/Reply/Input"


@onready var _oc1e221c2: Button = $"Content/Delete"






var _of362d506: PackedScene = preload("res://resources/bug_report_message_element.tscn")


var delete_confirming: bool = false


var follow_newest: bool = false






const _o12de6ec5: int = 8


const _o1bfec663: String = " · "


const _o69729341: int = 1000






signal back_pressed


signal reply_submitted(body: String)


signal delete_requested







func _ready() -> void :
	reply_input.text_submitted.connect(_oa45ae655)
	_o85372762.get_v_scroll_bar().changed.connect(_oe2f49e86)
	_o85372762.get_v_scroll_bar().scrolling.connect(stop_following)
	_o85372762.gui_input.connect(_o1dc40a26)


func setup(_0: Dictionary) -> void :
	id_label.text = tr("BUG_REPORT_ID") % [str(_0.id).substr(0, _o12de6ec5)]
	_of7ec0c03.text = tr("BUG_TYPE_" + _0.type.to_upper())
	_o817713fa.text = _oc2b48a4e(_0)
	description_label.text = _0.description

	for _1 in _o44a36d0f.get_children():

		if _1 == description_label:
			continue

		_1.queue_free()

	for _2 in _0.messages:
		create_message_row(_2)

	reply_input.clear()
	_o562f23e6()


	follow_newest = true
	scroll_to_newest()


func scroll_to_newest() -> void :
	if not follow_newest:
		return

	var _3: VScrollBar = _o85372762.get_v_scroll_bar()

	_o85372762.scroll_vertical = int(maxf(_3.max_value - _3.page, 0.0))


func _oe2f49e86() -> void :
	scroll_to_newest()


func stop_following() -> void :
	follow_newest = false




func _o1dc40a26(_4: InputEvent) -> void :

	if _4 is InputEventMouseButton or _4 is InputEventScreenDrag or _4 is InputEventScreenTouch:
		stop_following()


func _oc2b48a4e(_5: Dictionary) -> String:
	var _6: Array = [tr("BUG_STATUS_" + _5.status.to_upper())]

	if _5.severity != "":
		_6.append(tr("BUG_SEVERITY_" + _5.severity.to_upper()))

	if int(_5.points) > 0:
		_6.append("+" + str(_5.points))

	_6.append(Time.get_date_string_from_unix_time(int(_5.created_at / _o69729341)))

	return _o1bfec663.join(_6)


func create_message_row(_7: Dictionary) -> void :
	var _8: BugReportMessageElement = _of362d506.instantiate() as BugReportMessageElement

	_o44a36d0f.add_child(_8)

	_8.setup(_7)


func handle_back_pressed() -> void :
	back_pressed.emit()


func handle_send_pressed() -> void :
	var _9: String = reply_input.text.strip_edges()

	if _9.is_empty():
		return

	reply_input.clear()
	reply_submitted.emit(_9)


func _oa45ae655(_10: String) -> void :
	handle_send_pressed()


func handle_delete_pressed() -> void :
	if not delete_confirming:
		delete_confirming = true
		_oc1e221c2.text = tr("BUG_REPORT_DELETE_CONFIRM")
		return

	_o562f23e6()
	delete_requested.emit()


func _o562f23e6() -> void :
	delete_confirming = false
	_oc1e221c2.text = tr("BUG_REPORT_DELETE")
