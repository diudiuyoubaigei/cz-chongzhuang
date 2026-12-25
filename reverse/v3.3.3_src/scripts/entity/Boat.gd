class_name Boat

extends Entity



































@onready var hull: Sprite2D = $"Hull"


@onready var mast: Sprite2D = $"Mast"






@onready var _o170dcd01: StaticBody2D = get_node_or_null("DeckBounds") as StaticBody2D
@onready var _o0194ae57: StaticBody2D = get_node_or_null("HullBounds") as StaticBody2D





@onready var wake: Node2D = get_node_or_null("Hull/Wake") as Node2D













@export var direction_rows: int = BoatSheet._o86600ea1



@export var frames_per_direction: int = BoatSheet._o8a02662a



@export var animation_fps: float = 8.0




@export var idle_animation_fps: float = 3.3333333



@export var idle_frames: int = 4



@export var pet_north_lift: float = 6.0





@export var deck_trim: Vector2 = Vector2.ZERO






@export var deck_centres: PackedVector2Array = PackedVector2Array()



var heading: float = 0.0




var movement_speed: int = 200





var turn_rate: float = 1.2



var piloted: bool = false



var deck_width: int = 1
var deck_height: int = 1



var livery: Dictionary = BoatLivery.create()



var _o33b62572: bool = false



var _od52f9e6b: bool = false


var paint_clock: float = -1.0


var _o363c332f: String = ""



var hull_animation: AnimationPlayer = null
var _o0819b236: AnimationPlayer = null



var _o4bc3886a: Vector2 = Vector2.ZERO



var hull_samples: PackedVector2Array = PackedVector2Array()




var sync_buffer: Array[Dictionary] = []




var sync_cursor: float = -1.0




var _obbb1791f: Dictionary = {}


var orientation: int = 0


var _oc3d66471: float = 0.0
var _o1687dceb: int = 0



var _obe7e9bcd: Vector2 = Vector2.INF


var mirrored: bool = false






const _o4fea87ad: float = 0.45



const _ofd6644ee: float = 2.5


const _o1ac6dfad: float = 2.0



const _o488b29e7: float = 1.6



const _o84a911a3: float = 10.0


const _of45fba2c: float = 0.15



const _o0d61c042: float = 5.0



const _o9cccd1d8: float = 4.0



const _o0d9336dd: float = 0.1




const _obb4e024e: float = 0.15


const _o6d39ffcc: float = 0.5





const _oe1545ee7: float = 1.0 / 30.0


const _o04eefd79: int = 12




const _o2ed0a989: float = 0.25



const _o6446bfdb: float = 0.05


const _o02920716: int = 0



const _od358d018: int = -1


const _o20883568: float = 0.5


const _o0f1fc5c7: float = 0.05


const _o0975b1e7: float = 2.0 / 3.0


const _o4da99957: Array[Vector2] = [Vector2(0, -6), Vector2(0, -14), Vector2(0, -22)]






func _ready() -> void :
	process_physics_priority = _od358d018








func _o48842a07(delta: float) -> void :
	if direction_rows <= 1 or frames_per_direction <= 1:
		return


	var moving: bool = _of7c90ba2(delta)
	var span: int = frames_per_direction if moving else clampi(idle_frames, 1, frames_per_direction)



	_oc3d66471 += delta * (animation_fps if moving else idle_animation_fps)


	var column: int = BoatSheet._o346aac12(_oc3d66471, frames_per_direction, span)

	if column == _o1687dceb:
		return

	_o1687dceb = column

	apply_frame()









func _of7c90ba2(delta: float) -> bool:
	var previous: Vector2 = _obe7e9bcd

	_obe7e9bcd = position

	if not previous.is_finite() or delta <= 0.0:
		return false

	return position.distance_to(previous) / delta > _of45fba2c * MapParser.tile_size


func _o06ca3669() -> bool:
	return StateHub.vehicle.boarded == instance and StateHub.vehicle._o4ece8aea(Modules.INSTANCE)




func _of0c58630() -> float:
	return MovementController._o6a679c8c(_o0d9336dd + _oe1545ee7, _obb4e024e, _o6d39ffcc)













func _oedc86ddd(step: float, now: float = -1.0) -> float:
	if now < 0.0:
		now = Time.get_ticks_msec() / 1000.0

	var delay: float = _of0c58630()
	var desired: float = now - delay


	if not sync_buffer.is_empty():
		desired = minf(desired, sync_buffer[-1].time - MovementController._o99f49ce5)


	if sync_cursor < 0.0:
		sync_cursor = desired

		return sync_cursor

	var error: float = desired - sync_cursor


	if error > delay * MovementController._o32ab7d29:
		sync_cursor = desired

		return sync_cursor

	var rate: float = clampf(1.0 + error * MovementController._of24c298b, 
		MovementController._oc18c788d, MovementController._o443bcd7b)


	sync_cursor = minf(sync_cursor + step * rate, now)



	if not sync_buffer.is_empty():
		sync_cursor = minf(sync_cursor, sync_buffer[-1].time)

	return sync_cursor











func _o8ae3381a(step: float, now: float = -1.0) -> float:
	if now < 0.0:
		now = Time.get_ticks_msec() / 1000.0

	if _o06ca3669():
		sync_buffer.clear()
		sync_cursor = -1.0

		return now - _of0c58630()


	if sync_buffer.is_empty():
		return now - _of0c58630()

	var render_time: float = _oedc86ddd(step, now)
	var pose: Dictionary = _o64f7a856(render_time)


	if position != pose.position:
		position = pose.position

	set_heading(pose.heading)

	return render_time









func step_rider_seats(render_time: float) -> void :
	if _obbb1791f.is_empty():
		return

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	for rider_instance in _obbb1791f:

		if rider_instance == Modules.INSTANCE:
			continue

		var seat: Dictionary = _obbb1791f[rider_instance]
		var offset: Vector2 = _o30a630e8(seat.samples, render_time)
		var walked: Vector2 = offset - seat.offset

		seat.offset = offset

		var entity: Entity = game.entities.find(rider_instance)

		if entity == null:
			continue


		var placement: Vector2 = position + _o151cd096(offset)


		if entity.is_pet() and orientation == _o02920716:
			placement.y -= pet_north_lift

		entity.position = placement




		if entity._obfc5c6d1() or entity._o078f9cec:
			continue



		var facing: int = seat.get("orientation", -1)

		if facing >= 0:
			entity.set_orientation(Orientation._o124704dc(facing))

		entity.animation.play("walk" if walked.length() > _o6446bfdb else "idle")









func _o30a630e8(samples: Array, render_time: float) -> Vector2:

	while samples.size() > 1 and samples[1].time <= render_time:
		samples.pop_front()

	if samples.size() > 1:
		var from: Dictionary = samples[0]
		var span: float = samples[1].time - from.time

		if span <= 0.0:
			return samples[1].offset

		return from.offset.lerp(samples[1].offset, clampf((render_time - from.time) / span, 0.0, 1.0))

	return samples[-1].offset








func _ofe0f309c(riders: Array, time_ms: int = -1) -> void :
	var now: float = _oc5333d3b(time_ms)
	var fresh: Dictionary = {}

	for rider in riders:
		var offset: Vector2 = rider.offset * MapParser.tile_size
		var seat: Dictionary = _obbb1791f.get(rider.instance, {"samples": [], "offset": offset})

		seat["orientation"] = rider.get("orientation", -1)


		if not seat.samples.is_empty():
			seat.samples[-1].time = maxf(seat.samples[-1].time, now - _o2ed0a989)



		if seat.samples.is_empty() or not seat.samples[-1].offset.is_equal_approx(offset):
			seat.samples.append({"time": now, "offset": offset})

		while seat.samples.size() > _o04eefd79:
			seat.samples.pop_front()

		fresh[rider.instance] = seat

	_obbb1791f = fresh




func _oc5333d3b(time_ms: int) -> float:

	if time_ms < 0:
		return Time.get_ticks_msec() / 1000.0

	return Network._o8b3f8ebb(time_ms)






func _ocb611a90(target: Vector2, bearing: float, time_ms: int = -1) -> void :
	if position.distance_to(target) > _o9cccd1d8 * MapParser.tile_size:
		position = target

		set_heading(bearing)
		sync_buffer.clear()
		sync_cursor = -1.0

		return

	var time: float = _oc5333d3b(time_ms)

	if sync_buffer.is_empty():

		sync_buffer.append({"time": time - _o0d9336dd, "position": position, "heading": heading})
	else:

		if time < sync_buffer[-1].time:
			return

		if time <= sync_buffer[-1].time:
			time = sync_buffer[-1].time + 0.001


		sync_buffer[-1].time = maxf(sync_buffer[-1].time, time - _o2ed0a989)

	sync_buffer.append({"time": time, "position": target, "heading": bearing})

	while sync_buffer.size() > _o04eefd79:
		sync_buffer.pop_front()


	if wake != null:
		wake._oe9576700()








func _o64f7a856(render_time: float) -> Dictionary:

	if sync_buffer.is_empty():
		return {"position": position, "heading": heading}


	while sync_buffer.size() > 1 and sync_buffer[1].time <= render_time:
		sync_buffer.pop_front()


	if sync_buffer.size() > 1:
		var from: Dictionary = sync_buffer[0]
		var span: float = sync_buffer[1].time - from.time

		if span <= 0.0:
			return sync_buffer[1]

		var blend: float = clampf((render_time - from.time) / span, 0.0, 1.0)


		return {
			"position": from.position.lerp(sync_buffer[1].position, blend), 
			"heading": lerp_angle(from.heading, sync_buffer[1].heading, blend)
		}

	return sync_buffer[-1]


func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	movement_speed = info.get("movement_speed", movement_speed)
	turn_rate = info.get("turn_rate", turn_rate)
	heading = info.get("heading", heading)
	piloted = info.get("piloted", piloted)
	velocity = Vector2.ZERO
	deck_width = info.get("deck_width", deck_width)
	deck_height = info.get("deck_height", deck_height)
	livery = info.get("livery", livery)



	for container in [_o170dcd01, _o0194ae57]:
		if container == null:
			continue

		container.collision_layer = 0
		container.collision_mask = 0

		for shape in container.get_children():
			if shape is CollisionPolygon2D:
				shape.disabled = true



	StateHub._o51b65a8f(instance, info.get("riders", []))
	_ofe0f309c(info.get("riders", []))

	_oabe5189b(info.key)
	apply_paint(info.key)
	_o4f7789ed()
	_of085c36c()






func _oabe5189b(boat_key: String) -> void :
	var data: Dictionary = Utils._oeca0ba78("boat", boat_key)
	var frames: int = data.get("horizontal_frames", 8)


	if hull.texture == null:
		hull.texture = Resources._oc3880461(boat_key, BoatSheet._o39761fef)



	if direction_rows > 0:
		if mast.texture == null:
			mast.texture = Resources._oc3880461(boat_key, BoatSheet._od1e99f6d)


		hull.hframes = frames_per_direction
		hull.vframes = direction_rows
		mast.hframes = frames_per_direction
		mast.vframes = direction_rows

		_o4f7789ed()

		return

	if mast.texture == null:
		mast.texture = Resources._oc3880461(boat_key, BoatSheet._od1e99f6d)

	hull.hframes = frames
	mast.hframes = frames



	if hull_animation == null:
		hull_animation = Utils._o86f9418a("Hull", frames)
		_o0819b236 = Utils._o86f9418a("Mast", frames)

		add_child(hull_animation)
		add_child(_o0819b236)

	hull_animation.play("idle")
	_o0819b236.play("idle")

	_o1243c446()











func apply_paint(boat_key: String) -> void :
	BoatLivery.apply(hull, BoatLivery.get_mask(boat_key, BoatSheet._o39761fef), livery)
	BoatLivery.apply(mast, BoatLivery.get_mask(boat_key, BoatSheet._od1e99f6d), livery)

	_o363c332f = boat_key
	_o33b62572 = BoatLivery._ocf4db252(livery)
	_od52f9e6b = Modules.GameSettings.reduced_effects
	paint_clock = -1.0




func _oae48dbd7() -> void :

	if not _o33b62572:
		return

	if _od52f9e6b != Modules.GameSettings.reduced_effects:
		apply_paint(_o363c332f)

	var clock: float = BoatLivery._oe9db5163()


	if is_equal_approx(clock, paint_clock):
		return

	paint_clock = clock

	BoatLivery.tick(hull, clock)
	BoatLivery.tick(mast, clock)










func _o7300d228(throttle: float, delta: float) -> void :
	var top: float = _o394f0f6f() * MapParser.tile_size
	var forward: Vector2 = Vector2.RIGHT.rotated(heading)
	var lateral: Vector2 = forward.orthogonal()
	var ahead: float = velocity.dot(forward)
	var slip: float = velocity.dot(lateral)
	var target: float = throttle * top * (_o4fea87ad if throttle < 0.0 else 1.0)


	if not is_zero_approx(throttle) and signf(target) != signf(ahead) and not is_zero_approx(ahead):
		ahead = move_toward(ahead, 0.0, _o84a911a3 * MapParser.tile_size * delta)
	else:
		var response: float = _o488b29e7

		if not is_zero_approx(throttle):
			response = _o1ac6dfad if throttle < 0.0 else _ofd6644ee

		ahead = lerpf(ahead, target, 1.0 - exp( - response * delta))

	slip *= exp( - _o0d61c042 * delta)

	var rest: float = _of45fba2c * MapParser.tile_size




	if is_zero_approx(throttle) and absf(ahead) < rest:
		ahead = 0.0

	if absf(slip) < rest:
		slip = 0.0

	velocity = forward * ahead + lateral * slip


	if velocity.length() > top:
		velocity = velocity.normalized() * top


	if wake != null and velocity != Vector2.ZERO:
		wake._oe9576700()


func _o394f0f6f() -> float:
	return 1000.0 / maxf(movement_speed, 1.0)




func set_heading(bearing: float) -> void :

	var wrapped: float = wrapf(bearing, - PI, PI)

	if is_equal_approx(heading, wrapped):
		return

	heading = wrapped

	_o4f7789ed()






func _o4f7789ed() -> void :

	var direction: Vector2i = BoatSheet._o3a362304(heading, direction_rows)
	var flipped: bool = direction.y == 1

	hull.flip_h = flipped
	mast.flip_h = flipped

	if direction_rows <= 0:
		return

	var drawn: int = direction.x

	if drawn == orientation and flipped == mirrored:
		return

	orientation = drawn
	mirrored = flipped

	apply_frame()


	_o1243c446()





func apply_frame() -> void :

	if direction_rows <= 1:
		hull.frame = orientation
		mast.frame = orientation

		return

	var index: int = BoatSheet.get_frame_index(orientation, _o1687dceb, frames_per_direction)

	hull.frame = index
	mast.frame = index

	_of085c36c()


	hull_samples = PackedVector2Array()















func _o151cd096(offset: Vector2, heading: float = INF) -> Vector2:
	var turned: Vector2 = offset.rotated(_o8fdc60b4() if is_inf(heading) else heading)

	return Vector2(turned.x, turned.y * _o0975b1e7)








func _o8fdc60b4() -> float:

	if direction_rows <= 0:
		return PI if hull.flip_h else 0.0

	var eastward: float = (orientation - 2) * PI / 4.0

	return wrapf(PI - eastward, - PI, PI) if mirrored else eastward





func _o973bd783(offset: Vector2, heading: float = INF) -> Vector2:
	var plan: Vector2 = Vector2(offset.x, offset.y / _o0975b1e7)

	return plan.rotated( - (_o8fdc60b4() if is_inf(heading) else heading))



func _o781cf218() -> Vector2:
	if hull.texture == null:
		return Vector2.ZERO

	return Vector2(
		hull.texture.get_width() / float(hull.hframes), 
		hull.texture.get_height() / float(hull.vframes)
	)







func _o1243c446() -> void :
	if _o781cf218() == Vector2.ZERO:
		return


	var target: Vector2 = - deck_trim - _of7ddf53c()
	var delta: Vector2 = target - _o4bc3886a

	if delta.is_zero_approx():
		return

	_o4bc3886a = target

	var parts: Array[Node2D] = [hull, mast, $"MastCollision", $"Area2D"]

	if _o170dcd01:
		parts.append(_o170dcd01)

	if _o0194ae57:
		parts.append(_o0194ae57)

	for part in parts:
		part.position += delta


	hull_samples = PackedVector2Array()


func _of7ddf53c() -> Vector2:
	if orientation < 0 or orientation >= deck_centres.size():
		return Vector2.ZERO

	var centre: Vector2 = deck_centres[orientation]

	return Vector2( - centre.x, centre.y) if mirrored else centre




func _o7d75c6d9(world: Vector2) -> Vector2:
	return _o973bd783(world - position) / MapParser.tile_size









func _o3a4093af(container: StaticBody2D, drawn: int, flipped: bool) -> PackedVector2Array:
	if container == null or container.get_child_count() == 0:
		return PackedVector2Array()

	var shape: CollisionPolygon2D = container.get_child(mini(drawn, container.get_child_count() - 1)) as CollisionPolygon2D

	if shape == null:
		return PackedVector2Array()

	var points: PackedVector2Array = []

	for point in shape.polygon:
		var local: Vector2 = shape.position + point

		points.append(container.position + (Vector2( - local.x, local.y) if flipped else local))

	return points





func _of085c36c() -> void :
	for container in [_o170dcd01, _o0194ae57]:
		if container == null:
			continue

		for index in range(container.get_child_count()):
			container.get_child(index).visible = index == orientation



func _od36600bc() -> PackedFloat32Array:
	var half: Vector2 = Vector2(deck_width, deck_height) / 2.0


	var bias: Vector2 = Vector2(
		_o20883568 if deck_width % 2 == 0 else 0.0, 
		_o20883568 if deck_height % 2 == 0 else 0.0
	)

	return PackedFloat32Array([ - half.x + bias.x, half.x + bias.x, - half.y + bias.y, half.y + bias.y])




func _oc348ba4c(offset: Vector2) -> Vector2:
	var deck: PackedFloat32Array = _od36600bc()

	return Vector2(
		clampf(offset.x, deck[0] + _o0f1fc5c7, deck[1] - _o0f1fc5c7), 
		clampf(offset.y, deck[2] + _o0f1fc5c7, deck[3] - _o0f1fc5c7)
	)






func _ofbe8b472(world: Vector2) -> bool:
	var offset: Vector2 = _o7d75c6d9(world)
	var deck: PackedFloat32Array = _od36600bc()

	return offset.x >= deck[0] and offset.x <= deck[1] and offset.y >= deck[2] and offset.y <= deck[3]







func _oe3c8bdff(world: Vector2) -> Vector2:

	var outline: PackedVector2Array = _o3a4093af(_o170dcd01, orientation, mirrored)
	var local: Vector2 = world - position

	if outline.size() >= 3 and not Geometry2D.is_point_in_polygon(local, outline):

		var best: Vector2 = local
		var best_distance: float = INF

		for i in range(outline.size()):
			var candidate: Vector2 = Geometry2D.get_closest_point_to_segment(local, outline[i], outline[(i + 1) % outline.size()])
			var distance: float = local.distance_squared_to(candidate)

			if distance < best_distance:
				best_distance = distance
				best = candidate

		local = best

	var offset: Vector2 = _oc348ba4c(_o973bd783(local) / MapParser.tile_size)

	return position + _o151cd096(offset * MapParser.tile_size)






func _o7e8a8fdf(anchor: Vector2, bearing: float) -> PackedVector2Array:
	var deck: PackedFloat32Array = _od36600bc()
	var corners: PackedVector2Array = []

	for corner in [Vector2(deck[0], deck[2]), Vector2(deck[1], deck[2]), Vector2(deck[1], deck[3]), Vector2(deck[0], deck[3])]:
		corners.append(anchor + _o151cd096(corner * MapParser.tile_size, bearing))

	return corners


static func _o3d8362ec(first: PackedVector2Array, second: PackedVector2Array) -> bool:
	return not _oc2fab372(first, second) and not _oc2fab372(second, first)


static func _oc2fab372(from: PackedVector2Array, against: PackedVector2Array) -> bool:


	for edge in range(2):
		var axis: Vector2 = (from[edge + 1] - from[edge]).orthogonal().normalized()

		if axis == Vector2.ZERO:
			continue

		var self_span: Vector2 = _o0e532851(from, axis)
		var other_span: Vector2 = _o0e532851(against, axis)

		if self_span.y <= other_span.x or other_span.y <= self_span.x:
			return true

	return false


static func _o0e532851(corners: PackedVector2Array, axis: Vector2) -> Vector2:
	var low: float = INF
	var high: float = - INF

	for corner in corners:
		var dot: float = corner.dot(axis)

		low = minf(low, dot)
		high = maxf(high, dot)

	return Vector2(low, high)



func _ofb5c0e24(bearing: float = INF) -> PackedVector2Array:

	if not is_inf(bearing):
		var direction: Vector2i = BoatSheet._o3a362304(bearing, direction_rows)

		if direction.x != orientation or (direction.y == 1) != mirrored:
			return _o3343a7f8(direction.x, direction.y == 1)

	if hull_samples.is_empty():
		hull_samples = _o3343a7f8(orientation, mirrored)

	return hull_samples







func _o3343a7f8(drawn: int, flipped: bool) -> PackedVector2Array:
	var points: PackedVector2Array = _o3a4093af(_o0194ae57, drawn, flipped)
	var samples: PackedVector2Array = []


	if points.size() < 3:
		samples.append(Vector2.ZERO)

		return samples

	for i in range(points.size()):
		var from: Vector2 = points[i]
		var to: Vector2 = points[(i + 1) % points.size()]
		var segments: int = maxi(1, ceili(from.distance_to(to) / (MapParser.tile_size / 2.0)))

		for j in range(segments):
			samples.append(from.lerp(to, float(j) / segments))

	return samples






func step_dock_notice() -> void :
	if entity_info == null:
		return


	var aboard: bool = StateHub.vehicle.boarded == instance

	entity_info._oc484855d(aboard and StateHub.vehicle._o5f540c13)








func _oe922da78(rider: Node2D) -> bool:
	if mast == null or mast.texture == null or not mast.visible:
		return false


	if rider.global_position.y >= mast.global_position.y:
		return false

	var covered: int = 0

	for point in _o4da99957:
		if mast.is_pixel_opaque(mast.to_local(rider.global_position + point)):
			covered += 1

	return covered * 2 > _o4da99957.size()




func _physics_process(delta: float) -> void :
	step_rider_seats(_o8ae3381a(delta))
	_o48842a07(delta)


func _process(_delta: float) -> void :
	step_dock_notice()
	_oae48dbd7()
