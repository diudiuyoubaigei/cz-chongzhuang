class_name MovementController

extends RefCounted




















var entity: CharacterBody2D


var map: Node


var movement_speed: int = 64


var _o4f550d53: int = 64


var moving: bool = false


var direction: Vector2 = Vector2.ZERO


var pending_orientation_frames: int = 0



var pending_input_orientation: int = -1


var pending_snapshot_orientation: int = -1


var _o69438c31: float = 0.0


var movement_queue: Array = []


var current_path: Array[Vector2i] = []


var _ofcbe34f7: Vector2i = Vector2i.ZERO


var correction_boost_active: bool = false


var last_correction_seq: int = -1


var _o41e86a3c: Vector2 = Vector2.ZERO


var _o21e5be58: float = 1.0


var correction_speed: float = 8.0


var sequence_id: int = 0


var _o4e7c6465: int = -1


var last_snapshot_timestamp: float = -1.0


var snapshot_interval: float = _oac69e568


var playback_time: float = -1.0





var _o33f50f89: float = -1.0


var _o8efbbaba: bool = false



var was_extrapolation_holding: bool = false


var resume_blend_offset: Vector2 = Vector2.ZERO


var _oeb12066b: float = 0.0


var _o84887acc: int = -1


var sent_position_history: Array = []


var last_control_sequence: int = -1


var position_send_timer: float = 0.0


var _oaba9802d: Vector2 = Vector2.ZERO


var _o1fd6c587: Vector2 = Vector2.ZERO


var main_player: bool = false


var _oc2442117: Vector2 = Vector2.INF


var deck_sequence: int = 0


var sent_deck_history: Array = []


var _ob21cedcb: int = -1





var last_deck_anchor: Vector2 = Vector2.INF
var _o240835d3: float = 0.0





var dashing: bool = false




var carried: bool = false




var dash_tween: Tween



var deferred_dash_snapshot: Dictionary = {}



var holding_heading: bool = false









const _o5be9e30c: float = 0.13


const _oac69e568: float = 0.1


const _o772511d8: float = 0.05


const _o29a56194: float = 0.9238795


const _of86fb5fb: int = 3


const _of6bf8d99: float = 0.15


const _obbfcba56: float = 0.12


const _of574871c: float = 0.25



const _o3221a762: float = 1.5



const _oac54b849: float = 0.2


const _oc18c788d: float = 0.9


const _o443bcd7b: float = 1.1


const _of24c298b: float = 2.0





const _o99f49ce5: float = 0.05







const _o32ab7d29: float = 2.5






const _o24224db6: float = 0.2


const _o8ca96633: int = 64



const _o898e6477: float = 0.01



const _oe3e60724: float = 0.02





const _o9cccd1d8: float = 3.0







@warning_ignore("unused_signal")
signal movement_started


@warning_ignore("unused_signal")
signal movement_step


signal movement_finished


@warning_ignore("unused_signal")
signal movement_stop


signal direction_changed(new_direction: Vector2)






func initialize(p_entity: CharacterBody2D, p_map: Node, p_main_player: bool = false) -> void :
	entity = p_entity
	map = p_map
	main_player = p_main_player


func process(delta: float) -> void :


	if dashing:
		return


	if carried:
		return

	_o2ec7214e(delta)

	if not main_player:
		handle_movement_queue(delta)




func _o2ec7214e(delta: float) -> void :
	if _o21e5be58 >= 1.0:
		return

	var correction_fraction: float = minf(delta * correction_speed, 1.0)
	var correction_step: Vector2 = _o41e86a3c * correction_fraction

	move_correction(correction_step)
	_o41e86a3c -= correction_step

	if _o41e86a3c.length() < 0.05 or correction_fraction >= 1.0:
		move_correction(_o41e86a3c)
		_o41e86a3c = Vector2.ZERO
		_o21e5be58 = 1.0







func move_correction(step: Vector2) -> void :
	if not main_player:
		entity.position += step
		return

	var remainder: Vector2 = step

	for _i in 2:
		var collision: KinematicCollision2D = entity.move_and_collide(remainder)

		if collision == null:
			return

		remainder = collision.get_remainder().slide(collision.get_normal())






func move(
	path: Array[Vector2i], 
	_destination: Vector2 = Vector2.ZERO, 
	_origin: int = Enums.MovementOrigin.Server
) -> void :
	if path.is_empty():
		stop_gracefully()
		return

	move_synced({
		"timestamp": Time.get_ticks_msec(), 
		"path": path, 
		"speed_per_tile": entity.speed_per_tile
	})



func move_synced(path_data: Dictionary) -> void :

	if carried:
		return

	var full_path: Array = path_data.get("path", [])

	if full_path.is_empty():
		stop_gracefully()
		return

	var speed: int = path_data.get("speed_per_tile", 220)
	var now: float = Time.get_ticks_msec() / 1000.0

	if full_path.size() < 2:





		if full_path.size() == 1:
			var already_on_tile: bool = entity.grid_position == full_path[0]
			entity.set_grid_position_internal(full_path[0])

			if not already_on_tile:
				entity.position = MapParser._o66ae2dbe(full_path[0])

		stop_gracefully()
		return

	entity.set_grid_position_internal(full_path[0])


	var smoothed: Array[Vector2] = PathSmoother._o983b45ae(full_path)

	if smoothed.size() < 2:
		stop_gracefully()
		return


	var speed_seconds: float = speed / 1000.0
	var total_time: float = 0.0

	for i in range(1, full_path.size()):
		var prev: Vector2i = full_path[i - 1]
		var curr: Vector2i = full_path[i]
		var is_diagonal: bool = prev.x != curr.x and prev.y != curr.y
		total_time += speed_seconds * (1.2 if is_diagonal else 1.0)



	total_time *= 0.85


	var total_distance: float = 0.0

	for i in range(1, smoothed.size()):
		total_distance += smoothed[i - 1].distance_to(smoothed[i])

	movement_queue.clear()


	var current_pos: Vector2 = entity.position




	if current_pos.distance_to(smoothed[0]) / MapParser.tile_size > _o9cccd1d8:
		entity.position = smoothed[0]
		current_pos = smoothed[0]

	var pixels_per_second: float = (1000.0 / speed) * MapParser.tile_size
	var transition_dist: float = current_pos.distance_to(smoothed[0])
	var transition_duration: float = transition_dist / maxf(pixels_per_second, 1.0)
	var has_transition: bool = transition_dist > 1.0

	if has_transition:
		movement_queue.append({
			"position": current_pos, 
			"timestamp": now, 
			"moving": true
		})
		movement_queue.append({
			"position": smoothed[0], 
			"timestamp": now + transition_duration, 
			"moving": true
		})


	var path_base: float = now + (transition_duration if has_transition else 0.0)
	var cumulative_distance: float = 0.0


	if not has_transition:
		movement_queue.append({
			"position": smoothed[0], 
			"timestamp": path_base, 
			"moving": true
		})

	for i in range(1, smoothed.size()):
		cumulative_distance += smoothed[i - 1].distance_to(smoothed[i])

		var proportion: float = cumulative_distance / maxf(total_distance, 0.001)
		var waypoint_time: float = path_base + (proportion * total_time)

		movement_queue.append({
			"position": smoothed[i], 
			"timestamp": waypoint_time, 
			"velocity": Vector2.ZERO, 
			"moving": i < smoothed.size() - 1
		})



func _o0f8424e8(coordinate: Vector2i, _finishing: bool = false) -> void :
	move([coordinate])







func _o9c5d738f() -> bool:
	return main_player and Modules._o55012eb6





func _oea6f4ef1() -> bool:
	return main_player and entity is Character and (entity as Character)._of3af46f2()




func _o2f6fb371() -> bool:
	return main_player and StageHold.is_holding()






func _o189371cb(input: Vector2) -> void :
	current_path.clear()
	movement_queue.clear()

	entity.velocity = Vector2.ZERO


	if moving:
		moving = false

		if not entity._obfc5c6d1():
			entity.animation.play("idle")


	if input.length() <= 0.01:
		if holding_heading:
			holding_heading = false
			direction = Vector2.ZERO

			send_position_immediately(true)

		return

	var heading: Vector2 = input.normalized()
	var turned: bool = not holding_heading or heading.dot(direction) <= _o29a56194


	if not holding_heading:
		StageHold._o41c36ecf()

	holding_heading = true
	direction = heading

	if not entity._obfc5c6d1():
		commit_input_orientation(input)


	if turned:
		send_position_immediately(true)



func stop(include_signal: bool = true, preserve_correction: bool = false) -> void :
	var had_direction: bool = not direction.is_zero_approx()

	current_path.clear()
	_ofcbe34f7 = Vector2i.ZERO
	movement_queue.clear()




	playback_time = -1.0

	entity.velocity = Vector2.ZERO
	moving = false
	direction = Vector2.ZERO
	holding_heading = false
	correction_boost_active = false
	movement_speed = _o4f550d53




	if not (preserve_correction and _o21e5be58 < 1.0):
		entity.position += _o41e86a3c
		_o41e86a3c = Vector2.ZERO
		_o21e5be58 = 1.0

	if had_direction:
		direction_changed.emit(direction)

	if include_signal:
		movement_finished.emit()


func stop_gracefully() -> void :
	stop(false)





func _o5325b021() -> void :
	if dash_tween and dash_tween.is_valid():
		dash_tween.kill()

	dash_tween = null
	dashing = false
	deferred_dash_snapshot.clear()




func _o8394cad4() -> void :
	dashing = false
	dash_tween = null

	if main_player:
		deferred_dash_snapshot.clear()
		return

	var landing_position: Vector2 = entity.position
	var deferred_snapshot: Dictionary = deferred_dash_snapshot.duplicate()

	deferred_dash_snapshot.clear()
	movement_queue.clear()
	playback_time = -1.0

	if deferred_snapshot.is_empty():
		last_snapshot_timestamp = -1.0
		return

	var now: float = Time.get_ticks_msec() / 1000.0
	var anchor_timestamp: float = now - _obe4333ef()
	var snapshot_timestamp: float = maxf(
		float(deferred_snapshot.timestamp), 
		anchor_timestamp + 0.001
	)
	var snapshot_position: Vector2 = deferred_snapshot.position
	var transition_duration: float = maxf(snapshot_timestamp - anchor_timestamp, 0.001)
	var transition_velocity: Vector2 = (snapshot_position - landing_position) / transition_duration

	playback_time = anchor_timestamp
	movement_queue.append({
		"position": landing_position, 
		"timestamp": anchor_timestamp, 
		"velocity": transition_velocity, 
		"moving": transition_velocity.length() >= 0.01, 
		"orientation": deferred_snapshot.get("orientation", -1), 
		"state_snapshot": deferred_snapshot.get("state_snapshot", false)
	})

	deferred_snapshot.timestamp = snapshot_timestamp
	movement_queue.append(deferred_snapshot)
	last_snapshot_timestamp = snapshot_timestamp







func _oc0c2930a(world_pixel: Vector2, client_timestamp: float) -> void :
	enqueue_snapshot(world_pixel, client_timestamp, -1, Vector2.ZERO, true, -1)


func enqueue_snapshot(world_pixel: Vector2, client_timestamp: float, snapshot_sequence: int, 
		velocity: Vector2, snapshot_moving: bool, snapshot_orientation: int) -> bool:

	if carried:
		return false

	var is_state_snapshot: bool = snapshot_sequence >= 0

	if is_state_snapshot and not is_sequence_newer(snapshot_sequence, _o4e7c6465):
		return false



	if dashing and not main_player:
		if is_state_snapshot:
			if last_snapshot_timestamp >= 0.0:
				var source_interval: float = client_timestamp - last_snapshot_timestamp

				if source_interval > 0.001 and source_interval < _o24224db6:
					snapshot_interval = lerpf(snapshot_interval, source_interval, 0.1)

			_o4e7c6465 = snapshot_sequence
			last_snapshot_timestamp = client_timestamp
			_o8efbbaba = true

		deferred_dash_snapshot = {
			"position": world_pixel, 
			"timestamp": client_timestamp, 
			"velocity": velocity, 
			"moving": snapshot_moving, 
			"orientation": snapshot_orientation, 
			"sequence": snapshot_sequence, 
			"state_snapshot": is_state_snapshot
		}
		return true

	var normalized_timestamp: float = client_timestamp

	if is_state_snapshot:
		if last_snapshot_timestamp >= 0.0:
			var source_interval: float = client_timestamp - last_snapshot_timestamp

			if source_interval > 0.001 and source_interval < _o24224db6:
				snapshot_interval = lerpf(snapshot_interval, source_interval, 0.1)


		while not movement_queue.is_empty() and not movement_queue[-1].get("state_snapshot", false)\
		and movement_queue[-1].timestamp >= normalized_timestamp:
			movement_queue.pop_back()


		if not movement_queue.is_empty() and movement_queue[-1].timestamp >= normalized_timestamp:
			normalized_timestamp = movement_queue[-1].timestamp + 0.001

		_o4e7c6465 = snapshot_sequence
		last_snapshot_timestamp = normalized_timestamp
		_o8efbbaba = true
	else:
		while not movement_queue.is_empty() and movement_queue[-1].timestamp >= normalized_timestamp:
			movement_queue.pop_back()

	if movement_queue.is_empty():

		if entity.position.distance_to(world_pixel) / MapParser.tile_size > _o9cccd1d8:
			entity.position = world_pixel

		var anchor_interval: float = maxf(snapshot_interval, _oac69e568)
		var anchor_velocity: Vector2 = (world_pixel - entity.position) / anchor_interval

		movement_queue.append({
			"position": entity.position, 
			"timestamp": normalized_timestamp - anchor_interval, 
			"velocity": anchor_velocity, 
			"moving": anchor_velocity.length() >= 0.01, 
			"orientation": snapshot_orientation, 
			"state_snapshot": is_state_snapshot
		})

	movement_queue.append({
		"position": world_pixel, 
		"timestamp": normalized_timestamp, 
		"velocity": velocity, 
		"moving": snapshot_moving, 
		"orientation": snapshot_orientation, 
		"sequence": snapshot_sequence, 
		"state_snapshot": is_state_snapshot
	})

	while movement_queue.size() > _o8ca96633:
		movement_queue.pop_front()

	return true


static func is_sequence_newer(candidate: int, baseline: int) -> bool:
	if baseline < 0:
		return true

	var distance: int = (candidate - baseline + 32768) % 32768
	return distance > 0 and distance < 16384



func _o6fcc39d4(control_sequence: int) -> bool:
	if control_sequence < 0 or not is_sequence_newer(control_sequence, last_control_sequence):
		return false

	last_control_sequence = control_sequence
	return true


func _od9b7c0cd(acknowledged_sequence: int, authoritative_position: Vector2, 
		authoritative_moving: bool) -> void :
	if acknowledged_sequence < 0:
		if not authoritative_moving:
			apply_idle_server_correction(authoritative_position)
		return

	if _o84887acc >= 0 and \
	not is_sequence_newer(acknowledged_sequence, _o84887acc):


		if not authoritative_moving:
			apply_idle_server_correction(authoritative_position)
		return

	_o84887acc = acknowledged_sequence




	if is_sequence_newer(acknowledged_sequence, last_correction_seq):
		last_correction_seq = acknowledged_sequence

	var acknowledged_index: int = -1

	for i in range(sent_position_history.size()):
		if sent_position_history[i].sequence == acknowledged_sequence:
			acknowledged_index = i
			break

	if acknowledged_index < 0:
		while not sent_position_history.is_empty() and \
		not is_sequence_newer(sent_position_history[0].sequence, acknowledged_sequence):
			sent_position_history.pop_front()

		if not authoritative_moving:
			apply_idle_server_correction(authoritative_position)
		return

	var acknowledged_position: Vector2 = sent_position_history[acknowledged_index].position
	var correction: Vector2 = authoritative_position - acknowledged_position

	for _i in range(acknowledged_index + 1):
		sent_position_history.pop_front()






	if correction.length() < 0.25:
		return

	_ob1a46589(entity.position + correction, correction.length() / MapParser.tile_size)


func apply_idle_server_correction(authoritative_position: Vector2) -> void :
	var correction: Vector2 = authoritative_position - entity.position

	_ob1a46589(entity.position + correction, correction.length() / MapParser.tile_size)


func is_moving() -> bool:
	return moving




func _o00de4a96() -> bool:
	return false




func _od48d3dbd() -> int:
	return Enums.MovementOrigin.Manual


func has_path() -> bool:
	return current_path.size() > 0



func move_subtile(_waypoints: Array[Vector2], _origin: int = Enums.MovementOrigin.Server) -> void :
	pass


func _o77d44b6a(speed: int) -> void :
	movement_speed = speed
	_o4f550d53 = speed


func _oe2dc6207() -> void :
	correction_boost_active = true
	movement_speed = int(_o4f550d53 * 1.5)


func _oda4fd40e() -> void :
	correction_boost_active = false
	movement_speed = _o4f550d53







func _ob1a46589(target: Vector2, error: float) -> void :





	if main_player and entity.queue_teleport:
		return

	_o41e86a3c = target - entity.position
	_o21e5be58 = 0.0

	var world_target: Vector2 = entity.global_position + _o41e86a3c





	if main_player and error < 3.0 and map != null and not StateHub.vehicle._oc2444c2a() and \
	map._o1ceaed19(entity.global_position, world_target) and \
	not map._occb911b0(world_target):
		entity.position = target
		_o41e86a3c = Vector2.ZERO
		_o21e5be58 = 1.0
		return

	if error < 0.5:
		correction_speed = 12.0
	elif error < 1.5:
		correction_speed = 8.0
	elif error < 3.0:
		correction_speed = 5.0
	else:
		entity.position = target
		_o41e86a3c = Vector2.ZERO
		_o21e5be58 = 1.0
		return


func _obe4333ef() -> float:
	return _o6a679c8c(maxf(snapshot_interval, _oac69e568), _o5be9e30c, 0.5)








static func _o6a679c8c(source_delay: float, floor_delay: float, ceiling_delay: float) -> float:
	var rtt_sec: float = Network.rtt / 1000.0
	var jitter_sec: float = Network.jitter / 1000.0

	var adaptive_delay: float = source_delay + rtt_sec * 0.5 + jitter_sec * 1.5
	return clampf(maxf(floor_delay, adaptive_delay), floor_delay, ceiling_delay)







func _oc1e73f79() -> void :
	var now: float = Time.get_ticks_msec() / 1000.0
	var interpolation_delay: float = _obe4333ef()
	var desired_playback_time: float = now - interpolation_delay
	var has_buffer: bool = not movement_queue.is_empty()





	if has_buffer:
		desired_playback_time = minf(
			desired_playback_time, 
			movement_queue[-1].timestamp - _o99f49ce5
		)

	if playback_time < 0.0:
		playback_time = desired_playback_time
		_o33f50f89 = now
		return



	var elapsed: float = maxf(now - _o33f50f89, 0.0)
	_o33f50f89 = now

	var playback_error: float = desired_playback_time - playback_time








	if playback_error > interpolation_delay * _o32ab7d29:
		playback_time = desired_playback_time

		if has_buffer:
			was_extrapolation_holding = true

		return

	var playback_rate: float = clampf(
		1.0 + playback_error * _of24c298b, 
		_oc18c788d, 
		_o443bcd7b
	)

	playback_time = minf(playback_time + elapsed * playback_rate, now)


func _oca93f923(delta: float) -> void :
	position_send_timer += delta

	if position_send_timer < _oac69e568:
		return

	position_send_timer = fmod(position_send_timer, _oac69e568)
	_o1dc5dbae()




func send_position_immediately(force: bool = false) -> void :
	if _o1dc5dbae(force):
		position_send_timer = 0.0


func send_direction_change_if_needed() -> void :
	if direction.is_zero_approx() or _o1fd6c587.is_zero_approx():
		return

	if direction.dot(_o1fd6c587) > _o29a56194:
		return

	if position_send_timer < _o772511d8:
		return

	send_position_immediately()


func _ob781323f() -> Vector2:
	return entity.position








func _o6e04ede5() -> Vector2:
	return _oced1fb9e(Time.get_ticks_msec() / 1000.0)


func _oced1fb9e(sample_time: float) -> Vector2:
	if movement_queue.is_empty():
		return entity.position

	if sample_time <= movement_queue[0].timestamp:
		return movement_queue[0].position

	for i in range(movement_queue.size() - 1):
		var first: Dictionary = movement_queue[i]
		var second: Dictionary = movement_queue[i + 1]

		if sample_time <= second.timestamp:
			var segment_duration: float = second.timestamp - first.timestamp

			if segment_duration <= 0.001:
				return second.position

			var weight: float = clampf((sample_time - first.timestamp) / segment_duration, 0.0, 1.0)
			return first.position.lerp(second.position, weight)

	var last_index: int = movement_queue.size() - 1
	var last: Dictionary = movement_queue[last_index]
	var velocity: Vector2 = _o93f667d3(last, last_index)
	var is_snapshot_moving: bool = last.get("moving", velocity.length() >= 0.01)

	if not is_snapshot_moving:
		return last.position

	var extrapolation_time: float = minf(sample_time - last.timestamp, _of6bf8d99)
	return last.position + velocity * maxf(extrapolation_time, 0.0)


func _o93f667d3(snapshot: Dictionary, index: int) -> Vector2:
	var snapshot_velocity: Vector2 = snapshot.get("velocity", Vector2.ZERO)
	var snapshot_moving: bool = snapshot.get("moving", true)

	if snapshot_velocity.length() >= 0.01 or not snapshot_moving:
		return snapshot_velocity

	if index < movement_queue.size() - 1:
		var next: Dictionary = movement_queue[index + 1]
		var next_duration: float = next.timestamp - snapshot.timestamp

		if next_duration > 0.001:
			return (next.position - snapshot.position) / next_duration

	if index > 0:
		var previous: Dictionary = movement_queue[index - 1]
		var previous_duration: float = snapshot.timestamp - previous.timestamp

		if previous_duration > 0.001:
			return (snapshot.position - previous.position) / previous_duration

	return Vector2.ZERO


func _o8a1da0f9(delta: float, snapshot_moving: bool, snapshot_velocity: Vector2, 
		snapshot_orientation: int) -> void :
	var new_direction: Vector2 = Vector2.ZERO

	if snapshot_moving and snapshot_velocity.length() >= 0.01:
		new_direction = snapshot_velocity.normalized()

	if not new_direction.is_equal_approx(direction):
		direction = new_direction
		direction_changed.emit(direction)

	moving = snapshot_moving

	_o137a0371(delta, snapshot_moving, snapshot_velocity, snapshot_orientation)





func _o137a0371(delta: float, snapshot_moving: bool, snapshot_velocity: Vector2, 
		snapshot_orientation: int) -> void :
	var current_orientation: int = entity.animation.orientation
	var desired: int = -1

	if snapshot_moving and snapshot_velocity.length() >= 0.01:
		desired = Utils._o67e1afee(
			snapshot_velocity.normalized(), current_orientation, entity.animation._o9dc30467)
	elif snapshot_orientation >= 0:
		desired = Orientation._o124704dc(snapshot_orientation)

	if desired < 0:
		return


	if desired == current_orientation:
		pending_snapshot_orientation = -1
		_o69438c31 = 0.0
		return


	if desired != pending_snapshot_orientation:
		pending_snapshot_orientation = desired
		_o69438c31 = 0.0
		return

	_o69438c31 += delta

	if _o69438c31 >= _oac54b849:
		entity.set_orientation(desired)
		pending_snapshot_orientation = -1
		_o69438c31 = 0.0


func _o54ee7908() -> Vector2i:
	return entity.grid_position


func get_direction() -> Vector2:
	return direction









func _o4c354336(desired: int, current: int) -> int:

	if desired == current:
		pending_orientation_frames = 0
		pending_input_orientation = current
		return current



	if desired != pending_input_orientation:
		pending_input_orientation = desired
		pending_orientation_frames = 1
		return current

	pending_orientation_frames += 1

	if pending_orientation_frames < _of86fb5fb:
		return current

	pending_orientation_frames = 0
	return desired






func commit_input_orientation(movement_vector: Vector2) -> void :
	var desired_orientation: int = Utils._o67e1afee(
		movement_vector, entity.animation.orientation, entity.animation._o9dc30467)
	entity.set_orientation(_o4c354336(desired_orientation, entity.animation.orientation))


func add(element: Vector2i) -> void :
	current_path.append(element)


func handle_movement_queue(delta: float) -> void :








	if movement_queue.is_empty():
		return

	_oc1e73f79()

	var first: Dictionary = movement_queue[0]


	if playback_time <= first.timestamp:

		was_extrapolation_holding = false
		_oeb12066b = 0.0





		if entity.position != first.position:
			entity.position = first.position

		_o8a1da0f9(
			delta, 
			first.get("moving", false), 
			_o93f667d3(first, 0), 
			int(first.get("orientation", -1))
		)
		return

	for i in range(movement_queue.size() - 1):
		var current: Dictionary = movement_queue[i]
		var next: Dictionary = movement_queue[i + 1]

		if playback_time > next.timestamp:
			continue

		var segment_duration: float = next.timestamp - current.timestamp
		var weight: float = 1.0

		if segment_duration > 0.001:
			weight = clampf((playback_time - current.timestamp) / segment_duration, 0.0, 1.0)

		var bracketed_position: Vector2 = current.position.lerp(next.position, weight)




		if was_extrapolation_holding:
			was_extrapolation_holding = false

			var resume_gap_tiles: float = entity.position.distance_to(bracketed_position) / MapParser.tile_size

			if resume_gap_tiles >= _of574871c and resume_gap_tiles <= _o3221a762:
				resume_blend_offset = entity.position - bracketed_position
				_oeb12066b = _obbfcba56

		entity.position = bracketed_position


		if _oeb12066b > 0.0:
			entity.position += resume_blend_offset * (_oeb12066b / _obbfcba56)
			_oeb12066b = maxf(_oeb12066b - delta, 0.0)

		var segment_velocity: Vector2 = (next.position - current.position) / maxf(segment_duration, 0.001)
		var current_velocity: Vector2 = _o93f667d3(current, i)
		var next_velocity: Vector2 = _o93f667d3(next, i + 1)
		var presentation_velocity: Vector2 = current_velocity.lerp(next_velocity, weight)

		if presentation_velocity.length() < 0.01:
			presentation_velocity = segment_velocity

		var bracketed_moving: bool = current.get("moving", segment_velocity.length() >= 0.01) or \
		next.get("moving", segment_velocity.length() >= 0.01)
		var presentation_orientation: int = int(current.get("orientation", -1))

		if weight >= 1.0:
			bracketed_moving = next.get("moving", bracketed_moving)
			presentation_orientation = int(next.get("orientation", presentation_orientation))

		_o8a1da0f9(delta, bracketed_moving, presentation_velocity, presentation_orientation)

		while movement_queue.size() > 2 and movement_queue[1].timestamp <= playback_time:
			movement_queue.pop_front()

		return

	var last_index: int = movement_queue.size() - 1
	var last: Dictionary = movement_queue[last_index]
	var last_velocity: Vector2 = _o93f667d3(last, last_index)
	var last_moving: bool = last.get("moving", last_velocity.length() >= 0.01)
	var overshoot: float = maxf(playback_time - last.timestamp, 0.0)
	var extrapolation_time: float = minf(overshoot, _of6bf8d99) if last_moving else 0.0

	var extrapolated_position: Vector2 = last.position + last_velocity * extrapolation_time

	if entity.position != extrapolated_position:
		entity.position = extrapolated_position


	var presentation_moving: bool = last_moving and overshoot < _of6bf8d99
	_o8a1da0f9(delta, presentation_moving, last_velocity, int(last.get("orientation", -1)))



	_oeb12066b = 0.0
	was_extrapolation_holding = overshoot >= _of6bf8d99





func _of58a443f(state: bool) -> void :
	if carried == state:
		return

	carried = state

	movement_queue.clear()
	playback_time = -1.0







func _o1dc5dbae(force: bool = false) -> bool:
	if entity == null:
		return false



	if entity.instance == Modules.INSTANCE and StateHub.vehicle._oc2444c2a():
		return _oe88733ee()

	var current_position: Vector2 = entity.position





	if not force and current_position == _oaba9802d and direction == _o1fd6c587\
	and direction == Vector2.ZERO:
		return false

	_oaba9802d = current_position
	_o1fd6c587 = direction


	sequence_id = (sequence_id + 1) % 32768




	var movement_origin: int = _od48d3dbd()
	var position_x_fixed: int = roundi(current_position.x / MapParser.tile_size * 100.0)
	var position_y_fixed: int = roundi(current_position.y / MapParser.tile_size * 100.0)
	var quantized_position: Vector2 = Vector2(position_x_fixed, position_y_fixed)\
	/ 100.0 * MapParser.tile_size
	var velocity_tiles: Vector2 = entity.velocity / MapParser.tile_size
	var velocity_x_fixed: int = clampi(roundi(velocity_tiles.x * 100.0), -32768, 32767)
	var velocity_y_fixed: int = clampi(roundi(velocity_tiles.y * 100.0), -32768, 32767)
	var sample_time: int = Time.get_ticks_msec()




	Network.send(Packets.Movement, Opcodes.Movement.Position, {
		"x_int": position_x_fixed, 
		"y_int": position_y_fixed, 
		"directionX_byte": int(direction.x * 100), 
		"directionY_byte": int(direction.y * 100), 
		"orientation_byte": Orientation._o24ec3cef(entity.animation.orientation), 
		"movementSpeed_short": movement_speed / MapParser.tile_size, 
		"sequenceId_short": sequence_id, 
		"timestamp_long": sample_time, 
		"movementOrigin_byte": movement_origin, 
		"velocityX_short": velocity_x_fixed, 
		"velocityY_short": velocity_y_fixed, 
		"controlSequence_short": last_control_sequence
	})

	if main_player:
		sent_position_history.append({
			"sequence": sequence_id, 
			"position": quantized_position, 
			"timestamp": sample_time
		})

		while sent_position_history.size() > _o8ca96633:
			sent_position_history.pop_front()

	return true



func _o7ab1e52d() -> bool:
	return main_player and StateHub.vehicle._o77d30a25(Modules.INSTANCE)



func _o6d75635c() -> void :
	if entity == null or not _o7ab1e52d():
		return

	direction = Vector2.ZERO
	entity.velocity = Vector2.ZERO

	entity.animation.play("idle")






func _o06d8caa2() -> Node2D:
	if entity == null or not main_player or not entity.is_inside_tree():
		return null

	if not StateHub.vehicle._oc2444c2a():
		return null

	var game: GameBase = entity.get_tree().current_scene as GameBase

	if game == null:
		return null

	return game.entities.find(StateHub.vehicle.boarded) as Node2D






func _o35e577c4() -> void :
	var deck: Node2D = _o06d8caa2()


	if deck == null:
		last_deck_anchor = Vector2.INF
		_oc2442117 = Vector2.INF

		return





	if last_deck_anchor.is_finite():
		var held: Vector2 = deck._o973bd783(entity.position - last_deck_anchor, _o240835d3)

		entity.position = deck.position + deck._o151cd096(held)

	last_deck_anchor = deck.position
	_o240835d3 = deck._o8fdc60b4()


	if _o7ab1e52d():
		entity.position = deck.position

	entity.position = deck._oe3c8bdff(entity.position)




func _oe88733ee() -> bool:
	var deck: Node2D = _o06d8caa2()

	if deck == null:
		return false

	var offset: Vector2 = deck._o7d75c6d9(entity.position)

	if _oc2442117.is_finite() and offset.distance_to(_oc2442117) < _o898e6477:
		return false

	_oc2442117 = offset


	deck_sequence = (deck_sequence + 1) % 32768



	Network.send(Packets.Vehicle, Opcodes.Vehicle.DeckMove, {
		"x_short": roundi(offset.x * 100.0), 
		"y_short": roundi(offset.y * 100.0), 
		"orientation_byte": Orientation._o24ec3cef(entity.animation.orientation), 
		"sequence_int": deck_sequence
	})

	sent_deck_history.append({"sequence": deck_sequence, "offset": offset})

	while sent_deck_history.size() > _o8ca96633:
		sent_deck_history.pop_front()

	return true











func _o9338f17a(sequence: int, offset: Vector2) -> void :
	var error: Vector2 = _o66a4770b(sequence, offset)


	if error == Vector2.ZERO:
		return

	var deck: Node2D = _o06d8caa2()


	if deck == null:
		return

	_ob1a46589(entity.position + deck._o151cd096(error * MapParser.tile_size), error.length())








func _o66a4770b(sequence: int, offset: Vector2) -> Vector2:

	if _ob21cedcb >= 0 and not is_sequence_newer(sequence, _ob21cedcb):
		return Vector2.ZERO

	_ob21cedcb = sequence

	var acknowledged_index: int = -1

	for i in range(sent_deck_history.size()):
		if sent_deck_history[i].sequence == sequence:
			acknowledged_index = i
			break


	if acknowledged_index < 0:
		while not sent_deck_history.is_empty() and not is_sequence_newer(sent_deck_history[0].sequence, sequence):
			sent_deck_history.pop_front()

		return Vector2.ZERO

	var sent: Vector2 = sent_deck_history[acknowledged_index].offset

	for _i in range(acknowledged_index + 1):
		sent_deck_history.pop_front()

	var error: Vector2 = offset - sent


	if error.length() < _oe3e60724:
		return Vector2.ZERO

	return error
