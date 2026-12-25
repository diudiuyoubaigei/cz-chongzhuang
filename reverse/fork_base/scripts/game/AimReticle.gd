class_name AimReticle

extends Node2D
















var player: Player


var snapped_entity: Node = null


var steering: bool = false


var snap_policy: SnapPolicy = SnapPolicy.COMBAT


var _o1c6d3749: float = 0.0


var _od72d2461: float = 0.0


var _o53d1b7f4: bool = false


var _o4dcb878e: float = 0.0


var entry_age: float = 0.0


var exit_age: float = -1.0


var bolt_distance: float = -1.0


var _o49f062a6: float = 999.0






const _o4e5d468a: float = 420.0





const _oddcb461d: float = 6.0




const _o0a1d0093: int = TargetingSystem._o59ec7f40







enum SnapPolicy{COMBAT, INTERACTABLE, ANY, NONE}



const _o7fc6d8bb: float = 7.0
const _o2548ddf5: float = 5.0



const _oaac66d5f: float = 3.0
const _o3e73cd6e: float = 5.0


const _o0e65a041: float = 36.0


const _o32ba3c51: float = 10.0
const _o02426250: float = 6.0



const _oeb4cba62: float = 4.0


const _o0edfaa69: float = 9.0
const _obe86e8ee: float = 3.0



const _o0e92f233: Vector2 = Vector2(9.0, 5.0)
const _oa6acf04f: float = 2.0
const _oadb4f8bc: float = 0.07


const _o515a028b: float = 0.9
const _o0fb4ae2a: float = 0.45



const _o2b6dccac: float = 0.7


const _o8c6584de: float = 1.5
const _of0998b2e: float = 0.15


const _o2e5cb409: float = 4.0


const _ob8271eca: float = 0.12
const _ob1db6f5a: float = 0.08


const _o574ce1b5: float = 6.0
const _oc8f7329f: float = 3.0
const _o44e04940: float = 600.0
const _o72b82f2b: float = 0.5
const _obc1e5844: float = 0.12



const _o970ae17e: float = 3.0



const _o8600a5a6: float = 0.55
const _o1c9f2ae9: float = 0.3


const _o0cd7a245: Color = Color(0.102, 0.071, 0.031, 0.55)



const _o192082ed: Color = Color(1.0, 0.902, 0.659)
const _o43736eac: Color = Color(1.0, 0.824, 0.29)



const _o1203cd32: Color = Color(0.788, 0.855, 1.0)
const _o17bd6119: Color = Color(0.624, 0.761, 1.0)






func initialize(target: Player) -> void :
	player = target
	z_index = 6

	hide()







func _oe5168750(delta: float, reach_tiles: float = 0.0, policy: SnapPolicy = SnapPolicy.COMBAT) -> void :
	snap_policy = policy

	if not is_instance_valid(player):
		return



	exit_age = -1.0

	var tilt: Vector2 = _o3359f2c4()

	steering = tilt.length() > 0.0

	if steering:
		var speed: float = _o4e5d468a * Modules.GameSettings.reticle_sensitivity

		global_position += tilt * speed * delta

	_o7e92db27(reach_tiles)

	var was_snapped: bool = snapped_entity != null

	_oaa4cc89b()

	_o4dcb878e = 0.0 if snapped_entity and not was_snapped else _o4dcb878e + delta


	var march_rate: float = _o0e65a041 * (_o8c6584de if snapped_entity and _o4dcb878e < _of0998b2e else 1.0)

	_o1c6d3749 = fmod(_o1c6d3749 + march_rate * delta, _o7fc6d8bb + _o2548ddf5)
	_od72d2461 += delta
	entry_age = minf(entry_age + delta, _ob8271eca)
	_o49f062a6 += delta

	_o344bfdc6(delta)

	queue_redraw()




func _o344bfdc6(delta: float) -> void :
	if bolt_distance < 0.0:
		return

	bolt_distance += _o44e04940 * delta

	if bolt_distance > player.global_position.distance_to(_o64c6567d()):
		bolt_distance = -1.0





func _oad9280a5() -> void :
	bolt_distance = _o32ba3c51
	_o49f062a6 = 0.0


func _o134868f5() -> void :
	entry_age = 0.0
	exit_age = -1.0
	bolt_distance = -1.0


func _o4f448301() -> void :
	if exit_age < 0.0:
		exit_age = 0.0




func _ob500b3fe(delta: float) -> void :
	if exit_age < 0.0:
		return

	exit_age += delta

	queue_redraw()

	if exit_age < _ob1db6f5a:
		return

	exit_age = -1.0

	hide()


func _o3359f2c4() -> Vector2:
	return InputDeviceManager._o316e6abe()





func _o7e92db27(reach_tiles: float) -> void :
	var reach: float = (reach_tiles if reach_tiles > 0.0 else _oe92cb753()) * MapParser.tile_size
	var offset: Vector2 = global_position - player.global_position

	_o53d1b7f4 = offset.length() > reach

	if _o53d1b7f4:
		global_position = player.global_position + offset.limit_length(reach)






func _oe92cb753() -> float:
	if not is_instance_valid(player) or player.attack_range <= 0.0:
		return _oddcb461d

	return player.attack_range



func _oaa4cc89b() -> void :
	snapped_entity = null

	if snap_policy == SnapPolicy.NONE or player.get_world_2d() == null:
		return

	var query: PhysicsPointQueryParameters2D = PhysicsPointQueryParameters2D.new()
	query.position = global_position
	query.collision_mask = _o0a1d0093
	query.collide_with_areas = true
	query.collide_with_bodies = false

	if player.interaction_area:
		query.exclude = [player.interaction_area.get_rid()]

	var results: Array[Dictionary] = player.get_world_2d().direct_space_state.intersect_point(query, 4)

	for result in results:
		var collider: Object = result.get("collider")
		var entity: Node = collider.get_parent() if collider is Node else null

		if _oef282eb7(entity):
			snapped_entity = entity
			return




func _oef282eb7(entity: Node) -> bool:
	if not entity is Entity or entity == player or entity.is_queued_for_deletion():
		return false

	match snap_policy:
		SnapPolicy.NONE:
			return false

		SnapPolicy.ANY:
			return true

		SnapPolicy.INTERACTABLE:


			return entity.is_interactable() or _o09e982e9(entity)


	return _o09e982e9(entity) and (entity.is_mob() or (entity.is_player() and Modules.PVP))


func _o09e982e9(entity: Node) -> bool:
	return entity is Character and not entity.dead



func _o64c6567d() -> Vector2:
	if snapped_entity and is_instance_valid(snapped_entity):
		return snapped_entity.global_position

	return global_position



func _o592b0368() -> void :
	if not is_instance_valid(player):
		return

	var facing: Vector2 = Orientation._o498becdb(player.animation.orientation)



	var reach: float = minf(_oe92cb753(), _oddcb461d)

	global_position = player.global_position + facing * MapParser.tile_size * reach




func _oe0647e19() -> Color:
	var magic: bool = is_instance_valid(player) and player.is_magic()

	if snapped_entity:
		return _o17bd6119 if magic else _o43736eac

	return _o1203cd32 if magic else _o192082ed






func _o9c4e9c13() -> float:
	var camera: Camera2D = get_viewport().get_camera_2d()

	if not is_instance_valid(camera) or camera.zoom.x >= 1.0:
		return _oaac66d5f

	return ceilf(_o970ae17e / maxf(camera.zoom.x, 0.05))











func _of0c8e3b7(origin: Vector2, angle: float, span: float, colour: Color, opacity: float) -> void :
	var start: float = _o32ba3c51
	var finish: float = span - _o02426250
	var period: float = _o7fc6d8bb + _o2548ddf5
	var core_width: float = _o9c4e9c13()
	var rim_width: float = core_width + 2.0



	var far: float = _o2b6dccac if snapped_entity else _o0fb4ae2a
	var dip: float = lerpf(_o72b82f2b, 1.0, clampf(_o49f062a6 / _obc1e5844, 0.0, 1.0))
	var spawn: float = start - period + _o1c6d3749

	draw_set_transform(origin, angle, Vector2.ONE)


	var cursor: float = spawn

	while cursor < finish:
		var head: float = maxf(cursor, start)
		var tail: float = minf(cursor + _o7fc6d8bb, finish)

		if tail > head:


			var progress: float = clampf((head - start) / maxf(finish - start, 1.0), 0.0, 1.0)
			var fade: float = lerpf(_o515a028b, far, progress) * dip * opacity


			if head <= start + _o2e5cb409:
				fade *= clampf((tail - start) / _o2e5cb409, 0.0, 1.0)

			draw_rect(Rect2(head, - rim_width * 0.5, tail - head, rim_width), 
				Color(_o0cd7a245, _o0cd7a245.a * fade), true)
			draw_rect(Rect2(head, - core_width * 0.5, tail - head, core_width), 
				Color(colour, fade), true)

		cursor += period

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)







func draw_bolt(origin: Vector2, angle: float, colour: Color, opacity: float) -> void :
	draw_set_transform(origin, angle, Vector2.ONE)

	draw_rect(Rect2(bolt_distance, - (_oc8f7329f + 2.0) * 0.5, _o574ce1b5, _oc8f7329f + 2.0), 
		Color(_o0cd7a245, _o0cd7a245.a * opacity), true)
	draw_rect(Rect2(bolt_distance, - _oc8f7329f * 0.5, _o574ce1b5, _oc8f7329f), 
		Color(colour.lightened(0.35), opacity), true)

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)







func draw_endpoint(endpoint: Vector2, angle: float, colour: Color, opacity: float) -> void :

	var centre: Vector2 = endpoint + Vector2(0.5, 0.5)
	var points: PackedVector2Array = PackedVector2Array([
		centre + Vector2(0.0, - _oeb4cba62), 
		centre + Vector2(_oeb4cba62, 0.0), 
		centre + Vector2(0.0, _oeb4cba62), 
		centre + Vector2( - _oeb4cba62, 0.0), 
		centre + Vector2(0.0, - _oeb4cba62)
	])



	var alpha: float = 0.6 if _o53d1b7f4 else lerpf(0.65, 1.0, absf(sin(_od72d2461 * PI * 1.5)))

	draw_polyline(points, Color(_o0cd7a245, _o0cd7a245.a * opacity), 3.0)
	draw_polyline(points, Color(colour, alpha * opacity), 1.0)

	if not _o53d1b7f4:
		return



	draw_set_transform(endpoint, angle, Vector2.ONE)

	draw_rect(Rect2(_obe86e8ee, - _o0edfaa69 * 0.5, 4.0, _o0edfaa69), 
		Color(_o0cd7a245, _o0cd7a245.a * opacity), true)
	draw_rect(Rect2(_obe86e8ee + 1.0, - _o0edfaa69 * 0.5 + 1.0, 2.0, _o0edfaa69 - 2.0), 
		Color(colour, opacity), true)

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)










func draw_snap_ring(endpoint: Vector2, colour: Color, opacity: float) -> void :
	var overshoot: float = _oa6acf04f if _o4dcb878e < _oadb4f8bc else 0.0
	var axes: Vector2 = _odf81febe() + Vector2(overshoot, overshoot)
	var points: PackedVector2Array = PackedVector2Array()

	for step in 17:
		var theta: float = TAU * float(step) / 16.0

		points.append(endpoint + Vector2(cos(theta) * axes.x, sin(theta) * axes.y))

	draw_polyline(points, Color(_o0cd7a245, _o0cd7a245.a * opacity), 3.0)
	draw_polyline(points, Color(colour, opacity), 1.0)




func _odf81febe() -> Vector2:
	if not snapped_entity.has_method("measure_artwork_bounds"):
		return _o0e92f233

	var bounds: Rect2 = snapped_entity.measure_artwork_bounds()

	if bounds.size.x <= 0.0:
		return _o0e92f233

	return Vector2(
		maxf(bounds.size.x * _o8600a5a6, _o0e92f233.x), 
		maxf(bounds.size.x * _o1c9f2ae9, _o0e92f233.y)
	)







func _draw() -> void :
	if not is_instance_valid(player):
		return

	var origin: Vector2 = to_local(player.global_position)
	var endpoint: Vector2 = to_local(_o64c6567d())
	var along: Vector2 = endpoint - origin
	var span: float = along.length()

	if span <= _o32ba3c51 + _o02426250:
		return



	var extend: float = ease(clampf(entry_age / _ob8271eca, 0.0, 1.0), 0.4)
	var opacity: float = 1.0 if exit_age < 0.0 else 1.0 - clampf(exit_age / _ob1db6f5a, 0.0, 1.0)

	if opacity <= 0.0:
		return

	var colour: Color = _oe0647e19()
	var reached: float = lerpf(_o32ba3c51 + _o02426250, span, extend)

	_of0c8e3b7(origin, along.angle(), reached, colour, opacity)

	if bolt_distance >= 0.0:
		draw_bolt(origin, along.angle(), colour, opacity)



	if extend < 1.0:
		return

	if snapped_entity:
		draw_snap_ring(endpoint, colour, opacity)
	else:
		draw_endpoint(endpoint, along.angle(), colour, opacity)
