class_name PriceChart

extends TextureButton























var buckets: Array = []


var start_time: int = 0


var end_time: int = 0


var last_traded_at: int = 0



var bucket_seconds: int = 0


var open_price: int = 0


var hovered: int = -1


var points: PackedVector2Array = PackedVector2Array()



var line: PackedVector2Array = PackedVector2Array()


var minimum_price: float = 0.0


var _o0b3e63f2: float = 0.0


var _oa073ff50: int = 0






const _od85bb4f9: float = 46.0


const _ob1770aba: float = 6.0


const _o214acec3: float = 10.0


const _of461ce9b: float = 16.0


const _o2b5b477f: float = 0.74


const _od62bb00f: float = 4.0


const _obe4e9d1e: int = 4


const _o2ee570b8: int = 48


const _o03dc37c7: float = 1.0


const _o69729341: int = 1000


const _ob06e7ed8: float = 3.0


const _o6a64d10c: float = 5.0


const _o0111b691: float = 0.08


const _oeffa081b: int = 16


const _oa6442259: int = 16


const _o9031fe87: Vector2 = Vector2(150.0, 46.0)


const _oc473e1d1: Color = Color("#5ac400")


const _oeb226850: Color = Color(0.353, 0.769, 0.0, 0.18)


const _od737961d: Color = Color(0.42, 0.55, 0.72, 0.55)


const _o96d71f13: Color = Color(1.0, 1.0, 1.0, 0.09)


const _o2fcb9800: Color = Color(0.72, 0.72, 0.72, 1.0)


const _o2bdd2e82: float = 8.0


const _o67a00f99: Color = Color("#d4a843")



const _o70a6bf30: Color = Color(0.07, 0.06, 0.08, 1.0)


const _o2976c043: Color = Color(1.0, 1.0, 1.0, 0.28)


const _o4a5f418a: Color = Color(0.04, 0.04, 0.05, 0.92)






func _ready() -> void :
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	resized.connect(_o7869b4b7)
	focus_entered.connect(handle_focus_entered)




func display(_0: Dictionary) -> void :
	buckets = _0.get("buckets", [])
	start_time = int(_0.get("start_time", 0))
	end_time = int(_0.get("end_time", 0))
	last_traded_at = int(_0.get("last_traded_at", 0))
	bucket_seconds = int(_0.get("bucket_seconds", 0))
	open_price = int(_0.get("open_price", 0))
	hovered = -1

	rebuild()


	if has_focus():
		handle_focus_entered()


func clear() -> void :
	buckets = []
	last_traded_at = 0
	bucket_seconds = 0
	open_price = 0
	hovered = -1

	rebuild()


func rebuild() -> void :
	points = PackedVector2Array()
	line = PackedVector2Array()
	_oa073ff50 = 0

	if buckets.is_empty():
		queue_redraw()
		return

	var _1: float = INF
	var _2: float = - INF

	for _3 in buckets:
		_1 = min(_1, float(_3.price))
		_2 = max(_2, float(_3.price))

		_oa073ff50 = max(_oa073ff50, int(_3.quantity))


	if open_price > 0:
		_1 = min(_1, float(open_price))
		_2 = max(_2, float(open_price))


	var _4: float = _2 - _1

	if _4 <= 0.0:
		_4 = max(_2, 1.0)

		minimum_price = _1 - _4 * 0.5
		_o0b3e63f2 = _2 + _4 * 0.5
	else:
		minimum_price = _1 - _4 * _o0111b691
		_o0b3e63f2 = _2 + _4 * _o0111b691

	var _5: Rect2 = _o2781c627()
	var _6: float = _5.size.y * _o2b5b477f

	for _7 in buckets:

		points.append(Vector2(
			_oe544ba49(int(_7.timestamp), _5), 
			_odb5f505c(float(_7.price), _5, _6)
		).round())

	_o243b6f19(_5, _6)

	queue_redraw()








func _o243b6f19(_8: Rect2, _9: float) -> void :
	if open_price > 0:
		var _10: float = roundf(_odb5f505c(float(open_price), _8, _9))

		add_line_point(Vector2(_8.position.x, _10))
		add_line_point(Vector2(points[0].x, _10))

	for _11 in points:
		add_line_point(_11)

	add_line_point(Vector2(roundf(_8.end.x), points[points.size() - 1].y))





func add_line_point(_12: Vector2) -> void :
	if line.is_empty() or line[line.size() - 1] != _12:
		line.append(_12)


func _o7869b4b7() -> void :
	rebuild()



func draw_empty_state() -> void :
	var _13: Rect2 = Rect2(Vector2.ZERO, size)
	var _14: Font = get_theme_font("font", "Label")
	var _15: String = tr("EXCHANGE_CHART_NEVER_TRADED")

	if last_traded_at > 0:
		_15 = tr("EXCHANGE_CHART_NO_TRADES") % Utils._o62585026(last_traded_at)


	var _16: float = _13.size.x - _o2bdd2e82 * 2.0
	var _17: Vector2 = _14.get_multiline_string_size(_15, HORIZONTAL_ALIGNMENT_CENTER, _16, _oeffa081b)
	var _18: float = (_13.size.y - _17.y) * 0.5 + _14.get_ascent(_oeffa081b)
	var _19: Vector2 = Vector2(_o2bdd2e82, roundf(_18))

	draw_multiline_string_outline(_14, _19, _15, HORIZONTAL_ALIGNMENT_CENTER, _16, _oeffa081b, -1, 3, Color.BLACK)
	draw_multiline_string(_14, _19, _15, HORIZONTAL_ALIGNMENT_CENTER, _16, _oeffa081b, -1, _o2fcb9800)





func draw_grid(_20: Rect2, _21: float) -> void :
	var _22: Font = get_theme_font("font", "Label")

	for _23 in range(_obe4e9d1e + 1):
		var _24: float = float(_23) / float(_obe4e9d1e)
		var _25: float = roundf(_20.position.y + _21 * _24)

		draw_line(Vector2(_20.position.x, _25), Vector2(_20.end.x, _25), _o96d71f13, 1.0, false)


		var _26: int = int(round(lerp(_o0b3e63f2, minimum_price, _24)))
		var _27: String = Utils._o1d4231fd(max(_26, 0))
		var _28: Vector2 = Vector2(0.0, _25 + _oeffa081b * 0.4)

		draw_string_outline(_22, _28, _27, HORIZONTAL_ALIGNMENT_RIGHT, _od85bb4f9 - 4.0, _oeffa081b, 3, Color.BLACK)
		draw_string(_22, _28, _27, HORIZONTAL_ALIGNMENT_RIGHT, _od85bb4f9 - 4.0, _oeffa081b, _o2fcb9800)





func _o8bbe0577(_29: Rect2, _30: float) -> void :
	if _oa073ff50 <= 0:
		return

	var _31: float = _29.position.y + _30 + _od62bb00f
	var _32: float = _29.end.y - _31

	if _32 <= 0.0:
		return

	var _33: int = bucket_seconds * _o69729341

	for _34 in range(buckets.size()):
		var _35: float = float(buckets[_34].quantity) / float(_oa073ff50)
		var _36: float = maxf(roundf(_32 * _35), 1.0)



		var _37: float = points[_34].x
		var _38: float = _oe544ba49(int(buckets[_34].timestamp) + _33, _29) if _33 > 0 else _37 + 1.0

		var _39: float = maxf(roundf(_37), _29.position.x)
		var _40: float = minf(roundf(_38), _29.end.x)


		if _40 - _39 > _o03dc37c7:
			_40 -= 1.0

		if _40 - _39 < _o03dc37c7:
			_40 = minf(_39 + _o03dc37c7, _29.end.x)

		if _40 <= _39:
			continue

		draw_rect(Rect2(_39, roundf(_29.end.y - _36), _40 - _39, _36), _od737961d, true)





func _oa9133862(_41: Rect2, _42: float) -> void :
	var _43: float = roundf(_41.position.y + _42)
	var _44: PackedVector2Array = PackedVector2Array()

	_44.append(Vector2(line[0].x, _43))
	_44.append_array(line)
	_44.append(Vector2(line[line.size() - 1].x, _43))



	if line[line.size() - 1].x > line[0].x:
		draw_colored_polygon(_44, _oeb226850)

	if line.size() > 1:
		draw_polyline(line, _oc473e1d1, 1.0, false)


	if points.size() > _o2ee570b8:
		return

	for _45 in points:
		draw_marker(_45, _ob06e7ed8, _oc473e1d1)




func _o6770f766(_46: Rect2) -> void :
	var _47: Font = get_theme_font("font", "Label")


	var _48: float = _46.end.y + _oeffa081b

	var _49: String = Utils._o62585026(start_time)
	var _50: String = tr("EXCHANGE_CHART_NOW")

	draw_string_outline(_47, Vector2(_46.position.x, _48), _49, HORIZONTAL_ALIGNMENT_LEFT, _46.size.x, _oeffa081b, 3, Color.BLACK)
	draw_string(_47, Vector2(_46.position.x, _48), _49, HORIZONTAL_ALIGNMENT_LEFT, _46.size.x, _oeffa081b, _o2fcb9800)

	draw_string_outline(_47, Vector2(_46.position.x, _48), _50, HORIZONTAL_ALIGNMENT_RIGHT, _46.size.x, _oeffa081b, 3, Color.BLACK)
	draw_string(_47, Vector2(_46.position.x, _48), _50, HORIZONTAL_ALIGNMENT_RIGHT, _46.size.x, _oeffa081b, _o2fcb9800)




func draw_hover(_51: Rect2) -> void :
	var _52: Font = get_theme_font("font", "Label")
	var _53: Vector2 = points[hovered]
	var _54: Dictionary = buckets[hovered]

	draw_line(Vector2(_53.x, _51.position.y), Vector2(_53.x, _51.end.y), _o2976c043, 1.0, false)
	draw_marker(_53, _o6a64d10c, Color.WHITE)
	draw_marker(_53, _o6a64d10c - 2.0, _oc473e1d1)



	var _55: Vector2 = Vector2(
		clampf(_53.x - _o9031fe87.x * 0.5, _51.position.x, maxf(_51.position.x, _51.end.x - _o9031fe87.x)), 
		_51.position.y
	).round()

	draw_rect(Rect2(_55, _o9031fe87), _o4a5f418a, true)
	draw_rect(Rect2(_55, _o9031fe87), _o96d71f13, false, 1.0)

	var _56: String = Utils._o62585026(int(_54.timestamp))
	var _57: String = Utils._o1d4231fd(int(_54.price)) + tr("EXCHANGE_GOLD_SUFFIX")
	var _58: String = "x" + Utils._o1d4231fd(int(_54.quantity))

	draw_string(_52, _55 + Vector2(6.0, 15.0), _56, HORIZONTAL_ALIGNMENT_LEFT, _o9031fe87.x - 12.0, _oeffa081b, _o2fcb9800)
	draw_string(_52, _55 + Vector2(6.0, 33.0), _57, HORIZONTAL_ALIGNMENT_LEFT, _o9031fe87.x - 12.0, _oa6442259, _o67a00f99)
	draw_string(_52, _55 + Vector2(6.0, 33.0), _58, HORIZONTAL_ALIGNMENT_RIGHT, _o9031fe87.x - 12.0, _oa6442259, _o2fcb9800)




func update_hover(_59: Vector2) -> void :
	var _60: int = -1
	var _61: float = INF

	for _62 in range(points.size()):
		var _63: float = absf(points[_62].x - _59.x)

		if _63 < _61:
			_61 = _63
			_60 = _62


	var _64: float = _o2781c627().size.x / float(max(points.size(), 1))

	if _61 > maxf(_64, _o6a64d10c * 2.0):
		_60 = -1

	if _60 == hovered:
		return

	hovered = _60

	queue_redraw()


func handle_focus_entered() -> void :
	if points.is_empty():
		return

	hovered = points.size() - 1

	queue_redraw()






func _o81397ce9(_65: int) -> bool:
	if points.is_empty():
		return false

	var _66: int = (points.size() - 1 if hovered < 0 else hovered) + _65

	if _66 < 0 or _66 >= points.size():
		return false

	hovered = _66

	queue_redraw()

	return true







func draw_marker(_67: Vector2, _68: float, _69: Color) -> void :
	var _70: float = floorf(_68 * 0.5)

	draw_rect(Rect2(_67.x - _70, _67.y - _70, _68, _68), _69, true)






func _o2781c627() -> Rect2:
	return Rect2(
		_od85bb4f9, 
		_o214acec3, 
		size.x - _od85bb4f9 - _ob1770aba, 
		size.y - _o214acec3 - _of461ce9b
	)






func _oe544ba49(_71: int, _72: Rect2) -> float:
	var _73: int = end_time - start_time

	if _73 <= 0:
		return _72.position.x + _72.size.x * 0.5

	return _72.position.x + clampf(float(_71 - start_time) / float(_73), 0.0, 1.0) * _72.size.x







func _odb5f505c(_74: float, _75: Rect2, _76: float) -> float:
	var _77: float = _o0b3e63f2 - minimum_price

	if _77 <= 0.0:
		return _75.position.y + _76 * 0.5

	return _75.position.y + (1.0 - clampf((_74 - minimum_price) / _77, 0.0, 1.0)) * _76



func _draw() -> void :


	draw_rect(Rect2(Vector2.ZERO, size), _o70a6bf30, true)

	var _78: Rect2 = _o2781c627()

	if _78.size.x <= 0.0 or _78.size.y <= 0.0:
		return

	if buckets.is_empty():
		draw_empty_state()
		return

	var _79: float = _78.size.y * _o2b5b477f

	draw_grid(_78, _79)
	_o8bbe0577(_78, _79)
	_oa9133862(_78, _79)
	_o6770f766(_78)

	if hovered >= 0 and hovered < points.size():
		draw_hover(_78)

func _gui_input(_80: InputEvent) -> void :
	if _80 is InputEventMouseMotion:
		update_hover(_80.position)

		return


	if not has_focus():
		return

	if _80.is_action_pressed("ui_left") and _o81397ce9(-1):
		accept_event()
	elif _80.is_action_pressed("ui_right") and _o81397ce9(1):
		accept_event()

func _notification(_81: int) -> void :
	if _81 == NOTIFICATION_MOUSE_EXIT and hovered != -1:
		hovered = -1

		queue_redraw()
