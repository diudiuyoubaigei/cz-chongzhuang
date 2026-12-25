extends GutTest









var game: GameBase
var runner: LessonRunner
var triggers: LessonTriggers


var camera: Camera2D


var saved_server_time: int = -1






const Fakes = preload("res://tests/fixtures/lesson_fakes.gd")


const _oa178590e: String = "res://scenes/entities/item.tscn"


const INSTANCE: String = "3-meat"
const KEY: String = "orange"


const TOSS_AT: int = 1759000000123


const LANDING: Vector2 = Vector2(41.5, 40.5)


const _od32e0154: float = 2.0


const _oc3911d95: float = 3.0






func _o7594f807() -> void :
	Fakes._o4d703307()

	saved_server_time = Modules._oa0f5cfbb

	game = Fakes._ofd77f1e3(self)
	runner = game.interface.lesson_runner


	var layer: CanvasLayer = CanvasLayer.new()

	layer.scale = Vector2(_od32e0154, _od32e0154)

	game.add_child(layer)
	game.interface.reparent(layer, false)

	game.interface.size = runner.get_viewport_rect().size / _od32e0154

	camera = Camera2D.new()
	camera.zoom = Vector2(3, 3)
	camera.position = (LANDING - Vector2(1, 0)) * MapParser.tile_size

	game.add_child(camera)
	camera.make_current()

	triggers = LessonTriggers.new()

	game.add_child(triggers)

	triggers.initialize(game, runner)
	triggers.set_process(false)


func _o8d502f94() -> void :
	game.free()

	Modules._oa0f5cfbb = saved_server_time

	LessonTargets.clear()
	Fakes._o8cf4fe4a()


func _od62bfa1d() -> EntityController:
	var controller: EntityController = autofree(EntityController.new())
	var pool: Pool = Pool.new()

	pool.child_object = load(_oa178590e) as PackedScene
	pool.entity_count = 0

	game.entities.add_child(pool)

	controller._obc01c8e4 = pool

	return controller





func _o132540e2(controller: EntityController, wait: float) -> ItemObject:
	Modules._oa0f5cfbb = Time.get_ticks_msec() - TOSS_AT + int(wait * 1000.0)

	var item: ItemObject = controller._o5d2ce9cd({
		"type": Modules.EntityType.Item, 
		"instance": INSTANCE, 
		"key": KEY, 
		"x": LANDING.x, 
		"y": LANDING.y, 
		"blinking": false, 
		"count": 1, 
		"toss_x": int(LANDING.x), 
		"toss_y": int(LANDING.y) + 2, 
		"toss_at": TOSS_AT, 
		"owner": ""
	})

	game.entities.entities[INSTANCE] = item

	return item


func _oa919028d() -> void :
	var item: ItemObject = _o132540e2(_od62bfa1d(), 0.4)

	assert_false(item.visible, "the drop waits hidden for its wave")

	triggers._o6c101072()

	assert_false(runner._o6bcd1128("loot_pickup"), "not pointed at before it lands")
	assert_false(triggers._oab05ddf8.has(INSTANCE), "and not set aside either")

	await wait_until( func() -> bool: return LessonTriggers._o349fee93(item), _oc3911d95)

	triggers._o6c101072()

	assert_eq(runner.lesson_id, "loot_pickup", "landed in reach, the pick-up plays")

	await wait_process_frames(3)

	var drop: Rect2 = runner._o719aabd1(LessonTriggers._o7b53af80)
	var screen: Rect2 = Rect2(Vector2.ZERO, runner._o84628250())

	assert_eq(runner.lesson_id, "loot_pickup", "and keeps playing")
	assert_true(runner.caption.visible, "its caption shows")
	assert_true(screen.encloses(drop), "the drop is on screen")
	assert_true(screen.encloses(runner.caption.get_rect()), "and so is the caption")
	assert_false(runner.caption.get_rect().intersects(drop), "beside the drop, not over it")


func _o6a8af8f7() -> void :
	var item: ItemObject = _o132540e2(_od62bfa1d(), 0.0)

	await wait_until( func() -> bool: return LessonTriggers._o349fee93(item), _oc3911d95)

	triggers._o6c101072()

	await wait_process_frames(2)

	assert_true(runner.caption.visible, "up beside the drop")


	game.entities.entities.erase(INSTANCE)
	item.destroy()

	triggers._o6c101072()

	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "", "the lesson ended")
	assert_false(runner.caption.visible, "its caption gone")
	assert_true(StateHub.lessons._obc2be6f8("loot_pickup"), "and counted")
