extends GutTest












const _oef7bf279: float = 120.0
const _ofc906dcf: float = 64.0


const _o44b5cbe7: PackedVector2Array = [Vector2(0, 0), Vector2(400, 0), Vector2(800, 0), Vector2(0, 400), Vector2(400, 400), Vector2(800, 400)]


const _o5d48fa9f: int = 1234


const _oa892cd52: int = 200



const _ofbe63ef4: float = 0.1
const _ob1b44f7f: int = 40



const _ocda2cd19: float = 0.03


const _o67831618: float = 0.001










func walk(seed_value: int = _o5d48fa9f) -> ShowcasePath:
	return ShowcasePath.new(_o44b5cbe7, _oef7bf279, _ofc906dcf, seed_value)


func running(path: ShowcasePath) -> int:
	return 1 if path._o2c14b284 else 0


func _oe0930464(path: ShowcasePath) -> float:
	var from: int = running(path)

	return path._obd7f683d + ShowcasePath.get_duration(path.route[from], path.route[from + 1], _oef7bf279)





func visits(path: ShowcasePath, count: int) -> Array[int]:
	var seen: Array[int] = []

	for index in count:
		seen.append(path.stops[running(path)])
		path._o9bd3eebf(_oe0930464(path))

	return seen






func _of83b078e(path: ShowcasePath, from: float, steps: int) -> PackedFloat64Array:
	var lengths: PackedFloat64Array = PackedFloat64Array()
	var previous: Vector2 = path._o9bd3eebf(from)

	for index in steps:
		var length: float = 0.0

		for part in range(1, _ob1b44f7f + 1):
			var position: Vector2 = path._o9bd3eebf(from + (index + float(part) / _ob1b44f7f) * _ofbe63ef4)

			length += position.distance_to(previous)
			previous = position

		lengths.append(length)

	return lengths





func assert_one_pace(lengths: PackedFloat64Array) -> void :
	var expected: float = _oef7bf279 * _ofbe63ef4
	var shortest: float = expected
	var longest: float = 0.0

	for length in lengths:
		shortest = minf(shortest, length)
		longest = maxf(longest, length)

	assert_true(longest <= expected * (1.0 + _o67831618), "never faster: the longest step is %.4f px of %.4f" % [longest, expected])
	assert_true(shortest >= expected * (1.0 - ShowcasePath._o6dfbed3d - _ocda2cd19), "never slower than the turns allow: the shortest is %.4f px" % shortest)






func _ofba70274(actual: Vector2, expected: Vector2, message: String) -> void :
	assert_almost_eq(actual.distance_to(expected), 0.0, _o67831618, message)





func _o7515bb80() -> void :
	assert_one_pace(_of83b078e(walk(), 0.0, 3000))



func _oe936ef22() -> void :
	var path: ShowcasePath = walk()
	var elapsed: float = 0.0

	for index in 50:
		var from: int = running(path)

		elapsed += ShowcasePath.get_duration(path.route[from], path.route[from + 1], _oef7bf279)
		path._o9bd3eebf(elapsed)

		assert_almost_eq(path._obd7f683d, elapsed, _o67831618, "leg %d starts at the straight-line time" % index)



func _o8e8b626e() -> void :
	var path: ShowcasePath = ShowcasePath.new(PackedVector2Array([Vector2(0, 0), Vector2(400, 0), Vector2(400, 400)]), _oef7bf279, _ofc906dcf, _o5d48fa9f)

	path.route = PackedVector2Array([Vector2(0, 0), Vector2(400, 0), Vector2(400, 400)])
	path.stops = PackedInt32Array([0, 1, 2])

	var turn_at: float = 400.0 / _oef7bf279
	var middle: Vector2 = path._o9bd3eebf(turn_at)
	var glance: float = _ofbe63ef4 / _ob1b44f7f

	assert_between(middle.distance_to(Vector2(400, 0)), 1.0, _ofc906dcf, "near the stop, not on it")

	var before: Vector2 = path._o9bd3eebf(turn_at - glance).direction_to(path._o9bd3eebf(turn_at))
	var after: Vector2 = path._o9bd3eebf(turn_at).direction_to(path._o9bd3eebf(turn_at + glance))

	assert_lt(absf(before.angle_to(after)), 0.1, "the heading turns gently")



func _o41c24dc1() -> void :
	var arc: Dictionary = ShowcasePath._of449c3b2(Vector2(0, 0), Vector2(400, 0), Vector2(400, 400), _ofc906dcf)
	var cut: float = Vector2(400, 0).distance_to(arc.start)

	assert_between(cut, 1.0, _ofc906dcf, "it starts before the stop, within the turn length")
	_ofba70274(arc.end, Vector2(400, cut), "it ends the same distance along the leg out")
	_ofba70274(ShowcasePath._od5152404(arc, arc.length), arc.end, "the arc reaches its end")
	assert_almost_eq(arc.length, arc.radius * PI / 2.0, _o67831618, "a quarter turn")
	assert_true(ShowcasePath._of449c3b2(Vector2(0, 0), Vector2(400, 0), Vector2(800, 0), _ofc906dcf).is_empty(), "straight on needs no arc")



func _o48c837ab() -> void :
	var path: ShowcasePath = walk()
	var start: Vector2 = Vector2(200, 200)

	path._o95641034(start, Vector2.RIGHT, 30.0)

	var early: Vector2 = path._o9bd3eebf(30.5)

	_ofba70274(path._o9bd3eebf(30.0), start, "no jump")
	assert_almost_eq(early.y, start.y, _o67831618, "straight on")
	assert_between(early.x - start.x, _oef7bf279 * 0.5 * (1.0 - ShowcasePath._o6dfbed3d), _oef7bf279 * 0.5, "at the same pace")
	assert_gt((path.route[2] - path.route[1]).dot(Vector2.RIGHT), 0.0, "toward a stop ahead")

	assert_one_pace(_of83b078e(path, 30.0, 1000))




func _odece876c() -> void :
	var seen: Array[int] = visits(walk(), _oa892cd52)

	for index in range(1, seen.size()):
		assert_ne(seen[index], seen[index - 1], "not where it is, visit %d" % index)


		if index >= 2:
			assert_ne(seen[index], seen[index - 2], "not where it came from, visit %d" % index)


func _o4abab317() -> void :
	var seen: Array[int] = visits(walk(), _oa892cd52)
	var follows: Dictionary = {}

	for index in _o44b5cbe7.size():
		assert_has(seen, index, "stop %d visited" % index)

	for index in range(1, seen.size()):
		follows.get_or_add(seen[index - 1], {})[seen[index]] = true

	assert_gt(follows[seen[0]].size(), 1, "a stop is followed by more than one other")


func _oeee72c1c() -> void :
	assert_eq(visits(walk(), 30), visits(walk(), 30), "the same seed")
	assert_ne(visits(walk(), 30), visits(walk(_o5d48fa9f + 1), 30), "another seed")


func _od12fe808() -> void :
	var path: ShowcasePath = ShowcasePath.new(PackedVector2Array([Vector2(0, 0), Vector2(500, 0)]), _oef7bf279, _ofc906dcf, _o5d48fa9f)
	var seen: Array[int] = visits(path, 6)

	for index in range(1, seen.size()):
		assert_ne(seen[index], seen[index - 1], "visit %d" % index)


func _o8e157d5c() -> void :
	var path: ShowcasePath = walk()
	var position: Vector2 = path._o9bd3eebf(10000.0)

	assert_true(path._obd7f683d <= 10000.0, "the leg covering the moment")
	assert_true(10000.0 < _oe0930464(path), "and not the one after")
	assert_true(Rect2(0, 0, 800, 400).grow(_o67831618).has_point(position), "between the stops")


func _o22de1353() -> void :
	var single: ShowcasePath = ShowcasePath.new(PackedVector2Array([Vector2(5, 5)]), _oef7bf279, _ofc906dcf, _o5d48fa9f)
	var empty: ShowcasePath = ShowcasePath.new(PackedVector2Array(), _oef7bf279, _ofc906dcf, _o5d48fa9f)

	_ofba70274(single._o9bd3eebf(7.0), Vector2(5, 5), "one stop")
	_ofba70274(empty._o9bd3eebf(7.0), Vector2.ZERO, "no stops")





func _of0baaf6f() -> void :
	var camera: ShowcaseCamera = ShowcaseCamera.new()
	var pace: float = ShowcasePath._oc54f1df0 * MapParser.tile_size
	var delta: float = 1.0 / 60.0
	var target: Vector2 = Vector2(40, 40) * MapParser.tile_size

	add_child_autofree(camera)
	camera.set_process(false)
	camera._o3793af81(Vector2(100, 100))
	camera.start(Rect2i(0, 0, 200, 200), [{x = 20, y = 20}, {x = 90, y = 30}, {x = 70, y = 90}, {x = 15, y = 80}], _o5d48fa9f)
	camera._o675f8abe(target)


	for frame in 60:
		target += Vector2.RIGHT * pace * delta
		camera.follow(target)
		camera._process(delta)

	var before: Vector2 = camera.position

	camera.release()

	for frame in 600:
		camera._process(delta)

		var step: float = camera.position.distance_to(before)

		assert_true(step <= pace * delta * (1.0 + _o67831618) and step >= pace * delta * (1.0 - ShowcasePath._o6dfbed3d - _ocda2cd19), "frame %d after the handover keeps the pace: %.4f px" % [frame, step])


		if frame == 0:
			assert_almost_eq(camera.position.y, before.y, _o67831618, "heading the same way")

		before = camera.position

	assert_false(camera.following, "the local route leads")
