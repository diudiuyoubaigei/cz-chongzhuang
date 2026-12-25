class_name DepthRow

extends PanelContainer









@onready var _o0db46146: Label = $"Row/Price"


@onready var quantity_label: Label = $"Row/Quantity"






var share: float = 0.0


var colour: Color = Color.WHITE






const _o9dc61fb4: float = 0.2


const _o05ece11e: int = 10000






func _draw() -> void :
	if share <= 0.0:
		return

	var _0: float = maxf(1.0, round(size.x * share))

	draw_rect(Rect2(size.x - _0, 0.0, _0, size.y), Color(colour, _o9dc61fb4), true)







func update(_1: int, _2: int, _3: float, _4: Color) -> void :
	share = clampf(_3, 0.0, 1.0)
	colour = _4

	_o0db46146.text = Utils._o5395c18f(_1)
	_o0db46146.add_theme_color_override("font_color", _4)

	var _5: String = Utils._odaa9ab7d(_2) if _2 < _o05ece11e else Utils._o1d4231fd(_2, true)

	quantity_label.text = "x" + _5

	queue_redraw()
