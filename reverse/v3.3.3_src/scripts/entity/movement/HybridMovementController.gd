class_name HybridMovementController

extends MovementController










var movement_vector: Vector2 = Vector2.ZERO


var following_path: bool = false



var _o551ed620: int = Enums.MovementOrigin.Manual


var smoothed_path: Array[Vector2] = []


var smoothed_index: int = 0



var _o995e8466: float = 0.0


var _o71e6eed2: float = -1.0




var nudge_index: int = -1




var repath_attempted: bool = false



var nudge_attempted: bool = false







const _o618bb9f3: float = 8.0
const _o7b2ca4f3: float = 10.0





const _o2866587a: float = 0.5



const _o50da5c0c: float = 2.0




const _o8977c747: float = 6.0








const _o9dd1a8f0: float = 7.5




const _o83c2f1dd: float = 10.0



const _oa9810326: Array[Vector2i] = [
	Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN, 
	Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1)
]






func process(delta: float) -> void :

	if dashing:
		return

	if not main_player:
		super.process(delta)
		return

	var is_attacking: bool = entity._obfc5c6d1()


	if _o2f6fb371():
		following_path = false
		smoothed_path.clear()

		_o189371cb(movement_vector)

	elif movement_vector.length() > 0.01:
		following_path = false
		smoothed_path.clear()



		entity.velocity = entity.velocity.move_toward(movement_vector.limit_length(1.0) * movement_speed, movement_speed * _o618bb9f3 * delta)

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
		handle_path_following(delta)
	else:

		entity.velocity = entity.velocity.move_toward(Vector2.ZERO, movement_speed * _o7b2ca4f3 * delta)

		if moving and entity.velocity.length() < 1.0:
			moving = false
			direction = Vector2.ZERO


			if not entity._obfc5c6d1():
				entity.animation.play("idle")

			_o1dc5dbae()


	_o6d75635c()


	entity.move_and_slide()





	_o2ec7214e(delta)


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


	_oca93f923(delta)






func handle_path_following(delta: float) -> void :
	if smoothed_index >= smoothed_path.size():
		finish_path()
		return


	var consume_radius: float = maxf(movement_speed * delta, _o8977c747)
	var target: Vector2 = smoothed_path[smoothed_index]
	var distance: float = entity.position.distance_to(target)


	while distance <= consume_radius and smoothed_index < smoothed_path.size() - 1:




		if distance > movement_speed * delta and _oaa4baaf3(entity.position, smoothed_path[smoothed_index + 1]):
			break

		smoothed_index += 1
		target = smoothed_path[smoothed_index]
		distance = entity.position.distance_to(target)


		_o995e8466 = 0.0
		_o71e6eed2 = -1.0



		if smoothed_index - 1 == nudge_index:
			nudge_index = -1
		else:
			repath_attempted = false
			nudge_attempted = false





	if smoothed_index >= smoothed_path.size() - 1 and distance <= movement_speed * delta:
		entity.position = target
		finish_path()
		return


	var to_target: Vector2 = (target - entity.position) / distance
	entity.velocity = to_target * movement_speed






	_o995e8466 += delta

	if _o995e8466 >= _o2866587a:
		if _o71e6eed2 >= 0.0 and _o71e6eed2 - distance < _o50da5c0c:


			if not nudge_attempted and _o6cde6a07(target):
				return

			if repath_attempted:
				finish_path()
			else:
				attempt_repath()

			return

		_o71e6eed2 = distance
		_o995e8466 = 0.0

	direction = to_target
	send_direction_change_if_needed()


	commit_input_orientation(to_target)




	if not entity._obfc5c6d1():
		entity.animation.play("walk")

	moving = true




func finish_path() -> void :
	entity.velocity = Vector2.ZERO
	moving = false
	direction = Vector2.ZERO


	if not entity._obfc5c6d1():
		entity.animation.play("idle")

	_o1dc5dbae()

	following_path = false



	movement_finished.emit()





func attempt_repath() -> void :
	var destination: Vector2 = smoothed_path[smoothed_path.size() - 1]
	var target_grid: Vector2i = MapParser._o459270e2(Vector2i(destination))
	var path: Array[Vector2i] = map._o787554f5(entity.grid_position, target_grid)



	if path.size() <= 1:
		var waypoints: Array[Vector2] = map._o916bb307(entity.position, destination)

		if waypoints.size() > 1:
			move_subtile(waypoints)
			repath_attempted = true
			nudge_attempted = true
			return

		finish_path()
		return



	move(path, destination)
	repath_attempted = true
	nudge_attempted = true





func move_subtile(waypoints: Array[Vector2], origin: int = Enums.MovementOrigin.Server) -> void :
	if waypoints.size() < 2:
		return

	repath_attempted = false
	nudge_attempted = false
	nudge_index = -1

	smoothed_path = waypoints
	smoothed_index = 0

	var was_moving: bool = moving
	following_path = true
	_o551ed620 = origin


	if origin == Enums.MovementOrigin.Click and entity is Player:
		(entity as Player)._o57c9702f()

	moving = true

	_o995e8466 = 0.0
	_o71e6eed2 = -1.0
	position_send_timer = _oac69e568

	if not was_moving:
		movement_step.emit()





func _o6cde6a07(target: Vector2) -> bool:
	nudge_attempted = true

	var collision: KinematicCollision2D = entity.get_last_slide_collision()

	if not collision:
		return false

	var away: Vector2 = collision.get_normal()
	var tangent: Vector2 = away.orthogonal()


	if tangent.dot(target - entity.position) < 0.0:
		tangent = - tangent

	smoothed_path.insert(smoothed_index, entity.position + (away + tangent).normalized() * _o83c2f1dd)
	nudge_index = smoothed_index

	_o995e8466 = 0.0
	_o71e6eed2 = -1.0

	return true




func set_movement_vector(input: Vector2) -> void :
	movement_vector = Vector2.ZERO if _o7ab1e52d() or _o9c5d738f() or _oea6f4ef1() else input




func move(
	path: Array[Vector2i], 
	destination: Vector2 = Vector2.ZERO, 
	origin: int = Enums.MovementOrigin.Server
) -> void :

	repath_attempted = false
	nudge_attempted = false
	nudge_index = -1




	if not path.is_empty() and path[0] == entity.grid_position:
		path.pop_front()





	for i in range(path.size() - 1):
		if map.is_colliding(path[i]):
			path = map._o787554f5(entity.grid_position, path[path.size() - 1])

			if not path.is_empty() and path[0] == entity.grid_position:
				path.pop_front()

			break

	if not path.is_empty():



		var smoothed: Array[Vector2] = PathSmoother._o983b45ae(path)

		smoothed_path = smoothed if not _obf22b2f5(smoothed) else _o1e4f15af(path)






		if not smoothed_path.is_empty() and not map.is_colliding(entity.grid_position)\
		and _oaa4baaf3(entity.position, smoothed_path[0]):
			smoothed_path.push_front(Vector2(MapParser._o66ae2dbe(entity.grid_position)))
	else:

		smoothed_path = []







	if destination != Vector2.ZERO and not map.is_colliding(MapParser._o459270e2(Vector2i(destination))):
		if smoothed_path.is_empty():

			smoothed_path.append(destination)


		elif not _oaa4baaf3(smoothed_path[smoothed_path.size() - 2] if smoothed_path.size() > 1 else entity.position, destination):
			smoothed_path[smoothed_path.size() - 1] = destination



	if smoothed_path.is_empty():
		stop()
		return

	var was_moving: bool = moving
	smoothed_index = 0
	following_path = true
	_o551ed620 = origin


	if origin == Enums.MovementOrigin.Click and entity is Player:
		(entity as Player)._o57c9702f()
	moving = true


	_o995e8466 = 0.0
	_o71e6eed2 = -1.0



	position_send_timer = _oac69e568


	if not was_moving:
		movement_step.emit()




func _o1e4f15af(path: Array[Vector2i]) -> Array[Vector2]:
	const PULL_LOOKAHEAD: int = 12

	var points: Array[Vector2] = []

	for tile in path:
		points.append(Vector2(MapParser._o66ae2dbe(tile)))

	var pulled: Array[Vector2] = [points[0]]
	var anchor: int = 0

	while anchor < points.size() - 1:
		var reach: int = anchor + 1


		for candidate in range(mini(anchor + PULL_LOOKAHEAD, points.size() - 1), anchor, -1):
			if not _oaa4baaf3(points[anchor], points[candidate]):
				reach = candidate
				break

		pulled.append(points[reach])
		anchor = reach

	return pulled



func _obf22b2f5(points: Array[Vector2]) -> bool:
	for i in range(points.size() - 1):
		if _oaa4baaf3(points[i], points[i + 1]):
			return true

	return false



func _oaa4baaf3(from_pos: Vector2, to_pos: Vector2) -> bool:
	var distance: float = from_pos.distance_to(to_pos)
	var steps: int = max(1, int(ceil(distance / 4.0)))

	for i in range(steps + 1):
		var t: float = float(i) / steps
		var sample: Vector2 = from_pos.lerp(to_pos, t)
		var grid: Vector2i = MapParser._o459270e2(Vector2i(sample))

		if map.is_colliding(grid):
			return true



		if _oca7235ec(sample, grid):
			return true

	return false



func _oca7235ec(point: Vector2, grid: Vector2i) -> bool:
	for offset in _oa9810326:
		var neighbour: Vector2i = grid + offset

		if not map.is_colliding(neighbour):
			continue


		var top_left: Vector2 = Vector2(MapParser._o66ae2dbe(neighbour) - MapParser._o529613d4)
		var nearest: Vector2 = Vector2(
			clampf(point.x, top_left.x, top_left.x + MapParser.tile_size), 
			clampf(point.y, top_left.y, top_left.y + MapParser.tile_size)
		)

		if point.distance_to(nearest) < _o9dd1a8f0:
			return true

	return false




func stop(_include_signal: bool = true, preserve_correction: bool = false) -> void :
	var had_direction: bool = not direction.is_zero_approx()

	movement_vector = Vector2.ZERO
	entity.velocity = Vector2.ZERO
	following_path = false
	smoothed_path.clear()
	moving = false
	direction = Vector2.ZERO
	holding_heading = false
	current_path.clear()



	if not (preserve_correction and _o21e5be58 < 1.0):
		entity.position += _o41e86a3c
		_o41e86a3c = Vector2.ZERO
		_o21e5be58 = 1.0

	if had_direction:
		direction_changed.emit(direction)

	if not entity._obfc5c6d1():
		entity.animation.play("idle")


func stop_gracefully() -> void :
	if not following_path:
		current_path.clear()
		_ofcbe34f7 = Vector2i.ZERO
		return

	stop(false)


func is_moving() -> bool:
	return moving or following_path



func _o00de4a96() -> bool:
	return following_path



func _od48d3dbd() -> int:
	if not following_path:
		return Enums.MovementOrigin.Manual

	return _o551ed620
