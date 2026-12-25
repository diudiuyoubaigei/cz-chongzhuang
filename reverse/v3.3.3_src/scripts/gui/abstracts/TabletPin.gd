class_name TabletPin

extends Warp
















@onready var lock: TabletLock = $"Lock"


@onready var badge: PanelContainer = $"Badge"
@onready var badge_label: Label = $"Badge/Count"


@onready var _oca330956: PanelContainer = $"Name"
@onready var name_label: Label = $"Name/Label"






var tablet_key: String = ""


var held: bool = false


var selected: bool = false


var locked: bool = false






const _od1e1f0e5: Color = Color(0.3, 0.9, 0.3, 1)


const _ob1a7cd44: Vector2 = Vector2(7, 6)


const _o53e22d6a: float = 2.0






func _ready() -> void :
	stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED









static func paint(_0: TextureButton, _1: String, _2: bool, _3: bool, _4: bool = false) -> void :
	var _5: Dictionary = Resources._oa4eb3ce0(_1)

	if _3:
		_0.texture_normal = _5.hover
	elif _2 and not _4:
		_0.texture_normal = _5.normal
	else:
		_0.texture_normal = _5.pressed

	_0.texture_hover = _5.hover
	_0.texture_pressed = _5.pressed




func display(_6: Dictionary) -> void :
	var _7: int = int(_6.get("count", 0))
	var _8: int = int(_6.get("bag", 0))
	var _9: Array = _6.get("locks", [])

	tablet_key = str(_6.get("tablet", ""))
	held = _7 > 0 or _8 > 0
	locked = not _9.is_empty()

	paint(self, tablet_key, held, selected, locked)

	lock.display(_9)

	name_label.text = str(_6.get("label", ""))

	badge.visible = held


	if _7 > 0:
		badge_label.text = Utils._o1d4231fd(_7)
		badge_label.remove_theme_color_override("font_color")
	else:
		badge_label.text = "+%d" % _8
		badge_label.add_theme_color_override("font_color", _od1e1f0e5)

	_o48320f57()




func set_selected(_10: bool) -> void :
	selected = _10
	_oca330956.visible = _10

	paint(self, tablet_key, held, selected, locked)

	_o48320f57()







func place(_11: float, _12: float, _13: float) -> void :
	custom_minimum_size = Vector2(_11, _11)
	size = custom_minimum_size
	scale = Vector2(_12, _12)
	position = original_position * _13

	_o48320f57()


func _o91634c80() -> Vector2:
	return texture_normal.get_size() if texture_normal else size


func _o4e0f22db() -> Rect2:
	var _14: Vector2 = _o91634c80()
	var _15: float = minf(size.x / _14.x, size.y / _14.y)
	var _16: Vector2 = _14 * _15

	return Rect2((size - _16) / 2.0, _16)



func _o48320f57() -> void :
	var _17: float = maxf(scale.x, 0.001)
	var _18: Rect2 = _o4e0f22db()
	var _19: Vector2 = badge.get_combined_minimum_size()
	var _20: Vector2 = _oca330956.get_combined_minimum_size()


	lock._o0618c5ed(_18, _18.size.y / _o91634c80().y, _17)

	badge.scale = Vector2.ONE / _17
	badge.size = _19
	badge.position = Vector2(_18.end.x - (_19.x - _ob1a7cd44.x) / _17, _18.position.y - _ob1a7cd44.y / _17)


	var _21: float = _ob1a7cd44.y if badge.visible else 0.0

	_oca330956.scale = Vector2.ONE / _17
	_oca330956.size = _20
	_oca330956.position = Vector2(_18.get_center().x - _20.x / 2.0 / _17, _18.position.y - (_21 + _20.y + _o53e22d6a) / _17)





func _o97414a9c(_22: Rect2) -> void :

	if not _oca330956.visible:
		return

	var _23: float = maxf(scale.x, 0.001)
	var _24: float = _oca330956.get_combined_minimum_size().x
	var _25: float = position.x + _o4e0f22db().get_center().x * _23 - _24 / 2.0

	_25 = clampf(_25, _22.position.x + 2.0, maxf(_22.end.x - _24 - 2.0, _22.position.x + 2.0))

	_oca330956.position.x = (_25 - position.x) / _23
