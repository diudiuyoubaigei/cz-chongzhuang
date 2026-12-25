class_name AmbientShip

extends Node2D












var hull: Sprite2D
var mast: Sprite2D


var wake: BoatWake



var _ob5d43877: Dictionary = {}
var _oa434296a: Dictionary = {}


var key: String = ""


var _o314c5ca2: Dictionary = {}



var furl_position: float = -1.0


var _o0f937565: float = _of740f33a / 1000.0


var clock: float = 0.0


var bearing: float = 0.0
var row: int = 0
var column: int = 0


var _o06fabd7a: Array[int] = []


var _oa04e15e9: bool = false


var columns: Array[int] = []


var _o4e719912: float = 1.0






const _of740f33a: int = 375


const _o162c0eb8: float = 0.0001


const _o3339bef7: String = "_sailing"


const _o8a3b77df: String = "_furl"


const _of2d53291: float = 0.15


const _o6ca69749: PackedScene = preload("res://scenes/entities/boat_wake.tscn")




const _o00a7ae68: float = 29.0
const _o5de44aea: float = 6.0


const _ofca582d7: int = 2
const _o920bf6d1: int = 4










static func create(key: String, bearing: float, frame_ms: int = _of740f33a) -> AmbientShip:
	var ship: AmbientShip = AmbientShip.new()

	ship.key = key

	OmniaCompat.set_override_snap_2d_transforms(ship)
	for part in [BoatSheet._o39761fef, BoatSheet._od1e99f6d]:
		ship._ob5d43877[part] = Resources._oc3880461(key, part)
		ship._oa434296a[part] = Resources._oc3880461(key + _o3339bef7, part)
		ship._o314c5ca2[part] = Resources._oc3880461(key + _o8a3b77df, part)

	ship.hull = _oc639861a(ship._ob5d43877[BoatSheet._o39761fef], _ofca582d7)
	ship.mast = _oc639861a(ship._ob5d43877[BoatSheet._od1e99f6d], _o920bf6d1)
	ship.wake = _o6ca69749.instantiate() as BoatWake
	ship._o06fabd7a = _o3f83899f(ship._ob5d43877[BoatSheet._o39761fef])
	ship._o0f937565 = maxf(float(frame_ms), 1.0) / 1000.0
	ship.columns.assign(range(BoatSheet._o8a02662a))

	ship.hull.add_child(ship.wake)
	ship.add_child(ship.hull)
	ship.add_child(ship.mast)
	ship.face(bearing)

	return ship





static func _oc639861a(sheet: Texture2D, layer: int) -> Sprite2D:
	var part: Sprite2D = Sprite2D.new()

	part.texture = sheet
	part.hframes = BoatSheet._o8a02662a
	part.vframes = BoatSheet._o86600ea1
	part.centered = false
	part.z_index = layer
	OmniaCompat.set_override_snap_2d_transforms(part)
	if sheet != null:
		part.offset = Vector2(0, - sheet.get_height() / float(BoatSheet._o86600ea1))

	return part




static func _o3f83899f(sheet: Texture2D) -> Array[int]:
	var drawn: Array[int] = []
	var image: Image = sheet.get_image() if sheet != null else null

	drawn.assign(range(BoatSheet._o86600ea1))


	if image == null or image.is_empty():
		return drawn

	var height: int = image.get_height() / BoatSheet._o86600ea1

	drawn.clear()

	for index in BoatSheet._o86600ea1:

		if image.get_region(Rect2i(0, index * height, image.get_width(), height)).get_used_rect().has_area():
			drawn.append(index)

	return drawn








static func _o91394165(bearing: float, drawn: Array[int]) -> Vector2i:
	var facing: Vector2i = BoatSheet._o3a362304(bearing, BoatSheet._o86600ea1)


	if drawn.has(facing.x) or drawn.is_empty():
		return facing

	var nearest: float = INF

	for step in BoatSheet._ocf4bd2b7:
		var angle: float = step * PI / 4.0
		var direction: Vector2i = BoatSheet._o3a362304(angle, BoatSheet._o86600ea1)
		var off: float = absf(angle_difference(bearing, angle))


		if drawn.has(direction.x) and off < nearest - _o162c0eb8:
			nearest = off
			facing = direction

	return facing





func face(new_bearing: float) -> void :
	var direction: Vector2i = _o91394165(new_bearing, _o06fabd7a)

	bearing = new_bearing
	row = direction.x
	hull.flip_h = direction.y == 1
	mast.flip_h = direction.y == 1

	apply_frame()
	_od47287ca(_oa04e15e9)







func _od47287ca(under_sail: bool, furl: bool = true) -> void :
	var turning: bool = under_sail != _oa04e15e9

	_oa04e15e9 = under_sail


	if turning and furl and _o522b5740():
		if not _o58dd515c():
			furl_position = 0.0 if not under_sail else float(_o71681946())
	elif turning:
		furl_position = -1.0

	var sheets: Dictionary = _o4731465b()

	_ob110d7bf()


	if under_sail:
		columns = _ofae01783(sheets[BoatSheet._o39761fef])
	else:
		columns.assign(range(BoatSheet._o8a02662a))

	_o99cb5cae()
	apply_frame()


	if not under_sail:
		return

	_oe25a94a6(_o18ade620())

	wake._oe9576700()



func _o4731465b() -> Dictionary:
	var sheets: Dictionary = _oa434296a if _oa04e15e9 else _ob5d43877


	if sheets[BoatSheet._o39761fef] == null or sheets[BoatSheet._od1e99f6d] == null:
		return _ob5d43877

	return sheets


func _ob110d7bf() -> void :
	var sheets: Dictionary = _o4731465b()

	hull.texture = sheets[BoatSheet._o39761fef]
	mast.texture = sheets[BoatSheet._od1e99f6d]


	if not _o58dd515c():
		return

	mast.texture = _o314c5ca2[BoatSheet._od1e99f6d]


	if _o314c5ca2[BoatSheet._o39761fef] != null:
		hull.texture = _o314c5ca2[BoatSheet._o39761fef]


func _o522b5740() -> bool:
	return _o314c5ca2.get(BoatSheet._od1e99f6d) != null


func _o58dd515c() -> bool:
	return furl_position >= 0.0


func _o71681946() -> int:
	return BoatSheet._o8a02662a - 1


func _oacc3274b() -> int:
	return clampi(roundi(furl_position), 0, _o71681946())





func advance_furl(delta: float) -> void :
	var target: float = 0.0 if _oa04e15e9 else float(_o71681946())

	furl_position = move_toward(furl_position, target, delta / _of2d53291)


	if furl_position != target:
		return

	furl_position = -1.0

	_ob110d7bf()











func _oe25a94a6(bounds: Rect2) -> void :
	var course: Vector2 = Vector2.from_angle(bearing)
	var length: float = absf(course.x) * bounds.size.x + absf(course.y) * bounds.size.y

	var hull_scale: float = bounds.size.y / _o00a7ae68

	wake.wake_scale = sqrt(hull_scale)
	wake.half_beam = _o5de44aea * hull_scale


	var keel: Vector2 = Vector2(bounds.get_center().x, bounds.end.y - wake.half_beam)
	var seat: Vector2 = keel - course * (length / 2.0 - BoatWake._o1470e0c4)

	wake.wake_offset = Vector2(seat.dot(course.orthogonal()), seat.dot(course))
	wake.bow_reach = length - BoatWake._o1470e0c4



func _o18ade620() -> Rect2:
	var size: Vector2 = _o781cf218()
	var frame: Rect2 = Rect2(Vector2(0, - size.y), size)
	var image: Image = hull.texture.get_image() if hull.texture != null else null


	if image == null or image.is_empty():
		return frame

	var cell: Rect2i = Rect2i(Vector2i(column, row) * Vector2i(size), Vector2i(size))
	var used: Rect2 = Rect2(image.get_region(cell).get_used_rect())


	if hull.flip_h:
		used.position.x = size.x - used.end.x

	return Rect2(used.position + frame.position, used.size)





func _ofae01783(sheet: Texture2D) -> Array[int]:
	var level: Array[int] = []
	var size: Vector2i = Vector2i(_o781cf218())
	var image: Image = sheet.get_image() if sheet != null else null

	level.assign(range(BoatSheet._o8a02662a))


	if image == null or image.is_empty():
		return level

	var bottoms: Array[int] = []

	for index in level:
		bottoms.append(image.get_region(Rect2i(Vector2i(index, row) * size, size)).get_used_rect().end.y)

	var waterline: int = bottoms.max()

	level.clear()

	for index in bottoms.size():

		if bottoms[index] == waterline:
			level.append(index)

	return level


func _o394f0f6f() -> float:
	return _o4e719912


func _o781cf218() -> Vector2:
	if hull.texture == null:
		return Vector2.ZERO

	return Vector2(hull.texture.get_width() / float(hull.hframes), hull.texture.get_height() / float(hull.vframes))




func advance(delta: float) -> void :
	clock += delta / _o0f937565


	if _o58dd515c():
		advance_furl(delta)
		apply_frame()

	_o99cb5cae()


func _o99cb5cae() -> void :
	var next: int = columns[BoatSheet._o346aac12(clock, columns.size(), columns.size())]


	if next == column:
		return

	column = next

	apply_frame()



func apply_frame() -> void :
	var index: int = BoatSheet.get_frame_index(row, column, BoatSheet._o8a02662a)
	var furled: int = BoatSheet.get_frame_index(row, _oacc3274b(), BoatSheet._o8a02662a)

	hull.frame = furled if _o58dd515c() and hull.texture == _o314c5ca2.get(BoatSheet._o39761fef) else index
	mast.frame = furled if _o58dd515c() else index


func _process(delta: float) -> void :
	advance(delta)
