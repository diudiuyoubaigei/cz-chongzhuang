class_name FishingCast

extends Node2D

















@onready var arc: CastArc = $"Cast Arc"


@onready var badge: WaterBadge = $"Water Badge"






var game: Game


var player: Player



var _ofc9faf8a: int = FishingState._o3494c5e0


var last_catch_serial: int = 0


var last_outcome_serial: int = 0



var _ob83bf74f: Vector2 = Vector2.ZERO



var reel_held: bool = false



var _o72a0b4ef: bool = false




var water_spot: Node2D = Node2D.new()


var water_spot_wait: float = 0.0




var _oc260fc45: Vector4i = Vector4i(-1, -1, -1, -1)


var meter_float: Floater


var floaters: Dictionary = {}
var lines: Dictionary = {}






var _o0a791db6: Array[Dictionary] = []





var caught: Dictionary = {}



var aimers: Dictionary = {}


var aiming: bool = false


var _oace6a6cd: Vector2 = Vector2.ZERO



var aim_point: Vector2 = Vector2.ZERO


var _o7207053e: bool = false






var last_aim_offset: Vector2 = Vector2.ZERO


var _o7faf5511: float = 0.0



var _o1da4c2b2: int = -1


var _ocdd3419d: int = -1





var _oc03f3844: PackedScene = preload("res://scenes/fishing/floater.tscn")
var _oa2895557: PackedScene = preload("res://scenes/fishing/fishing_line.tscn")






const _o382f17ec: float = 0.55



const _o76477234: float = 26.0


const _o1ade70c1: float = -14.0


const _o3bc1ea8f: float = 1.0
const _o8c6ef85a: float = 0.45


const _o4e3d859f: float = 0.15


const _o34712acf: float = 14.0









const _o779dcb84: float = 16.0



const _o22c83e4b: float = 8.0



const _obe7e024b: int = 1


const _o97cf214d: int = _obe7e024b + 1



const _o383d9ab9: float = -34.0









const _oeba1b922: float = 0.15





const _ode13a78b: String = "fishing:aiming"
const _oc70796cb: String = "fishing:waiting"
const _o8700bde5: String = "fishing:biting"
const _o27456176: String = "fishing:fighting"
const _o8c2048a4: String = "fishing:reeling"
const _o42c0fc9c: String = "fishing:landed"



const _o62150345: String = "fishing:aim"
const _o5e49d63c: String = "fishing:float"
const _o91a6e50a: String = "fishing:reel"


const _ofae2f71b: String = "fishing:water"



const _o3679301e: float = 0.25
const _o06d3b21f: float = 2.0



const _o47e993d2: int = 1500








signal cast_released(point: Vector2)



signal aiming_changed(aiming: bool)


signal reel_requested









func initialize(game_scene: Game, local_player: Player) -> void :
	game = game_scene
	player = local_player

	LessonTargets.register(_o62150345, arc)

	water_spot.name = "Water Spot"
	water_spot.visible = false

	add_child(water_spot)

	LessonTargets.register(_ofae2f71b, water_spot)

	_o41e7d4d3()



func _o30bb643a() -> bool:
	if player == null or player.dead or player._od03f9126():
		return false

	if not StateHub.fishing._o6816a44e or StateHub.fishing._of1e79e38() or not _o26384c78():
		return false



	return not _o599998fa()


func _o599998fa() -> bool:
	if not StateHub.vehicle._oc2444c2a():
		return false

	if StateHub.vehicle._o77d30a25(Modules.INSTANCE):
		return true

	var deck: Boat = game.entities.find(StateHub.vehicle.boarded) as Boat

	return deck != null and deck.piloted



func _o26384c78() -> bool:

	if player == null:
		return false

	return player.animation.get_tool(Modules.Skills.Fishing) != null



func _o02331350() -> void :
	if aiming:
		release_aim()

		return

	if not _o30bb643a():
		return

	aiming = true
	_oace6a6cd = player.position
	_ocdd3419d = StateHub.fishing.catch_serial


	if last_aim_offset.is_zero_approx():
		last_aim_offset = _ode837105(player.animation.orientation, _ocd8236fe())

	hold_aim_pose(player)
	game._o8e8a1037(true)

	aiming_changed.emit(true)




func _o670314e9(point: Vector2) -> void :
	if not aiming:
		return

	_oa45013c0(_o7e92db27(point))


	if not Modules._o8fc0f70e:
		release_aim()

		return




	_o7faf5511 = _oeba1b922






func _oa7c2a713(point: Vector2) -> bool:

	if aiming or not _o30bb643a():
		return false


	if not _od0df6160(point):
		return false

	_o02331350()
	_o670314e9(point)

	return true


func cancel_aim() -> void :
	if not aiming:
		return

	aiming = false
	_o7faf5511 = 0.0
	arc.clear()

	release_aim_pose(player)

	game._o8e8a1037(false)

	aiming_changed.emit(false)





func release_aim() -> void :
	if not aiming:
		return

	aiming = false
	_o7faf5511 = 0.0
	_o1da4c2b2 = Time.get_ticks_msec()
	arc.clear()



	_o08d43d1f()



	release_aim_pose(player)

	aiming_changed.emit(false)

	cast_released.emit(aim_point)








func _o08d43d1f() -> void :
	var offset: Vector2 = aim_point - player.position

	if offset.is_zero_approx():
		return

	player.set_orientation(Utils._obaf59835(offset))




func hold_aim_pose(caster: Character) -> void :


	if caster == null or caster.animation.animation == null:
		return

	caster._o078f9cec = true

	caster.animation.play("attack")
	caster.animation._o2b1066c5(_obe7e024b)




func release_aim_pose(caster: Character) -> void :
	if caster == null:
		return

	caster._o078f9cec = false


	caster.animation._ob35c11f2()












func _o60278a64(delta: float) -> void :
	if player == null or not aiming or not _o7207053e:
		badge.visible = false

		return

	var water: String = StateHub.fishing._o879f040e(MapParser._o459270e2(Vector2i(aim_point)))
	var hotspot: Dictionary = StateHub.fishing._odc20fdb7(_ocbd596e0())

	badge.step(delta, player.position + Vector2(0.0, _o383d9ab9), water, hotspot, _o22da6e6d())



func _o22da6e6d() -> bool:
	return StateHub.fishing._ob3dcd3db(_ocbd596e0())


func _ocbd596e0() -> Vector2:
	return aim_point / float(maxi(MapParser.tile_size, 1))





func _o4b4c819d() -> void :
	if not reel_held:
		return




	if not Input.is_action_pressed("left_click"):
		reel_held = false

		return


	if StateHub.fishing.phase != FishingState._o308855c8:
		return

	reel_requested.emit()



func _o15143140() -> void :
	var state: FishingState = StateHub.fishing

	game.audio._of1ad4b67(state.phase == FishingState._o308855c8, state.run, reel_held or _o72a0b4ef)


func _o8f7f3169() -> void :
	var state: FishingState = StateHub.fishing
	var fighting: bool = state.phase == FishingState._o308855c8
	var own: Floater = floaters.get(Modules.INSTANCE)




	if own != null and is_instance_valid(own):
		own._o2d9121f1(fighting, state.run, reel_held or _o72a0b4ef, state.in_warning_zone)

		_ob83bf74f = own.global_position

	if not fighting or own == null or not is_instance_valid(own):
		clear_meter()

		return


	if own != meter_float:
		clear_meter()

		meter_float = own

	var readout: Vector4i = Vector4i(state.progress, state.tension, 
		1 if state._o9c6df411() else 0, 1 if state.run else 0)

	if readout == _oc260fc45:
		return

	_oc260fc45 = readout

	own._o9eeb700f._o34fe33c3(readout.x, readout.y, readout.z == 1)


func clear_meter() -> void :

	if _oc260fc45.x < 0:
		return


	if meter_float != null and is_instance_valid(meter_float):
		meter_float._o9eeb700f.clear()

	meter_float = null
	_oc260fc45 = Vector4i(-1, -1, -1, -1)






func _o551d7da2() -> void :
	for instance in floaters:
		hold_rod(instance)


	for entry in _o0a791db6:
		hold_rod(entry.instance)




func hold_rod(instance: String) -> void :
	var entity: Node2D = game.entities.find(instance)

	if entity == null:
		return


	entity.fishing = not (entity == player and aiming)




func _oeb829bc6(entity: Node2D) -> void :

	if entity == null:
		return

	entity.fishing = false


func _o1412b681() -> void :
	var state: FishingState = StateHub.fishing



	if state.catch_serial < last_catch_serial:
		last_catch_serial = state.catch_serial

	if state.catch_serial == last_catch_serial:
		return

	last_catch_serial = state.catch_serial

	if not state.last_catch.is_empty():
		play_catch(state.last_catch.get("key", ""), _ob83bf74f, player)


		caught[Modules.INSTANCE] = true

		game.audio._o3322498d(_ob83bf74f)


		if state.last_catch.get("trophy", false):
			game.audio._odd29a24c(_ob83bf74f, true)


func _od805052a() -> void :
	var state: FishingState = StateHub.fishing


	if state._ofdaf066b < last_outcome_serial:
		last_outcome_serial = state._ofdaf066b

	if state._ofdaf066b == last_outcome_serial:
		return

	last_outcome_serial = state._ofdaf066b


	if state.last_outcome == Modules.FishingOutcome.Snapped:
		game.audio._o21c54c3a(_ob83bf74f)











func play_catch(key: String, origin: Vector2, catcher: Character) -> void :
	if catcher == null or key.is_empty():
		return

	var texture: Texture = Resources.get_item_icon(key)

	if texture == null:
		return

	var fish: Sprite2D = Sprite2D.new()

	fish.texture = texture
	fish.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	fish.position = origin
	fish.z_index = 10
	fish.z_as_relative = false
	fish.scale = Vector2.ONE * _o3bc1ea8f

	add_child(fish)

	var tween: Tween = fish.create_tween()

	tween.set_parallel(true)
	tween.tween_method(_o18439288.bind(fish, origin, catcher), 0.0, 1.0, _o382f17ec)
	tween.tween_property(fish, "scale", Vector2.ONE * _o8c6ef85a, _o382f17ec)
	tween.chain().tween_callback(fish.queue_free)








func _o18439288(progress: float, fish: Sprite2D, origin: Vector2, catcher: Character) -> void :
	if not is_instance_valid(fish) or not is_instance_valid(catcher):
		return

	var landing: Vector2 = catcher.position + Vector2(0.0, _o1ade70c1)
	var flat: Vector2 = origin.lerp(landing, progress)

	fish.position = flat - Vector2(0.0, _o76477234 * 4.0 * progress * (1.0 - progress))


func _obb6f2ff5() -> void :
	var phase: int = StateHub.fishing.phase

	if phase == _ofc9faf8a:
		return


	if phase != FishingState._o3494c5e0:
		cancel_aim()


	var own: Floater = floaters.get(Modules.INSTANCE)



	if phase == FishingState._o0e1135df and (own == null or not is_instance_valid(own)):
		return

	if own != null and is_instance_valid(own):
		own._oa8129852(phase == FishingState._o0e1135df, StateHub.fishing.window)


		if phase == FishingState._o0e1135df:
			game.audio._oec1796f8(own.global_position)

	_ofc9faf8a = phase


func step_aim() -> void :

	if not _o30bb643a():
		cancel_aim()

		return



	if player.position.distance_to(_oace6a6cd) > _o22c83e4b:
		cancel_aim()

		return

	var origin: Vector2 = player.animation.get_cast_origin_position()

	_oa45013c0(_o7e92db27(_o64359438()))



	_o7207053e = _od0df6160(aim_point)

	arc.aim(origin, aim_point, _o7207053e)



	player.animation._o2b1066c5(_obe7e024b)




func _o8d35afde(delta: float) -> void :

	if _o7faf5511 <= 0.0:
		return

	_o7faf5511 -= delta


	if _o7faf5511 > 0.0:
		return

	release_aim()










func _o64359438() -> Vector2:

	if not Modules._o8fc0f70e or game._ob2bed9b8():
		return game._oe99c4a46()

	return player.position + last_aim_offset







func _oa45013c0(point: Vector2) -> void :
	aim_point = point
	last_aim_offset = point - player.position











func _ode837105(facing: Orientation.Points, reach: float) -> Vector2:

	return Vector2(Orientation._o498becdb(facing)).normalized() * reach




func _of9e6a871(delta: float) -> void :
	water_spot_wait -= delta

	if water_spot_wait > 0.0:
		return

	water_spot_wait = _o3679301e

	var spot: Vector2 = _odfc83a52() if _o30bb643a() else Vector2.INF

	water_spot.visible = spot != Vector2.INF

	if water_spot.visible:
		water_spot.global_position = spot





func _odfc83a52() -> Vector2:
	var tile: float = float(MapParser.tile_size)
	var reach: float = _ocd8236fe()
	var tiles: int = ceili(reach / tile)
	var origin: Vector2i = MapParser._o459270e2(Vector2i(player.position))
	var facing: Vector2 = Vector2(Orientation._o498becdb(player.animation.orientation)).normalized()
	var best: Vector2 = Vector2.INF
	var best_score: float = INF

	for dy in range( - tiles, tiles + 1):
		for dx in range( - tiles, tiles + 1):
			var point: Vector2 = Vector2(MapParser._o66ae2dbe(origin + Vector2i(dx, dy)))
			var offset: Vector2 = point - player.position
			var distance: float = offset.length()


			if distance < _o06d3b21f * tile or distance > reach:
				continue


			var score: float = distance - offset.normalized().dot(facing) * tile * 0.5

			if score < best_score and _od0df6160(point):
				best = point
				best_score = score

	return best








func _o7e92db27(point: Vector2) -> Vector2:
	var reach: float = _ocd8236fe()
	var offset: Vector2 = point - player.position

	if offset.length() <= reach:
		return point

	return player.position + offset.normalized() * reach






func _oeaab5075(point: Vector2) -> bool:
	for entity in game.entities.entity_list:

		if entity == null or not is_instance_valid(entity) or not entity is Boat:
			continue

		if (entity as Boat)._ofbe8b472(point):
			return true

	return false






func _od0df6160(point: Vector2) -> bool:

	if not game.map._oe87c0190(MapParser._o459270e2(Vector2i(point))):
		return false


	if StateHub.fishing._ob3dcd3db(point / float(maxi(MapParser.tile_size, 1))):
		return true


	return not _oeaab5075(point)







func get_reach() -> float:
	var level: int = _oa8243c85(Enums.Enchantment.FishingRange)


	if level <= 0:
		return FishingConstants._o40ce3fc3

	var tiles: Array = EnchantData._oa2d2261a(Enums.Enchantment.FishingRange).get("amount", [])

	return FishingConstants._o40ce3fc3 + (float(tiles[mini(level, tiles.size()) - 1]) if not tiles.is_empty() else 0.0)




func _ocd8236fe() -> float:
	return get_reach() * MapParser.tile_size





func _oa8243c85(enchantment: int) -> int:

	if player == null:
		return 0

	var rod: Equipment = player.animation.get_tool(Modules.Skills.Fishing)



	if rod == null or not rod.enchantments.has(enchantment):
		return 0

	return int(rod.enchantments[enchantment].get("level", 0))


func _obf87a48f() -> void :
	var seen: Dictionary = _oac459fde()

	for instance in seen:
		var entry: Dictionary = seen[instance]


		if not floaters.has(instance) and _od1c57975(instance):
			continue

		if not floaters.has(instance):
			spawn_float(instance, entry)

			continue

		var floater: Floater = floaters[instance]
		var target: Vector2 = entry.position * MapParser.tile_size


		if not floater.anchor.is_equal_approx(target) and _od1c57975(instance):
			continue

		floater.set_state(entry.state)



		if not floater.anchor.is_equal_approx(target):
			throw_float(instance, floater, target)


	for instance in floaters.keys():
		if seen.has(instance):
			continue

		_o60dc452c(instance)








func _o60dc452c(instance: String) -> void :
	var entity: Node2D = game.entities.find(instance)
	var landed: bool = caught.erase(instance)


	if not is_instance_valid(floaters[instance]):
		floaters.erase(instance)
		_o99b8d68e(instance)

		_oeb829bc6(entity)

		return


	var floater: Floater = floaters[instance]

	floaters.erase(instance)


	var tip: Vector2 = _o252b082f(instance)


	if not landed or entity == null or not floater._o7509326c(tip):
		floater.sink()
		_o99b8d68e(instance)

		_oeb829bc6(entity)

		return



	_o0a791db6.append({"instance": instance, "floater": floater, "line": lines.get(instance)})

	lines.erase(instance)






func _odd6405f2() -> void :
	for instance in aimers.keys():
		var caster: Character = game.entities.find(instance) as Character



		if caster == null:
			aimers.erase(instance)

			continue

		hold_aim_pose(caster)








func _o8646988e(instance: String, raised: bool) -> void :
	if raised:
		aimers[instance] = true
	else:
		aimers.erase(instance)

	var caster: Character = game.entities.find(instance) as Character


	if caster == null:
		return

	if raised:
		hold_aim_pose(caster)
	else:
		release_aim_pose(caster)







func _o0327dcb4(instance: String, key: String) -> void :
	var catcher: Character = game.entities.find(instance) as Character

	if catcher == null:
		return


	var floater: Floater = floaters.get(instance)
	var origin: Vector2 = floater.global_position if floater != null and is_instance_valid(floater)\
	else catcher.position


	if instance == Modules.INSTANCE:
		get_tree().create_timer(_o4e3d859f).timeout.connect(play_catch.bind(key, origin, catcher))

		return

	play_catch(key, origin, catcher)


	caught[instance] = true


	if not _ob60d6c21(instance):
		return

	game.audio._o3322498d(origin, true)


	if Utils._o91e35d40(Utils._o18db31c8(key)):
		game.audio._odd29a24c(origin, false)








func _oac459fde() -> Dictionary:
	var seen: Dictionary = StateHub.fishing.casters.duplicate()

	for entity in game.entities.entity_list:
		if entity == null or not is_instance_valid(entity):
			continue


		if entity.get("fishing") != true or seen.has(entity.instance):
			continue

		var spot: Node2D = game.entities.find(entity.get("fishing_spot"))

		if spot == null:
			continue




		seen[entity.instance] = {
			"position": spot.position / float(maxi(MapParser.tile_size, 1)), 
			"state": FishingConstants._o6e38440a
		}

	return seen





func spawn_float(instance: String, entry: Dictionary) -> void :
	var floater: Floater = _oc03f3844.instantiate() as Floater

	add_child(floater)

	floater.set_state(entry.state)

	var target: Vector2 = entry.position * MapParser.tile_size



	if entry.state == FishingConstants._o6e38440a and _o64f60e83(instance):
		throw_float(instance, floater, target)
	else:
		floater._oea5a75d7(target)


	floater.landed.connect(_odc2725c6.bind(instance))

	floaters[instance] = floater

	var own: bool = instance == Modules.INSTANCE


	floater._o092525f5(own)

	if own:
		floater.clicked.connect(_od26c0f57)


		LessonTargets.register(_o5e49d63c, floater)
		LessonTargets.register(_o91a6e50a, floater)

	var line: FishingLine = _oa2895557.instantiate() as FishingLine

	add_child(line)

	lines[instance] = line





func _o91133e04(point: Vector2) -> bool:

	if not StateHub.fishing._of1e79e38():
		return false

	return game.map.is_water(MapParser._o459270e2(Vector2i(point)))


func _od26c0f57() -> void :
	reel_held = true

	reel_requested.emit()







func throw_float(instance: String, floater: Floater, target: Vector2) -> void :


	if not _o64f60e83(instance):
		floater._oea5a75d7(target)

		return

	var origin: Vector2 = _o5ee3bd20(instance)

	floater._oc8242c72(origin, target)


	if _ob60d6c21(instance):
		game.audio._ob1df1631(origin, instance != Modules.INSTANCE)





func _odc2725c6(landing_position: Vector2, instance: String) -> void :

	if _ob60d6c21(instance):
		game.audio._od4fb9a90(landing_position, instance != Modules.INSTANCE)





func _o921ef6d5(instance: String) -> void :

	if not _ob60d6c21(instance):
		return

	var caster: Node2D = game.entities.find(instance)


	if caster == null:
		return


	var floater: Floater = floaters.get(instance)
	var origin: Vector2 = floater.global_position if floater != null and is_instance_valid(floater)\
	else caster.position

	game.audio._o21c54c3a(origin, true)






func _ob60d6c21(instance: String) -> bool:
	return instance == Modules.INSTANCE or Modules.GameSettings.hear_other_gathering




func _oca455108(delta: float) -> void :
	var strays: Array[String] = []

	for instance in floaters:


		if _od7374144(instance):
			strays.append(instance)

			continue

		hang_line(lines.get(instance), instance, floaters[instance], delta)

	for instance in strays:

		StateHub.fishing.drop_caster(instance)
		_o60dc452c(instance)

	_o9b24cabd(delta)









func _od7374144(instance: String) -> bool:

	if not _o64f60e83(instance):
		return false

	var floater: Floater = floaters[instance]


	if not is_instance_valid(floater):
		return false

	var tiles: float = _o252b082f(instance).distance_to(floater.global_position) / float(maxi(MapParser.tile_size, 1))

	return tiles > _o779dcb84







func hang_line(line: FishingLine, instance: String, floater: Floater, delta: float) -> void :
	if line == null or not is_instance_valid(line) or not is_instance_valid(floater):
		return


	if not _o64f60e83(instance):
		line.visible = false

		return

	var tip: Vector2 = _o252b082f(instance)
	var tiles: float = tip.distance_to(floater.global_position) / float(maxi(MapParser.tile_size, 1))

	line.visible = true

	_o1971edde(line, instance)
	line._ob514e241(Modules.GameSettings.reduced_effects or tiles > _o34712acf)
	line._oc2db38ea(tip, floater._o814408cf(), delta)







func _o9b24cabd(delta: float) -> void :

	for index in range(_o0a791db6.size() - 1, -1, -1):
		var entry: Dictionary = _o0a791db6[index]




		if is_instance_valid(entry.floater):
			hang_line(entry.line, entry.instance, entry.floater, delta)

			continue


		if is_instance_valid(entry.line):
			entry.line.queue_free()

		_oeb829bc6(game.entities.find(entry.instance))

		_o0a791db6.remove_at(index)









func _o1971edde(line: FishingLine, instance: String) -> void :
	var entity: Node2D = game.entities.find(instance)

	if entity == null:
		return

	var rig: Variant = entity.get("animation")

	if rig == null or rig.base_sprite == null:
		return

	var caster_z: int = entity.z_index + rig.base_sprite.z_index

	line.z_index = caster_z - 1 if rig.orientation == Orientation.Points.Up else caster_z + 1




func _o64f60e83(instance: String) -> bool:
	return game != null and game.entities.find(instance) != null




func _o252b082f(instance: String) -> Vector2:
	var rig: Node2D = _o6fff4308(instance)

	return rig._o7119b390() if rig != null else _o831eb635(instance)




func _o5ee3bd20(instance: String) -> Vector2:
	var rig: Node2D = _o6fff4308(instance)

	return rig.get_cast_origin_position() if rig != null else _o831eb635(instance)





func _od1c57975(instance: String) -> bool:
	var rig: Node2D = _o6fff4308(instance)

	return rig != null and rig.get("current_animation") == "attack" and rig._oc2500a43(_o97cf214d)











func _o6fff4308(instance: String) -> Node2D:
	var entity: Node2D = game.entities.find(instance)

	if entity == null:
		return null

	var rig: Variant = entity.get("animation")

	if rig is Node2D and rig.has_method("get_cast_origin_position"):
		return rig

	return null




func _o831eb635(instance: String) -> Vector2:
	var entity: Node2D = game.entities.find(instance)

	return entity.global_position if entity != null else Vector2.ZERO




func _o99b8d68e(instance: String) -> void :
	var line: FishingLine = lines.get(instance)

	if line != null and is_instance_valid(line):
		line.queue_free()

	lines.erase(instance)


func clear() -> void :
	cancel_aim()



	last_aim_offset = Vector2.ZERO
	_o1da4c2b2 = -1
	_ocdd3419d = -1


	game.audio._of1ad4b67(false, false, false)



	for instance in floaters.keys():
		if is_instance_valid(floaters[instance]):
			floaters[instance].queue_free()

		_o99b8d68e(instance)

	for entry in _o0a791db6:
		if is_instance_valid(entry.floater):
			entry.floater.queue_free()

		if is_instance_valid(entry.line):
			entry.line.queue_free()

	floaters.clear()
	lines.clear()
	_o0a791db6.clear()
	caught.clear()
	aimers.clear()

	badge.clear()




func _o41e7d4d3() -> void :
	LessonTargets._o28395965(_ode13a78b, _o5283bf1c)
	LessonTargets._o28395965(_oc70796cb, _o4db7031a)
	LessonTargets._o28395965(_o8700bde5, _od5b0a836)
	LessonTargets._o28395965(_o27456176, _o86cb2269)
	LessonTargets._o28395965(_o8c2048a4, _obcac3169)
	LessonTargets._o28395965(_o42c0fc9c, _o349fee93)


func _o5283bf1c() -> bool:
	return aiming


func _o4db7031a() -> bool:
	var phase: int = StateHub.fishing.phase


	if phase == FishingState._oa942541d:
		return true


	return phase == FishingState._o3494c5e0 and not aiming and _o1da4c2b2 >= 0\
	and Time.get_ticks_msec() - _o1da4c2b2 < _o47e993d2


func _od5b0a836() -> bool:
	return StateHub.fishing.phase == FishingState._o0e1135df


func _o86cb2269() -> bool:
	return StateHub.fishing.phase == FishingState._o308855c8



func _obcac3169() -> bool:
	var state: FishingState = StateHub.fishing

	return state.phase == FishingState._o308855c8 and not state.run and not state._o9c6df411()


func _o349fee93() -> bool:
	return _ocdd3419d >= 0 and StateHub.fishing.catch_serial > _ocdd3419d




func _process(delta: float) -> void :
	if aiming:
		step_aim()
		_o8d35afde(delta)

	_o4b4c819d()
	_o15143140()
	_obb6f2ff5()
	_o1412b681()
	_od805052a()
	_obf87a48f()
	_oca455108(delta)
	_o551d7da2()
	_odd6405f2()
	_o8f7f3169()
	_o60278a64(delta)
	_of9e6a871(delta)
