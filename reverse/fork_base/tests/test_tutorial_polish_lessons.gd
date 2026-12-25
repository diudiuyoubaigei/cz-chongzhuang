extends GutTest











var game: GameBase
var runner: LessonRunner
var triggers: LessonTriggers


var saved_slots: Array[Dictionary] = []


var sent_before: int = 0


var saved_definitions: Dictionary = {}
var _o261c36f1: Dictionary = {}
var _o765f7250: Dictionary = {}
var _ob758b2ad: bool = false






const Fakes = preload("res://tests/fixtures/lesson_fakes.gd")


const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")



const ISLAND_STAGES: Array = [
	{"id": "yard_ranged", "objectives": [{"task": Enums.QuestStageTask.Kill, "keys": ["tutorialrat_ranged"]}]}, 
	{"id": "to_boar", "objectives": [{"task": Enums.QuestStageTask.Trigger, "keys": ["boar_lane"]}]}, 
	{"id": "quarry_talk", "objectives": [{"task": Enums.QuestStageTask.Talk, "keys": ["tutorialgarrow"]}]}, 
	{
		"id": "quarry_equip", 
		"objectives": [{"task": Enums.QuestStageTask.Equip, "keys": ["copperpickaxe"]}], 
		"lesson": "equip_tool"
	}, 
	{"id": "quarry_wear", "objectives": [{"task": Enums.QuestStageTask.Equip, "keys": ["copperhelmet"]}]}
]


const _od9a2a3f8: int = 0
const _o4fb3d118: int = 1
const _o089e6731: int = 2
const _o1511cc75: int = 3
const _oad4ae744: int = 4


const _oe9bdb238: Dictionary = {
	"steps": [
		{"target": "test:target", "caption": "lessons:TOOLBELT", "until": "test:done"}, 
		{"target": "test:target", "caption": "lessons:TOOLBELT_OUT", "until": "!interface:profile|seconds:15"}
	]
}


const _o14e48526: Dictionary = {
	"steps": [
		{"target": "test:target", "caption": "lessons:DASH", "until": "seconds:20"}, 
		{"target": "test:target", "caption": "lessons:COOLDOWN", "until": "seconds:20"}
	]
}


const _ode97d3e0: String = "abilityshrine"






func _o7594f807() -> void :
	Fakes._o4d703307()

	LessonBook.lessons["do_then_read"] = _oe9bdb238
	LessonBook.lessons["two_reads"] = _o14e48526

	sent_before = Fakes._o051f6591()
	saved_slots = StateHub.inventory.slots.duplicate()

	saved_definitions = StateHub.quest_stages.definitions
	_o261c36f1 = StateHub.quest_stages.stages.duplicate()
	_o765f7250 = StateHub.quest_stages.finished.duplicate()
	_ob758b2ad = StateHub.quest_stages.received

	game = Fakes._ofd77f1e3(self)
	runner = game.interface.lesson_runner

	triggers = LessonTriggers.new()

	game.add_child(triggers)

	triggers.initialize(game, runner)
	triggers.set_process(false)

	var target: Button = Button.new()

	target.position = Vector2(300, 200)
	target.size = Vector2(40, 40)

	game.interface.add_child(target)

	LessonTargets.register("test:target", target)


func _o8d502f94() -> void :
	game.free()

	StateHub.inventory.slots.assign(saved_slots)

	StateHub.quest_stages.definitions = saved_definitions
	StateHub.quest_stages.stages = _o261c36f1
	StateHub.quest_stages.finished = _o765f7250
	StateHub.quest_stages.received = _ob758b2ad

	Network.send_queue.resize(sent_before)

	LessonTargets.aliases.clear()

	Fakes._o8cf4fe4a()



func _o64a0fb77() -> void :
	assert_eq(LessonRunner.get_button(_oe9bdb238.steps[0]), LessonRunner._o6c2aa446, "a step to do is skipped")
	assert_eq(LessonRunner.get_button(_oe9bdb238.steps[1]), LessonRunner._o83a132fb, "a step to read is okayed")
	assert_eq(LessonRunner.get_button({"until": ""}), LessonRunner._o6c2aa446, "a step with no end waits on Skip")
	assert_eq(LessonRunner.get_button(LessonBook._o4baf6903("workbench").steps[0]), LessonRunner.INFO_BUTTON, 
		"the workbench card offers Info")

	game.interface.open["profile"] = true

	runner.request("do_then_read")

	assert_eq(runner.caption.skip_button.text, LessonRunner._o6c2aa446, "the caption reads Skip first")

	StateHub.lessons.report("test:done")
	runner._process(0.1)

	assert_eq(runner.caption.skip_button.text, LessonRunner._o83a132fb, "and Okay on the step that only tells")


func _obdb500e2() -> void :
	var endings: Array = []

	runner.lesson_finished.connect( func(id: String, skipped: bool) -> void : endings.append(skipped))
	runner.request("two_reads")
	runner.caption.skipped.emit()

	assert_eq(runner.step_index, 1, "Okay moved on to the second step")

	runner.caption.skipped.emit()

	assert_eq(runner.lesson_id, "", "Okay on the last step ends it")
	assert_eq(endings, [false], "as finished, not skipped")


func _o60d76d71() -> void :
	runner.request("workbench")
	runner.caption.skipped.emit()

	assert_eq(game.interface.shown_marker, _ode97d3e0, "the world map was asked for the shrine")
	assert_eq(runner.lesson_id, "", "and the card is done")


func _od7c9af02() -> void :
	game.interface.open["crafting"] = true

	StateHub.lessons._o6a65d5af("craft")

	runner.request("craft")

	assert_eq(runner.lesson_id, "", "seen, a plain ask plays nothing")

	runner.request("craft", false, true)

	assert_eq(runner.lesson_id, "craft", "asked for again, it plays")

	runner.request("craft", false, true)

	assert_false(runner._off727ee6("craft"), "and a second ask while it plays queues nothing")


func _o3818e31c() -> void :
	runner.request("do_then_read", true)
	runner._process(0.1)
	runner.request("two_reads")

	runner._o97a550fd("do_then_read")

	assert_ne(runner.lesson_id, "do_then_read", "the lesson on screen ended")
	assert_true(StateHub.lessons._obc2be6f8("do_then_read"), "it stood on screen, so it counts")

	runner._o97a550fd("two_reads")

	assert_false(runner._o6bcd1128("two_reads"), "a retired lesson waiting goes too")


func _o04ce7b71() -> void :
	runner.request("do_then_read", true)
	runner.request("two_reads")

	StateHub.lessons.clear()

	assert_eq(runner.lesson_id, "", "a reconnect ends the lesson on screen")
	assert_true(runner.queue.is_empty(), "and nothing waits")
	assert_false(StateHub.lessons._obc2be6f8("do_then_read"), "uncounted")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})

	runner.request("do_then_read", true)
	runner.request("two_reads")

	NetEvents.death_received.emit({})

	assert_eq(runner.lesson_id, "do_then_read", "after a death the stage lesson plays again")
	assert_eq(runner.step_index, 0, "from its first step")
	assert_false(runner._o6bcd1128("two_reads"), "and what a passing moment asked for is gone")


func _o848d8467() -> void :
	var slot: Button = add_button(Vector2(100, 100))
	var equip: Button = add_button(Vector2(200, 100))
	var other: Button = add_button(Vector2(300, 100))

	game.interface.inventory.slots["coppersword"] = slot
	game.interface.open["inventory"] = true

	LessonTargets.register(ActionMenu._o6921ea16 % "woodenshield", other)

	game.interface.equip_requested.emit(["coppersword"])

	assert_eq(runner.lesson_id, "equip", "the equip lesson plays")
	assert_eq(runner.step_index, 1, "on the slot, with the bag open")
	assert_eq(runner._o28975742(), LessonTriggers.WEAPON_TARGET, "another item's card is not the one to press")

	LessonTargets.register(ActionMenu._o6921ea16 % "coppersword", equip)

	assert_eq(LessonTargets._o2b136e48(runner._o28975742()), equip, "the sword's card points at its Equip")


func _oeea09a11() -> void :
	game.interface._o5b748d6b = false

	game.interface.equip_requested.emit(["copperpickaxe"])

	assert_true(runner._o6bcd1128(LessonTriggers.EQUIP_TOOL_LESSON), "the pickaxe asks for the tool lesson")
	assert_false(runner._o6bcd1128(LessonTriggers.EQUIP_LESSON), "not the weapon one")

	NetEvents.equipment_updated.emit({
		"opcode": Opcodes.Equipment.Equip, "type": Utils._o50d82569.values()[0], "key": "copperpickaxe"
	})

	assert_false(runner._o6bcd1128(LessonTriggers.TOOLBELT_LESSON), "on the island the stage plays the toolbelt lesson")


func _o55cf6b8d() -> void :
	game.interface._o5b748d6b = false
	game.interface.crafting.visible = true
	game.interface.open["crafting"] = true

	StateHub.lessons.report(Crafting._ocec49276)

	assert_eq(runner.lesson_id, "craft", "the furnace plays the guide")

	runner.end(true)
	StateHub.lessons._o6a65d5af("craft")
	StateHub.lessons.report(Crafting._ocec49276)

	assert_eq(runner.lesson_id, "craft", "and so does the anvil, seen or not")

	runner.end(true)
	game.interface._o5b748d6b = true
	StateHub.lessons.report(Crafting._ocec49276)

	assert_eq(runner.lesson_id, "", "off the island a seen guide stays away")


func _od748a4b8() -> void :
	var one: Array[bool] = [false]

	game.interface.open["crafting"] = true

	LessonTargets.register(Crafting._odcee2bc9, add_button(Vector2(100, 100)))
	LessonTargets.register(Crafting._oa230dd18, add_button(Vector2(100, 200)))
	LessonTargets.register(Crafting._ofd5a529b, add_button(Vector2(100, 300)))
	LessonTargets._o28395965(Crafting._o329942e7, func() -> bool: return true)
	LessonTargets._o28395965(Crafting._od90f0e15, func() -> bool: return one[0])

	runner.request("craft")

	assert_eq(runner.step_index, 1, "more than one to make: the count is asked for")

	runner.end(false)
	one[0] = true
	runner.request("craft")

	assert_eq(runner.step_index, 2, "one will do: straight on to the craft button")

	LessonTargets.states.erase(Crafting._o329942e7)
	LessonTargets.states.erase(Crafting._od90f0e15)



func _o93ec572a() -> void :
	var crafting: Crafting = Crafting.new()

	crafting.asked_key = "copperbar"
	crafting.asked_count = 2
	crafting.selected_item = "copperbar"
	crafting._o8cf72cb9 = 1

	assert_false(crafting._o82c6a188(), "two bars at one a craft is two crafts")

	crafting._o8cf72cb9 = 10
	crafting.asked_count = 10

	assert_true(crafting._o82c6a188(), "ten arrows at ten a craft is one")
	assert_false(crafting._o09166752(), "the recipe the window opened on is not picked yet")

	crafting.picked = true

	assert_true(crafting._o09166752(), "picked by the player, it is")

	crafting.free()


func _oacc50cf5() -> void :
	StateHub.vehicle.boarded = ""

	game.interface._o5b748d6b = false
	game.interface.action_buttons.fishing_available = true

	triggers.poll()

	assert_false(runner._o6bcd1128(LessonTriggers._o18e776a7), "fishing at a spot on the island plays nothing")

	game.interface._o5b748d6b = true

	triggers.poll()

	assert_true(runner._o6bcd1128(LessonTriggers._o18e776a7), "off the island the rod teaches it")


func _o821f8c21() -> void :
	var bag: InventoryState = StateHub.inventory

	triggers._odaf1b797 = true
	triggers._o9682c9be = "yard_melee"

	StateHub.inventory = InventoryState.new()
	StateHub.lessons.clear()

	assert_true(StateHub.inventory.changed.is_connected(triggers._o9e6beacc), "the new bag is heard")
	assert_false(triggers._odaf1b797, "its first batch is not something new")
	assert_eq(triggers._o9682c9be, "", "and the fight lesson comes again")

	StateHub.inventory.changed.disconnect(triggers._o9e6beacc)
	StateHub.inventory = bag



func _o4b817a18() -> void :
	var guide: StageGuide = StageGuide.new()
	var stages: QuestStageData = _obc1f2b51()

	guide.game = game
	guide.quest_stages = stages

	stages.apply(Fixture.progress(0))
	guide.request_lesson(Fixture.QUEST_KEY)

	assert_eq(runner.lesson_id, "do_then_read", "the first stage plays its lesson")

	StateHub.lessons._o6a65d5af("two_reads")
	stages.apply(Fixture.progress(1))
	guide.request_lesson(Fixture.QUEST_KEY)

	assert_eq(runner.lesson_id, "two_reads", "the next stage plays its own, seen or not, on the island")
	assert_false(runner._o6bcd1128("do_then_read"), "and the last stage's is gone")

	runner.caption.skipped.emit()

	assert_eq(runner.step_index, 1, "halfway through")

	StateHub.lessons.clear()

	assert_eq(runner.lesson_id, "", "a reconnect ends it")
	assert_null(runner._oa1e8bb39, "with nothing left pulsing")
	assert_false(runner.caption.visible, "or captioned")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": ["two_reads"]})
	stages.apply(Fixture.progress(1))
	guide.request_lesson(Fixture.QUEST_KEY)

	assert_eq(runner.lesson_id, "two_reads", "the stage sent again plays its lesson again")
	assert_eq(runner.step_index, 0, "from the first step")

	guide.free()


func _obc1f2b51() -> QuestStageData:
	var stages: QuestStageData = Fixture._od32b99a6()
	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)
	var listed: Array = definitions[Fixture.QUEST_KEY].stages

	listed[0].lesson = "do_then_read"
	listed[1].lesson = "two_reads"

	stages.definitions = definitions

	return stages


func _o0e1c24a4() -> void :
	var equip: Button = add_button(Vector2(100, 100))

	LessonTargets.register(ActionMenu._o6921ea16 % "coppersword", equip)
	LessonTargets._o5c9c3ca2(LessonTriggers._o381bf135, ActionMenu._o6921ea16 % "coppersword")

	assert_eq(LessonTargets._o2b136e48(LessonTriggers._o381bf135), equip, "the alias finds the card's button")

	LessonTargets._o5c9c3ca2(LessonTriggers._o381bf135, ActionMenu._o6921ea16 % "bowoak")

	assert_null(LessonTargets._o2b136e48(LessonTriggers._o381bf135), "another item's card is not it")


func _odeb8dc7c() -> void :
	var tiles: Array[Vector2i] = [Vector2i(10, 4)]

	assert_true(InteractionHandler._oc8baab78(Rect2i(9, 3, 2, 2), tiles), "the anvil standing on the mark")
	assert_false(InteractionHandler._oc8baab78(Rect2i(12, 3, 2, 2), tiles), "the furnace beside it")


func _o8e015979() -> void :
	var now: int = Time.get_ticks_msec()

	assert_false(NPCChatDialogue._o882b9961(now), "just opened, keys do not advance it")
	assert_true(NPCChatDialogue._o882b9961(now - NPCChatDialogue._o853674ba), "a moment later they do")


func _o91d1c2b8() -> void :
	assert_not_null(Resources._o992c0b9f("tutorialcow"), "the sheet is found by the bare key")
	assert_not_null(Resources._of790dd8f("tutorialcow"), "and the portrait is cut from it")




func add_button(at: Vector2) -> Button:
	var button: Button = Button.new()

	button.position = at
	button.size = Vector2(40, 40)

	game.interface.add_child(button)

	return button



func use_island_stages() -> void :
	StateHub.quest_stages.definitions = {Fixture.QUEST_KEY: {"name": "tutorial:NAME", "stages": ISLAND_STAGES.duplicate(true)}}
	StateHub.quest_stages.stages = {}
	StateHub.quest_stages.finished = {}

	game.interface._o5b748d6b = false




func _od84c3355(stage: int) -> void :
	StateHub.quest_stages.apply(Fixture.progress(stage))



func _oa37660e9() -> void :
	var holder: PointerHolder = PointerHolder.new()
	var controller: PointerController = PointerController.new()
	var arrow: Node2D = Node2D.new()

	holder.add_child(controller)

	controller.mob_key = "tutorialrat_ranged"
	controller.pointers[PointerController.MOB_CENTRE] = arrow
	controller.refresh_mob_pointers()

	assert_same(controller.pointers.get(PointerController.MOB_CENTRE), arrow, "the arrow on the pen was kept")

	arrow.free()
	holder.free()


func _o6156d6c4() -> void :
	var area: Rect2i = StateHub._ob02dc455({"x1": 1657, "y1": 98, "x2": 1659, "y2": 103})

	assert_eq(area, Rect2i(1657, 98, 3, 6), "three tiles across, six down")
	assert_true(area.has_point(Vector2i(1659, 103)), "the far corner is in the pen")
	assert_false(area.has_point(Vector2i(1660, 100)), "the gate beside it is not")



func _o4b929ff5() -> void :
	var from_lead: float = Vector2(1658.5, 50.5).distance_to(Vector2(1657.5, 48.5))

	assert_lt(from_lead, InteractionHandler._ocd2889a0, "offered from the lead tile")
	assert_lt(from_lead, InteractionHandler._o01f20b22, "and answered there without walking")



func _o4ea85682() -> void :
	var handler: InteractionHandler = InteractionHandler.new(null)
	var garrow: Node = Node.new()
	var anvil: Area2D = Area2D.new()
	var dockhand: Node = Node.new()

	handler.consider(garrow, InteractionHandler._o9039677b, 4.0)
	handler.consider(anvil, InteractionHandler._o8ea6627f, 2.0)

	assert_true(handler.is_stage_contested(), "Garrow with his anvil in reach")
	assert_same(handler._ofa9acf79, garrow, "and Garrow wins the press, though the anvil is nearer")

	handler.candidate_count = 0
	handler.stage_count = 0
	handler.zone_count = 0
	handler._ofa9acf79 = null

	handler.consider(garrow, InteractionHandler._o9039677b, 4.0)
	handler.consider(dockhand, InteractionHandler._o1df6f021, 2.0)

	assert_false(handler.is_stage_contested(), "Odile and the dockhand on the dock are no such choice")
	assert_false(InteractionHandler._o23366534(1, 1, 1), "nor is the furnace alone")

	for node in [handler, garrow, anvil, dockhand]:
		node.free()



func _o5dfe9b15() -> void :
	assert_eq(LessonRunner.get_button({"until": "cooldown_seen"}), LessonRunner._o83a132fb, "wait for it to recharge")
	assert_eq(LessonRunner.get_button({"until": "interface:skills|seconds:10", "okay": true}), LessonRunner._o83a132fb, 
		"your skills grow as you work")
	assert_eq(LessonRunner.get_button({"until": "ability_used:dash|seconds:8"}), LessonRunner._o6c2aa446, 
		"dash out of the charge")
	assert_true(LessonBook._o4baf6903("cooldown").steps[0].get("until") == "cooldown_seen", "the recharge step as authored")



func _oa9fd12cc() -> void :
	var slot: Button = add_button(Vector2(100, 100))
	var equip: Button = add_button(Vector2(200, 100))

	use_island_stages()

	game.interface.inventory.slots["copperpickaxe"] = slot

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": [LessonTriggers.EQUIP_TOOL_LESSON]})

	triggers.equip_weapon = ""

	StateHub.quest_stages.apply({"opcode": Opcodes.Quest.Batch, "quests": [Fixture.block(_o1511cc75)]})

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "the tool lesson plays again, though seen")

	triggers.equip_weapon = ""
	game.interface.open["inventory"] = true

	runner._process(0.1)

	assert_eq(runner.step_index, 1, "on the slot step with the bag open")
	assert_same(LessonTargets._o2b136e48(LessonTriggers.WEAPON_TARGET), slot, "pointing at the pickaxe's slot")

	LessonTargets.register(ActionMenu._o6921ea16 % "copperpickaxe", equip)

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), equip, "and then at its Equip")


func _oa9d06150() -> void :
	LessonBook.lessons[LessonTriggers._o8a7f625e] = {
		"steps": [{"target": "inventory", "caption": "lessons:WEAR", "until": "interface:inventory|equipped:any"}]
	}

	use_island_stages()
	_od84c3355(_oad4ae744)

	assert_true(runner._o6bcd1128(LessonTriggers._o8a7f625e), "the wear lesson is asked for")
	assert_eq(triggers.wear_item, "copperhelmet", "about the helmet")

	runner.end(true)
	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": [LessonTriggers._o8a7f625e]})
	triggers.wear_item = ""

	StateHub.quest_stages.stages = {}
	StateHub.quest_stages.apply({"opcode": Opcodes.Quest.Batch, "quests": [Fixture.block(_oad4ae744)]})

	assert_true(runner._o6bcd1128(LessonTriggers._o8a7f625e), "and again after a reconnect, seen or not")
	assert_eq(triggers.wear_item, "copperhelmet", "still about the helmet")



func _od26c1f70() -> void :
	use_island_stages()
	_od84c3355(_od9a2a3f8)

	StateHub.inventory.slots.assign([{"index": 0, "key": "bowoak", "count": 1}])
	triggers.known_weapons = {"bowoak": true}
	triggers.equip_weapon = "bowoak"
	triggers._o3b525252 = true
	triggers._oc122b20c()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "the bow asks for the equip lesson")

	_od84c3355(_o4fb3d118)

	assert_false(runner._o6bcd1128(LessonTriggers.EQUIP_LESSON), "gone once the pen is done")

	_od84c3355(_o089e6731)

	StateHub.inventory.slots.assign([{"index": 0, "key": "copperpickaxe", "count": 1}])
	triggers.known_weapons = {"copperpickaxe": true}
	triggers.equip_weapon = "copperpickaxe"
	triggers._o3b525252 = true
	triggers._oc122b20c()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "the pickaxe asks for the tool lesson")

	_od84c3355(_o1511cc75)

	assert_true(runner._o6bcd1128(LessonTriggers.EQUIP_TOOL_LESSON), "and keeps it on the stage that asks for it too")


func _ob5987d86() -> void :
	use_island_stages()
	_od84c3355(_od9a2a3f8)

	triggers.request_stage_moment(LessonTriggers._o3e6c80f4)

	assert_true(runner._o6bcd1128(LessonTriggers._o3e6c80f4), "asked for in the pen")

	_od84c3355(_o4fb3d118)

	assert_false(runner._o6bcd1128(LessonTriggers._o3e6c80f4), "gone once the rat is dead")






class PointerHolder extends Node2D:

	var player: Node2D = null
