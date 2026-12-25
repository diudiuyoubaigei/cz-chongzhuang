class_name Billboard

extends ListInterface














@onready var _oe7581fa8: HBoxContainer = $"Frame/Container/Header/Elements/Update"


@onready var version: Label = $"Frame/Container/Header/Elements/Update/Version"


@onready var date: Label = $"Frame/Container/Header/Elements/Update/Date"


@onready var _o91486e35: VBoxContainer = $"Frame/Container/Content/Sub Frame/Scroll/Info"






var total_updates: int = 0



var _o8790963e: int = -1






func _ready() -> void :
	list_container = $"Frame/Container/Content/Updates/Scroll/List"
	row_scene = preload("res://resources/teleport_element.tscn")

	super._ready()



func display(_0: Array) -> void :

	_0.reverse()
	total_updates = _0.size()


	_oe7581fa8.hide()
	_o8790963e = -1

	var _1: Array = []

	for _2 in range(_0.size()):
		_1.append({"key": str(total_updates - 1 - _2), "title": _0[_2]})

	set_items(_1)
	show()


func populate_row(_3: Node, _4: Dictionary) -> void :
	(_3 as TeleportElement)._o7bf6b2bd(_4.title)


func _o4ad0108a(_5: String) -> void :
	handle_select(int(_5))


func handle_select(_6: int) -> void :
	if _6 == _o8790963e:
		return

	_o8790963e = _6

	Network.send(Packets.Billboard, Opcodes.Billboard.Select, {
		"id_short": _6
	})


func select(_7: Dictionary) -> void :

	version.text = _7.title
	date.text = _7.date

	_oe7581fa8.show()

	for _8 in _o91486e35.get_children():
		_8.queue_free()

	await get_tree().process_frame

	for _9 in range(_7.text.size()):
		var _10: MarginContainer = MarginContainer.new()
		var _11: Label = Label.new()

		_10.add_child(_11)
		_o91486e35.add_child(_10)

		_10.add_theme_constant_override("margin_left", 4)


		if _9 == _7.text.size() - 1:
			_10.add_theme_constant_override("margin_bottom", 4)

		_11.add_theme_constant_override("outline_size", 5)
		_11.autowrap_mode = TextServer.AUTOWRAP_WORD
		_11.text = _7.text[_9]
