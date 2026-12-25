extends GutTest












var controller: EntityController
var router: EntityInputRouter
var hull: Entity
var post: Entity


var saved_touch: bool = false
var saved_instance: String = ""
var _o518bef47: String = ""
var _o62bbafe2: Dictionary = {}






const _oddbbe56a: String = "1-helmtest"
const HULL: String = "16-helmtest"


const _ode09f072: Vector2i = Vector2i(205, 348)






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	saved_instance = Modules.INSTANCE
	_o518bef47 = StateHub.vehicle.boarded
	_o62bbafe2 = StateHub.vehicle.hulls

	controller = EntityController.new()

	add_child_autofree(controller)

	router = EntityInputRouter.new()
	controller.add_child(router)

	hull = (load("res://scenes/entities/boat.tscn") as PackedScene).instantiate() as Entity
	hull.instance = HULL
	hull.type = Modules.EntityType.Boat
	controller.add_child(hull)
	hull.set_entity_position(_ode09f072.x + 0.5, _ode09f072.y + 0.5)

	post = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as Entity
	post.instance = "2-helmtest"
	post.type = Modules.EntityType.NPC
	post.key = InteractionHandler._oa5c798a8
	controller.add_child(post)
	post.set_entity_position(_ode09f072.x + 3.5, _ode09f072.y + 1.5)

	Modules.INSTANCE = _oddbbe56a
	StateHub.vehicle.boarded = HULL
	StateHub.vehicle.hulls = {HULL: {"driver": ""}}


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules.INSTANCE = saved_instance
	StateHub.vehicle.boarded = _o518bef47
	StateHub.vehicle.hulls = _o62bbafe2


func take_helm() -> void :
	StateHub.vehicle.hulls[HULL].driver = _oddbbe56a


func _off9d995f() -> void :
	assert_eq(InteractionHandler._o3c35ed3b(false, hull, post), hull, "the deck, not the post")


func _oac85f891() -> void :
	assert_eq(InteractionHandler._o3c35ed3b(true, hull, post), post, "the post docks")
	assert_null(InteractionHandler._o3c35ed3b(true, hull, null), "nothing away from a post")


func _odd2dde17() -> void :
	Platform._o8fc0f70e = true
	take_helm()

	assert_true(router._o6e445775(hull), "the tap steers")

	router._od16ac9f3(hull, _od84a2aff(_ode09f072))

	assert_true(router._o3866c731, "the tap is left to the helm")
	assert_true(router._o511c2910, "and a hold opens the hull's menu")
	assert_eq(router._o4c7c1d71, hull, "for the hull")


func _o14a01f16() -> void :
	Platform._o8fc0f70e = true
	take_helm()

	assert_false(router._o6e445775(post), "the post takes the tap")


func _o1c67596c() -> void :
	Platform._o8fc0f70e = true

	assert_false(router._o6e445775(hull), "a passenger taps the hull itself")

	take_helm()
	Platform._o8fc0f70e = false

	assert_false(router._o6e445775(hull), "a mouse at the helm is unchanged")


func _od84a2aff(tile: Vector2i) -> InputEventMouseButton:
	var press: InputEventMouseButton = InputEventMouseButton.new()

	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = router.get_viewport().canvas_transform * Vector2(MapParser._o66ae2dbe(tile))

	router.left_button_down = true

	return press
