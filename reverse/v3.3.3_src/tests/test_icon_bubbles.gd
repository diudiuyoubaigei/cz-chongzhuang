extends GutTest









var game: GameBase
var stages: QuestStageData
var guide: StageGuide


var saved_reduced_effects: bool = false






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")


const _od716ef6b: PackedScene = preload("res://resources/teaching/icon_bubble.tscn")






func _o7594f807() -> void :
	saved_reduced_effects = Modules.GameSettings.reduced_effects
	Modules.GameSettings.reduced_effects = true

	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)


func _o8d502f94() -> void :
	guide.free()
	game.free()

	Modules.GameSettings.reduced_effects = saved_reduced_effects


func _od7ef2f19() -> void :
	var bubble: IconBubble = _od716ef6b.instantiate() as IconBubble

	add_child_autofree(bubble)

	bubble._oa503da13(["action:cook"])

	assert_eq(bubble.body.size, Vector2(24, 24), "one icon makes a 24 px body")
	assert_eq(bubble.tail.position, Vector2(8, 24), "the tail hangs from x 8, over the body edge")
	assert_false(bubble._o1a4b28c9[1].visible, "the second icon is hidden")

	bubble._oa503da13(["item:rawbeef", "action:cook", "action:eat"])

	assert_eq(bubble.body.size, Vector2(40, 24), "two icons make a 40 px body, and a third is dropped")
	assert_eq(bubble.tail.position, Vector2(16, 24), "the tail moves under the middle")
	assert_eq(bubble.tick.position, Vector2(32, 0), "the tick sits 8 px in from the right, above the body")
	assert_eq(bubble._o72e29e90(), Vector2(18, 32), "the tip is the tail bottom-left")


func _ocbb8cdb4() -> void :
	assert_not_null(IconBubble._of8d4c6ca("action:cook"), "an action icon loads from the bubble art")
	assert_not_null(IconBubble._of8d4c6ca("item:rawbeef"), "an item icon is the item sprite")
	assert_null(IconBubble._of8d4c6ca("action:juggle"), "an unknown action has no icon")
	assert_null(IconBubble._of8d4c6ca("rawbeef"), "a key with no kind has no icon")


func _oae6d008e() -> void :
	var bubble: IconBubble = _od716ef6b.instantiate() as IconBubble

	add_child_autofree(bubble)

	bubble._oa503da13(["action:cook"])
	bubble.point_at(Vector2(100, 50))

	assert_eq(bubble.position + bubble._o72e29e90(), Vector2(100, 50), "the tip lands on the point")


func _ob2205f41() -> void :
	stages.apply(Fixture.progress(2))

	assert_eq(guide.bubbles.size(), 1, "the tile bubble is up, the NPC one waits for its NPC")

	var bubble: IconBubble = guide.bubbles.values()[0]
	var tip: Vector2 = bubble.get_parent().to_global(bubble.position + bubble._o72e29e90())
	var tile: Vector2i = Vector2i(Fixture.FIRE_TILE[0], Fixture.FIRE_TILE[1])

	assert_almost_eq(tip, guide._o54ac725a(tile), Vector2(0.01, 0.01), "the tip is over the fire tile")
	assert_eq(bubble.get_parent().scale, StageGuide._ofc180d0b, "drawn at the overhead layer scale")
	assert_eq(bubble.icon_keys, ["item:rawbeef", "action:cook"], "with both icons")


func _o8ccac5a7() -> void :
	stages.apply(Fixture.progress(2))

	var npc: NPC = add_npc("tutorialines")

	guide.refresh()

	assert_eq(guide.bubbles.size(), 2, "both bubbles are up")

	var on_npc: Array = guide.bubbles.values().filter( func(bubble: IconBubble) -> bool: return bubble.get_parent() == npc.entity_info)

	assert_eq(on_npc.size(), 1, "one sits on the NPC overhead layer")
	assert_eq((on_npc[0] as IconBubble).position + (on_npc[0] as IconBubble)._o72e29e90(), StageGuide._oc823e095, "beside the name, with no marker")


func _o45fe4243() -> void :
	var npc: NPC = add_npc("tutorialines")

	npc.entity_info._o48c699f4()
	npc.entity_info._o7c861d3c("quest")

	stages.apply(Fixture.progress(2))
	guide.refresh()

	var bubble: IconBubble = guide.bubbles.values().filter( func(each: IconBubble) -> bool: return each.get_parent() == npc.entity_info)[0]

	assert_false(npc.entity_info._o9d74d819(), "the marker is hidden under the bubble")
	assert_eq(bubble.position + bubble._o72e29e90(), StageGuide._o8f2f7ba4(npc.entity_info), "which stands where the marker was")

	npc.entity_info._o7c861d3c("quest")

	assert_false(npc.entity_info._o9d74d819(), "a quest update does not bring it back over the bubble")

	stages.apply(Fixture.progress(2, true))

	await wait_seconds(IconBubble._o4e887df2 + IconBubble._o2df50a4d + 0.2)

	assert_true(npc.entity_info._o9d74d819(), "the bubble gone, the marker is back")

	npc.entity_info._o7ca48434()
	npc.entity_info._o308976ef(true)
	npc.entity_info._o308976ef(false)

	assert_false(npc.entity_info._o9d74d819(), "a marker the quest took away stays away")


func _oe07ac690() -> void :
	stages.apply(Fixture.progress(2))

	var bubble: IconBubble = guide.bubbles.values()[0]

	stages.apply(Fixture.progress(2, true))

	assert_true(bubble.done, "the bubble ticked")
	assert_true(bubble.tick.visible, "the tick shows")
	assert_eq(bubble.body.texture, IconBubble._o0a43cfeb, "the body swapped to the done art")
	assert_eq(guide.bubbles.size(), 0, "the guide let go of it")

	await wait_seconds(IconBubble._o4e887df2 + IconBubble._o2df50a4d + 0.2)

	assert_false(is_instance_valid(bubble), "the bubble freed itself after fading")



func _o245683ca() -> void :
	stages.apply(Fixture.progress(2))

	var bubble: IconBubble = guide.bubbles.values()[0]
	var tile: Vector2i = Vector2i(Fixture.FIRE_TILE[0], Fixture.FIRE_TILE[1])
	var player: Node2D = game.get("player")

	player.position = Vector2(MapParser._o66ae2dbe(tile - Vector2i(0, 1)))
	guide._ofd19a663()

	assert_almost_eq(bubble.body.modulate.a, IconBubble._ocdd2f958, 0.01, "the bubble fades over the player")
	assert_almost_eq(bubble.tail.modulate.a, IconBubble._ocdd2f958, 0.01, "its tail too")

	player.position = Vector2(MapParser._o66ae2dbe(tile + Vector2i(6, 0)))
	guide._ofd19a663()

	assert_almost_eq(bubble.body.modulate.a, 1.0, 0.01, "and is whole again once the player steps away")




func add_npc(npc_key: String) -> NPC:
	var npc: NPC = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC

	game.entities.add_child(npc)

	npc.key = npc_key
	npc.instance = npc_key + "-1"

	game.entities.entities[npc.instance] = npc

	return npc
