extends GutTest











const _o2ffb6b5b: Script = preload("res://scripts/utils/MobileInput.gd")


const _oac34ddc8: Vector2 = Vector2(480, 36)
const _o3cb5a4d5: Vector2 = Vector2(12, 90)






func _o3c492683() -> Control:
	var _0: Control = Control.new()

	_0.position = _oac34ddc8
	_0.size = Vector2(200, 300)

	var _1: Control = _o2ffb6b5b.new() as Control

	_1.override_control = _0
	_1.size = Vector2(100, 20)

	_0.add_child(_1)
	add_child_autofree(_0)

	return _1

func _o8a8c7438() -> void :
	var _2: Control = _o3c492683()
	var _3: Control = _2.override_control


	_3.position = _o3cb5a4d5

	_2.handle_showing()

	assert_ne(_3.position, _o3cb5a4d5, "the keyboard lifted it")
	assert_eq(_3.position.x, _o3cb5a4d5.x, "only lifted, never moved across")

	_2.handle_hiding()

	assert_eq(_3.position, _o3cb5a4d5)

func _o703bda61() -> void :
	var _4: Control = _o3c492683()
	var _5: Control = _4.override_control

	_4.handle_showing()
	_4.handle_hiding()

	assert_eq(_5.position, _oac34ddc8)

	_5.position = _o3cb5a4d5

	_4.handle_showing()
	_4.handle_hiding()

	assert_eq(_5.position, _o3cb5a4d5)



func _o2513d08b() -> void :
	var _6: Node2D = Node2D.new()
	var _7: Node = get_tree().current_scene

	get_tree().root.add_child(_6)
	get_tree().current_scene = _6

	var _8: Control = _o2ffb6b5b.new() as Control

	_8.size = Vector2(100, 20)
	add_child_autofree(_8)

	assert_null(_8._o2b136e48(), "nothing to move in game")

	_8.handle_showing()
	_8.handle_hiding()

	assert_eq(_6.position, Vector2.ZERO, "the world stays put")

	get_tree().current_scene = _7
	_6.free()
