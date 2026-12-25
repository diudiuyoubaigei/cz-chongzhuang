class_name TabletRow

extends Button










@onready var container: HBoxContainer = $"Container"


@onready var icon_rect: TextureRect = $"Container/Icon"
@onready var lock: TabletLock = $"Container/Icon/Lock"


@onready var name_label: Label = $"Container/Name"


@onready var _o876ae9b8: Label = $"Container/Counts/Stored"
@onready var _o64c2ede5: Label = $"Container/Counts/Bag"






var key: String = ""


var held: bool = false


var selected: bool = false


var locked: bool = false


var authored_height: float = 0.0


var _o4cbddc44: StyleBox = preload("res://styles/list/list_item_disabled.tres")


var _o01dc0e49: StyleBox = preload("res://styles/list/list_item_pressed.tres")






const _oac57aba4: Color = Color(1, 1, 0, 1)


const _o1f1f7eb1: Color = Color(0.8, 0.8, 0.8, 1)


const _oa3c9254e: Array[String] = ["normal", "hover", "pressed", "focus"]






func _ready() -> void :
	authored_height = custom_minimum_size.y

	container.minimum_size_changed.connect(_o180d3a29)

	_o180d3a29()








func display(_0: String, _1: String, _2: int, _3: int, _4: Array = []) -> void :
	key = _0
	held = _2 > 0 or _3 > 0
	locked = not _4.is_empty()


	lock.display(_4, false)
	lock._o0618c5ed(Rect2(Vector2.ZERO, icon_rect.custom_minimum_size), 1.0)

	name_label.text = _1
	_o876ae9b8.text = str(_2)

	_o64c2ede5.text = "+%d" % _3
	_o64c2ede5.visible = _3 > 0

	_oa8aad8dc()




func set_selected(_5: bool) -> void :
	selected = _5

	_oa8aad8dc()


func _oa8aad8dc() -> void :
	var _6: Dictionary = Resources._oa4eb3ce0(key)


	if selected:
		icon_rect.texture = _6.hover
	elif held and not locked:
		icon_rect.texture = _6.normal
	else:
		icon_rect.texture = _6.pressed

	for _7 in _oa3c9254e:

		if selected:
			add_theme_stylebox_override(_7, _o01dc0e49)

		elif not held:
			add_theme_stylebox_override(_7, _o4cbddc44)

		else:
			remove_theme_stylebox_override(_7)


	if selected:
		name_label.add_theme_color_override("font_color", _oac57aba4)
	elif not held:
		name_label.add_theme_color_override("font_color", _o1f1f7eb1)
	else:
		name_label.remove_theme_color_override("font_color")

	_o876ae9b8.modulate = Color.WHITE if held else _o1f1f7eb1



func _o180d3a29() -> void :
	custom_minimum_size.y = maxf(authored_height, container.get_combined_minimum_size().y + container.offset_top - container.offset_bottom)
