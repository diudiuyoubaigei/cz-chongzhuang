extends GutTest














const _o2ffb6b5b = preload("res://scripts/utils/MobileInput.gd")


const _oac34ddc8: Vector2 = Vector2(480, 36)
const _o3cb5a4d5: Vector2 = Vector2(12, 90)


const _o8ad1707e: Vector2 = Vector2(100, 20)






func _o3c492683(offset: float = 0.0, parent: Node = self) -> Control:
	var panel: Control = Control.new()

	panel.position = _oac34ddc8
	panel.size = Vector2(200, 300)

	var field: Control = _o2ffb6b5b.new() as Control

	field.override_control = panel
	field.size = _o8ad1707e
	field.position = Vector2(0, offset)

	panel.add_child(field)

	if parent == self:
		add_child_autofree(panel)
	else:
		parent.add_child(panel)

	return field


func _o77291459(top: float) -> int:
	var screen: Rect2 = get_viewport().get_visible_rect()
	var keyboard: int = 0

	while keyboard_top(keyboard) > top and keyboard < 100000:
		keyboard += 1

	return keyboard if screen.has_area() else 0


func keyboard_top(keyboard: int) -> float:
	return _o2ffb6b5b._odc9ceb22(get_viewport().get_visible_rect(), float(DisplayServer.window_get_size().y), keyboard)


func _o489c6d31(field: Control) -> Rect2:
	return field.get_global_transform_with_canvas() * Rect2(Vector2.ZERO, field.size)

func _o8a8c7438() -> void :
	var field: Control = _o3c492683(200.0)
	var panel: Control = field.override_control


	panel.position = _o3cb5a4d5

	field.handle_showing(_o77291459(_o489c6d31(field).position.y))

	assert_ne(panel.position, _o3cb5a4d5, "the keyboard lifted it")
	assert_eq(panel.position.x, _o3cb5a4d5.x, "only lifted, never moved across")

	field.handle_hiding()

	assert_eq(panel.position, _o3cb5a4d5)

func _o703bda61() -> void :
	var field: Control = _o3c492683(200.0)
	var panel: Control = field.override_control

	field.handle_showing(_o77291459(_o489c6d31(field).position.y))
	field.handle_hiding()

	assert_eq(panel.position, _oac34ddc8)

	panel.position = _o3cb5a4d5

	field.handle_showing(_o77291459(_o489c6d31(field).position.y))
	field.handle_hiding()

	assert_eq(panel.position, _o3cb5a4d5)


func _o2952867d() -> void :
	var field: Control = _o3c492683(200.0)
	var keyboard: int = _o77291459(_o489c6d31(field).position.y + 4.0)

	field.handle_showing(keyboard)

	assert_almost_eq(_o489c6d31(field).end.y + _o2ffb6b5b._oc4f0f68a, keyboard_top(keyboard), 0.01, "just clear")


func _od7a4849c() -> void :
	var field: Control = _o3c492683(0.0)
	var panel: Control = field.override_control

	field.handle_showing(_o77291459(_o489c6d31(field).end.y + 40.0))

	assert_eq(panel.position, _oac34ddc8, "not lifted")


func _oe41b0752() -> void :
	var field: Control = _o3c492683(40.0)
	var screen: Rect2 = get_viewport().get_visible_rect()

	field.size = Vector2(100, screen.size.y * 0.8)

	field.handle_showing(_o77291459(screen.position.y + screen.size.y * 0.5))

	assert_almost_eq(_o489c6d31(field).position.y, screen.position.y + _o2ffb6b5b._oc4f0f68a, 0.01, "top at the top")


func _o0c206ae3() -> void :
	var holder: Control = Control.new()

	holder.scale = Vector2(0.5, 0.5)
	add_child_autofree(holder)

	var field: Control = _o3c492683(300.0, holder)
	var keyboard: int = _o77291459(_o489c6d31(field).position.y + 2.0)

	field.handle_showing(keyboard)

	assert_almost_eq(_o489c6d31(field).end.y + _o2ffb6b5b._oc4f0f68a, keyboard_top(keyboard), 0.01, "just clear")


func _o1f394a6e() -> void :
	var field: Control = _o3c492683(200.0)
	var panel: Control = field.override_control
	var full: int = _o77291459(_o489c6d31(field).position.y)

	field.handle_showing(full / 2)
	field.handle_showing(full)

	var stepped: Vector2 = panel.position

	field.handle_hiding()
	field.handle_showing(full)

	assert_eq(stepped, panel.position, "the same lift as at once")



func _o2513d08b() -> void :
	var game: Node2D = Node2D.new()
	var previous: Node = get_tree().current_scene

	get_tree().root.add_child(game)
	get_tree().current_scene = game

	var field: Control = _o2ffb6b5b.new() as Control

	field.size = _o8ad1707e
	add_child_autofree(field)

	assert_null(field._o2b136e48(), "nothing to move in game")


	field.modify_gui = true

	assert_null(field._o2b136e48(), "no interface to lift")

	field.handle_showing(200)
	field.handle_hiding()

	assert_eq(game.position, Vector2.ZERO, "the world stays put")

	get_tree().current_scene = previous
	game.free()
