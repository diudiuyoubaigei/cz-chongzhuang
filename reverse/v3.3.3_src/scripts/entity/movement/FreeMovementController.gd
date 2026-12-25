class_name FreeMovementController

extends MovementController









var movement_vector: Vector2 = Vector2.ZERO



var following_path: bool = false





var door_settle_time: float = 0.0







const _o43e153a9: float = 1500.0
const _ofc7e7427: float = 640.0


const _o7b016549: float = 8.0



const _o15f87026: int = 5



const _o28da88ba: float = 0.12






func process(delta: float) -> void :

	if dashing:
		return

	if not main_player:
		super.process(delta)
		return

	var is_attacking: bool = entity._obfc5c6d1()





	if door_settle_time > 0.0 and not entity.queue_teleport:
		door_settle_time = maxf(door_settle_time - delta, 0.0)

		entity.velocity = Vector2.ZERO
		moving = false
		direction = Vector2.ZERO

		if not is_attacking:
			entity.animation.play("idle")

		return

	door_settle_time = 0.0


	if _o2f6fb371():
		following_path = false

		_o189371cb(movement_vector)


	elif movement_vector.length() > 0.01:
		following_path = false
		current_path.clear()



		entity.velocity = entity.velocity.move_toward(movement_vector.limit_length(1.0) * movement_speed, _o43e153a9 * delta)

		if not is_attacking:
			entity.animation.play("walk")
			commit_input_orientation(movement_vector)

		var was_moving: bool = moving
		direction = movement_vector.normalized()
		moving = true




		if not was_moving:
			movement_started.emit()
			movement_step.emit()
			send_position_immediately()
		else:
			send_direction_change_if_needed()
	elif following_path:

		follow_path_step(delta, is_attacking)
	else:
		entity.velocity = entity.velocity.move_toward(Vector2.ZERO, _ofc7e7427 * delta)


		var coasting: bool = entity.velocity.length() >= 1.0

		if not is_attacking:
			entity.animation.play("walk" if coasting else "idle")

		if moving and not coasting:
			moving = false
			direction = Vector2.ZERO
			_o1dc5dbae()


	_o6d75635c()

	entity.move_and_slide()


	super.process(delta)


	_o35e577c4()


	var current_grid: Vector2i = MapParser._o459270e2(Vector2i(entity.position))

	if current_grid != entity.grid_position:
		entity.old_grid_position = entity.grid_position

		var saved_position: Vector2 = entity.position
		entity.grid_position = current_grid
		entity.position = saved_position

		entity._oa648a614()





		if is_moving():
			movement_step.emit()




		if not entity.queue_teleport and _o2f52133c(current_grid):
			settle_on_door()


	_oca93f923(delta)




func set_movement_vector(input: Vector2) -> void :
	movement_vector = Vector2.ZERO if _o7ab1e52d() or _o9c5d738f() or _oea6f4ef1() else input




func move(
	path: Array[Vector2i], 
	_destination: Vector2 = Vector2.ZERO, 
	_origin: int = Enums.MovementOrigin.Server
) -> void :
	if path.is_empty():
		return

	current_path = path
	_ofcbe34f7 = current_path.pop_front()
	following_path = true




func follow_path_step(delta: float, is_attacking: bool) -> void :
	var consume_radius: float = maxf(movement_speed * delta, _o7b016549)
	var target: Vector2 = MapParser._o66ae2dbe(_ofcbe34f7)


	while entity.position.distance_to(target) <= consume_radius:
		if current_path.is_empty():
			finish_follow()
			return

		_ofcbe34f7 = current_path.pop_front()
		target = MapParser._o66ae2dbe(_ofcbe34f7)

	var to_target: Vector2 = (target - entity.position).normalized()
	entity.velocity = entity.velocity.move_toward(to_target * movement_speed, _o43e153a9 * delta)

	if not is_attacking:
		entity.animation.play("walk")
		commit_input_orientation(to_target)

	var was_moving: bool = moving
	direction = to_target
	moving = true

	if not was_moving:
		movement_step.emit()
		send_position_immediately()
	else:
		send_direction_change_if_needed()



func finish_follow() -> void :
	following_path = false
	current_path.clear()
	_ofcbe34f7 = Vector2i.ZERO

	if moving:
		moving = false
		direction = Vector2.ZERO
		_o1dc5dbae()




func _o2f52133c(grid: Vector2i) -> bool:
	for zone in entity.nearby_zones:
		if not is_instance_valid(zone) or zone.get_meta("zone_type", -1) != _o15f87026:
			continue

		var anchor_x: int = zone.get_meta("zone_x")
		var anchor_y: int = zone.get_meta("zone_y")
		var width: int = zone.get_meta("zone_width", 1)
		var height: int = zone.get_meta("zone_height", 1)


		if grid.x >= anchor_x and grid.x < anchor_x + width and grid.y >= anchor_y and grid.y < anchor_y + height:
			return true

	return false







func settle_on_door() -> void :
	entity.velocity = Vector2.ZERO
	moving = false
	direction = Vector2.ZERO
	following_path = false
	current_path.clear()
	door_settle_time = _o28da88ba


	if not entity._obfc5c6d1():
		entity.animation.play("idle")



	_o1dc5dbae()




func stop(_include_signal: bool = true, preserve_correction: bool = false) -> void :
	var had_direction: bool = not direction.is_zero_approx()

	movement_vector = Vector2.ZERO
	entity.velocity = Vector2.ZERO
	moving = false
	direction = Vector2.ZERO
	holding_heading = false
	following_path = false
	current_path.clear()
	door_settle_time = 0.0



	if not (preserve_correction and _o21e5be58 < 1.0):
		entity.position += _o41e86a3c
		_o41e86a3c = Vector2.ZERO
		_o21e5be58 = 1.0

	if had_direction:
		direction_changed.emit(direction)


func stop_gracefully() -> void :
	if not following_path and current_path.is_empty():
		return

	stop(false)


func is_moving() -> bool:
	return moving or following_path or entity.velocity.length() > 1.0





func _o00de4a96() -> bool:
	return movement_vector.length() < 0.01



func _od48d3dbd() -> int:
	if following_path:
		return Enums.MovementOrigin.Server

	return Enums.MovementOrigin.Manual
