extends GutTest











const _o24551f0d = preload("res://tests/fixtures/teaching_fakes.gd")


const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")


const _oc1bca187: String = "res://data/lessons/"


const _o1e686801: Array[String] = [
	"dash", "cooldown", "dodge", "equip", "equip_shield", "equip_tool", "spell", "toolbelt", "wear", "craft", 
	"craft_many", "eat_hotbar", "loot_pickup", "mob_click", "interact_cycle", "knife", "fish_cast", "skills"
]


const _o4a119a3d: String = "seconds:"


const _oc4691891: Rect2i = Rect2i(1653, 98, 8, 7)
const _o49c7f1a9: String = "tutorialrat_ranged"
const _o06336c46: Vector2i = Vector2i(1658, 99)


const _o937f5e8a: Vector2i = Vector2i(1665, 103)
const _oc1c5fd30: Vector2i = Vector2i(1690, 103)


const _ob45c57c8: String = "rawbeef"
const _o9ea5cb58: String = "logs"






func _o071a2857() -> void :
	var steps: Array = _ofdc6be5f("cooldown").get("steps", [])

	assert_eq(steps.size(), 2, "wait, then press again")
	assert_eq(str(steps[0].get("until")), "cooldown_seen", "first the recharge")
	assert_eq(str(steps[1].get("target")), "hotbar:dash", "then the same slot")
	assert_eq(str(steps[1].get("until")), "ability_used:dash", "until it is pressed")


func _o83a061a3() -> void :
	var timed: Array[String] = []

	for lesson in _o1e686801:
		for step in _ofdc6be5f(lesson).get("steps", []):

			if str((step as Dictionary).get("until", "")).contains(_o4a119a3d):
				timed.append(lesson)

	assert_eq(timed, [] as Array[String], "island lessons with a step on a timer")


func _o827f6fe6() -> void :
	var stages: QuestStageData = QuestStageData.new()
	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)

	definitions[Fixture.QUEST_KEY].stages[2].objectives = [{"task": Enums.QuestStageTask.Trigger, "keys": ["boar_dodge"]}]
	definitions[Fixture.QUEST_KEY].stages[3].objectives = [{"task": Enums.QuestStageTask.Kill, "keys": ["tutorialrat"]}]

	stages.definitions = definitions
	stages.apply(Fixture.progress(2))

	assert_false(StageGuide._ode92f17e(stages), "the boar is dodged, not fought")

	stages.apply(Fixture.progress(3))

	assert_true(StageGuide._ode92f17e(stages), "the rats are fought")


func _ob1228c44() -> void :
	var holder: PenHolder = PenHolder.new()
	var controller: PointerController = PointerController.new()
	var rat: Entity = Entity.new()

	add_child_autofree(holder)

	holder.add_child(controller)

	rat.type = Modules.EntityType.Mob
	rat.key = _o49c7f1a9
	rat.instance = "rat"
	rat.position = Vector2(MapParser._o66ae2dbe(_o06336c46))

	holder.entities.entities["rat"] = rat
	holder.add_child(rat)


	controller.camera = holder.camera
	holder.camera.position = Vector2(MapParser._o66ae2dbe(_oc1c5fd30 * 2))

	holder._oad16657a(_o937f5e8a)
	controller._o2c818f59(_o49c7f1a9, _oc4691891)

	assert_eq(controller.pointers.keys(), ["rat"], "at the rack, the rat itself")

	holder._oad16657a(_oc1c5fd30)
	controller.refresh_mob_pointers()

	assert_eq(controller.pointers.keys(), [PointerController.MOB_CENTRE], "far off, the pen")

	controller.clean()


	await wait_process_frames(1)



func _oa959fa8d() -> void :
	var game: GameBase = _o24551f0d._ofd77f1e3(self)
	var stages: QuestStageData = QuestStageData.new()
	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)
	var guide: StageGuide = StageGuide.new()

	definitions[Fixture.QUEST_KEY].stages[2].objectives = [
		{"task": Enums.QuestStageTask.Kill, "keys": ["tutorialcow"]}, {"task": Enums.QuestStageTask.Loot, "keys": [_ob45c57c8]}
	]

	stages.definitions = definitions
	stages.apply(Fixture.progress(2))

	guide.game = game
	guide.quest_stages = stages

	var beef: Entity = _o762d68e3(game, "beef", _ob45c57c8)

	_o762d68e3(game, "logs", _o9ea5cb58)

	assert_eq(guide._o7f08caf6(), [beef] as Array[Node2D], "the beef, not the logs")

	stages.apply(Fixture.progress(3))

	assert_true(guide._o7f08caf6().is_empty(), "a stage with no loot points at no drop")

	guide.free()


func _o3b9be7fa() -> void :
	var furnace: Rect2i = Rect2i(1654, 45, 1, 2)
	var arrow: Array[Vector2i] = [Vector2i(1654, 47)]

	assert_false(InteractionHandler._oc8baab78(furnace, arrow), "the arrow is not on the furnace itself")
	assert_true(InteractionHandler._oc8baab78(furnace.grow(InteractionHandler._oec6e918e), arrow), "but in front of it")




func _ofdc6be5f(key: String) -> Dictionary:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(_oc1bca187 + key + ".json"))

	assert_true(data is Dictionary, "%s is a shipped lesson" % key)

	return data if data is Dictionary else {}






func _o762d68e3(game: GameBase, instance: String, key: String) -> Entity:
	var drop: Entity = Entity.new()

	drop.type = Modules.EntityType.Item
	drop.key = key
	drop.instance = instance

	game.get("entities").add_child(drop)
	game.get("entities").entities[instance] = drop

	return drop






class PenHolder extends Node2D:

	var player: Entity = Entity.new()
	var entities: EntityList = EntityList.new()
	var camera: Camera2D = Camera2D.new()


	func _ready() -> void :
		add_child(player)
		add_child(camera)


	func _exit_tree() -> void :
		entities.free()




	func _oad16657a(tile: Vector2i) -> void :
		player.position = Vector2(MapParser._o66ae2dbe(tile))


class EntityList extends Object:

	var entities: Dictionary = {}
