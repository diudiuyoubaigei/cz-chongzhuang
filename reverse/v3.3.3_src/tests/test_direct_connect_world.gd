extends GutTest









var menu: Node






const _o422f0f76 = preload("res://scripts/Menu.gd")


const _od0bc608a: Dictionary = {"host": "10.0.0.8", "port": 9001}






func _o7594f807() -> void :
	menu = _o422f0f76.new()


func _o8d502f94() -> void :
	menu.free()


func _of278b9ac() -> void :
	menu._o1751a46a = _od0bc608a.duplicate()

	var _0: Dictionary = await menu._o5decd0bb()

	assert_eq(_0, _od0bc608a)
	assert_false(menu.world_list_pending, "a world list was asked for")
	assert_eq(menu._o8b84b0e3, 0, "the press waited on the list")
