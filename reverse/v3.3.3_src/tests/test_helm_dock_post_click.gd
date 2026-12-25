extends GutTest









var previous_router: EntityInputRouter = null
var _obd21bfa5: String = ""
var _o08db4f38: Dictionary = {}






const HULL: String = "hull-1"






func _o7594f807() -> void :
	previous_router = EntityInputRouter.active
	_obd21bfa5 = StateHub.vehicle.boarded
	_o08db4f38 = StateHub.vehicle.hulls

	StateHub.vehicle.hulls = {HULL: {"driver": Modules.INSTANCE}}
	StateHub.vehicle.boarded = HULL


func _o8d502f94() -> void :
	EntityInputRouter.active = previous_router
	StateHub.vehicle.boarded = _obd21bfa5
	StateHub.vehicle.hulls = _o08db4f38


func _o102cd2cb() -> InputEventMouseButton:
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true

	return event




func _oad0ab8a4(key: String) -> Entity:
	var router: EntityInputRouter = add_child_autofree(EntityInputRouter.new()) as EntityInputRouter
	var npc: Entity = add_child_autofree(Entity.new()) as Entity

	EntityInputRouter.active = router

	npc.instance = "npc-1"
	npc.type = Modules.EntityType.NPC
	npc.key = key

	return npc

func _o50658f71() -> void :
	assert_true(Entity.new()._o81abffc3(), "the local player drives the hull")

func _of718e37a() -> void :
	var post: Entity = _oad0ab8a4(InteractionHandler._oa5c798a8)
	var event: InputEventMouseButton = _o102cd2cb()

	post.handle_input_event(get_viewport(), event, 0)

	assert_eq(EntityInputRouter.active.arbitrated_event, event, "the post reaches the router")

func _oe08651a0() -> void :
	var npc: Entity = _oad0ab8a4("fisherman")
	var event: InputEventMouseButton = _o102cd2cb()

	npc.handle_input_event(get_viewport(), event, 0)

	assert_ne(EntityInputRouter.active.arbitrated_event, event, "the press falls through to the helm")
