class_name BoatHelm

extends Node
























var game: Game


var player: Player



var hull_instance: String = ""



var _o5f12c041: bool = false




var steering: bool = false


var rudder: float = 0.0


var _oa950704f: bool = false


var _o174a2d52: float = 0.0



var release_pending: bool = false







const _oeab52d5e: float = 8.0



const _o21704dc4: float = 0.85


const _o719154a2: float = 0.4


const _oa00fd795: float = 0.7




const _o2cc9c496: float = 1.0



const _o06e719f1: float = 0.5



const _o03cb79c1: float = 0.35


const _oa05bfc16: float = 2.0





const _ocf686c6a: int = 3



const _o3abd3ddf: float = 0.5



const _od358d018: int = Boat._od358d018 - 1






func _init() -> void :
	process_physics_priority = _od358d018





func initialize(game_scene: Game, local_player: Player) -> void :
	game = game_scene
	player = local_player







func step(delta: float) -> void :
	var vehicle: VehicleState = StateHub.vehicle



	if not vehicle._o4ece8aea(Modules.INSTANCE):
		hull_instance = ""
		steering = false
		_o5f12c041 = false
		release_pending = false

		return

	var hull: Boat = game.entities.find(vehicle.boarded) as Boat


	if hull == null:
		vehicle._ob05aa1ec = false

		return





	if vehicle._ob05aa1ec and vehicle._obe7937f9() and not vehicle._o77d30a25(Modules.INSTANCE):
		vehicle._ob05aa1ec = false

		return


	if release_pending and not vehicle._o77d30a25(Modules.INSTANCE):
		release_pending = false







	if vehicle._ob05aa1ec and not release_pending and vehicle._o77d30a25(Modules.INSTANCE):
		vehicle._ob05aa1ec = false


	if hull_instance != hull.instance:
		hull_instance = hull.instance
		rudder = 0.0
		_oa950704f = false
		_o5f12c041 = false

		hull.velocity = Vector2.ZERO

	var top: float = hull._o394f0f6f() * MapParser.tile_size



	var demand: Vector2 = Vector2.ZERO if vehicle._ob05aa1ec else _ofb9ea948(hull)
	var turned: bool = _oe7864078(hull, demand.x, top, delta)

	hull._o7300d228(demand.y, delta)

	if hull.velocity != Vector2.ZERO and not _o9a1baa52(hull, hull.velocity * delta, delta):
		report_blocked()

	var making_way: bool = hull.velocity != Vector2.ZERO

	if not turned and not making_way and not _oa950704f and not vehicle._ob05aa1ec:
		return



	if player.movement_controller and not vehicle._ob05aa1ec:
		player.movement_controller.commit_input_orientation(Vector2.RIGHT.rotated(hull.heading))


	if _oa950704f and not making_way:
		game._o49633b51(hull.position / MapParser.tile_size, hull.heading)

		vehicle._o6f05b6ac = 0.0
	else:
		report_steer(hull, delta)


	if making_way and not _oa950704f:
		StateHub.lessons.report("boat:sailed")

	_oa950704f = making_way




	if vehicle._ob05aa1ec and not making_way:
		vehicle._ob05aa1ec = false
		release_pending = false

		game._o400bcd94(false)








func _o4f448301() -> void :
	if StateHub.vehicle._ob05aa1ec:
		return

	StateHub.vehicle._ob05aa1ec = true
	release_pending = true
	_o5f12c041 = false

	game._o400bcd94(false)


func _of23a39dc() -> void :

	if not StateHub.vehicle._o77d30a25(Modules.INSTANCE):
		return

	_o5f12c041 = not _o5f12c041







func _of9330617() -> bool:
	if not StateHub.vehicle._o77d30a25(Modules.INSTANCE):
		return false


	steering = true

	return true


func _o7ab1e52d() -> bool:
	return not hull_instance.is_empty()






func _ofb9ea948(hull: Boat) -> Vector2:



	if game.interface._obf1dc0e8():
		var stick: Vector2 = game.interface._o3160c16a()


		if stick == Vector2.ZERO:
			return Vector2.ZERO


		if _o5f12c041:
			return _o72ddaa13(hull, stick.angle() + PI, -1.0)

		return _o72ddaa13(hull, stick.angle())





	if game._oe2d0ed00():
		return Vector2.ZERO

	var input: Vector2 = player._oadbe42d0()
	var demand: Vector2 = Vector2(input.x, - input.y)

	if not is_zero_approx(demand.x) or not is_zero_approx(demand.y):
		return demand

	if not _o87087e42():
		return Vector2.ZERO



	return _o72ddaa13(hull, (game._oe99c4a46() - hull.position).angle())








func _o72ddaa13(hull: Boat, bearing: float, throttle: float = 1.0) -> Vector2:
	var error: float = wrapf(bearing - hull.heading, - PI, PI)

	return Vector2(clampf(error / _o03cb79c1, -1.0, 1.0), throttle)



func _o87087e42() -> bool:
	if not Input.is_action_pressed("left_click"):
		steering = false

	return steering











func _oe7864078(hull: Boat, demand: float, top: float, delta: float) -> bool:
	rudder = lerpf(rudder, demand, 1.0 - exp( - _oeab52d5e * delta))

	if is_zero_approx(rudder):
		return false

	var pace: float = hull.velocity.length() / maxf(top, 0.001)
	var authority: float = _o21704dc4\
	+ (1.0 - _o21704dc4) * minf(pace / _o719154a2, 1.0)


	if hull.velocity.dot(Vector2.RIGHT.rotated(hull.heading)) < 0.0:
		authority *= _oa00fd795

	var bearing: float = hull.heading + rudder * hull.turn_rate * authority * delta


	if not _o226d24c6(hull, bearing):
		return _oa4248c84(hull, bearing, top, delta)

	hull.set_heading(bearing)

	return true








func _o226d24c6(hull: Boat, bearing: float) -> bool:
	var blocked: int = _o40fbd03a(hull, hull.position, bearing)


	if blocked == 0:
		return true




	return blocked <= _o40fbd03a(hull, hull.position)















func _oa4248c84(hull: Boat, bearing: float, top: float, delta: float) -> bool:
	var normal: Vector2 = _o753ef044(hull, hull.position, bearing)


	if normal.is_zero_approx():
		return false

	var push: float = top * _o06e719f1 * absf(rudder) * delta
	var trapped: int = _o40fbd03a(hull, hull.position)
	var moved: bool = false


	var attempts: Array[Vector2] = [
		normal * push, 
		Vector2(0.0, signf(normal.y) * push), 
		Vector2(signf(normal.x) * push, 0.0)
	]

	for motion in attempts:

		if motion.is_zero_approx() or not _o5c28238d(hull, motion, trapped):
			continue

		moved = true

		break


	if not moved:
		return false


	if _o226d24c6(hull, bearing):
		hull.set_heading(bearing)

	return true


func report_blocked() -> void :
	var now: float = Time.get_ticks_msec() / 1000.0

	if now - _o174a2d52 < _oa05bfc16:
		return

	_o174a2d52 = now

	game.interface.handle_volatile_banner(tr("misc:BOAT_BLOCKED"), "crimson", 2)




















func _o9a1baa52(hull: Boat, motion: Vector2, delta: float) -> bool:


	var trapped: int = _o9de8e22f(hull, motion, _o40fbd03a(hull, hull.position))


	var keep: float = exp( - _o2cc9c496 * delta)

	if _o5c28238d(hull, motion, trapped):
		return true



	if not is_zero_approx(motion.x) and _o5c28238d(hull, Vector2(motion.x, 0.0), trapped):
		hull.velocity = Vector2(hull.velocity.x * keep, 0.0)

		return true

	if not is_zero_approx(motion.y) and _o5c28238d(hull, Vector2(0.0, motion.y), trapped):
		hull.velocity = Vector2(0.0, hull.velocity.y * keep)

		return true




	var normal: Vector2 = _o753ef044(hull, hull.position + motion)

	if not normal.is_zero_approx():
		var along: Vector2 = motion.slide(normal)



		if along.dot(motion) > 0.0 and _o5c28238d(hull, along, trapped):
			hull.velocity = hull.velocity.slide(normal) * keep

			return true


	hull.velocity = Vector2.ZERO

	return false











func _o9de8e22f(hull: Boat, motion: Vector2, trapped: int) -> int:
	var forward: Vector2 = Vector2.RIGHT.rotated(hull.heading)


	if motion.dot(forward) >= 0.0:
		return trapped


	if not is_pressed(hull, forward, trapped):
		return trapped

	return maxi(trapped, _ocf686c6a)








func is_pressed(hull: Boat, forward: Vector2, trapped: int) -> bool:
	var reach: float = _o3abd3ddf * MapParser.tile_size
	var probes: Array[Vector2] = [forward, forward.orthogonal(), - forward.orthogonal()]

	for probe in probes:

		if _o40fbd03a(hull, hull.position + probe * reach) > trapped:
			return true

	return false














func _o5c28238d(hull: Boat, motion: Vector2, trapped: int) -> bool:
	var target: Vector2 = hull.position + motion

	if _o40fbd03a(hull, target) > trapped:
		return false

	hull.position = target

	return true







func _o40fbd03a(hull: Boat, anchor: Vector2, bearing: float = INF) -> int:
	var blocked: int = 0


	for sample in hull._ofb5c0e24(bearing):
		if not _ob359ee3c(anchor + sample):
			blocked += 1

	return blocked












func _o753ef044(hull: Boat, anchor: Vector2, bearing: float = INF) -> Vector2:
	var normal: Vector2 = Vector2.ZERO

	for sample in hull._ofb5c0e24(bearing):

		if _ob359ee3c(anchor + sample):
			continue

		normal -= sample

	return normal.normalized()










func _ob359ee3c(anchor: Vector2) -> bool:
	return game.map._o42639c80(MapParser._o459270e2(Vector2i(anchor.round())))





func report_steer(hull: Boat, delta: float) -> void :
	var vehicle: VehicleState = StateHub.vehicle

	vehicle._o6f05b6ac += delta

	if vehicle._o6f05b6ac < Boat._o0d9336dd:
		return

	vehicle._o6f05b6ac = 0.0

	game._o49633b51(hull.position / MapParser.tile_size, hull.heading)


func _physics_process(delta: float) -> void :
	step(delta)
