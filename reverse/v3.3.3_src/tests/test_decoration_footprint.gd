extends GutTest












const _o21ba5ce7: Vector2i = Vector2i(40, 30)


const _o427f134a: Dictionary = {"width": 4, "height": 2, "rotations": {"right": {"width": 2, "height": 4}}}








func _odbf9053f(_0: int) -> Decoration:
	var _1: Decoration = autofree(Decoration.new()) as Decoration

	_1.position = Vector2(MapParser._o66ae2dbe(_o21ba5ce7))
	_1._o23e77e64 = _0

	var _2: Vector2i = _1._o00da939a(_o427f134a)

	_1._o5c03d502(_2.x, _2.y)

	return _1

func _o24b2e3df() -> void :
	var _3: Decoration = autofree(Decoration.new()) as Decoration

	_3.position = Vector2(MapParser._o66ae2dbe(_o21ba5ce7))

	assert_eq(_3.get_footprint(), Rect2i(_o21ba5ce7, Vector2i.ONE))

func _o6e4c8e95() -> void :
	assert_eq(_odbf9053f(0).get_footprint(), Rect2i(_o21ba5ce7.x, _o21ba5ce7.y - 1, 4, 2))

func _o9c0e577d() -> void :
	assert_eq(_odbf9053f(90).get_footprint().size, Vector2i(2, 4), "turned right")
	assert_eq(_odbf9053f(270).get_footprint().size, Vector2i(2, 4), "turned left draws the right one flipped")
	assert_eq(_odbf9053f(180).get_footprint().size, Vector2i(4, 2), "no size of its own for up")
	assert_eq(_odbf9053f(90).get_footprint().position, Vector2i(_o21ba5ce7.x, _o21ba5ce7.y - 3), "still grown up from the anchor")



func _o4aa2e07c() -> void :
	var _4: Rect2i = _odbf9053f(0).get_footprint().grow(1)

	assert_true(_4.has_point(Vector2i(_o21ba5ce7.x + 2, _o21ba5ce7.y + 1)), "below its middle")
	assert_true(_4.has_point(Vector2i(_o21ba5ce7.x + 3, _o21ba5ce7.y - 2)), "above its far end")


	assert_true(_4.has_point(Vector2i(_o21ba5ce7.x + 4, _o21ba5ce7.y)))
	assert_false(_4.has_point(Vector2i(_o21ba5ce7.x + 5, _o21ba5ce7.y)), "two tiles off is out of reach")
