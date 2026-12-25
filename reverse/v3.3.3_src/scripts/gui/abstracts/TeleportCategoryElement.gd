class_name TeleportCategoryElement

extends VBoxContainer
















@onready var caption_label: Label = $"Header/Elements/Caption"


@onready var count_label: Label = $"Header/Elements/Count"


@onready var collapse_button: TextureButton = $"Header/Elements/Collapse Button"


@onready var expand_button: TextureButton = $"Header/Elements/Expand Button"


@onready var list: VBoxContainer = $"List"






var key: String = ""


var row_scene: PackedScene = preload("res://resources/debugging_teleport_element.tscn")


var collapsed: bool = false







signal teleport_pressed(index: int)












func populate(_0: Dictionary) -> void :
	key = _0.key

	caption_label.text = _0.key
	count_label.text = str(_0.teleports.size())

	build_rows(_0.teleports)




func build_rows(_1: Array) -> void :


	for _2 in list.get_children():
		list.remove_child(_2)
		_2.queue_free()

	for _3 in _1:
		var _4: TeleportElement = row_scene.instantiate() as TeleportElement


		_4.index = _3.index
		_4.name = _3.name

		list.add_child(_4)

		_4._o7bf6b2bd(_3.name)
		_4.pressed.connect(_o4ad0108a.bind(_4.index))




func _o4ad0108a(_5: int) -> void :
	teleport_pressed.emit(_5)


func handle_collapse_button() -> void :
	set_collapsed(true)


func handle_expand_button() -> void :
	set_collapsed(false)




func set_collapsed(_6: bool) -> void :
	collapsed = _6

	list.visible = not collapsed

	collapse_button.visible = not collapsed
	expand_button.visible = collapsed
