extends GutTest














var world: WorldElement






const _o89d03980: Dictionary = {
	"name": "Kaetram 1", "version": "", "region": "US", "host": "localhost:9001", "pvp": false, "players": 212, 
	"maxPlayers": 300, "status": "online"
}


const EFFECTS: Array = [14, 14, 14, 28, 25, 20, 4]


const _o6b659e39: float = 290.0


const NINETY_MINUTES: int = 90 * 60 * 1000






func _o7594f807() -> void :
	world = (load("res://resources/world_element.tscn") as PackedScene).instantiate() as WorldElement

	add_child_autofree(world)


func _o30fbc4b3(_0: Dictionary) -> Dictionary:
	var _1: Dictionary = _o89d03980.duplicate()

	_1.merge(_0, true)

	return _1


func _o0b5f44a9() -> void :
	world.update(_o30fbc4b3({"boost": true, "boostEffects": EFFECTS, "boostRemaining": NINETY_MINUTES}))

	assert_true(world.boosts.visible, "the boost shows")

	for _2 in world.boost_icons:
		assert_true(_2.visible, "%s shows" % _2.name)

	var _3: String = world._o54021a6b()

	assert_true(_3.contains(tr("WISHING_WELL_INFO_TITLE")), "titled as the well titles it")
	assert_true(_3.contains("%s +14%%" % tr("WISHING_WELL_EFFECT_XP")), "experience with its percentage")
	assert_true(_3.contains("%s +28%%" % tr("WISHING_WELL_EFFECT_CRAFTING")), "crafting, which has no icon, is listed too")
	assert_true(_3.contains("%s +4%%" % tr("WISHING_WELL_EFFECT_TROPHIES")), "and the last effect")
	assert_true(_3.contains(tr("EFFECT_TIME_LEFT") % Utils._oae91a6b2(NINETY_MINUTES / 1000)), "with the time left")
	assert_eq(world._oeb59f3a5.text, _3, "the hover carries it")


func _oa4aac01c() -> void :
	world.update(_o30fbc4b3({"boost": true, "boostEffects": [12, 0, 12, 24, 20, 15, 3], "boostRemaining": NINETY_MINUTES}))

	assert_true(world.boost_icons[0].visible)
	assert_false(world.boost_icons[1].visible, "no drop icon at zero")
	assert_false(world._o54021a6b().contains(tr("WISHING_WELL_EFFECT_DROP")), "and no drop line")


func _o8d707e4e() -> void :
	world.update(_o30fbc4b3({"boost": false, "boostEffects": [], "boostRemaining": 0}))

	assert_false(world.boosts.visible)
	assert_false(world.sparkle.emitting)


func _oc1ae7c4a() -> void :
	world.update(_o30fbc4b3({"boost": true, "boostEffects": EFFECTS, "boostRemaining": NINETY_MINUTES, "status": "shutdown"}))

	assert_false(world.boosts.visible)
	assert_true(world.disabled)


func _o4eb719a6() -> void :
	world.update(_o30fbc4b3({"boost": true}))

	assert_true(world.boosts.visible)

	for _4 in world.boost_icons:
		assert_true(_4.visible, "%s shows" % _4.name)

	assert_eq(world._o54021a6b(), "[b]%s[/b]" % tr("WISHING_WELL_INFO_TITLE"), "the title alone")


func _o7452b723() -> void :

	var _5: VBoxContainer = VBoxContainer.new()

	_5.size = Vector2(_o6b659e39, _o6b659e39)
	add_child_autofree(_5)
	world.reparent(_5)

	world.update(_o30fbc4b3({"boost": true, "boostEffects": EFFECTS, "boostRemaining": NINETY_MINUTES}))

	await wait_process_frames(3)

	var _6: float = world.sparkle.position.x - world.sparkle.emission_rect_extents.x
	var _7: float = world.sparkle.position.x + world.sparkle.emission_rect_extents.x
	var _8: float = world._o637dd1f9.get_parent_control().position.x + world._o637dd1f9.position.x + world._o637dd1f9.size.x

	assert_gt(_6, _8, "the arrows start right of the player count")
	assert_lte(_7, world.size.x, "and stay inside the row")
