extends GutTest




















var sheet: AbilitySheet






const _ob3597c7a: PackedScene = preload("res://scenes/entities/ability_sheet.tscn")


const _ofa33b5ba: String = "res://scenes/entities/character.tscn"


const _o985f4519: Array = [
	[0.0, 8, false], 
	[11.25, 9, false], 
	[45.0, 12, false], 
	[90.0, 16, false], 
	[180.0, 8, true], 
	[-90.0, 0, false], 
	[135.0, 12, true], 
	[-135.0, 4, true]
]


const _o8abd5d13: float = 5.625


const _oe1a247e3: Array[String] = [
	"res://shaders/dash_whoosh.gdshader", 
	"res://shaders/projectile_pierce.gdshader", 
	"res://shaders/projectile_heavy.gdshader", 
	"res://shaders/projectile_volt.gdshader", 
	"res://shaders/projectile_phantom.gdshader", 
	"res://shaders/projectile_common.gdshaderinc", 
	"res://shaders/ability_vfx_rally.gdshader"
]


const _obeebfa58: String = "res://scripts/Loading.gd"


const _o7e290f4e: Array[String] = [
	"res://scripts/entity/DashWhoosh.gd", 
	"res://scenes/entities/dash_whoosh.tscn"
]


const _oa1870d29: Array = [
	Modules.Effects.Berserk, Modules.Effects.TurtleMode, Modules.Effects.DefensiveStance, 
	Modules.Effects.WarCry, Modules.Effects.AdrenalineSurge, Modules.Effects.FullSprint, 
	Modules.Effects.BreakthroughCharge, Modules.Effects.EternalVigil
]






func _o7594f807() -> void :
	sheet = _ob3597c7a.instantiate() as AbilitySheet

	add_child_autofree(sheet)





func _o7d1ea536(row: int, mirrored: bool) -> float:
	var direction: int = AbilitySheets._oc93a437a - row if mirrored else row

	return direction * 360.0 / AbilitySheets._oc93a437a - 90.0


func _ob5490e68() -> void :
	for aim in _o985f4519:
		var angle: float = deg_to_rad(aim[0])

		assert_eq(AbilitySheets._o66c9f0d8(angle), aim[1], "%s degrees draws row %d" % [aim[0], aim[1]])
		assert_eq(AbilitySheets._o7631543e(angle), aim[2], "%s degrees mirrored: %s" % [aim[0], aim[2]])


func _ocd3f3d80() -> void :
	for step in range(AbilitySheets._oc93a437a * 4):
		var degrees: float = step * 360.0 / (AbilitySheets._oc93a437a * 4) - 180.0
		var angle: float = deg_to_rad(degrees)
		var row: int = AbilitySheets._o66c9f0d8(angle)

		assert_between(row, 0, AbilitySheets._o39e86bd1 - 1, "%s degrees takes a drawn row" % degrees)

		var error: float = absf(angle_difference(angle, deg_to_rad(_o7d1ea536(row, AbilitySheets._o7631543e(angle)))))

		assert_lte(rad_to_deg(error), _o8abd5d13 + 0.001, "%s degrees is drawn close to its aim" % degrees)


func _od9881c95() -> void :
	for direction in range(AbilitySheets._oc93a437a):
		var angle: float = deg_to_rad(direction * 360.0 / AbilitySheets._oc93a437a - 90.0)

		assert_eq(AbilitySheets.aim_direction(angle), direction)
		assert_eq(AbilitySheets._o7631543e(angle), direction > AbilitySheets._o39e86bd1 - 1, 
			"direction %d mirrored only when it points west" % direction)


func _o21dd7aed() -> void :
	for style in AbilitySheets._o32849a46:
		var definition: Dictionary = AbilitySheets._o32849a46[style]

		if not "columns" in definition:
			continue

		var key: String = definition.get("sheet", style)
		var texture: Texture2D = Resources._o0ffa3c53(key)

		assert_not_null(texture, style + " has art")

		if texture == null:
			continue

		var size: Vector2i = Vector2i(texture.get_size())
		var columns: int = definition.columns
		var rows: int = definition.get("rows", 1)

		assert_eq(size.x % columns, 0, style + " cuts into whole columns")
		assert_eq(size.y % rows, 0, style + " cuts into whole rows")

		if definition.get("aimed", false):
			assert_eq(rows, AbilitySheets._o39e86bd1, style + " has a row per drawn direction")

		if definition.get("back", false):
			var back: Texture2D = Resources._o0ffa3c53(key + AbilitySheet._o4c9b0b5b)

			assert_not_null(back, style + " has a back strip")

			if back != null:
				assert_eq(Vector2i(back.get_size()), size, style + " back strip matches the front")


func _oe7a8f44f() -> void :
	for style in AbilitySheets._oca1cb63f:
		var wake: Dictionary = AbilitySheets._oca1cb63f[style]

		for key in [wake.sheet, wake.sheet + AbilitySheet._o4c9b0b5b]:
			var texture: Texture2D = Resources._o0ffa3c53(key)

			assert_not_null(texture, key + " ships")

			if texture != null:
				assert_eq(int(texture.get_size().x) % int(wake.frames), 0, key + " cuts into its frames")


func _o995b878e() -> void :
	sheet.play("dash_kick", PI)

	assert_true(sheet.front.flip_h, "a westward kick is the eastward row flipped")
	assert_eq(sheet.front.frame, 8 * AbilitySheets._o32849a46.dash_kick.columns, "the first frame of row 8")

	sheet.play("dash_kick", 0.0)

	assert_false(sheet.front.flip_h, "an eastward kick is drawn as it is")


func _oac5a4d75() -> void :
	sheet.play("shield_bash_ram", - PI / 2.0)

	assert_eq(sheet.front.z_index, AbilitySheet._o9272d232, "a ram to the north is behind the body")

	sheet.play("shield_bash_ram", PI / 2.0)

	assert_eq(sheet.front.z_index, AbilitySheet._o79bacec6, "a ram to the south is in front of it")


func _of865c3f4() -> void :
	sheet.play("cleaving_strike_hit")

	var definition: Dictionary = AbilitySheets._o32849a46.cleaving_strike_hit

	for frame in range(definition.frames):
		sheet._process(definition.ms / 1000.0)

	assert_true(sheet.is_queued_for_deletion(), "the burst is gone once its row has played")


func _o3823c292() -> void :
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)

	var ice: AbilitySheet = _ob3597c7a.instantiate() as AbilitySheet

	character.add_child(ice)
	ice.play("cryostasis_ice", 0.0, character)

	assert_false(ice.visible, "the ice waits for the freeze")

	character._oe69c2c5c(Modules.Effects.Immobilize)

	assert_true(character.status_aura.visible, "the freeze raises its halo")

	ice._process(0.01)

	assert_true(ice.visible, "the ice shows once the freeze lands")
	assert_false(character.status_aura.visible, "and the halo is hidden under it")

	character._o90cd75b7(Modules.Effects.Immobilize)
	ice._process(0.01)

	assert_eq(ice.playback.step, AbilitySheets._o97a4f33a, "the ice plays its closing row")
	assert_false(ice.is_queued_for_deletion(), "and stays until it has")


func _o14f073c5() -> void :
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)

	var pin: AbilitySheet = _ob3597c7a.instantiate() as AbilitySheet

	character.add_child(pin)
	pin.play("pinning_shot_pin", 0.0, character)
	pin._process(AbilitySheet._o2f26575b + 0.01)

	assert_false(pin.visible)
	assert_true(pin.is_queued_for_deletion(), "an immune target shows no pin")


func _o9811a5b2() -> void :
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)

	character._oe69c2c5c(Modules.Effects.Immobilize)

	character._o0c486716(Modules.Effects.Immobilize, true)
	character._o0c486716(Modules.Effects.Immobilize, true)

	assert_false(character.status_aura.visible, "covered twice")

	character._o0c486716(Modules.Effects.Immobilize, false)

	assert_false(character.status_aura.visible, "one cover still holds")

	character._o0c486716(Modules.Effects.Immobilize, false)

	assert_true(character.status_aura.visible, "the halo is back")


func _o6ea431cf() -> void :
	for path in _oe1a247e3 + _o7e290f4e:
		assert_false(ResourceLoader.exists(path), path + " is removed")

	assert_false(AbilityVfx._o1967796a.has("rally"), "the rally burst is a drawn banner now")

	var loading: Dictionary = (load(_obeebfa58) as GDScript).get_script_constant_map()

	for shader in loading._o7eab20d8:
		assert_not_null(shader, "every warmed shader loads")

	for effect in _oa1870d29:
		assert_false(StatusAura._occ2bb4b2.has(effect), "%s is drawn, not haloed" % Modules.Effects.keys()[effect])



func _oc5f433fe() -> void :
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)

	assert_eq(AbilitySheets._o27800675, 8.0, "the character frame is drawn 8 px above its position")
	assert_eq(AbilitySheet._o4a776e69(AbilitySheets._o32849a46.dash_kick, null), Vector2(0.0, - AbilitySheets._o27800675))
	assert_eq(AbilitySheet._o4a776e69(AbilitySheets._o32849a46.cleaving_strike_hit, character), 
		Vector2(0.0, - AbilitySheets._o317b00e7), "a hit star on a player-sized body takes the lift alone")
	assert_eq(AbilitySheet._o4a776e69(AbilitySheets._o32849a46.tectonic_rupture_land, null), Vector2.ZERO, 
		"the landing crack is on the floor")



func _o4e3df849() -> void :
	sheet.play("dash_streak", PI / 2.0)

	assert_eq(sheet.front.z_index, AbilitySheet._o9272d232, "a dash to the south trails under the head")

	sheet.play("dash_streak", - PI / 2.0)

	assert_eq(sheet.front.z_index, AbilitySheet._o79bacec6, "a dash to the north trails over the feet")


func _o9554aefc() -> void :
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)

	var standing: float = character.animation.base_sprite.position.y
	var shadow: float = character.animation.shadow_sprite.position.y
	var launch: AbilitySheet = _ob3597c7a.instantiate() as AbilitySheet

	character.add_child(launch)
	launch.play("tectonic_rupture_launch", 0.0, character)
	character._oe69c2c5c(Modules.Effects.Knockup)
	launch._process(0.01)

	await wait_seconds(AbilitySheet._o2a88abbc + 0.1)

	var raised: float = float(AbilitySheets._o32849a46.tectonic_rupture_launch.raises)

	assert_eq(character.animation.base_sprite.position.y, standing - raised, "the body stands on the slab")
	assert_eq(character.animation.shadow_sprite.position.y, shadow, "the shadow stays on the floor")

	character._o90cd75b7(Modules.Effects.Knockup)
	launch._process(0.01)

	await wait_seconds(AbilitySheet._o84d2dfe1 + 0.1)

	assert_eq(character.animation.base_sprite.position.y, standing, "and is back on the ground")


func _of4d04920() -> void :
	var world: Node2D = Node2D.new()

	add_child_autofree(world)

	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	world.add_child(character)
	character.position = Vector2(64.0, 64.0)

	var definition: Dictionary = AbilitySheets._o32849a46.conflagration_burst
	var burst: AbilitySheet = _ob3597c7a.instantiate() as AbilitySheet

	character.add_child(burst)
	burst.position = AbilitySheet._o4a776e69(definition, character)
	burst.play("conflagration_burst", 0.0, character)

	for frame in range(int(definition.floor_mark[1])):
		burst._process(definition.ms / 1000.0)

	assert_not_null(burst.floor_mark, "the scorch is left once its frame is reached")
	assert_eq(burst.floor_mark.get_parent(), world, "on the floor, not on the victim")

	var left_at: Vector2 = burst.floor_mark.position

	character.position += Vector2(32.0, 0.0)
	burst._process(definition.ms / 1000.0)

	assert_eq(burst.floor_mark.position, left_at, "the scorch does not follow the victim")
	assert_eq(burst.floor_mark.frame, burst.back.frame, "it plays on with the burst")
	assert_false(burst.back.material.get_shader_parameter("lower_visible"), "the riding copy drops the floor rows")
	assert_false(burst.floor_mark.material.get_shader_parameter("upper_visible"), "the floor copy keeps only them")
