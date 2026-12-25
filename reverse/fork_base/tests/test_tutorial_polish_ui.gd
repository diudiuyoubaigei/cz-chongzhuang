extends GutTest












var layer: CanvasLayer
var window: Control
var scroll: ScrollContainer
var list: VBoxContainer


var sent_before: int = 0






const Fakes = preload("res://tests/fixtures/lesson_fakes.gd")


const _o24551f0d = preload("res://tests/fixtures/teaching_fakes.gd")


const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")


const _o254e1abf: float = 1.5


const SLOTS: int = 6


const _o7e36752f: String = "tutorialcopperrock"
const _odb45263e: Rect2i = Rect2i(1655, 41, 15, 10)


const _o922fb69d: Dictionary = {
	"steps": [{"target": "test:tool", "caption": "lessons:TOOLBELT_OUT", "okay": true, "arrow": false, "side": "top"}]
}






func _o7594f807() -> void :
	sent_before = Fakes._o051f6591()

	layer = CanvasLayer.new()

	add_child_autofree(layer)

	window = Control.new()
	window.position = Vector2(100, 100)
	window.scale = Vector2(_o254e1abf, _o254e1abf)

	layer.add_child(window)

	scroll = ScrollContainer.new()
	scroll.size = Vector2(100, 130)

	window.add_child(scroll)


	LessonTargets._o7ff80223(scroll)

	list = VBoxContainer.new()

	scroll.add_child(list)

	for index in SLOTS:
		var slot: Button = Button.new()

		slot.custom_minimum_size = Vector2(32, 32)
		list.add_child(slot)

	ControlFlash._oaaafe6f3(list)

	await wait_process_frames(2)


func _o8d502f94() -> void :
	Network.send_queue.resize(sent_before)

	LessonTargets.clear()





func _o6fcabdb4() -> void :
	var slot: Control = list.get_child(0) as Control

	ControlFlash.apply(slot)

	var arrow: ControlArrow = ControlFlash._o54bb6f04(slot)
	var rect: Rect2 = slot.get_global_rect()

	assert_not_null(arrow, "an arrow")
	assert_false(window.is_ancestor_of(arrow), "not inside the window, which would clip it")
	assert_eq(slot.get_child_count(), 0, "nor a child of the slot")
	assert_same(arrow.get_parent().get_parent(), layer, "but on the slot's own layer")
	assert_almost_eq(absf(arrow.global_rotation), PI, 0.01, "pointing up")
	var tip: Vector2 = Vector2(rect.get_center().x, rect.end.y - ControlFlash._o49690324 * _o254e1abf)

	assert_almost_eq(arrow.global_position, tip, Vector2.ONE * 0.5, "from below, tucked in to the slot's edge")
	assert_almost_eq(arrow.global_scale.y, _o254e1abf, 0.01, "at the window's scale")
	assert_true(ControlFlash._o72ed4fcc(get_tree()), "and counted as up")

	var covers: Rect2 = ControlFlash._o39af5cf8(slot)

	assert_gt(covers.end.y, rect.end.y, "standing below the slot")
	assert_lt(covers.end.y, rect.end.y + 2.0 * 32.0 * _o254e1abf, "not past the row under it")

	ControlFlash.stop(slot)

	assert_null(ControlFlash._o54bb6f04(slot), "stopping takes it away")



func _o79185cfd() -> void :
	var slot: Control = list.get_child(0) as Control

	ControlFlash.apply(slot)

	var arrow: ControlArrow = ControlFlash._o54bb6f04(slot)

	window.position += Vector2(60, 20)

	await wait_process_frames(1)

	assert_almost_eq(arrow.global_position.x, slot.get_global_rect().get_center().x, 0.5, "moved with the window")

	scroll.scroll_vertical = 200

	await wait_process_frames(2)

	assert_false(arrow._o5093d451(), "hidden while scrolled out of the list")

	scroll.scroll_vertical = 0

	await wait_process_frames(2)

	assert_true(arrow._o5093d451(), "back once scrolled in")

	slot.free()

	await wait_process_frames(1)

	assert_false(is_instance_valid(arrow) and not arrow.is_queued_for_deletion(), "gone with its slot")


func _o0bd8098a() -> void :
	var button: Button = Button.new()

	button.position = Vector2(150, 0)
	button.size = Vector2(40, 30)

	window.add_child(button)

	ControlFlash.apply(button)

	var arrow: ControlArrow = ControlFlash._o54bb6f04(button)
	var rect: Rect2 = button.get_global_rect()

	assert_almost_eq(arrow.global_rotation, 0.0, 0.01, "pointing down")
	assert_almost_eq(arrow.global_position, Vector2(rect.get_center().x, rect.position.y), Vector2.ONE * 0.5, "from above")

	ControlFlash.stop(button)



func _oe54589ab() -> void :
	var button: Button = Button.new()

	button.position = Vector2(150, 48)
	button.size = Vector2(80, 24)

	window.add_child(button)

	ControlFlash.apply(button)

	var arrow: ControlArrow = ControlFlash._o54bb6f04(button)
	var sprite: Sprite2D = arrow.get_node("Sprite") as Sprite2D
	var top: float = button.get_global_rect().position.y
	var frame: Vector2 = sprite.texture.get_size() / Vector2(sprite.hframes, sprite.vframes)
	var art: Rect2i = sprite.texture.get_image().get_region(Rect2i(Vector2i.ZERO, Vector2i(frame))).get_used_rect()
	var tip_local: Vector2 = sprite.offset + Vector2(0, art.end.y - frame.y * 0.5)
	var half_row: float = 12.0 * _o254e1abf


	for bob in [0.0, -7.0]:
		sprite.position.y = bob

		var tip: float = (sprite.get_global_transform() * tip_local).y

		assert_lte(tip, top + 1.0, "the tip stays on its own side of the edge (bob %s)" % bob)
		assert_gt(tip, top - half_row, "and short of the middle of the row before (bob %s)" % bob)

	ControlFlash.stop(button)




func _o5c2ea16b() -> void :
	Fakes._o4d703307()

	LessonBook.lessons["card_test"] = _o922fb69d

	var game: GameBase = Fakes._ofd77f1e3(self)
	var runner: LessonRunner = game.interface.lesson_runner
	var tool: Button = Button.new()

	tool.position = Vector2(300, 260)
	tool.size = Vector2(32, 32)

	game.interface.add_child(tool)

	LessonTargets.register("test:tool", tool)

	runner.request("card_test")

	var card: Rect2 = Rect2(runner.caption.position, runner.caption.size)
	var slot: Rect2 = Rect2(tool.position, tool.size)

	assert_eq(runner.lesson_id, "card_test", "the lesson plays")
	assert_null(ControlFlash._o54bb6f04(tool), "with no arrow at the tool")
	assert_true(tool.has_meta(ControlFlash._ob99b4f47), "though it still pulses")
	assert_lte(card.end.y, slot.position.y, "the card stands over the tool")
	assert_almost_eq(card.get_center().x, slot.get_center().x, 1.0, "right over it")
	assert_eq(runner.caption.skip_button.text, LessonRunner._o83a132fb, "with Okay")

	runner._oa15df676()

	assert_true(runner.lesson.is_empty(), "Okay closes it")

	game.free()

	Fakes._o8cf4fe4a()






func _ode1e7c1c() -> void :
	var holder: ResourceHolder = ResourceHolder.new()
	var controller: PointerController = PointerController.new()

	add_child_autofree(holder)

	holder.add_child(controller)

	var near: Entity = _o6fa156c7(holder, "near", Vector2i(1659, 45))
	var west: Entity = _o6fa156c7(holder, "west", Vector2i(1656, 46))
	var east: Entity = _o6fa156c7(holder, "east", Vector2i(1668, 43))

	_o6fa156c7(holder, "outside", Vector2i(1659, 48), "tutorialtinrock")
	_o6fa156c7(holder, "beyond", Vector2i(1680, 45))

	holder._oad16657a(Vector2i(1659, 47))

	controller._ob96693af(_o7e36752f, _odb45263e)

	assert_eq(controller.pointers.keys(), ["near"], "the nearest rock")
	assert_eq(controller.pointers["near"].position, Vector2(MapParser._o66ae2dbe(Vector2i(1659, 45))), "on its tile")

	near.depleted = true
	controller.refresh_resource_pointer()

	assert_eq(controller.pointers.keys(), ["west"], "mined out, the next standing rock")

	holder._oad16657a(Vector2i(1658, 45))
	controller.refresh_resource_pointer()

	assert_eq(controller.pointers.keys(), ["west"], "a step past it keeps the arrow put")

	holder._oad16657a(Vector2i(1667, 44))
	controller.refresh_resource_pointer()

	assert_eq(controller.pointers.keys(), ["east"], "far across, the near one")

	east.depleted = true
	west.depleted = true
	controller.refresh_resource_pointer()

	assert_eq(controller.pointers.keys(), ["east"], "all out, it waits on the one marked")

	near.depleted = false
	controller.refresh_resource_pointer()

	assert_eq(controller.pointers.keys(), ["near"], "and moves to the first back")

	holder.entities.entities.clear()
	controller.refresh_resource_pointer()

	assert_eq(controller.pointers.keys(), [PointerController._o3260d330], "none loaded: the quarry itself")

	controller.clean()

	assert_eq(controller.resource_key, "", "a new pointer forgets the rocks")


	await wait_process_frames(1)


func _o7df9d612() -> void :
	var game: GameBase = _o24551f0d._ofd77f1e3(self)
	var stages: QuestStageData = QuestStageData.new()
	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)
	var guide: StageGuide = StageGuide.new()

	definitions[Fixture.QUEST_KEY].stages[2].bubbles = [{"target": StageGuide._oca16ceb6, "icons": ["item:copperore"]}]

	stages.definitions = definitions
	stages.apply(Fixture.progress(2))

	guide.game = game
	guide.quest_stages = stages

	assert_true(guide._o476794cc().is_empty(), "no pointer, no bubble")

	var pointer: Node2D = Node2D.new()

	pointer.position = Vector2(MapParser._o66ae2dbe(Vector2i(1659, 45)))

	game.pointers.add_child(pointer)
	game.pointers.pointers["near"] = pointer

	var first: Dictionary = guide._o476794cc()

	assert_eq(first.values()[0].target, [1659, 45], "on the pointer's tile")

	pointer.position = Vector2(MapParser._o66ae2dbe(Vector2i(1656, 46)))

	var second: Dictionary = guide._o476794cc()

	assert_eq(second.values()[0].target, [1656, 46], "moved with it")
	assert_ne(second.keys()[0], first.keys()[0], "as a new bubble, so the old one fades")

	guide.free()
	game.free()





func _o8621f5dc() -> void :
	var crafting: Crafting = load("res://scenes/gui/elements/crafting.tscn").instantiate() as Crafting

	layer.add_child(crafting)

	var row: HBoxContainer = crafting._o9d4729a5
	var count: int = row.get_child_count()

	ControlFlash.apply(row)

	assert_not_null(ControlFlash._o54bb6f04(row), "the row has its arrow")
	assert_eq(row.get_child_count(), count, "but not among its children")

	crafting.handle_quantity(2, 10)

	assert_true((row.get_child(2) as TextureButton).button_pressed, "the count picked")
	assert_false((row.get_child(0) as TextureButton).button_pressed, "the others untoggled")

	ControlFlash.stop(row)
	crafting.free()







func _o6fa156c7(holder: ResourceHolder, instance: String, tile: Vector2i, key: String = _o7e36752f) -> Entity:
	var rock: ResourceEntity = ResourceEntity.new()

	rock.type = Modules.EntityType.Rock
	rock.key = key
	rock.instance = instance
	rock.grid_position = tile

	holder.entities.entities[instance] = rock

	autofree(rock)

	return rock






class ResourceHolder extends Node2D:

	var player: Node2D = Node2D.new()
	var entities: EntityList = EntityList.new()
	var camera: Camera2D = null


	func _ready() -> void :
		add_child(player)




	func _oad16657a(tile: Vector2i) -> void :
		player.position = Vector2(MapParser._o66ae2dbe(tile))


	func _exit_tree() -> void :
		entities.free()


class EntityList extends Object:

	var entities: Dictionary = {}
