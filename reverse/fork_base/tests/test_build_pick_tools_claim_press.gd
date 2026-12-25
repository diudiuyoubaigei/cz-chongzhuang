extends GutTest












var was_building: bool = false
var _o2490f977: bool = false
var previous_router: EntityInputRouter = null






func _o7594f807() -> void :
	was_building = Modules._o5e6ea8bc
	_o2490f977 = Modules._o071b90d0
	previous_router = EntityInputRouter.active


func _o8d502f94() -> void :
	Modules._o5e6ea8bc = was_building
	Modules._o071b90d0 = _o2490f977
	EntityInputRouter.active = previous_router


func _od62bfa1d() -> BuildController:
	var controller: BuildController = BuildController.new(null)

	add_child_autofree(controller)

	Modules._o5e6ea8bc = true

	return controller


func _o102cd2cb() -> InputEventMouseButton:
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true

	return event


func _o274d8789() -> void :
	var controller: BuildController = _od62bfa1d()

	for tool in BuildController._o35897013:
		controller.active_tool = tool
		controller.refresh_tool_state()

		assert_true(Modules._o071b90d0, "%s claims the press" % tool)


func _o43cddbad() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.active_tool = BuildController._o4798a34b
	controller.refresh_tool_state()

	assert_false(Modules._o071b90d0)


func _obf3bdee2() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.active_tool = BuildController._o6176bf4c
	Modules._o5e6ea8bc = false
	controller.refresh_tool_state()

	assert_false(Modules._o071b90d0)


func _oe0186a82() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.active_tool = BuildController._o6176bf4c
	controller.refresh_tool_state()

	assert_true(controller._o50c62ff6(Vector2i.ZERO), "the right click is the tool's")
	assert_eq(controller.active_tool, BuildController._o4798a34b)
	assert_false(Modules._o071b90d0)


func _o5f454897() -> void :
	var controller: BuildController = _od62bfa1d()
	var router: EntityInputRouter = autofree(EntityInputRouter.new()) as EntityInputRouter
	var decoration: Decoration = autofree(Decoration.new()) as Decoration
	var event: InputEventMouseButton = _o102cd2cb()

	EntityInputRouter.active = router
	decoration.instance = "decoration-1"

	controller.active_tool = BuildController._o1f9cdfc6
	controller.refresh_tool_state()

	decoration.handle_input_event(get_viewport(), event, 0)

	assert_ne(router.arbitrated_event, event, "the router never saw the press")



func _ob1036211() -> void :
	var controller: BuildController = _od62bfa1d()
	var decoration: Decoration = autofree(Decoration.new()) as Decoration

	decoration.outline = autofree(Sprite2D.new()) as Sprite2D

	controller._o34e3f610(decoration)

	assert_eq(controller.selected_decoration, decoration)
	assert_false(controller.is_placing, "outside a house it may not be moved")
