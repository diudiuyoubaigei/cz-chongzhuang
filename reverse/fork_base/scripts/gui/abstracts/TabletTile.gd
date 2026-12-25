class_name TabletTile

extends TextureButton











@onready var lock: TabletLock = $"Lock"


@onready var badge: PanelContainer = $"Badge"
@onready var count_label: Label = $"Badge/Count"






var key: String = ""


var held: bool = false


var selected: bool = false


var locked: bool = false






const _od1e1f0e5: Color = Color(0.3, 0.9, 0.3, 1)











func display(_0: String, _1: int, _2: int, _3: Array = []) -> void :
	key = _0
	held = _1 > 0 or _2 > 0
	locked = not _3.is_empty()

	_o38c02241()

	lock.display(_3)
	lock._o0618c5ed(_o4e0f22db(), 1.0, 1.0, Rect2(Vector2.ZERO, custom_minimum_size.max(size)))

	badge.visible = held


	if _1 > 0:
		count_label.text = Utils._o1d4231fd(_1)
		count_label.remove_theme_color_override("font_color")
	else:
		count_label.text = "+%d" % _2
		count_label.add_theme_color_override("font_color", _od1e1f0e5)




func set_selected(_4: bool) -> void :
	selected = _4

	_o38c02241()


func _o38c02241() -> void :
	TabletPin.paint(self, key, held, selected, locked)

	texture_focused = texture_hover


func _o4e0f22db() -> Rect2:
	var _5: Vector2 = texture_normal.get_size() if texture_normal else size
	var _6: Vector2 = custom_minimum_size.max(size)

	return Rect2(((_6 - _5) / 2.0).floor(), _5)
