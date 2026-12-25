extends GutTest













var solid: Dictionary = {}






const _ob2405bde: Array[Vector2i] = [Vector2i(175, 154), Vector2i(176, 154), Vector2i(175, 155), Vector2i(176, 155)]


const _oe50ed89a: Vector2i = Vector2i(181, 154)






func _o7594f807() -> void :
	solid = {Vector2i(175, 155): true, Vector2i(176, 155): true, Vector2i(177, 155): true}


func _o02e9a83a(cell: Vector2i) -> bool:
	return solid.has(cell)


func _o82e59185() -> void :
	var target: Vector2i = Map._o2bfe8d69(_ob2405bde, _oe50ed89a, _o02e9a83a)

	assert_eq(target, Vector2i(176, 155), "the nearest solid cell")


func _o40a635ab() -> void :
	var cells: Array[Vector2i] = []


	for x in range(10, 13):
		for y in range(10, 13):
			cells.append(Vector2i(x, y))
			solid[Vector2i(x, y)] = true

	var target: Vector2i = Map._o2bfe8d69(cells, Vector2i(11, 11), _o02e9a83a)

	assert_ne(target, Vector2i(11, 11), "not the middle")
	assert_true(Map._odbbc5243(target, _o02e9a83a), "a cell with an open side")


func _o822b8231() -> void :
	var rug: Array[Vector2i] = [Vector2i(20, 20), Vector2i(21, 20)]

	assert_eq(Map._o2bfe8d69(rug, Vector2i(25, 20), _o02e9a83a), Vector2i(21, 20))


func _o4d5b410d() -> void :
	var edges: Array[Vector2i] = Map._o5f830cb1(_ob2405bde, _oe50ed89a, _o02e9a83a)

	assert_eq(edges, [Vector2i(176, 155), Vector2i(175, 155)] as Array[Vector2i])
