extends GutTest












var announced: Array = []






const _o9262bdc8: String = "winterlight"
const _o4e0dbc2a: String = "valentines"








func _o7594f807() -> void :
	StateHub.store.clear()

	announced = []

	StateHub.store.level_changed.connect(_ocafb4eea)


func _o8d502f94() -> void :
	StateHub.store.level_changed.disconnect(_ocafb4eea)
	StateHub.store.clear()


func _ocafb4eea(_0: String, _1: int) -> void :
	announced.append([_0, _1])








func _o77028d22(_2: String, _3: int, _4: int = 100) -> Dictionary:
	return {
		"opcode": Opcodes.Store.Global, 
		"key": _2, 
		"global_points": _4, 
		"global_level": _3, 
		"next_level_points": 1660, 
		"prev_level_points": 0, 
		"contributors": [{"name": "bob", "count": 3}]
	}





func _o4fd6ef35(_5: String, _6: int) -> Dictionary:
	return {
		"opcode": Opcodes.Store.Open, 
		"key": _5, 
		"currency": "gold", 
		"restricted": false, 
		"global": true, 
		"virtual": false, 
		"items": [], 
		"global_points": 50, 
		"global_level": _6, 
		"next_level_points": 1660, 
		"prev_level_points": 0, 
		"contributors": [], 
		"allowed_items": []
	}


func _o50e6e6c9() -> Store:
	var _7: Store = (load("res://scenes/gui/elements/store.tscn") as PackedScene).instantiate() as Store

	add_child_autofree(_7)

	return _7




func _oc3359e04() -> void :
	StateHub._oac2e30ea(_o77028d22(_o9262bdc8, 3))

	assert_eq(StateHub.store._oc54556d5(_o9262bdc8), 3, "the level is kept for its store")
	assert_eq(announced, [[_o9262bdc8, 3]], "and announced once")
	assert_eq(StateHub.store.key, "", "no store was opened by it")
	assert_eq(StateHub.store.global_level, 0, "and no open-store field was written")


func _o125a3810() -> void :
	assert_eq(StateHub.store._oc54556d5(_o9262bdc8), 0, "nothing reported yet")


func _o24c9e911() -> void :
	StateHub.store.apply(_o77028d22(_o9262bdc8, 2, 1700))
	StateHub.store.apply(_o77028d22(_o9262bdc8, 2, 1800))
	StateHub.store.apply(_o77028d22(_o9262bdc8, 3, 3500))

	assert_eq(announced, [[_o9262bdc8, 2], [_o9262bdc8, 3]], "only the moves are announced")


func _o95c02729() -> void :
	StateHub.store.apply(_o4fd6ef35(_o4e0dbc2a, 7))
	StateHub.store.apply(_o77028d22(_o9262bdc8, 4, 6000))

	assert_eq(StateHub.store.global_level, 7, "the open store keeps its own level")
	assert_eq(StateHub.store.global_points, 50, "and its own points")
	assert_eq(StateHub.store._oc54556d5(_o9262bdc8), 4, "the broadcast store is cached")
	assert_eq(StateHub.store._oc54556d5(_o4e0dbc2a), 7, "and so is the open one, from its open payload")


func _ob0170355() -> void :
	StateHub.store.apply(_o4fd6ef35(_o9262bdc8, 1))
	StateHub.store.apply(_o77028d22(_o9262bdc8, 2, 1700))

	assert_eq(StateHub.store.global_level, 2, "the open store moves up")
	assert_eq(StateHub.store.global_points, 1700, "with its points")
	assert_eq(StateHub.store._oc54556d5(_o9262bdc8), 2, "and the cache with it")


func _o44923919() -> void :
	StateHub.store.apply(_o77028d22(_o9262bdc8, 5))
	StateHub.store.clear()

	assert_eq(StateHub.store._oc54556d5(_o9262bdc8), 0, "forgotten")




func _o576d6d4a() -> void :
	var _8: Store = _o50e6e6c9()

	_8._o56995e5a(_o77028d22(_o9262bdc8, 4, 6000))

	assert_false(_8.global, "the panel is not a community store")
	assert_eq(_8.global_points, 0, "its points are untouched")


func _o71ea1e7c() -> void :
	var _9: Store = _o50e6e6c9()

	_9._o420b3907(_o4fd6ef35(_o4e0dbc2a, 7))
	_9._o56995e5a(_o77028d22(_o9262bdc8, 4, 6000))

	assert_eq(_9.global_level, 7, "another store's level does not land on the bar")
	assert_eq(_9.global_points, 50, "nor its points")

	_9._o56995e5a(_o77028d22(_o4e0dbc2a, 8, 9000))

	assert_eq(_9.global_level, 8, "its own store's level does")
	assert_eq(_9.global_points, 9000, "and its points")
