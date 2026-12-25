extends GutTest










var dialogue: DialogueChoice


var saved_fade_duration: float = 0.0






const NPC_LOOK: Dictionary = {
	"skin_type": 0, "skin_colour": 5, "hair_type": 18, "hair_colour": 2, "eyes_type": 9, "eyes_colour": 6, 
	"chest_type": 7, "chest_colour": 9, "legs_type": 9
}


const _ob3501153: Dictionary = {
	"skin_type": 0, "skin_colour": 2, "hair_type": 1, "hair_colour": 0, "eyes_type": 0, "eyes_colour": 0, 
	"chest_type": 0, "chest_colour": 0, "legs_type": 0
}


const SHEET_KEY: String = "coder"





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	dialogue = (load("res://scenes/gui/elements/dialogue_choice.tscn") as PackedScene).instantiate() as DialogueChoice

	add_child_autofree(dialogue)

	dialogue._odd85af79([], _ob3501153)


func _oc0761f8c() -> void :
	dialogue.set_speaker_sprite_npc(_oa685302c())

	_o26a48d10(NPC_LOOK, false)


func _o8fac8ab4() -> void :
	dialogue.set_speaker_sprite_npc(_oa685302c())
	dialogue._o710d2b2c()

	await wait_process_frames(1)

	_o26a48d10(_ob3501153, true)
	assert_eq(dialogue.speaker_sprite.position.x, DialogueChoice._o7102eb1e, "on the player's side")

	dialogue._o7b3f4e52()

	await wait_process_frames(1)

	_o26a48d10(NPC_LOOK, false)
	assert_eq(dialogue.speaker_sprite.position.x, DialogueChoice._o34d61adc, "back on the NPC's side")


func _oa571f22e() -> void :
	dialogue._o710d2b2c()
	dialogue.set_speaker_sprite_npc({"key": SHEET_KEY, "hframes": 2, "vframes": 1})

	await wait_process_frames(1)

	var portrait: Sprite2D = dialogue.speaker_sprite

	assert_eq(portrait.texture.resource_path, "res://images/sprites/npcs/%s.png" % SHEET_KEY, "its sheet")
	assert_eq(portrait.get_child_count(), 0, "no paper doll left over it")
	assert_eq(portrait.hframes, 2, "the sheet's frames")

	dialogue._o710d2b2c()

	await wait_process_frames(1)

	_o26a48d10(_ob3501153, true)


func _o26a48d10(look: Dictionary, flipped: bool) -> void :
	var portrait: Sprite2D = dialogue.speaker_sprite
	var skin: Texture2D = Resources._o3b24dc59(Resources._o4d5f6938, look.skin_type, look.skin_colour)
	var hair: Texture2D = Resources._o3b24dc59(Resources._o50284d46, look.hair_type, look.hair_colour)

	assert_eq(portrait.texture, skin, "the skin base")
	assert_eq((portrait.get_node("Hair") as Sprite2D).texture, hair, "its own hair")
	assert_eq(portrait.get_child_count(), 4, "eyes, hair, legs and chest, nothing more")
	assert_eq(portrait.hframes, 4, "the rig's frames")
	assert_eq(portrait.flip_h, flipped, "facing the other speaker")


func _oa685302c() -> Dictionary:
	return {"key": "tutorialines", "hframes": 4, "vframes": 12, "appearance": NPC_LOOK, "equipments": []}
