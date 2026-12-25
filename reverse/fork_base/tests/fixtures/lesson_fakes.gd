extends RefCounted










const _od02d39b6: String = "res://tests/fixtures/lessons"


const _o20f40944: Vector2i = Vector2i(40, 40)






static func _o4d703307() -> void :
	var _0: Dictionary = {}

	for _1 in DirAccess.get_files_at(_od02d39b6):
		if _1.ends_with(".json"):
			var _2: Dictionary = Utils.parse_file(_od02d39b6.path_join(_1))

			_0[str(_2.id)] = _2

	LessonBook.use(_0)

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})


static func _o8cf4fe4a() -> void :
	LessonBook.lessons = {}
	LessonBook.loaded = false

	StateHub.lessons.clear()




static func _ofd77f1e3(_3: Node) -> LessonGame:
	var _4: LessonGame = LessonGame.new()

	_3.add_child(_4)

	_4.build()

	return _4


static func _o051f6591() -> int:
	return Network.send_queue.size()






class LessonGame extends GameBase:

	var entities: LessonEntities
	var player: LessonPlayer
	var interface: LessonInterface
	var build_controller: BuilderStub


	var transition: Transition


	var screen_taken: bool = false


	func build() -> void :
		entities = LessonEntities.new()
		player = LessonPlayer.new()
		interface = LessonInterface.new()
		build_controller = BuilderStub.new()

		add_child(entities)
		add_child(player)
		add_child(interface)

		interface.build()


	func is_screen_taken() -> bool:
		return screen_taken


class LessonEntities extends Node2D:

	var entities: Dictionary = {}


class LessonPlayer extends Node2D:

	var grid_position: Vector2i = _o20f40944


class LessonCoolingSlot extends Button:

	var cooldown: Control = Control.new()


	func _init() -> void :
		cooldown.visible = false

		add_child(cooldown)


class LessonDrop extends Node2D:

	var instance: String = ""
	var grid_position: Vector2i = Vector2i.ZERO


	func is_item() -> bool:
		return true


class LessonInterface extends Control:

	var open: Dictionary = {}


	var action_buttons: ActionButtonsStub
	var ability_workbench: WorkbenchStub
	var inventory: BagStub
	var housing: HousingStub
	var crafting: Control


	var lesson_runner: LessonRunner


	var _o5b748d6b: bool = true


	var shown_marker: String = ""


	signal house_entered(is_owner: bool)


	signal equip_requested(items: Array)


	func build() -> void :
		size = Vector2(800, 450)

		action_buttons = ActionButtonsStub.new()
		ability_workbench = WorkbenchStub.new()
		inventory = BagStub.new()
		housing = HousingStub.new()
		crafting = Control.new()
		crafting.visible = false

		add_child(crafting)

		lesson_runner = LessonRunner.new()

		add_child(lesson_runner)

		lesson_runner.initialize(self, StateHub.lessons)




	func is_open(_5: String) -> bool:
		return open.get(_5, false)


	func _o596c5a94() -> bool:
		return _o5b748d6b




	func show_map_marker(_6: String) -> void :
		shown_marker = _6


class ActionButtonsStub extends RefCounted:

	var fishing_available: bool = false


	signal fishing_pressed()


class WorkbenchStub extends RefCounted:

	var unspent_points: int = 0


class BagStub extends RefCounted:

	var slots: Dictionary = {}




	func _o79cbab49(_7: String) -> Control:
		return slots.get(_7) as Control


class HousingStub extends RefCounted:

	var is_inside_house: bool = false

	signal build_mode_changed(enabled: bool)


class BuilderStub extends RefCounted:

	var armed: String = ""
	var refused: Array[Vector2i] = []


	func capture_placement_context() -> void :
		pass


	func validate_eligibility(_8: String, _9: Dictionary, _10: String) -> String:
		return ""


	func validate_piece(_11: String, _12: Vector2i, _13: int) -> String:
		return "refused" if refused.has(_12) else ""


	func start_piece_placement(_14: String) -> void :
		armed = _14


	func get_piece_texture(_15: String) -> Texture2D:
		return null
