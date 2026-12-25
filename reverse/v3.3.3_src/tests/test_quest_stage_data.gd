extends GutTest








var stages: QuestStageData






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")






func _o7594f807() -> void :
	stages = Fixture._od32b99a6()


func _o2ae46bcd() -> void :
	watch_signals(stages)

	stages.apply({"opcode": Opcodes.Quest.Batch, "quests": [Fixture.block(1)]})

	assert_eq(stages._o709c30f0(Fixture.QUEST_KEY), 1, "the stage index comes from the packet")
	assert_eq(stages._o375283b9(Fixture.QUEST_KEY), "dash", "the id comes from the static data")
	assert_eq(stages._o6b9b2f68(Fixture.QUEST_KEY, "inputs", []), ["hotbar_1"], "a field reads off the stage")
	assert_eq(stages._o6b9b2f68(Fixture.QUEST_KEY, "bubbles", []), [], "an absent field gives the fallback")
	assert_signal_emitted_with_parameters(stages, "stage_changed", [Fixture.QUEST_KEY, "dash"])


func _o9ccb6132() -> void :
	stages.apply(Fixture.progress(1))

	watch_signals(stages)

	stages.apply(Fixture.progress(1))

	assert_signal_not_emitted(stages, "stage_changed", "the same stage again is only a counter")


func _o0a07d4b3() -> void :
	stages.apply(Fixture.progress(0))

	watch_signals(stages)

	stages.apply(Fixture.progress(2))

	assert_signal_emitted_with_parameters(stages, "stage_changed", [Fixture.QUEST_KEY, "camp_cook"])

	stages.apply(Fixture.progress(0, true))

	assert_signal_emitted_with_parameters(stages, "stage_changed", [Fixture.QUEST_KEY, ""])
	assert_true(stages.is_finished(Fixture.QUEST_KEY), "the quest reads as finished")
	assert_eq(stages._o709c30f0(Fixture.QUEST_KEY), QuestStageData._oe48c62e8, "a finished quest has no stage")
	assert_eq(stages.get_stage(Fixture.QUEST_KEY), {}, "and no stage fields")
	assert_eq(get_signal_emit_count(stages, "stage_changed"), 2, "one change for the move, one for the finish")

	stages.apply({"opcode": Opcodes.Quest.Batch, "quests": [Fixture.block(0, true)]})

	assert_eq(get_signal_emit_count(stages, "stage_changed"), 2, "a finished quest in a later batch says nothing")


func _oe0cb9215() -> void :
	assert_eq(stages._o49fd3a90(Fixture.QUEST_KEY, "camp_cook"), 2, "an id finds its stage")
	assert_eq(stages._o49fd3a90(Fixture.QUEST_KEY, "nowhere"), QuestStageData._oe48c62e8, "unknown ids find none")


func _obf404f14() -> void :
	stages.apply(Fixture.progress(9))

	assert_eq(stages.get_stage(Fixture.QUEST_KEY), {}, "a stage the data lacks is empty")
	assert_eq(stages.get_stage("unknown"), {}, "a quest the data lacks is empty")


func _o130fe794() -> void :
	StateHub.quest_stages.definitions = Fixture._o3d256e84

	StateHub._o3e723b1d(Fixture.progress(2))

	assert_eq(StateHub.quest_stages._o375283b9(Fixture.QUEST_KEY), "camp_cook", "the hub reader saw the stage")

	StateHub.quest_stages.clear()
	StateHub.quest_stages.definitions = {}


func _o182d9d92() -> void :
	stages.apply(Fixture.progress(1))

	assert_eq(stages._oef6fbbfe(), [Fixture.QUEST_KEY], "the quest on a stage is active")

	stages.clear()

	assert_eq(stages._oef6fbbfe(), [], "clear forgets it")


func _ob3a7aca2() -> void :
	stages.apply(Fixture.progress(3))

	assert_eq(stages._odf0cab51(Fixture.QUEST_KEY), [Vector2i(1600, 60), Vector2i(1610, 62)] as Array[Vector2i], "the route, in order")
	assert_eq(stages._o38f2ae19(Fixture.QUEST_KEY), Fixture.FOLLOW_LEAD, "the lead is still the lead")

	stages.apply(Fixture.progress(1))

	assert_true(stages._odf0cab51(Fixture.QUEST_KEY).is_empty(), "a plain lead has no route")
