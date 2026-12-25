extends GutTest










var game: GameBase
var stages: QuestStageData
var guide: StageGuide


var saved_reduced_effects: bool = false






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")


const TWO_STEPS: Dictionary = {
	"steps": [
		{"caption": "lessons:DASH", "until": "test:first"}, 
		{"caption": "lessons:COOLDOWN", "until": "test:second"}
	]
}






func _o7594f807() -> void :
	saved_reduced_effects = Modules.GameSettings.reduced_effects
	Modules.GameSettings.reduced_effects = true

	LessonBook.use({"two_steps": TWO_STEPS.duplicate(true)})

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})

	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	stages.definitions = Fixture._o3d256e84.duplicate(true)
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)


func _o8d502f94() -> void :
	guide.free()
	game.free()

	LessonBook.lessons = {}
	LessonBook.loaded = false

	StateHub.lessons.clear()

	Modules.GameSettings.reduced_effects = saved_reduced_effects




func reloaded(change: Callable) -> Dictionary:
	var definition: Dictionary = Fixture._o3d256e84[Fixture.QUEST_KEY].duplicate(true)

	change.call(definition.stages)

	return definition




func push(definition: Dictionary) -> void :
	stages.apply({"opcode": Opcodes.Quest.Definition, "key": Fixture.QUEST_KEY, "definition": definition})



func _o75de1e03() -> void :
	stages.apply(Fixture.progress(1))

	watch_signals(stages)

	push(reloaded( func(list: Array) -> void :
		list[1].inputs = ["hotbar_2"]
		list.insert(0, {"id": "welcome", "objectives": [{"task": 1}]})))

	assert_eq(stages._o709c30f0(Fixture.QUEST_KEY), 2, "the player moved with their stage")
	assert_eq(stages._o375283b9(Fixture.QUEST_KEY), "dash", "and is still on it")
	assert_eq(stages._o6b9b2f68(Fixture.QUEST_KEY, "inputs", []), ["hotbar_2"], "the fix reads at once")
	assert_signal_not_emitted(stages, "stage_changed", "a fix in place is not a new stage")
	assert_signal_emitted(stages, "definition_changed", "the teaching pieces were told")
	assert_eq(get_signal_parameters(stages, "definition_changed")[1].get("inputs"), ["hotbar_1"], "with the stage as it was")


func _o17a7dbb2() -> void :
	stages.apply(Fixture.progress(2))

	watch_signals(stages)

	push(reloaded( func(list: Array) -> void : list.remove_at(2)))

	assert_eq(stages._o709c30f0(Fixture.QUEST_KEY), 1, "the player fell back one stage")
	assert_signal_emitted_with_parameters(stages, "stage_changed", [Fixture.QUEST_KEY, "dash"])

	stages.apply(Fixture.progress(1))

	assert_eq(get_signal_emit_count(stages, "stage_changed"), 1, "the server saying the same stage changes nothing")


func _od99436d4() -> void :
	stages.apply(Fixture.progress(1))

	watch_signals(stages)

	push({})

	assert_eq(stages._o375283b9(Fixture.QUEST_KEY), "dash", "the player stays where they were")
	assert_eq(stages._o6b9b2f68(Fixture.QUEST_KEY, "inputs", []), ["hotbar_1"], "on the copy held before")
	assert_signal_not_emitted(stages, "definition_changed", "nothing was replaced")
	assert_push_error("without stages", "the refusal is logged")


func _o0ac5cd84() -> void :
	stages.apply(Fixture.progress(2))

	var before: int = (guide.bubbles.values()[0] as IconBubble).get_instance_id()

	push(reloaded( func(list: Array) -> void :
		list[2].bubbles[0].icons = ["action:cook"]
		list[2].lesson = "two_steps"))

	assert_eq(guide.bubbles.size(), 1, "one tile bubble stands")
	assert_ne((guide.bubbles.values()[0] as IconBubble).get_instance_id(), before, "and it is the fixed one")
	assert_eq(game.interface.lesson_runner.lesson_id, "two_steps", "the lesson the fix names plays")



func _o915411c6() -> void :
	var runner: LessonRunner = game.interface.lesson_runner

	runner.request("two_steps")

	StateHub.lessons.report("test:first")
	await wait_process_frames(1)

	assert_eq(runner.step_index, 1, "the second step is up")

	var fixed: Dictionary = TWO_STEPS.duplicate(true)

	fixed.steps[1].caption = "lessons:SKIP"

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.Definitions, "lessons": {"two_steps": fixed}})

	assert_eq(runner.step_index, 1, "it stays on its step")
	assert_eq(runner.caption.text_label.text, tr("lessons:SKIP"), "which reads as fixed")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.Definitions, "lessons": {"two_steps": {"steps": [TWO_STEPS.steps[0]]}}})

	assert_eq(runner.step_index, 0, "a shorter lesson carries on from its last step")
	assert_eq(runner.caption.text_label.text, tr("lessons:DASH"))

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.Definitions, "lessons": {"other": TWO_STEPS.duplicate(true)}})

	assert_eq(runner.lesson_id, "", "a dropped lesson ends")
	assert_false(StateHub.lessons._obc2be6f8("two_steps"), "uncounted")
	assert_true(LessonBook._odd71fa17("other"), "and the new lessons are read")


func _o8d331f6c() -> void :
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.Definitions, "lessons": {"two_steps": {"caption": "x"}}})

	assert_eq(LessonBook._o4baf6903("two_steps"), TWO_STEPS, "the held lesson stays")
	assert_push_error("has no steps", "the refusal is logged")
