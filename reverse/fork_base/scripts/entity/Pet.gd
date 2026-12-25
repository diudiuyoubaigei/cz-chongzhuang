class_name Pet

extends Character


















var pet_name: String = ""


var claimant: String = ""



var den_id: int = PetHandler._o45c397c3




var formation: String = PetFormation.TRAIL
var formation_slot: int = 0


var formation_drawn: bool = false
var formation_walking: bool = false


var _o5c32f057: PetFormation.Frame = PetFormation.Frame.new()


var formation_spot: Vector2 = Vector2.ZERO


static var formation_tracks: Dictionary = {}






const HOVER_CURSOR: String = "hand"





const _o11ae80f0: float = 8.0


const _oe7e346bb: float = 0.5
const _o8b1e5ac8: float = 0.25






func _o97410544(info: Dictionary, sync: bool = false) -> void :
	var definition: Dictionary = Utils._o18db31c8(info.key + Utils._o963865ed)

	pet_name = str(info.get("name", ""))
	display_name = Utils._o96694261(info.key, pet_name)
	name = display_name + ";" + info.instance
	owner_instance = info.owner_instance
	claimant = str(info.get("claimant", ""))
	den_id = int(info.get("den_id", PetHandler._o45c397c3))
	flying = definition.get("flying", false)

	set_sprite("pets", info.key, definition.get("animation", ""))


	super._o97410544(info, sync)


	if _oab1e2283():
		if _o34859d9c():
			disable_interaction()
			interaction_area.input_pickable = false

		return




	if movement_controller:
		movement_controller._of58a443f(StateHub._oe4cc8d9e(info.instance))

	_o5c32f057._of36bf8db = _oe3394a0b
	_o5c32f057._ofc6b6da1 = PetFormation.get_seed(instance)

	_oc6866f4a(int(info.get("slot", 0)), str(info.get("formation", PetFormation.TRAIL)))







func set_identity(new_name: String, new_level: int) -> void :
	pet_name = new_name
	display_name = Utils._o96694261(key, pet_name)
	level = new_level


	if Cursor._oe9640dd2.has(instance):
		handle_hover_entered()


func _oab1e2283() -> bool:
	return owner_instance.is_empty()


func _o34859d9c() -> bool:
	return _oab1e2283() and not _o46ac097a()


func _o46ac097a() -> bool:
	return not claimant.is_empty() and claimant == Modules.INSTANCE


func _odbd8dee1() -> bool:
	return not owner_instance.is_empty() and owner_instance == Modules.INSTANCE


func is_interactable() -> bool:

	if _o34859d9c():
		return false

	return super.is_interactable()





func _od4ebe11f() -> String:

	if level <= 0:
		return display_name

	return display_name + " " + (tr("ENTITY_LEVEL") % [level])


func _o094b5ca0(_offset: int = 0) -> void :
	var bounds: Rect2 = measure_artwork_bounds()


	if bounds.size == Vector2.ZERO:
		return

	_ofc751613(bounds)



func handle_hover_entered() -> void :

	if dead:
		return


	Cursor.mouse_left(instance)

	Cursor.update(HOVER_CURSOR, instance, _od4ebe11f())
	Cursor._o32cb5c09(HOVER_CURSOR, instance, _od4ebe11f())

	show_outline()


func handle_hover_exited() -> void :
	Cursor.update()
	Cursor.mouse_left(instance)

	hide_outline()







func _oc6866f4a(slot: int, key: String) -> void :
	formation_slot = slot
	formation = key if not key.is_empty() else PetFormation.TRAIL


	_o6c08aaaa().members[instance] = formation_slot


func _o6c08aaaa() -> PetFormation.Track:
	var track: PetFormation.Track = formation_tracks.get(owner_instance)


	if track == null:
		track = PetFormation.Track.new()
		formation_tracks[owner_instance] = track

	return track


func leave_formation_track() -> void :
	var track: PetFormation.Track = formation_tracks.get(owner_instance)


	if track == null:
		return

	track.members.erase(instance)


	if track.members.is_empty():
		formation_tracks.erase(owner_instance)


func _o4447f32e() -> Character:
	var layer: EntityController = get_parent() as EntityController


	if layer == null:
		return null

	return layer.find(owner_instance) as Character





func _ob3e6841d(pet_owner: Character) -> bool:

	if dead or pet_owner == null or pet_owner.dead:
		return false


	if not PetFormation._oc0eda819(PetFormation._oa2d2261a(Utils._ob74447c1(), formation)):
		return false


	if movement_controller and movement_controller.carried:
		return false

	return not StateHub._oe4cc8d9e(owner_instance)








func draw_formation(pet_owner: Character, delta: float) -> void :
	var definition: Dictionary = PetFormation._oa2d2261a(Utils._ob74447c1(), formation)
	var tile: float = float(MapParser.tile_size)
	var time: float = PetFormation._ob81396da()
	var track: PetFormation.Track = _o6c08aaaa()
	var physics_frame: int = Engine.get_physics_frames()
	var previous: Vector2 = position

	track.members[instance] = formation_slot


	if track.stamp != physics_frame:
		track.stamp = physics_frame
		track.update(pet_owner.position, delta, time, tile, definition)

	_o5c32f057.slot = formation_slot
	_o5c32f057.count = track.get_count()
	_o5c32f057.time = time
	_o5c32f057.origin = pet_owner.position
	_o5c32f057.heading = track.heading
	_o5c32f057.velocity = track.velocity
	_o5c32f057.stride = track.stride
	_o5c32f057.spin = track.spin
	_o5c32f057.path = track.path
	_o5c32f057.tile = tile

	var offset: Vector2 = PetFormation.get_offset(definition, _o5c32f057)


	if not PetFormation._oe8d99ea8(definition):
		offset = PetFormation._o7d3d3381(pet_owner.position, offset, _oe3394a0b)

	var target: Vector2 = pet_owner.position + offset



	if position.distance_to(target) > _o11ae80f0 * tile:
		position = target
		previous = target
	else:
		var owner_step: Vector2 = Vector2.ZERO
		var carried: Vector2 = Vector2.ZERO


		if formation_drawn:
			owner_step = track.step
			carried = PetFormation.carry(target - formation_spot, owner_step, delta, pet_owner.speed_per_tile, tile)

		var closed: Vector2 = PetFormation.follow(position + carried, target, delta, pet_owner.speed_per_tile, tile)

		position = PetFormation._oc9f57913(position, closed, owner_step, delta, pet_owner.speed_per_tile, tile)

	formation_spot = target


	if movement_controller and not movement_controller.movement_queue.is_empty():
		movement_controller.movement_queue.clear()
		movement_controller.playback_time = -1.0

	var standing_tile: Vector2i = MapParser._o459270e2(Vector2i(position))


	if standing_tile != grid_position:
		set_grid_position_internal(standing_tile, true)

	_o2380c4bd((position - previous) / maxf(delta, 0.001), tile)

	formation_drawn = true





func _o2380c4bd(drawn_velocity: Vector2, tile: float) -> void :
	var speed: float = drawn_velocity.length() / tile
	var walking: bool = speed > (_o8b1e5ac8 if formation_walking else _oe7e346bb)


	if walking:
		set_orientation(Utils._o67e1afee(drawn_velocity.normalized(), animation.orientation, animation._o9dc30467))


	if walking != formation_walking or not formation_drawn:
		formation_walking = walking
		animation.play("walk" if walking else "idle")


func end_formation() -> void :
	formation_drawn = false
	formation_walking = false


	if not dead:
		animation.play("idle")







func _odcfc6ae2(_coordinate: Vector2i) -> bool:
	return formation_drawn



func _oe4abb84f() -> Vector2:
	var pet_owner: Character = _o4447f32e() if formation_drawn else null


	if pet_owner == null:
		return global_position

	return pet_owner.global_position





func _oe3394a0b(point: Vector2) -> bool:
	var map: Node = movement_controller.map if movement_controller else null


	if map == null or not map.has_method("is_colliding"):
		return true

	return not map.is_colliding(MapParser._o459270e2(Vector2i(point)))




func _exit_tree() -> void :
	leave_formation_track()


func _physics_process(delta: float) -> void :

	var pet_owner: Character = _o4447f32e() if formation != PetFormation.TRAIL else null


	if pet_owner != null and _ob3e6841d(pet_owner):
		draw_formation(pet_owner, delta)

		return


	if formation_drawn:
		end_formation()

	super._physics_process(delta)
