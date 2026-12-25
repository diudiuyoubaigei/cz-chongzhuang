extends GutTest











const _o1421419a: String = "res://scenes/entities/impl/shade_mother.tscn"


const MOTHER_INSTANCE: String = "1-shademother"


const MOVEMENT_SPEED: int = 300


const _o5fc4ac0f: int = 1000












func _ob7db915e(_0: bool, _1: bool = false) -> ShadeMother:
	var _2: Array = Node.get_orphan_node_ids()
	var _3: ShadeMother = (load(_o1421419a) as PackedScene).instantiate() as ShadeMother

	add_child_autofree(_3)


	for _4 in Node.get_orphan_node_ids():
		var _5: Node = instance_from_id(_4) as Node

		if not _2.has(_4) and _5 is Sprite2D and _5.get_parent() == null:
			autofree(_5)

	_3._o97410544({
		"instance": MOTHER_INSTANCE, 
		"key": "shademother", 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": MOVEMENT_SPEED, 
		"activated": _0, 
		"interactable": _1
	})

	_3.spawn()

	return _3




func _o4774803c(_6: ShadeMother) -> StringName:
	return _6.animation.animation.current_animation




func _oed2f67e3() -> void :
	var _7: ShadeMother = _ob7db915e(false)

	assert_eq(_o4774803c(_7), &"DEAD", "she enters view as the corpse")


func _o9770e204() -> void :
	var _8: ShadeMother = _ob7db915e(true)

	assert_eq(_o4774803c(_8), &"idle", "she enters view standing")




func _oaf48cbbc() -> void :
	var _9: ShadeMother = _ob7db915e(false)

	_9.animation.play("idle")
	_9._off0efd6b()
	_9._o88762925(Vector2.ZERO)

	assert_eq(_o4774803c(_9), &"DEAD", "she stays down")


func _od2bc49c9() -> void :
	var _10: ShadeMother = _ob7db915e(false)

	_10._o66642375(Modules.Actions.Death)

	assert_eq(_o4774803c(_10), &"DEAD", "no second fall")


func _o20d61d97() -> void :
	var _11: ShadeMother = _ob7db915e(false)

	_11._o66642375(Modules.Actions.Summon)

	assert_true(_11.interactable, "the summon makes her clickable")
	assert_eq(_o4774803c(_11), &"DEAD", "still the corpse")

	_11._o66642375(Modules.Actions.Ready)

	assert_true(_11.activated, "the wake activates her")
	assert_eq(_o4774803c(_11), &"ready", "on the stir")


func _o9528b71e() -> void :
	var _12: ShadeMother = _ob7db915e(false)

	_12.max_health = _o5fc4ac0f
	_12.health = 0

	assert_true(_12._o1ac1d2bd(), "a corpse at zero health is beaten")

	_12._o66642375(Modules.Actions.Summon)

	assert_false(_12._o1ac1d2bd(), "the summon makes her a target the click pursues")

	_12._o66642375(Modules.Actions.Ready)
	_12._o66642375(Modules.Actions.Death)

	assert_true(_12._o1ac1d2bd(), "her next fall beats her again")




func _oc13c87b7() -> void :
	var _13: ShadeMother = _ob7db915e(true)

	_13._o66642375(Modules.Actions.Death)

	assert_false(_13.activated, "the fall leaves her dormant")
	assert_eq(_o4774803c(_13), &"death", "on the fall")

	_13._o66642375(Modules.Actions.AttackBow)
	_13._o66642375(Modules.Actions.Telegraph)

	assert_eq(_o4774803c(_13), &"death", "a trailing swing is dropped")

	_13.handle_animation_finished("death")
	_13._off0efd6b()

	assert_eq(_o4774803c(_13), &"death", "the fall holds its last frame")


func _o8596f6e9() -> void :
	var _14: ShadeMother = _ob7db915e(false, true)

	_14._o66642375(Modules.Actions.AttackBow)

	assert_true(_14.activated, "the swing wakes her")
	assert_eq(_o4774803c(_14), &"attack_special", "into the swing")
