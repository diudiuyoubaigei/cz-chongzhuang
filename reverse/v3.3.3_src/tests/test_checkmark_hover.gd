extends GutTest












var checkmark: Checkmark
var viewport: SubViewport


var saved_touch: bool = false





func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e

	Platform._o8fc0f70e = false

	viewport = SubViewport.new()
	viewport.size = Vector2i(400, 400)

	add_child_autofree(viewport)

	checkmark = (load("res://resources/checkmark.tscn") as PackedScene).instantiate() as Checkmark
	checkmark.position = Vector2(40, 40)
	checkmark.size = Vector2(20, 20)

	viewport.add_child(checkmark)

func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch





func point_at(at: Vector2) -> void :
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()

	motion.position = at
	motion.global_position = at

	viewport.push_input(motion, true)

func _o2cffd8b2() -> void :
	point_at(Vector2(50, 50))

	await get_tree().process_frame

	assert_eq(checkmark.texture_normal, checkmark.unchecked_hover_texture, "hovered while the pointer is over it")


	checkmark.position = Vector2(300, 300)

	await get_tree().process_frame

	assert_eq(checkmark.texture_normal, checkmark.unchecked_texture, "the hover goes with the pointer left behind")

func _o2d145343() -> void :
	point_at(Vector2(300, 300))

	await get_tree().process_frame


	checkmark.set_pressed_no_signal(true)

	checkmark.refresh_texture(true)

	assert_eq(checkmark.texture_normal, checkmark.checked_texture, "a tick away from the pointer paints the resting tick")
