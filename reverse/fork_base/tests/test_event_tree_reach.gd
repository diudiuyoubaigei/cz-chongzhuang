extends GutTest










var state: EventState






const TREE: Dictionary = {"x": 169, "y": 55, "width": 4, "height": 3, "region": "Mudwich"}


const _o4daed80d: float = 8.0






func _o7594f807() -> void :
	state = EventState.new()
	state.tree = TREE.duplicate()


func _o936984ff() -> void :
	assert_eq(state._oc1b38c8d(), Rect2i(169, 53, 4, 3))


func _o1171a208() -> void :
	var _0: Rect2i = state._oc1b38c8d()
	var _1: int = _0.position.x
	var _2: int = _0.end.x - 1
	var _3: int = _0.position.y
	var _4: int = _0.end.y - 1

	assert_true(state._ob3adc246(Vector2i(_1 - 8, _4), _o4daed80d), "west")
	assert_true(state._ob3adc246(Vector2i(_2 + 8, _3), _o4daed80d), "east")
	assert_true(state._ob3adc246(Vector2i(_1, _3 - 8), _o4daed80d), "north")
	assert_true(state._ob3adc246(Vector2i(_2, _4 + 8), _o4daed80d), "south")

	assert_false(state._ob3adc246(Vector2i(_1 - 9, _4), _o4daed80d), "west, a tile further")
	assert_false(state._ob3adc246(Vector2i(_2 + 9, _3), _o4daed80d), "east, a tile further")
	assert_false(state._ob3adc246(Vector2i(_1, _3 - 9), _o4daed80d), "north, a tile further")
	assert_false(state._ob3adc246(Vector2i(_2, _4 + 9), _o4daed80d), "south, a tile further")


func _o4e290487() -> void :
	state.tree = {"x": 169, "y": 55}

	assert_eq(state._oc1b38c8d(), Rect2i(169, 55, 1, 1), "one tile")
	assert_true(state._ob3adc246(Vector2i(177, 55), _o4daed80d), "eight off it")
	assert_false(state._ob3adc246(Vector2i(178, 55), _o4daed80d), "nine off it")

	state.tree = {}

	assert_false(state._ob3adc246(Vector2i(169, 56), _o4daed80d), "no tree")
