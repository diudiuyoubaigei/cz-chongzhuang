extends GutTest





















const _of64f6fb3: float = 1.0 / 60.0


const _o35a586cb: Array[int] = [30, 60, 120, 144]


const _of888ca5a: Array[String] = ["skiff", "ferry", "supply_ship"]


const _o94ca3e87: Vector2 = Vector2(0.8, 1.3)


const _od1d181d5: int = 8


const _o8a6242dd: float = 6.0
const _o8d51d540: float = 1.5


const _o9d32f620: float = 5.0


const _o1ce8f550: float = 10.0


const _o9f34db26: int = 60
const _od95bd134: int = 40


const _o067e719a: Vector2 = Vector2(-1.0, 0.5)




const _o12c88ce7: float = 0.05
const _o0eccefb7: float = 0.02



const _oa0df8549: float = 0.25
const _obf25c2f7: float = 0.05



const _o9861b646: float = 0.0001
const _oc2bb9287: float = 0.01









func _od28c2254(key: String) -> Boat:
	var definition: Dictionary = Utils._o320bc0f7(key)
	var boat: Boat = (load("res://scenes/entities/boats/%s.tscn" % key) as PackedScene).instantiate() as Boat

	add_child_autofree(boat)

	boat._o97410544({
		"type": Modules.EntityType.Boat, 
		"instance": "pacing-%s" % key, 
		"key": key, 
		"name": key, 
		"x": 120.5, 
		"y": 64.5, 
		"width": 1, 
		"height": 1, 
		"heading": 0.0, 
		"movement_speed": definition.get("movementSpeed", 200), 
		"deck_width": definition.get("deckWidth", 1), 
		"deck_height": definition.get("deckHeight", 1), 
		"piloted": definition.get("piloted", false), 
		"driver": "", 
		"riders": []
	})

	return boat









func _odc615c7e(key: String, fps: int, on_physics: bool, observed: bool) -> Dictionary:
	var boat: Boat = _od28c2254(key)
	var rng: RandomNumberGenerator = RandomNumberGenerator.new()
	var top: float = boat._o394f0f6f() * MapParser.tile_size
	var origin: Vector2 = boat.position
	var seat: Vector2 = _o067e719a if observed and not boat.piloted else Vector2.ZERO

	rng.seed = hash("%s-%d-%s-%s" % [key, fps, on_physics, observed])


	if not observed:
		boat.velocity = Vector2.RIGHT * top

	var reports: Array[Dictionary] = []

	if observed:
		reports = _o32b2d8da(origin, top, rng)

	var now: float = _o1ce8f550
	var owed: float = 0.0
	var rider: Vector2 = _oa705931e(boat, seat)
	var camera: Vector2 = rider
	var world: Array[float] = []
	var screen: Array[float] = []

	while now < _o1ce8f550 + _o8a6242dd:
		var frame: float = rng.randf_range(_o94ca3e87.x, _o94ca3e87.y) / fps

		now += frame
		owed += frame

		var ticks: int = mini(floori(owed / _of64f6fb3), _od1d181d5)

		owed = fmod(owed, _of64f6fb3) if ticks == _od1d181d5 else owed - ticks * _of64f6fb3


		for tick in range(ticks):
			if on_physics:
				move_hull(boat, _of64f6fb3, now, observed)

			rider = _oa705931e(boat, seat)
			camera += (rider - camera) * _o9d32f620 * _of64f6fb3


		while not reports.is_empty() and reports[0].arrival <= now:
			var report: Dictionary = reports.pop_front()

			boat._ocb611a90(report.position, 0.0, report.stamp)

		if not on_physics:
			move_hull(boat, frame, now, observed)

		if now - _o1ce8f550 < _o8d51d540:
			continue

		world.append(boat.position.x)
		screen.append(boat.position.x - camera.x)

	return measure(world, screen)







func _o32b2d8da(origin: Vector2, top: float, rng: RandomNumberGenerator) -> Array[Dictionary]:
	var reports: Array[Dictionary] = []
	var interval_ms: int = int(Boat._o0d9336dd * 1000.0)
	var start_ms: int = int(_o1ce8f550 * 1000.0)
	var count: int = int(_o8a6242dd * 1000.0 / interval_ms) + 1

	for index in range(1, count):
		var stamp: int = start_ms + index * interval_ms
		var arrival: int = stamp + _o9f34db26 + rng.randi_range(0, _od95bd134)

		reports.append({
			"arrival": arrival / 1000.0, 
			"stamp": stamp, 
			"position": origin + Vector2.RIGHT * top * index * Boat._o0d9336dd
		})


	reports.sort_custom( func(first: Dictionary, second: Dictionary) -> bool: return first.arrival < second.arrival)

	return reports







func move_hull(boat: Boat, delta: float, now: float, observed: bool) -> void :
	if observed:
		boat._o8ae3381a(delta, now)

		return

	boat._o7300d228(1.0, delta)
	boat.position += boat.velocity * delta





func _oa705931e(boat: Boat, seat: Vector2) -> Vector2:
	return boat.position + boat._o151cd096(seat * MapParser.tile_size)






func measure(world: Array[float], screen: Array[float]) -> Dictionary:
	var backward: int = 0
	var screen_backward: int = 0
	var wobble: float = 0.0
	var moves: Array[float] = []

	for index in range(1, world.size()):
		if world[index] < world[index - 1] - _o9861b646:
			backward += 1

		var move: float = screen[index] - screen[index - 1]

		if move < - _oc2bb9287:
			screen_backward += 1

		wobble = maxf(wobble, absf(move))
		moves.append(move)

	var mean: float = 0.0

	for move in moves:
		mean += move / moves.size()

	var variance: float = 0.0

	for move in moves:
		variance += pow(move - mean, 2.0) / moves.size()

	return {
		"backward": backward, 
		"screen_backward": screen_backward, 
		"wobble": wobble, 
		"spread": sqrt(variance), 
		"frames": world.size()
	}


func describe(key: String, fps: int, on_physics: bool, observed: bool, result: Dictionary) -> String:
	return "%s %s at %d fps on the %s clock: %d/%d frames back against the camera, %.3f px largest move, %.3f px spread, %d back in the world" % [
		key, "played back" if observed else "driven", fps, "physics" if on_physics else "render", 
		result.screen_backward, result.frames, result.wobble, result.spread, result.backward
	]


func run_all(on_physics: bool, observed: bool) -> Array[Dictionary]:
	var saved_offset: int = Modules._oa0f5cfbb
	var saved_rtt: int = Network.rtt
	var saved_jitter: int = Network.jitter
	var results: Array[Dictionary] = []



	Modules._oa0f5cfbb = 0
	Network.rtt = _o9f34db26 * 2
	Network.jitter = _od95bd134

	for key in _of888ca5a:
		for fps in _o35a586cb:
			var result: Dictionary = _odc615c7e(key, fps, on_physics, observed)

			result["label"] = describe(key, fps, on_physics, observed, result)
			results.append(result)

			gut.p(result.label)

	Modules._oa0f5cfbb = saved_offset
	Network.rtt = saved_rtt
	Network.jitter = saved_jitter

	return results







func assert_steady(results: Array[Dictionary], wobble: float, spread: float, still: bool) -> void :
	for result in results:
		assert_eq(result.backward, 0, result.label)
		assert_lt(result.wobble, wobble, result.label)
		assert_lt(result.spread, spread, result.label)

		if still:
			assert_eq(result.screen_backward, 0, result.label)



func _oaa384453() -> void :
	var helm: BoatHelm = BoatHelm.new()
	var boat: Boat = _od28c2254("skiff")


	assert_lt(boat.process_physics_priority, 0, "a hull moves before anyone aboard it")
	assert_lt(helm.process_physics_priority, boat.process_physics_priority, "the helm moves the hull before its own step")
	assert_true(boat.is_physics_processing(), "a hull is stepped on the physics clock")

	helm.free()



func _oa9ee17c1() -> void :
	assert_steady(run_all(true, false), _o12c88ce7, _o0eccefb7, true)

func _ocf516c95() -> void :

	for result in run_all(false, false):
		assert_gt(result.screen_backward, 0, result.label)
		assert_gt(result.wobble, _oa0df8549, result.label)



func _obe9550fe() -> void :
	assert_steady(run_all(true, true), _oa0df8549, _obf25c2f7, false)

func _ofe581ac8() -> void :
	for result in run_all(false, true):
		assert_gt(result.screen_backward, 0, result.label)
		assert_gt(result.wobble, _oa0df8549, result.label)
