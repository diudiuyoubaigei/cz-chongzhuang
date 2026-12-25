extends RefCounted









const _o20f40944: Vector2i = Vector2i(1580, 110)


const SLOTS: int = 9


const LessonFakes = preload("res://tests/fixtures/lesson_fakes.gd")








static func _ofd77f1e3(parent: Node) -> FakeGame:
	var game: FakeGame = FakeGame.new()

	parent.add_child(game)

	game.build()

	return game






class FakeGame extends GameBase:

	var entities: FakeEntities
	var player: FakePlayer
	var interface: FakeInterface
	var pointers: FakePointers
	var camera: Camera2D
	var map: FakeMap


	var camera_path: CameraPathPlayer


	func build() -> void :
		entities = FakeEntities.new()
		player = FakePlayer.new()
		interface = FakeInterface.new()
		pointers = FakePointers.new()
		camera = Camera2D.new()
		map = FakeMap.new()

		add_child(entities)
		add_child(player)
		add_child(interface)
		add_child(pointers)
		add_child(camera)

		player.build()
		interface.build()

		camera.position = Vector2(MapParser._o66ae2dbe(player.grid_position))


class FakeEntities extends Node2D:

	var entities: Dictionary = {}


class FakePlayer extends Node2D:

	var grid_position: Vector2i = _o20f40944


	var entity_info: Control


	var movement_controller: FakeMover = FakeMover.new()


	var _o2dfba0f7: bool = true


	var walks: Array = []






	func move(path: Array[Vector2i], destination: Vector2 = Vector2.ZERO, origin: int = 0) -> void :
		walks.append(path)


	func build() -> void :
		entity_info = Control.new()
		entity_info.scale = Vector2(0.5, 0.5)

		add_child(entity_info)


class FakeMover extends RefCounted:

	signal movement_started


class FakeInterface extends Control:

	var hotbar: FakeHotbar


	var _o47fc6cd8: Dictionary = {}


	var open: Dictionary = {}
	var lesson_runner: LessonRunner


	var action_buttons: LessonFakes.ActionButtonsStub
	var ability_workbench: LessonFakes.WorkbenchStub
	var inventory: LessonFakes.BagStub
	var housing: LessonFakes.HousingStub
	var crafting: Control


	var _o5b748d6b: bool = false
	var covered: bool = false


	signal house_entered(is_owner: bool)


	signal equip_requested(items: Array)


	func build() -> void :
		hotbar = FakeHotbar.new()

		add_child(hotbar)

		hotbar.build()

		action_buttons = LessonFakes.ActionButtonsStub.new()
		ability_workbench = LessonFakes.WorkbenchStub.new()
		inventory = LessonFakes.BagStub.new()
		housing = LessonFakes.HousingStub.new()
		crafting = Control.new()
		crafting.visible = false

		add_child(crafting)

		lesson_runner = LessonRunner.new()

		add_child(lesson_runner)

		lesson_runner.initialize(self, StateHub.lessons)




	func is_open(key: String) -> bool:
		return open.get(key, false)


	func _o596c5a94() -> bool:
		return _o5b748d6b


	func is_lesson_covered(target: Control, world: bool) -> bool:
		return covered


	func is_play_covered() -> bool:
		return covered


	func _oedd4ba6a(key: String) -> Control:
		if _o47fc6cd8.has(key):
			return _o47fc6cd8[key]

		var slot: int = InputGlyphs._of5273fdc(key)

		return hotbar.grid.get_child(slot) as Control if slot >= 0 else null


class FakeHotbar extends Control:

	var grid: HBoxContainer


	func build() -> void :
		grid = HBoxContainer.new()

		add_child(grid)

		for index in SLOTS:
			var slot: FakeSlot = FakeSlot.new()

			slot.custom_minimum_size = Vector2(32, 32)

			grid.add_child(slot)


class FakeSlot extends Button:

	var key: String = ""


class FakePointers extends Node2D:

	var pointers: Dictionary = {}


	var guide_targets: Array[Node2D] = []
	var quest_shown: bool = true
	var edge_arrows: bool = true


	var lesson_target: Node2D


	var _o8b45f5e3: Rect2 = Rect2()


	func _oa2125840(targets: Array[Node2D]) -> void :
		guide_targets = targets.duplicate()


	func set_lesson_target(target: Node2D) -> void :
		lesson_target = target


	func _o8d715214(shown: bool) -> void :
		quest_shown = shown


	func _o0ae2b241(allowed: bool) -> void :
		edge_arrows = allowed


	func _o9ca3b772(point: Vector2, margin: float) -> bool:
		return not _o8b45f5e3.has_area() or _o8b45f5e3.grow( - margin).has_point(point)


class FakeMap extends RefCounted:

	func _o787554f5(from: Vector2i, to: Vector2i, allow_partial: bool = false) -> Array[Vector2i]:
		var route: Array[Vector2i] = [from]
		var at: Vector2i = from

		while at != to:
			at += Vector2i(signi(to.x - at.x), signi(to.y - at.y))
			route.append(at)

		return route
