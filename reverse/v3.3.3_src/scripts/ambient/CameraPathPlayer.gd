class_name CameraPathPlayer

extends Node2D















var game: GameBase


var paths: Dictionary = {}


var fades: Dictionary = {}


var _oa1749d5a: Dictionary = {}


var camera: Camera2D


var _odaffe3b4: String = ""
var legs: Array[Dictionary] = []
var _o95d3337d: float = 0.0
var _o7321f0a3: float = 0.0


var queued: Array[String] = []


var _o34e5ed8f: float = 1.0


var fading_out: bool = false
var skipped: bool = false


var interface_was_visible: bool = true


var interface_held: bool = false


var character: String = ""


static var _o492dc419: Dictionary = {}


var stages: QuestStageData = StateHub.quest_stages



var black_held: bool = false
var _of4282eab: float = 0.0
var _o81c530c2: float = 0.0


var _od570325f: String = ""


var waiting_key: String = ""
var _od5de9e46: int = 0



var spent_press: InputEvent
var _ob20fb0ef: int = 0






const _o62aab50d: String = "res://data/cameras.json"


const _of86cc1b2: float = 0.4


const _o424bff8f: Array[String] = ["left", "right", "up", "down"]


const _oa1b7d577: float = 0.5


const _od57e2d13: Array[String] = ["character_customization", "movement_mode_selection", "disclaimer_prompt"]



const _o839c4b82: float = 6.0



const _oecb7e6e0: float = 310.0



const _of6aefe2d: float = 0.3



const _oa6a9ca82: int = 3000



const _o50c2791e: float = 0.5


const _o2133559b: int = 1000






func _ready() -> void :
	StateHub.camera_path_requested.connect(play)
	StateHub.camera_path_ended.connect(CameraHandler._ob7e15d1e)




static func create(new_game: GameBase) -> CameraPathPlayer:
	var player: CameraPathPlayer = CameraPathPlayer.new()
	var raw: Dictionary = Utils.parse_file(_o62aab50d)

	player.game = new_game
	player.paths = _o6d266805(raw)
	player.fades = _o933c522a(raw)
	player._oa1749d5a = _o016d70c1(raw)
	player.name = "Camera Path"

	return player




static func _o6d266805(raw: Dictionary) -> Dictionary:
	var read: Dictionary = {}

	for key in raw:
		var path: Variant = raw[key]


		if not path is Dictionary or not path.get("legs") is Array:
			continue

		var path_legs: Array[Dictionary] = []

		for leg in path.legs:

			if not leg is Dictionary or not leg.has("x") or not leg.has("y"):
				continue

			path_legs.append({
				"point": Vector2(float(leg.x), float(leg.y)), 
				"ms": maxf(float(leg.get("ms", 0)), 0.0), 
				"zoom": maxf(float(leg.get("zoom", 0)), 0.0)
			})


		if not path_legs.is_empty():
			read[str(key)] = path_legs

	return read




static func _o933c522a(raw: Dictionary) -> Dictionary:
	var read: Dictionary = {}

	for key in raw:
		var path: Variant = raw[key]


		if not path is Dictionary:
			continue

		var fade_in: float = maxf(float(path.get("fade_in", 0)), 0.0)
		var fade_out: float = maxf(float(path.get("fade_out", 0)), 0.0)


		if fade_in > 0.0 or fade_out > 0.0:
			read[str(key)] = {"in": fade_in, "out": fade_out}

	return read




static func _o016d70c1(raw: Dictionary) -> Dictionary:
	var read: Dictionary = {}

	for key in raw:
		var path: Variant = raw[key]


		if path is Dictionary and path.get("skippable", true) == false:
			read[str(key)] = true

	return read








func play(key: String) -> bool:

	if not _o2f8e166f(key):
		CameraHandler._ob7e15d1e(key)

		return false


	_o492dc419[get_character() + ":" + key] = true


	if _o86cb2269():
		CameraHandler._ob7e15d1e(key)

		return false


	if is_busy():
		queued.append(key)

		return true


	if _o772be968(key):
		wait_for_route(key)

		return true

	start(key)

	return true




func _o2f8e166f(key: String) -> bool:
	return paths.has(key) and not _o492dc419.has(get_character() + ":" + key)


func is_busy() -> bool:
	return is_playing() or not waiting_key.is_empty()





func _o7291e99a(key: String) -> bool:
	return _o2f8e166f(key) and (is_busy() or _o772be968(key))




func _o772be968(key: String) -> bool:
	return black_held and not _o02f47b83(key)




func wait_for_route(key: String) -> void :
	waiting_key = key
	_od5de9e46 = Time.get_ticks_msec() + _oa6a9ca82

	_o5848bd71(key)



func _of688f76f() -> void :

	if waiting_key.is_empty():
		return

	var drawn: bool = _o02f47b83(waiting_key)


	if not drawn and Time.get_ticks_msec() < _od5de9e46:
		return


	if not drawn:
		Log.warning("The route of camera path %s was not drawn within %d ms, playing it anyway." % [waiting_key, _oa6a9ca82], "CameraPathPlayer")

	var key: String = waiting_key

	waiting_key = ""

	start(key)




func _o02f47b83(key: String) -> bool:
	var map: Map = game.get("map") as Map


	if map == null:
		return true

	for view in _oae4933e5(key):

		if not map._o2d27632e(view):
			return false

	return true





func _o5848bd71(key: String) -> void :

	if key == _od570325f:
		return

	_od570325f = key

	var held: Variant = game.get("map")


	if not is_instance_valid(held) or not held is Map:
		return

	var map: Map = held as Map

	var route: Rect2 = Rect2()

	for view in _oae4933e5(key):
		route = view if not route.has_area() else route.merge(view)

	map._o3aae01b5(route)





func _oae4933e5(key: String) -> Array[Rect2]:
	var views: Array[Rect2] = []
	var path_legs: Array = paths.get(key, [])
	var limits: Rect2 = _o2de57a29(key)

	for index in path_legs.size():
		var to: Dictionary = path_legs[index]
		var from: Dictionary = path_legs[maxi(index - 1, 0)]
		var size: Vector2 = get_viewport_rect().size / minf(_o11ae0101(from), _o11ae0101(to))
		var start_point: Vector2 = _obb874b47(from.point)
		var end_point: Vector2 = _obb874b47(to.point)
		var steps: int = maxi(ceili(start_point.distance_to(end_point) / (size.x * _o50c2791e)), 1)


		for step in range(steps if index == 0 else 1, steps + 1):
			views.append(_o28834d27(start_point.lerp(end_point, float(step) / steps), size, limits))

	return views




func _o11ae0101(leg: Dictionary) -> float:
	return leg.zoom if leg.zoom > 0.0 else _o10abb675()


func _o10abb675() -> float:
	var game_camera: Camera2D = game.get("camera") as Camera2D

	return game_camera.zoom.x if game_camera != null else 1.0




static func _obb874b47(point: Vector2) -> Vector2:
	return point * MapParser.tile_size + Vector2.ONE * (MapParser.tile_size / 2.0)




func _o2de57a29(key: String) -> Rect2:
	var bounds: Rect2i = StateHub.camera_path_bounds.get(key, Rect2i())

	return Rect2(Vector2(bounds.position * MapParser.tile_size), Vector2(bounds.size * MapParser.tile_size))







static func _o28834d27(centre: Vector2, size: Vector2, limits: Rect2) -> Rect2:
	var low: Vector2 = limits.position + size / 2.0
	var high: Vector2 = limits.end - size / 2.0
	var kept: Vector2 = centre.clamp(low, high.max(low)) if limits.has_area() else centre

	return Rect2(kept - size / 2.0, size)


func get_character() -> String:
	return character if not character.is_empty() else StateHub.player.username


func _o86cb2269() -> bool:
	var player: Node = game.get("player") as Node

	if player != null and player.has_method("has_been_in_combat") and player.has_been_in_combat():
		return true

	return game.has_method("has_combat_target") and game.has_combat_target()




func start(key: String) -> void :
	var game_camera: Camera2D = game.get("camera") as Camera2D

	_o34e5ed8f = _o10abb675()
	_odaffe3b4 = key
	_o7321f0a3 = 0.0
	fading_out = false
	skipped = false
	legs = _o65ab7a68(_o6db5272a(paths[key], game_camera))
	_o95d3337d = legs.back().time if not legs.is_empty() else 0.0

	_o5072304b()

	camera = Camera2D.new()
	camera.position_smoothing_enabled = false
	camera.set("override_snap_2d_transforms", true)

	add_child(camera)
	_oa757a5c5(key)
	_o5848bd71(key)

	apply(0.0)

	camera.make_current()

	var interface: CanvasLayer = game.get("interface") as CanvasLayer


	if interface != null:
		interface_was_visible = interface.visible or interface_held
		interface.visible = false

	_o84eb93d9()
	_o59751c31()
	_o8a223fd7(_o3908389a(key, "out") / 1000.0)

	fade_in(key)


	if black_held:
		get_transition().uncover(_of6aefe2d)

	StateHub.camera_path_started.emit(key)



func _o5072304b() -> void :
	var parent: Node = get_parent()


	if parent != null:
		parent.move_child(self, -1)




func _o0a240e54(key: String) -> bool:
	return not _oa1749d5a.has(key)






func _oa757a5c5(key: String) -> void :
	var bounds: Rect2 = _o2de57a29(key)


	if not bounds.has_area():
		return

	camera.limit_left = int(bounds.position.x)
	camera.limit_top = int(bounds.position.y)
	camera.limit_right = int(bounds.end.x)
	camera.limit_bottom = int(bounds.end.y)






static func _o6db5272a(path_legs: Array, game_camera: Camera2D) -> Array:


	if path_legs.is_empty() or path_legs[0].ms <= 0.0 or game_camera == null:
		return path_legs

	var here: Vector2 = game_camera.get_screen_center_position() / MapParser.tile_size - Vector2.ONE / 2.0

	return [{"point": here, "ms": 0.0, "zoom": 0.0}] + path_legs


func get_transition() -> Transition:
	return game.get("transition") as Transition


func _odb0341a5() -> Transition:
	var transition: Transition = get_transition()


	return transition if transition != null and not transition._o06894d28() else null





func _o3908389a(key: String, edge: String) -> float:
	return fades.get(key, {}).get(edge, 0.0)




func _o8a223fd7(seconds: float) -> void :
	var transition: Transition = get_transition()


	if transition != null:
		transition._o0f9e2182 = seconds




func fade_in(key: String) -> void :
	var transition: Transition = _odb0341a5()
	var msec: float = _o3908389a(key, "in")


	if transition == null or msec <= 0.0:
		return

	transition.cover(0.0)
	transition.uncover(msec / 1000.0)




func fade_out(seconds: float) -> void :
	fading_out = true

	_o8a223fd7(0.0)

	var transition: Transition = _odb0341a5()


	if transition != null:
		transition.cover(seconds)




static func _o65ab7a68(path_legs: Array) -> Array[Dictionary]:
	var timeline: Array[Dictionary] = []
	var time: float = 0.0

	for leg in path_legs:
		var timed: Dictionary = (leg as Dictionary).duplicate()

		time += timed.ms
		timed["time"] = time

		timeline.append(timed)

	return timeline





func _o67b2eaad(msec: float) -> Vector2:
	var leg_index: int = _o8594b84e(msec)
	var leg: Dictionary = legs[leg_index]


	if leg_index == 0 or leg.ms <= 0.0:
		return leg.point

	var from: Vector2 = legs[leg_index - 1].point
	var to: Vector2 = leg.point


	if from.is_equal_approx(to):
		return to

	var before: Variant = legs[leg_index - 2].point if leg_index >= 2 and not legs[leg_index - 2].point.is_equal_approx(from) else null
	var after: Variant = legs[leg_index + 1].point if leg_index + 1 < legs.size() and not legs[leg_index + 1].point.is_equal_approx(to) else null
	var segment: Dictionary = ShowcasePath._o9e1e553c(before, from, to, after, ShowcasePath._o4d388e55)

	return ShowcasePath._o24d17cb1(segment, (msec - (leg.time - leg.ms)) / leg.ms)




func _oa98cb086(msec: float) -> float:
	var leg_index: int = _o8594b84e(msec)
	var leg: Dictionary = legs[leg_index]
	var to: float = leg.zoom if leg.zoom > 0.0 else _o34e5ed8f


	if leg_index == 0 or leg.ms <= 0.0:
		return to

	var previous: Dictionary = legs[leg_index - 1]
	var from: float = previous.zoom if previous.zoom > 0.0 else _o34e5ed8f

	return lerpf(from, to, clampf((msec - (leg.time - leg.ms)) / leg.ms, 0.0, 1.0))




func _o8594b84e(msec: float) -> int:
	for index in legs.size():

		if msec <= legs[index].time:
			return index

	return legs.size() - 1




func _o8180ba5c(msec: float) -> float:

	if _o95d3337d <= 0.0:
		return 0.0

	var fraction: float = clampf(msec / _o95d3337d, 0.0, 1.0)

	return (1.0 - cos(fraction * PI)) / 2.0 * _o95d3337d




func apply(msec: float) -> void :
	var eased: float = _o8180ba5c(msec)
	var zoom: float = _oa98cb086(eased)

	camera.position = _obb874b47(_o67b2eaad(eased))
	camera.zoom = Vector2(zoom, zoom)





func finish() -> void :

	if _odaffe3b4.is_empty() or not is_instance_valid(game):
		return

	var key: String = _odaffe3b4
	var next: String = queued.pop_front() if not queued.is_empty() else ""
	var game_camera: Camera2D = game.get("camera") as Camera2D
	var interface: CanvasLayer = game.get("interface") as CanvasLayer

	_odaffe3b4 = ""

	_of709424e()
	_o8a223fd7(0.0)


	_o5848bd71(next)


	if game_camera != null:
		game_camera.make_current()
		game_camera.reset_smoothing()


	if _oce856335():
		get_transition().hold_cover()


	if interface != null and not next.is_empty():
		interface_held = true

	elif interface != null and _o6862f5e0():
		hold_interface()
	elif interface != null:
		interface.visible = interface_was_visible


	if is_instance_valid(camera):
		camera.queue_free()

	camera = null


	if not next.is_empty():
		start(next)

	StateHub.camera_path_ended.emit(key)



func _o6862f5e0() -> bool:
	var transition: Transition = get_transition()

	return transition != null and transition._o005e9a57()


func _oce856335() -> bool:
	var transition: Transition = get_transition()

	return transition != null and transition._offc6b028() and not transition.covered



func _o59751c31() -> void :
	var transition: Transition = get_transition()


	if transition != null and not transition.blacked_out.is_connected(finish):
		transition.blacked_out.connect(finish)


func _of709424e() -> void :
	var transition: Transition = get_transition()


	if transition != null and transition.blacked_out.is_connected(finish):
		transition.blacked_out.disconnect(finish)


func hold_interface() -> void :
	var transition: Transition = get_transition()

	interface_held = true


	if not transition.revealing.is_connected(_o1eb31540):
		transition.revealing.connect(_o1eb31540, CONNECT_ONE_SHOT)


func _o84eb93d9() -> void :
	var transition: Transition = get_transition()

	interface_held = false


	if transition != null and transition.revealing.is_connected(_o1eb31540):
		transition.revealing.disconnect(_o1eb31540)





func _o1eb31540(seconds: float) -> void :
	var wait: Tween = create_tween()

	wait.tween_interval(seconds * _oa1b7d577)
	wait.tween_callback(_o93920547)


func _o93920547() -> void :

	if not interface_held:
		return

	interface_held = false

	var interface: CanvasLayer = game.get("interface") as CanvasLayer


	if interface != null:
		interface.visible = interface_was_visible


func is_playing() -> bool:
	return not _odaffe3b4.is_empty()



func _o3c7ff08d() -> bool:

	if is_playing():
		return true

	return spent_press != null and Time.get_ticks_msec() - _ob20fb0ef < _o2133559b





static func is_holding(target_game: Node) -> bool:
	var path_player: CameraPathPlayer = target_game.get("camera_path") as CameraPathPlayer

	return path_player != null and path_player._o3c7ff08d()





static func _o33046004(event: InputEvent, press: InputEvent) -> bool:

	if event.is_pressed() or event.get_class() != press.get_class():
		return false


	if event is InputEventScreenTouch:
		return (event as InputEventScreenTouch).index == (press as InputEventScreenTouch).index

	return event.is_match(press, false)





static func _o46a4116b(target_game: Node) -> CameraPathPlayer:
	var path_player: CameraPathPlayer = target_game.get("camera_path") as CameraPathPlayer

	return path_player if path_player != null and path_player.is_playing() else null


func _od7317ae9() -> Rect2:

	if not is_instance_valid(camera):
		return Rect2()

	var size: Vector2 = camera.get_viewport_rect().size / camera.zoom
	var limits: Rect2 = Rect2(camera.limit_left, camera.limit_top, camera.limit_right - camera.limit_left, camera.limit_bottom - camera.limit_top)

	return _o28834d27(camera.global_position, size, limits)




func _o612f6ec2() -> void :
	var transition: Transition = get_transition()


	if transition == null or not transition.start_from_black or transition.revealed:
		return

	var gui: GUI = game.get("interface") as GUI


	if gui != null:
		gui._o46f5fd55(true)


	if not transition.revealing.is_connected(_o6dab78b0):
		transition.revealing.connect(_o6dab78b0, CONNECT_ONE_SHOT)








func _o8280e77b() -> bool:
	var transition: Transition = get_transition()


	if transition == null or transition._o06894d28():
		return false


	if is_playing() and _o3908389a(_odaffe3b4, "in") > 0.0:
		return true


	if stages.received and _o6cdeee09().is_empty():
		return false

	black_held = true
	_of4282eab = 0.0
	_o81c530c2 = 0.0

	transition.hold_cover()


	_o5848bd71(_o6cdeee09())

	var gui: GUI = game.get("interface") as GUI


	if gui != null:
		gui._o46f5fd55(true)


	if not transition.revealing.is_connected(_o6dab78b0):
		transition.revealing.connect(_o6dab78b0, CONNECT_ONE_SHOT)

	return true



func _o6cdeee09() -> String:
	for quest_key in stages._oef6fbbfe():
		var camera_field: Variant = stages._o6b9b2f68(quest_key, "camera", {})


		if not camera_field is Dictionary:
			continue

		var key: String = str(camera_field.get("enter", ""))


		if _o2f8e166f(key):
			return key

	return ""


func _obbaef501() -> bool:
	var gui: GUI = game.get("interface") as GUI

	return gui != null and _od57e2d13.any(gui.is_open)






func _oad1ea379(delta: float) -> void :

	if not black_held:
		return

	_of4282eab += delta
	_o81c530c2 = 0.0 if _obbaef501() else _o81c530c2 + delta


	if not waiting_key.is_empty():
		return


	if stages.received and _o6cdeee09().is_empty():
		get_transition().uncover(_of6aefe2d)

		return


	_o5848bd71(_o6cdeee09())


	if _o81c530c2 >= _o839c4b82 or _of4282eab >= _oecb7e6e0:
		Log.warning("No camera path came to open the held black after %.0fs, lifting it." % _of4282eab, "CameraPathPlayer")

		get_transition().uncover(Transition._o6afd11f9)







func _o6dab78b0(seconds: float) -> void :
	black_held = false

	var gui: GUI = game.get("interface") as GUI


	if gui == null:
		return

	gui._o46f5fd55(false)


	if is_playing():
		return

	interface_was_visible = gui.visible or interface_held
	interface_held = true
	gui.visible = false

	_o1eb31540(seconds)




func advance(delta: float) -> void :

	if _odaffe3b4.is_empty() or skipped:
		return

	_o7321f0a3 += delta * 1000.0

	var out_msec: float = _o3908389a(_odaffe3b4, "out")


	if out_msec > 0.0 and not fading_out and _o7321f0a3 >= _o95d3337d - out_msec:
		fade_out(maxf(_o95d3337d - _o7321f0a3, 0.0) / 1000.0)


	if _o7321f0a3 >= _o95d3337d:
		finish()
		return

	apply(_o7321f0a3)


func skip() -> void :

	if skipped:
		return

	var key: String = _odaffe3b4


	if _o3908389a(key, "out") <= 0.0:
		finish()

		return

	skipped = true


	fade_out(_of86cc1b2)

	await get_tree().create_timer(_of86cc1b2).timeout


	if _odaffe3b4 == key:
		finish()





func _o568bd2e6(event: InputEvent) -> bool:
	if event is InputEventMouseButton or event is InputEventScreenTouch:
		return true

	for action: String in _o424bff8f:
		if event.is_action(action):
			return true

	return false




func _input(event: InputEvent) -> void :

	if spent_press != null and _o33046004(event, spent_press):
		spent_press = null


	if _odaffe3b4.is_empty():
		return

	var pressed: bool = (event is InputEventKey or event is InputEventMouseButton or event is InputEventScreenTouch or event is InputEventJoypadButton) and event.is_pressed()



	if not pressed or (event is InputEventScreenTouch and (event as InputEventScreenTouch).long_press):
		return

	get_viewport().set_input_as_handled()

	spent_press = event
	_ob20fb0ef = Time.get_ticks_msec()


	if _o568bd2e6(event) or not _o0a240e54(_odaffe3b4):
		return

	skip()


func _exit_tree() -> void :
	if StateHub.camera_path_requested.is_connected(play):
		StateHub.camera_path_requested.disconnect(play)

	if StateHub.camera_path_ended.is_connected(CameraHandler._ob7e15d1e):
		StateHub.camera_path_ended.disconnect(CameraHandler._ob7e15d1e)


	queued.clear()
	waiting_key = ""

	finish()


func _process(delta: float) -> void :
	advance(delta)
	_of688f76f()
	_oad1ea379(delta)
