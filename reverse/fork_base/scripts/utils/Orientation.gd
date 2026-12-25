class_name Orientation

extends RefCounted









enum Points{Up, UpRight, Right, DownRight, Down, DownLeft, Left, UpLeft}


const _o89aa114b: float = PI / 8



const _ob782f73f: float = PI / 24









static func get_suffix(_0: Points, _1: bool = false, _2: bool = false) -> String:
	if _2:
		match _0:
			Points.Up: return "_up"
			Points.UpRight: return "_up_right"
			Points.Right: return "_right"
			Points.DownRight: return "_down_right"
			Points.Down: return "_down"
			Points.DownLeft:
				if _1: return "_down_left"
				return "_down_right"
			Points.Left:
				if _1: return "_left"
				return "_right"
			Points.UpLeft:
				if _1: return "_up_left"
				return "_up_right"
			_: return "_down"


	match _0:
		Points.Up: return "_up"
		Points.Right, Points.UpRight, Points.DownRight: return "_right"
		Points.Left, Points.UpLeft, Points.DownLeft:
			if _1: return "_left"
			return "_right"
		_: return "_down"


static func _o74cf157d(_3: float) -> Points:
	if _3 <= - PI / 3 and _3 > -2 * PI / 3:
		return Points.Up
	elif _3 <= PI / 3 and _3 > - PI / 3:
		return Points.Right
	elif _3 <= 2 * PI / 3 and _3 > PI / 3:
		return Points.Down

	return Points.Left



static func _o0746371a(_4: float) -> Points:

	if _4 < 0:
		_4 += 2 * PI


	var _5: int = int((_4 + PI / 8) / (PI / 4)) % 8

	match _5:
		0: return Points.Right
		1: return Points.DownRight
		2: return Points.Down
		3: return Points.DownLeft
		4: return Points.Left
		5: return Points.UpLeft
		6: return Points.Up
		7: return Points.UpRight

	return Points.Down







static func _o1c13ac6c(_6: Vector2, _7: int = -1) -> Points:
	var _8: float = _6.angle()
	var _9: Points = _o0746371a(_8)

	if _7 == -1 or _7 == _9:
		return _9


	var _10: float = Vector2(_o498becdb(_7)).angle()

	if absf(angle_difference(_8, _10)) <= _o89aa114b + _ob782f73f:
		return _7 as Points

	return _9



static func _o124704dc(_11: int) -> Points:
	match _11:
		0: return Points.Up
		1: return Points.Down
		2: return Points.Left
		3: return Points.Right

	return Points.Down



static func _o498becdb(_12: Points) -> Vector2i:
	match _12:
		Points.Up: return Vector2i(0, -1)
		Points.Down: return Vector2i(0, 1)
		Points.Left: return Vector2i(-1, 0)
		Points.Right: return Vector2i(1, 0)
		Points.UpLeft: return Vector2i(-1, -1)
		Points.UpRight: return Vector2i(1, -1)
		Points.DownLeft: return Vector2i(-1, 1)
		Points.DownRight: return Vector2i(1, 1)

	return Vector2i(0, 1)



static func _o24ec3cef(_13: Points) -> int:
	match _13:
		Points.Up, Points.UpLeft, Points.UpRight: return 0
		Points.Down, Points.DownLeft, Points.DownRight: return 1
		Points.Left: return 2
		Points.Right: return 3

	return 1
