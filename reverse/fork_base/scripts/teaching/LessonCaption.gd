class_name LessonCaption

extends PanelContainer










@onready var _o6e5fd1bb: PanelContainer = $"Rows/Strip Plate"
@onready var strip: TextureRect = $"Rows/Strip Plate/Strip"


@onready var _oe4b19c9d: HBoxContainer = $"Rows/Line/Keys"
@onready var text_label: Label = $"Rows/Line/Text"
@onready var skip_button: Button = $"Rows/Line/Skip"


@onready var _o5a63fb6a: HBoxContainer = $"Rows/Line/Skip Keys"
@onready var _o84486849: ColorRect = $"Rows/Line/Skip/Hold"






var _o73d3aee2: PackedScene = preload("res://resources/teaching/key_cap_row.tscn")


var hold_seconds: float = -1.0


var tap_frame: int = -1






const _o22a9cd52: float = 6.0


const _o8e30a6eb: float = 1.0 / 3.0



const _o9ceca125: float = 260.0


const _oa6cf72b9: float = 8.0



const _o976c7f0c: String = "map"


const _oc3fc6705: float = 0.6






signal skipped()






func _ready() -> void :
	skip_button.pressed.connect(skipped.emit)

	set_hold(-1.0)







func _o43030e4e(text: String, keys: Array, picture: Texture2D, button: String = LessonRunner._o6c2aa446) -> void :
	text_label.text = text
	skip_button.text = button
	text_label.visible = not text.is_empty()

	_ofe3b454a()

	for child in _oe4b19c9d.get_children():
		child.free()

	for key in keys:
		var row: KeyCapRow = _o73d3aee2.instantiate() as KeyCapRow

		_oe4b19c9d.add_child(row)
		row.set_key(str(key))

	_oe4b19c9d.visible = _oe4b19c9d.get_child_count() > 0

	_o6e5fd1bb.visible = picture != null

	if picture != null:
		strip.set("spritesheet", picture)

	_o9728a5da()
	reset_size()


func _ofe3b454a() -> void :
	var font: Font = text_label.get_theme_font("font")
	var font_size: int = text_label.get_theme_font_size("font_size")
	var wide: bool = font.get_string_size(text_label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > _o9ceca125


	text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART if wide else TextServer.AUTOWRAP_OFF
	text_label.custom_minimum_size.x = _o9ceca125 if wide else 0.0


func _o9728a5da() -> void :
	for child in _o5a63fb6a.get_children():
		child.free()

	_o5a63fb6a.visible = InputGlyphs._ode4fd6e0()

	if _o5a63fb6a.visible:
		var row: KeyCapRow = _o73d3aee2.instantiate() as KeyCapRow

		_o5a63fb6a.add_child(row)
		row.set_key(_o976c7f0c)




func set_hold(seconds: float) -> void :
	hold_seconds = seconds
	_o84486849.anchor_right = clampf(seconds / _oc3fc6705, 0.0, 1.0)
	_o84486849.offset_right = 0.0





func _o444254dc(pressed: bool) -> bool:
	if tap_frame >= 0 and Engine.get_process_frames() - tap_frame <= 1:
		tap_frame = -1

		return true

	return pressed and hold_seconds < 0.0
















func _o3d076ba4(target: Rect2, screen: Rect2, blocks: Array[Rect2] = []) -> bool:
	var room: Rect2 = screen.grow( - _o22a9cd52)
	var own: Vector2 = get_combined_minimum_size()

	size = own

	if target.size == Vector2.ZERO:
		position = Vector2(room.get_center().x - own.x * 0.5, room.position.y)

		return true

	var dock: Rect2 = target
	var avoid: Array[Rect2] = [target]

	for block in blocks:
		avoid.append(block)

		if block.intersects(target):
			dock = dock.merge(block)

	var middle: Vector2 = target.get_center() - own * 0.5
	var spots: Dictionary = {
		SIDE_TOP: Vector2(middle.x, dock.position.y - _o22a9cd52 - own.y), 
		SIDE_BOTTOM: Vector2(middle.x, dock.end.y + _o22a9cd52), 
		SIDE_RIGHT: Vector2(dock.end.x + _o22a9cd52, middle.y), 
		SIDE_LEFT: Vector2(dock.position.x - _o22a9cd52 - own.x, middle.y)
	}
	var sides: Array[int] = [SIDE_TOP, SIDE_BOTTOM, SIDE_RIGHT, SIDE_LEFT]



	match _o5a34e999(dock, screen):
		SIDE_BOTTOM:
			sides = [SIDE_TOP, SIDE_RIGHT, SIDE_LEFT, SIDE_BOTTOM]
		SIDE_TOP:
			sides = [SIDE_BOTTOM, SIDE_RIGHT, SIDE_LEFT, SIDE_TOP]
		SIDE_RIGHT:
			sides = [SIDE_LEFT, SIDE_TOP, SIDE_BOTTOM, SIDE_RIGHT]
		SIDE_LEFT:
			sides = [SIDE_RIGHT, SIDE_TOP, SIDE_BOTTOM, SIDE_LEFT]



	if dock != target and dock.size.y > dock.size.x:
		var beside: Array[int] = [SIDE_RIGHT, SIDE_LEFT]

		for side in sides:
			if not side in beside:
				beside.append(side)

		sides = beside

	for side in sides:
		var spot: Variant = _o096a8322(spots[side], own, side, room, avoid, dock)

		if spot != null:
			position = spot

			return true


	var open: Variant = _o9eedb0ff(spots[sides[0]], own, room, avoid)

	position = open if open != null else _o347f1668(spots[sides[0]], own, room)

	return false









func _od30aae27(target: Rect2, screen: Rect2, side: int) -> bool:
	var room: Rect2 = screen.grow( - _o22a9cd52)
	var own: Vector2 = get_combined_minimum_size()
	var middle: Vector2 = target.get_center() - own * 0.5
	var spots: Dictionary = {
		SIDE_TOP: Vector2(middle.x, target.position.y - _o22a9cd52 - own.y), 
		SIDE_BOTTOM: Vector2(middle.x, target.end.y + _o22a9cd52), 
		SIDE_RIGHT: Vector2(target.end.x + _o22a9cd52, middle.y), 
		SIDE_LEFT: Vector2(target.position.x - _o22a9cd52 - own.x, middle.y)
	}


	if not spots.has(side) or target.size == Vector2.ZERO:
		return false

	var spot: Vector2 = _o347f1668(spots[side], own, room)


	if Rect2(spot, own).intersects(target):
		return false

	size = own
	position = spot

	return true











static func _oe10434d5(spot: Vector2, box: Vector2, side: int, room: Rect2, avoid: Array[Rect2], dock: Rect2 = Rect2()) -> Variant:
	var start: Vector2 = _o347f1668(spot, box, room)
	var along: Vector2 = Vector2.RIGHT if side == SIDE_TOP or side == SIDE_BOTTOM else Vector2.DOWN
	var length: float = box.dot(along)



	if not is_zero_approx((start - spot).dot(Vector2.ONE - along)):
		return null

	var offsets: Array[float] = [0.0]
	var best: Variant = null
	var best_distance: float = INF


	for rect in avoid:
		offsets.append((rect.end - start).dot(along) + _o22a9cd52)
		offsets.append((rect.position - start).dot(along) - _o22a9cd52 - length)

	for offset in offsets:

		if absf(offset) >= best_distance:
			continue

		var placed: Rect2 = Rect2(start + along * offset, box)


		if room.encloses(placed) and not _oc7043e37(placed, avoid) and _o4ffe6f35(placed, dock, side):
			best = placed.position
			best_distance = absf(offset)

	return best












static func _o096a8322(spot: Vector2, box: Vector2, side: int, room: Rect2, avoid: Array[Rect2], dock: Rect2 = Rect2()) -> Variant:
	var slid: Variant = _oe10434d5(spot, box, side, room, avoid, dock)


	if slid != null:
		return slid

	var clear: Variant = _o2d66403c(spot, box, side, room, avoid)


	return clear if clear != null and _o4ffe6f35(Rect2(clear, box), dock, side) else null








static func _o4ffe6f35(placed: Rect2, dock: Rect2, side: int) -> bool:

	if not dock.has_area():
		return true

	var across: bool = side == SIDE_TOP or side == SIDE_BOTTOM
	var axis: Vector2 = Vector2.RIGHT if across else Vector2.DOWN
	var shared: float = minf(placed.end.dot(axis), dock.end.dot(axis)) - maxf(placed.position.dot(axis), dock.position.dot(axis))
	var level: bool = shared >= minf(placed.size.dot(axis), dock.size.dot(axis)) * 0.5
	var reach: float = _o22a9cd52 + (placed.size.y if across else placed.size.x)
	var out: float = 0.0

	match side:
		SIDE_TOP:
			out = dock.position.y - placed.end.y
		SIDE_BOTTOM:
			out = placed.position.y - dock.end.y
		SIDE_LEFT:
			out = dock.position.x - placed.end.x
		SIDE_RIGHT:
			out = placed.position.x - dock.end.x

	return level and out <= reach










static func _o2d66403c(spot: Vector2, box: Vector2, side: int, room: Rect2, avoid: Array[Rect2]) -> Variant:
	var placed: Rect2 = Rect2(_o347f1668(spot, box, room), box)


	for pass_index in avoid.size() + 1:
		var covered: Variant = null

		for rect in avoid:
			if placed.intersects(rect):
				covered = rect

				break

		if covered == null:
			return placed.position

		var hit: Rect2 = covered

		match side:
			SIDE_TOP:
				placed.position.y = hit.position.y - _o22a9cd52 - box.y
			SIDE_BOTTOM:
				placed.position.y = hit.end.y + _o22a9cd52
			SIDE_LEFT:
				placed.position.x = hit.position.x - _o22a9cd52 - box.x
			SIDE_RIGHT:
				placed.position.x = hit.end.x + _o22a9cd52

		if not room.encloses(placed):
			return null

	return null








static func _o9eedb0ff(want: Vector2, box: Vector2, room: Rect2, avoid: Array[Rect2]) -> Variant:
	var best: Variant = null
	var best_distance: float = INF
	var y: float = room.position.y

	while y + box.y <= room.end.y:
		var x: float = room.position.x

		while x + box.x <= room.end.x:
			var placed: Rect2 = Rect2(Vector2(x, y), box)
			var distance: float = placed.position.distance_squared_to(want)


			if distance < best_distance and not _oc7043e37(placed, avoid):
				best = placed.position
				best_distance = distance

			x += _oa6cf72b9

		y += _oa6cf72b9

	return best





static func _oc7043e37(placed: Rect2, avoid: Array[Rect2]) -> bool:
	for rect in avoid:
		if placed.intersects(rect):
			return true

	return false





static func _o5a34e999(target: Rect2, screen: Rect2) -> int:
	var centre: Vector2 = (target.get_center() - screen.position) / screen.size
	var distances: Dictionary = {
		SIDE_LEFT: centre.x, SIDE_RIGHT: 1.0 - centre.x, SIDE_TOP: centre.y, SIDE_BOTTOM: 1.0 - centre.y
	}
	var nearest: int = -1
	var best: float = _o8e30a6eb

	for side in distances:
		if distances[side] < best:
			best = distances[side]
			nearest = side

	return nearest






static func _o347f1668(point: Vector2, box: Vector2, room: Rect2) -> Vector2:
	return Vector2(
		clampf(point.x, room.position.x, maxf(room.end.x - box.x, room.position.x)), 
		clampf(point.y, room.position.y, maxf(room.end.y - box.y, room.position.y))
	)


func _input(event: InputEvent) -> void :
	if not is_visible_in_tree() or not event is InputEventJoypadButton or not event.is_action(_o976c7f0c):
		return

	if event.is_pressed() and not event.is_echo():
		set_hold(0.0)
	elif not event.is_pressed() and hold_seconds >= 0.0:
		tap_frame = Engine.get_process_frames()

		set_hold(-1.0)


func _process(delta: float) -> void :
	if hold_seconds < 0.0:
		return

	if not is_visible_in_tree():
		set_hold(-1.0)

		return

	set_hold(hold_seconds + delta)

	if hold_seconds >= _oc3fc6705:
		set_hold(-1.0)
		skipped.emit()
