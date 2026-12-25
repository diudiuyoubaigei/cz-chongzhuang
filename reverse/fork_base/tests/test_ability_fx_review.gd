extends GutTest




















const _ofa33b5ba: String = "res://scenes/entities/character.tscn"


const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _oec3ff88e: String = "Player Animation"


const _o152ad164: String = "res://scenes/entities/effect.tscn"


const _oca3c9486: String = "res://shaders/telegraph_common.gdshaderinc"


const _of021fcd6: Array = [Modules.Effects.AdrenalineSurge, Modules.Effects.WarCry]








func _ob63d44dc() -> Character:
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)

	return character


func _o899eba8f() -> Node2D:
	var world: Node2D = Node2D.new()

	world.y_sort_enabled = true
	add_child_autofree(world)

	return world







func _o7993d694(world: Node2D, key: String, animation: String) -> EffectEntity:
	var prop: EffectEntity = (load(_o152ad164) as PackedScene).instantiate() as EffectEntity
	var sheet: Dictionary = Utils.animations[animation]

	world.add_child(prop)
	prop.set_sprite("effectentity", key, animation, 0.15, true, 0.3, 0.3, 3.0)

	assert_true(prop.y_sort_enabled, "%s sorts its sprite with the bodies" % key)
	assert_eq(prop.base_sprite.position.y, float(sheet.get("sort_offset_y", 0.0)), "%s sorts at its sheet line" % key)
	assert_eq(prop.base_sprite.position.y + prop.base_sprite.offset.y, float(sheet.get("offset_y", 0.0)), 
		"%s art does not move" % key)

	return prop




func _oe22d2615(world: Node2D) -> Dictionary:
	var mob: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character
	var mob_south: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	world.add_child(mob)
	world.add_child(mob_south)
	mob_south.position.y = MapParser.tile_size

	return {
		"caster": make_player(world, 0.0), 
		"mob": mob, 
		"player_south": make_player(world, MapParser.tile_size), 
		"mob_south": mob_south
	}





func make_player(world: Node2D, y: float) -> Player:
	var player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var rig: PlayerAnimation = player.get_node(_oec3ff88e) as PlayerAnimation

	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)

	world.add_child(player)

	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	player.position.y = y

	return player




func _oce8982d0(player: Player) -> float:
	return (player.get_node(_oec3ff88e + "/GFX/Decoupler") as Node2D).global_position.y




func _oa8c4e488(character: Character) -> int:
	var count: int = 0

	for child in character.get_children():

		if (child is HitEffects.Shockwave or child is HitEffects.ImpactStreaks) and not child.is_queued_for_deletion():
			count += 1

	return count




func marks(character: Character) -> Array[StatusEffect]:
	var found: Array[StatusEffect] = []

	for child in character.status_effects.get_children():
		var status: StatusEffect = child as StatusEffect


		if status != null and status._o156e571d > 0:
			found.append(status)

	return found




func _ob5834b77() -> void :
	var saved: bool = Modules.GameSettings.reduced_effects

	Modules.GameSettings.reduced_effects = false

	var plain: Character = _ob63d44dc()
	var drawn: Character = _ob63d44dc()
	var hit: Dictionary = {"type": Modules.Hits.Normal, "damage": 10}

	HitEffects._o940da029(plain, null, hit, null, false)
	HitEffects._o940da029(drawn, null, hit, null, false, true)

	assert_gt(_oa8c4e488(plain), 0, "a plain blow flashes")
	assert_eq(_oa8c4e488(drawn), 0, "a drawn blow does not")

	var frozen: AnimationPlayer = drawn.animation.animation


	if frozen != null:
		assert_eq(frozen.speed_scale, 0.0, "the drawn blow still freezes the body for the hit-stop")

	HitEffects._oda37dd8e(plain)

	assert_eq(_oa8c4e488(plain), 0, "a hit star arriving second clears the burst already up")

	Modules.GameSettings.reduced_effects = saved




func _o1e169528() -> void :
	var driver: BossTelegraph = BossTelegraph.new()

	add_child_autofree(driver)

	driver.play(BossTelegraph.Shape.Circle, Vector2.ZERO, {"radius": 2.0, "hold": true, "friendly": true}, 60.0)
	driver.play(BossTelegraph.Shape.Circle, Vector2.ZERO, {"radius": 2.0, "hold": true}, 60.0)

	var friendly: ShaderMaterial = (driver.get_child(0) as CanvasItem).material as ShaderMaterial
	var danger: ShaderMaterial = (driver.get_child(1) as CanvasItem).material as ShaderMaterial

	assert_eq(friendly.get_shader_parameter("fill_opacity"), BossTelegraph._ocf09aee5)
	assert_eq(friendly.get_shader_parameter("track_alpha"), BossTelegraph._o61da9913)


	var source: String = FileAccess.get_file_as_string(_oca3c9486)
	var found: RegExMatch = RegEx.create_from_string("uniform float fill_opacity[^=]*=\\s*([0-9.]+)").search(source)
	var danger_fill: float = found.get_string(1).to_float()

	assert_null(danger.get_shader_parameter("fill_opacity"), "a danger zone keeps the full wash")
	assert_lt(BossTelegraph._ocf09aee5, danger_fill / 2.0, "well under the danger fill")





func _oc22ec0a5() -> void :
	var world: Node2D = _o899eba8f()
	var hearth: EffectEntity = _o7993d694(world, "inner_flame_hearth", "effect_animation_inner_flame_hearth")
	var line: float = hearth.base_sprite.global_position.y
	var bodies: Dictionary = _oe22d2615(world)

	assert_lt(_oce8982d0(bodies.caster), line, "the caster on its tile is behind it")
	assert_lt(bodies.mob.animation.base_sprite.global_position.y, line, "a mob on its tile is behind it")
	assert_gt(_oce8982d0(bodies.player_south), line, "a player a tile south is in front of it")
	assert_gt(bodies.mob_south.animation.base_sprite.global_position.y, line, "a mob a tile south is in front of it")

	var zone: EffectEntity = _o7993d694(world, "inner_flame_zone", "effect_animation_inner_flame_zone")

	assert_eq(zone.base_sprite.position.y, 0.0, "a zone under the bodies is not moved")



func _o51a85269() -> void :
	for prop in [["war_cry_banner", "effect_animation_war_cry_banner"], ["bulwark_guard", "effect_animation_bulwark_guard"]]:
		var world: Node2D = _o899eba8f()
		var standing: EffectEntity = _o7993d694(world, prop[0], prop[1])
		var line: float = standing.base_sprite.global_position.y
		var bodies: Dictionary = _oe22d2615(world)

		assert_gt(_oce8982d0(bodies.caster), line, "%s: the caster on its tile is in front of it" % prop[0])
		assert_lt(bodies.mob.animation.base_sprite.global_position.y, line, "%s: a mob on its tile is behind it" % prop[0])
		assert_gt(_oce8982d0(bodies.player_south), line, "%s: a player a tile south is in front of it" % prop[0])
		assert_gt(bodies.mob_south.animation.base_sprite.global_position.y, line, 
			"%s: a mob a tile south is in front of it" % prop[0])




func _oc6ce94e0() -> void :
	var character: Character = _ob63d44dc()

	for effect in _of021fcd6:
		character._oe69c2c5c(effect)

	var shown: Array[StatusEffect] = marks(character)

	assert_eq(shown.size(), 2)

	var first: float = (shown[0].material as ShaderMaterial).get_shader_parameter("upper_shift")
	var second: float = (shown[1].material as ShaderMaterial).get_shader_parameter("upper_shift")

	assert_eq(first, - Character._o68a17509 / 2.0)
	assert_eq(second, Character._o68a17509 / 2.0)

	shown[0].free()

	assert_eq((shown[1].material as ShaderMaterial).get_shader_parameter("upper_shift"), 0.0, "alone, it is centred")


func _odfdc72cd() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.WarCry)

	assert_eq(marks(character)[0].position.y, - AbilitySheets._o27800675)




func _oecc478cf() -> void :
	var shot: Projectile = autofree(Projectile.new())

	shot.position = Vector2.ZERO
	shot.target_position = Vector2(64.0, 0.0)
	shot._o5ca9bd99()

	assert_almost_eq(shot.rotation, - PI / 2.0, 0.0001, "turned to the east")




func _o8ac1a6ca() -> void :
	var character: Character = _ob63d44dc()
	var splat: Hitsplat = character._o240e27d0("healing", Modules.Hits.Normal, 12)

	add_child_autofree(splat)

	assert_eq(splat.amount.text, "+12")




func _oa46b446f() -> void :
	var dasher: Character = _ob63d44dc()
	var thrown: Character = _ob63d44dc()

	StateHub._o640ec88c(dasher, 300, Vector2(48.0, 0.0))
	StateHub._o640ec88c(thrown, 300, Vector2(48.0, 0.0), true)

	assert_not_null(StateHub._o23d8ff80(dasher, "dash_streak"), "a dash streaks")
	assert_null(StateHub._o23d8ff80(thrown, "dash_streak"), "a knock-back does not")


func _o04e808c3() -> void :
	var character: Character = _ob63d44dc()

	character._o4b3f3e42()

	assert_lt(Time.get_ticks_msec() - character._obbb36eea, StateHub._o1d17c563)




func _occfdb2b1() -> void :
	var character: Character = _ob63d44dc()
	var controller: MovementController = MovementController.new()

	character.instance = "test-caster"
	character.position = Vector2(40.0, 56.0)
	controller.entity = character

	assert_true(controller._o1dc5dbae(), "the first report goes out")
	assert_false(controller._o1dc5dbae(), "an unchanged one standing still does not")
	assert_true(controller._o1dc5dbae(true), "a forced one does")

	Network.send_queue.clear()
