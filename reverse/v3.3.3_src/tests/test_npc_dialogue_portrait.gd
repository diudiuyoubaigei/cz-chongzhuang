extends GutTest










var dialogue: NPCChatDialogue






const APPEARANCE: Dictionary = {
	"skin_type": 0, "skin_colour": 5, "hair_type": 18, "hair_colour": 2, "eyes_type": 9, "eyes_colour": 6, 
	"chest_type": 7, "chest_colour": 9, "legs_type": 9, "equipment": []
}


const SHEET_KEY: String = "coder"






func _o7594f807() -> void :
	dialogue = (load("res://scenes/gui/elements/npc_chat_dialogue.tscn") as PackedScene).instantiate() as NPCChatDialogue

	add_child_autofree(dialogue)


func _o42dfa5f0() -> void :
	dialogue._o4d8626ae(_oa685302c())

	var _0: Sprite2D = dialogue._oc41357db
	var _1: Texture2D = Resources._o3b24dc59(Resources._o4d5f6938, 0, 5)
	var _2: Texture2D = Resources._o3b24dc59(Resources._o50284d46, 18, 2)

	assert_eq(_0.texture, _1, "the skin base")
	assert_eq((_0.get_node("Hair") as Sprite2D).texture, _2, "its own hair")

	for _3 in ["Eyes", "Chest", "Legs"]:
		assert_not_null(_0.get_node_or_null(_3), "%s drawn" % _3)

	assert_eq(_0.hframes, 4, "the player sheet frames")
	assert_eq(_0.position.y, dialogue.player_sprite.position.y, "stands where the player does")


func _o75b35bfa() -> void :
	var _4: Vector2 = dialogue._oc41357db.position

	dialogue._o4d8626ae(_oa685302c())
	dialogue._o4d8626ae({"key": SHEET_KEY, "hframes": 2, "vframes": 1})

	await wait_process_frames(1)

	var _5: Sprite2D = dialogue._oc41357db

	assert_eq(_5.texture.resource_path, "res://images/sprites/npcs/%s.png" % SHEET_KEY, "its sheet")
	assert_eq(_5.get_child_count(), 0, "no paper doll left over it")
	assert_eq(_5.position, _4, "where sheets stand")


func _o080cb707() -> void :
	PaperDoll.build(dialogue.player_sprite, [], APPEARANCE)

	assert_not_null(dialogue.player_sprite.get_node_or_null("Hair"), "the hair")
	assert_eq(dialogue._oc41357db.get_child_count(), 0, "the NPC portrait untouched")


func _oa685302c() -> Dictionary:
	return {"key": "tutorialines", "hframes": 4, "vframes": 12, "appearance": APPEARANCE, "equipments": []}
