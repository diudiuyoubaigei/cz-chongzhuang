extends GutTest















func point_at(_0: SubViewport, _1: Vector2) -> void :
	var _2: InputEventMouseMotion = InputEventMouseMotion.new()

	_2.position = _1
	_2.global_position = _1

	_0.push_input(_2, true)

func _o86a66069() -> void :

	var _3: SubViewport = SubViewport.new()
	var _4: BuildController = BuildController.new(null)
	var _5: Control = Control.new()

	_3.size = Vector2i(400, 400)

	add_child_autofree(_3)

	_3.add_child(_4)
	_3.add_child(_5)

	_5.mouse_filter = Control.MOUSE_FILTER_STOP
	_5.position = Vector2(20, 20)
	_5.size = Vector2(120, 120)

	point_at(_3, Vector2(60, 60))

	await get_tree().process_frame

	assert_true(_4._odfd062ec(), "on the panel the cursor is the interface's")

	point_at(_3, Vector2(300, 300))

	await get_tree().process_frame

	assert_false(_4._odfd062ec(), "off it, the build cursor is enforced again")
