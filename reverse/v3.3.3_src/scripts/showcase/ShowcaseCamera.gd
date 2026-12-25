class_name ShowcaseCamera

extends Node2D





















var path: ShowcasePath = null


var time: float = 0.0


var bounds: Rect2 = Rect2()


var view_size: Vector2 = Vector2.ZERO


var grid_position: Vector2i = Vector2i.ZERO


var region: int = -1


var live_target: Vector2 = Vector2.ZERO


var _o5bb73da5: float = 0.0


var following: bool = false


var heading: Vector2 = Vector2.ZERO







const _odbb3eba5: float = 1.5


const _o722a65cb: float = 3.0


const _o7262e25b: float = 3.0






signal region_changed(region: int)










func start(box: Rect2i, waypoints: Array, seed_value: int) -> void :
	var points: PackedVector2Array = PackedVector2Array()

	for waypoint in waypoints:
		points.append(MapParser._od3833b97(Vector2i(int(waypoint.x), int(waypoint.y))))

	bounds = Rect2(box.position * MapParser.tile_size, box.size * MapParser.tile_size)
	path = ShowcasePath.new(points, ShowcasePath._oc54f1df0 * MapParser.tile_size, ShowcasePath._o4d388e55 * MapParser.tile_size, seed_value)

	seek(0.0)




func _o3793af81(screen: Vector2) -> void :
	view_size = screen / _odbb3eba5





func follow(target: Vector2) -> void :
	live_target = target
	following = true




func _o675f8abe(target: Vector2) -> void :
	follow(target)

	_o5bb73da5 = 1.0

	place(target)


	heading = Vector2.ZERO




func _of1813671(target: Vector2) -> bool:
	return position.distance_to(target) <= _o7262e25b * MapParser.tile_size



func release() -> void :

	if not following:
		return

	following = false
	_o5bb73da5 = 0.0

	path._o95641034(position, heading, time)





func seek(seconds: float) -> void :
	time = seconds
	place(path._o9bd3eebf(time).lerp(live_target, smoothstep(0.0, 1.0, _o5bb73da5)))





func place(target: Vector2) -> void :
	var placed: Vector2 = _o0dc1cc0d(target, bounds, view_size)


	if not placed.is_equal_approx(position):
		heading = position.direction_to(placed)

	position = placed
	grid_position = MapParser._o459270e2(Vector2i(position))

	var current: int = MapParser._o13d780bb(grid_position)


	if current != region:
		region = current
		region_changed.emit(region)







static func _o0dc1cc0d(target: Vector2, area: Rect2, view: Vector2) -> Vector2:

	if not area.has_area():
		return target

	var half: Vector2 = view / 2.0
	var low: Vector2 = area.position + half
	var high: Vector2 = area.end - half

	return Vector2(
		clampf(target.x, low.x, high.x) if low.x <= high.x else area.get_center().x, 
		clampf(target.y, low.y, high.y) if low.y <= high.y else area.get_center().y
	)






func _o25ad642b(screen: Vector2) -> Transform2D:
	return Transform2D(0.0, Vector2(_odbb3eba5, _odbb3eba5), 0.0, screen / 2.0 - position * _odbb3eba5)


func _process(delta: float) -> void :

	if path == null:
		return

	_o5bb73da5 = move_toward(_o5bb73da5, 1.0 if following else 0.0, delta / _o722a65cb)

	seek(time + delta)
