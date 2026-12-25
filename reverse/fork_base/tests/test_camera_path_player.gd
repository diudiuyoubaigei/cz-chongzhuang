extends GutTest









var game: GameBase
var path_player: CameraPathPlayer






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const CHARACTER: String = "tester"


const _o1262ea26: PackedScene = preload("res://scenes/transition.tscn")






func _o7594f807() -> void :
	CameraPathPlayer._o492dc419.clear()

	game = Fakes._ofd77f1e3(self, Vector2i(1573, 114))
	(game.get("camera") as Camera2D).make_current()

	path_player = make_player()


func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()

	CameraPathPlayer._o492dc419.clear()
	StateHub.camera_path_bounds.clear()


func make_player() -> CameraPathPlayer:
	var made: CameraPathPlayer = CameraPathPlayer.new()
	var raw: Dictionary = Utils.parse_file(Fakes._ob4e76982)

	made.game = game
	made.paths = CameraPathPlayer._o6d266805(raw)
	made.fades = CameraPathPlayer._o933c522a(raw)
	made.character = CHARACTER
	made.set_process(false)

	game.add_child(made)

	return made


func _o98c60a49() -> void :
	assert_eq(path_player.paths.keys().size(), 2, "arrival and departure")
	assert_eq(path_player.paths.gullhaven_arrival.size(), 2, "from the ship at sea to the deck")
	assert_eq(path_player.fades, {"gullhaven_arrival": {"in": 1500.0, "out": 0.0}, "gullhaven_departure": {"in": 0.0, "out": 1800.0}}, "the arrival fades in, the departure out")

	var read: Dictionary = CameraPathPlayer._o6d266805({"empty": {"legs": []}, "bad": 5, "partial": {"legs": [{"x": 1}, {"x": 2, "y": 3, "ms": 100, "zoom": 2}]}})

	assert_eq(read.keys(), ["partial"], "only the path with a whole leg")
	assert_eq(read.partial[0].point, Vector2(2, 3))
	assert_eq(read.partial[0].zoom, 2.0)


func _oae2f31ea() -> void :
	assert_true(path_player.play("gullhaven_arrival"), "it plays")
	assert_eq(path_player._o95d3337d, 9000.0, "nine seconds")

	assert_eq(path_player._o67b2eaad(0.0), Vector2(1549, 114), "it starts on the ship at sea")
	assert_eq(path_player._o67b2eaad(9000.0), Vector2(1573, 114), "it ends on the deck")

	var previous: Vector2 = path_player._o67b2eaad(0.0)
	var longest: float = 0.0

	for step in range(50, 9001, 50):
		var point: Vector2 = path_player._o67b2eaad(float(step))

		longest = maxf(longest, previous.distance_to(point))
		previous = point

	assert_lt(longest, 8.0, "no jump between frames, in tiles per 50 ms")



func _o8478ff22() -> void :
	var tile: int = MapParser.tile_size

	StateHub.camera_path_bounds["gullhaven_departure"] = Rect2i(1462, 72, 122, 61)
	path_player.play("gullhaven_departure")

	assert_eq(path_player.camera.limit_left, 1462 * tile, "the west edge is the painted sea's")
	assert_eq(path_player.camera.limit_top, 72 * tile)
	assert_eq(path_player.camera.limit_right, (1462 + 122) * tile)
	assert_eq(path_player.camera.limit_bottom, (72 + 61) * tile)

	path_player.advance(4.9)

	assert_gte(path_player._od7317ae9().position.x, 1462.0 * tile, "the view never shows past the painted edge")


func _o38f51b99() -> void :
	path_player.play("gullhaven_departure")

	var plain: Camera2D = Camera2D.new()

	assert_eq(path_player.camera.limit_left, plain.limit_left, "the camera keeps its default limits")

	plain.free()


func _o1d96231b() -> void :
	path_player.play("gullhaven_arrival")

	assert_eq(path_player._o8180ba5c(0.0), 0.0)
	assert_almost_eq(path_player._o8180ba5c(9000.0), 9000.0, 0.01)
	assert_lt(path_player._o8180ba5c(300.0), 300.0, "slow off the mark")
	assert_gt(path_player._o8180ba5c(8700.0), 8700.0, "slow into the end")


func _o9e588f33() -> void :
	var game_camera: Camera2D = game.get("camera")
	var interface: CanvasLayer = game.get("interface")

	watch_signals(StateHub)

	path_player.play("gullhaven_departure")

	assert_true(path_player.camera.is_current(), "its camera has the screen")
	assert_false(interface.visible, "the HUD is hidden")
	assert_true(path_player.camera.get("override_snap_2d_transforms") != false, "never snapped to whole pixels")

	path_player.advance(4.9)

	assert_true(path_player.is_playing(), "still playing just before the end")

	path_player.advance(0.2)

	assert_false(path_player.is_playing(), "done")
	assert_true(game_camera.is_current(), "the game camera has the screen back")
	assert_true(interface.visible, "the HUD is back")
	assert_signal_emitted_with_parameters(StateHub, "camera_path_ended", ["gullhaven_departure"])


func _o9b9d8f33() -> void :
	path_player.play("gullhaven_arrival")

	var key: InputEventKey = InputEventKey.new()

	key.keycode = KEY_W
	key.pressed = true

	path_player._input(key)

	assert_false(path_player.is_playing(), "skipped")
	assert_true((game.get("interface") as CanvasLayer).visible, "the HUD is back")

	var release: InputEventKey = InputEventKey.new()

	path_player.play("gullhaven_departure")
	path_player._input(release)

	assert_true(path_player.is_playing(), "a release alone does not skip")




func _oc2cbf840() -> void :
	game.set("camera_path", path_player)
	path_player.play("gullhaven_arrival")

	assert_true(CameraPathPlayer.is_holding(game), "a playing path holds the input")

	path_player._input(_o89ba9c00(KEY_I, true))

	assert_false(path_player.is_playing(), "the press skipped the path")
	assert_true(CameraPathPlayer.is_holding(game), "and is still held, so the bag does not open on it")

	path_player._input(_o89ba9c00(KEY_W, false))

	assert_true(CameraPathPlayer.is_holding(game), "another key let go does not free it")

	path_player._input(_o89ba9c00(KEY_I, false))

	assert_false(CameraPathPlayer.is_holding(game), "let go, the input is the player's again")

	path_player.play("gullhaven_departure")

	var click: InputEventMouseButton = InputEventMouseButton.new()

	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true

	path_player._input(click)
	path_player.finish()

	assert_true(CameraPathPlayer.is_holding(game), "a click spent on a path is held past its end too")

	path_player._ob20fb0ef -= CameraPathPlayer._o2133559b

	assert_false(CameraPathPlayer.is_holding(game), "a release that never comes frees it after a while")





func _o89ba9c00(keycode: Key, pressed: bool) -> InputEventKey:
	var key: InputEventKey = InputEventKey.new()

	key.keycode = keycode
	key.pressed = pressed

	return key


func _o4b153ec4() -> void :
	assert_true(path_player.play("gullhaven_arrival"))

	path_player.finish()

	assert_false(path_player.play("gullhaven_arrival"), "not twice")

	path_player.free()
	path_player = make_player()

	assert_false(path_player.play("gullhaven_arrival"), "not after a reconnect")

	path_player.character = "someone else"

	assert_true(path_player.play("gullhaven_arrival"), "another character sees it")


func _o6fe3c5e2() -> void :
	(game.get("player") as Fakes.FakeWalker).fighting = true

	assert_false(path_player.play("gullhaven_arrival"), "not in a fight")

	(game.get("player") as Fakes.FakeWalker).fighting = false

	assert_false(path_player.play("gullhaven_arrival"), "and not owed later")
	assert_false(path_player.play("no_such_path"), "unknown")


func _ofa48145a() -> void :
	StateHub.camera_path_requested.emit("gullhaven_departure")

	assert_true(path_player.is_playing())
	assert_eq(path_player._odaffe3b4, "gullhaven_departure")


func _ocae86da9() -> void :
	var game_camera: Camera2D = game.get("camera")

	game_camera.position = Fakes.point(Vector2i(1515, 111))
	game_camera.force_update_scroll()

	path_player.play("gullhaven_departure")

	assert_eq(path_player.legs.size(), 3, "the screen, then the path")
	assert_almost_eq(path_player._o67b2eaad(0.0), Vector2(1515, 111), Vector2(0.6, 0.6), "it sets off from the screen")
	assert_eq(path_player._o67b2eaad(5000.0), Vector2(1478, 114), "and follows the ferry out")
	assert_eq(path_player._o95d3337d, 5000.0, "in the time the server holds the teleport")


func _oebfb6f8b() -> void :
	var transition: Transition = _o3e75a8ab()

	path_player.play("gullhaven_arrival")

	assert_true(transition.colour_rect.visible, "the screen is covered")
	assert_eq(transition.colour_rect.color.a, 1.0, "black at the start")
	assert_false(transition.covered, "not held: it lifts by itself")

	await wait_seconds(1.7)

	assert_false(transition.colour_rect.visible, "clear once the fade is over")




func _ob03f78dd() -> void :
	var transition: Transition = _o3e75a8ab()
	var interface: CanvasLayer = game.get("interface")

	path_player.play("gullhaven_departure")
	path_player.advance(3.0)

	assert_false(transition.covered, "clear while the ferry sets off")

	path_player.advance(0.3)

	assert_true(transition.covered, "going dark over the last stretch")

	path_player.advance(2.0)

	assert_false(path_player.is_playing(), "the path is over")
	assert_false(interface.visible, "the HUD stays hidden in the dark")


	await wait_seconds(1.8)

	assert_eq(transition.colour_rect.color.a, 1.0, "held black")
	assert_false(interface.visible, "still hidden while it is held black")

	watch_signals(transition)

	transition.start(true, true, true, 1)

	assert_eq(transition.colour_rect.color.a, 1.0, "the teleport does not lighten it")

	await wait_frames(2)

	assert_signal_emitted(transition, "blacked_out", "dark at once, so the teleport goes ahead")
	assert_false(interface.visible, "and hidden through the teleport")

	transition.start(false, true)

	assert_eq(transition.animation.current_animation, "transition_to_alpha", "the slow fade in at the destination")
	assert_signal_emitted(transition, "revealing", "the screen starts coming back")
	assert_false(interface.visible, "the HUD waits for the world to show through")

	await wait_seconds(Transition._o6afd11f9 * CameraPathPlayer._oa1b7d577 + 0.1)

	assert_true(interface.visible, "then the HUD is back")




func _oeaf09e11() -> void :
	var transition: Transition = _o3e75a8ab()
	var interface: CanvasLayer = game.get("interface")
	var game_camera: Camera2D = game.get("camera")


	path_player.set_process(false)
	path_player.play("gullhaven_departure")
	path_player.advance(2.0)

	transition.start(true, true, true, 1)

	assert_true(path_player.is_playing(), "the path plays on while the screen goes dark")

	await wait_seconds(0.5)

	assert_true(path_player.is_playing(), "still sailing half a second in")
	assert_between(transition.colour_rect.color.a, 0.1, 0.6, "fading at the path's pace, not the teleport's short one")

	await wait_seconds(1.5)

	assert_false(path_player.is_playing(), "the path ended in the teleport's dark")
	assert_true(game_camera.is_current(), "the game camera has the screen, behind the black")
	assert_eq(transition.colour_rect.color.a, 1.0, "still black")
	assert_false(interface.visible, "the HUD is held through the dark")

	path_player.advance(5.0)

	assert_false(interface.visible, "the path's clock running out later gives nothing back")

	watch_signals(transition)
	transition.start(false, true)

	assert_eq(transition.animation.current_animation, "transition_to_alpha", "the destination opens slowly")
	assert_false(interface.visible, "the HUD waits for the world to show through")

	await wait_seconds(Transition._o6afd11f9 * CameraPathPlayer._oa1b7d577 + 0.1)

	assert_true(interface.visible, "then the HUD is back")



func _o02347224() -> void :
	var transition: Transition = _o3e75a8ab()

	path_player.set_process(false)
	path_player.play("gullhaven_departure")
	path_player.advance(3.5)

	watch_signals(transition)
	transition.start(true, true, true, 1)

	assert_lt(transition.colour_rect.color.a, 1.0, "not cut to black")
	assert_signal_not_emitted(transition, "blacked_out", "the teleport waits for the fade")

	await wait_seconds(1.6)

	assert_signal_emitted(transition, "blacked_out", "dark once the fade is over")
	assert_eq(transition.colour_rect.color.a, 1.0)
	assert_false(path_player.is_playing(), "and the path ended in it")



func _o0d83d6ea() -> void :
	var transition: Transition = _o3e75a8ab()

	transition.start(false, true)

	await wait_seconds(0.5)

	assert_false(transition.colour_rect.visible, "clear after the earlier fade in")

	path_player.set_process(false)
	path_player.play("gullhaven_departure")
	path_player.advance(3.3)

	await wait_seconds(0.3)

	assert_true(transition.covered, "going dark over the last stretch")
	assert_between(transition.colour_rect.color.a, 0.05, 0.6, "part way to black, not cut to it")


func _o3b775f47() -> void :
	var transition: Transition = _o3e75a8ab()
	var key: InputEventKey = InputEventKey.new()

	key.keycode = KEY_W
	key.pressed = true

	path_player.play("gullhaven_departure")
	path_player._input(key)

	assert_true(path_player.is_playing(), "still on screen while it goes dark")
	assert_true(transition.covered, "going dark")

	await wait_seconds(0.5)

	assert_false(path_player.is_playing(), "handed back under the dark")
	assert_eq(transition.colour_rect.color.a, 1.0, "black")
	assert_false((game.get("interface") as CanvasLayer).visible, "the HUD held for the fade in")



func _o9ef48d28() -> void :
	var transition: Transition = give_opening()

	path_player.stages = _od32b99a6(true)

	assert_true(path_player._o8280e77b(), "held")
	assert_true(transition.covered, "the black is held")
	assert_eq(transition.colour_rect.color.a, 1.0, "and black")

	path_player._oad1ea379(CameraPathPlayer._o839c4b82 / 2.0)

	assert_true(path_player.black_held, "still waiting for the path")

	path_player.play("gullhaven_arrival")

	assert_false(path_player.black_held, "the path took the screen")
	assert_false(transition.covered, "its fade lifts the black")

	await wait_seconds(1.7)

	assert_false(transition.colour_rect.visible, "clear once its fade is over")



func _odd36b309() -> void :
	var transition: Transition = give_opening()

	path_player.stages = _od32b99a6(true)
	CameraPathPlayer._o492dc419[CHARACTER + ":gullhaven_arrival"] = true

	assert_false(path_player._o8280e77b(), "played already")

	CameraPathPlayer._o492dc419.clear()
	Fakes._o5ee0127f(path_player.stages, 1)

	assert_false(path_player._o8280e77b(), "a stage with no path")

	path_player.stages.fold({"key": "tutorial", "finished": true})

	assert_false(path_player._o8280e77b(), "the tutorial is done")

	path_player.stages = _od32b99a6(true)


	transition.completed = false

	assert_false(path_player._o8280e77b(), "a teleport cycle is never held")
	assert_false(path_player.black_held, "nothing held")


func _oe8899d7f() -> void :
	var transition: Transition = give_opening()

	path_player.stages = _od32b99a6(false)
	Fakes._o5ee0127f(path_player.stages, 1)

	assert_true(path_player._o8280e77b(), "held until the quests say")

	path_player._oad1ea379(0.1)

	assert_true(path_player.black_held, "still waiting")

	path_player.stages.received = true
	path_player._oad1ea379(0.1)

	assert_false(path_player.black_held, "let go")
	assert_false(transition.covered, "lifting")


func _ob433edc2() -> void :
	var transition: Transition = give_opening()

	path_player.stages = _od32b99a6(true)
	path_player._o8280e77b()
	path_player._oad1ea379(CameraPathPlayer._o839c4b82 + 0.1)

	assert_false(path_player.black_held, "let go")
	assert_false(transition.covered, "lifting")
	assert_gt(CameraPathPlayer._oecb7e6e0, 300.0, "the ceiling is past the server's 300 s hold")


func give_opening() -> Transition:
	var transition: Transition = _o3e75a8ab()

	transition.colour_rect.color = Color(0, 0, 0, 1)
	transition.colour_rect.show()

	return transition



func _o771e11e1() -> void :
	var interface: CanvasLayer = game.get("interface")
	var game_camera: Camera2D = game.get("camera")
	var told: Array[String] = []
	var started: Callable = func(key: String) -> void : told.append("started " + key)
	var ended: Callable = func(key: String) -> void : told.append("ended " + key)

	path_player.play("gullhaven_departure")

	StateHub.camera_path_started.connect(started)
	StateHub.camera_path_ended.connect(ended)
	watch_signals(interface)

	assert_true(path_player.play("gullhaven_arrival"), "taken, not refused")
	assert_eq(path_player._odaffe3b4, "gullhaven_departure", "the departure keeps the screen")

	path_player.advance(5.1)

	assert_eq(path_player._odaffe3b4, "gullhaven_arrival", "the arrival took the screen as the departure ended")
	assert_true(path_player.camera.is_current(), "with its own camera")
	assert_false(interface.visible, "the HUD still hidden")
	assert_signal_not_emitted(interface, "visibility_changed", "and never shown between the two")
	assert_eq(told, ["started gullhaven_arrival", "ended gullhaven_departure"] as Array[String], "started before the departure's end is told")
	assert_false(path_player.play("gullhaven_arrival"), "and not queued again")

	path_player.advance(10.0)

	StateHub.camera_path_started.disconnect(started)
	StateHub.camera_path_ended.disconnect(ended)

	assert_false(path_player.is_playing(), "done")
	assert_true(game_camera.is_current(), "the game camera has the screen back")
	assert_true(interface.visible, "the HUD is back at the arrival's end")




func _o41b5a273() -> void :
	var transition: Transition = _o3e75a8ab()
	var interface: CanvasLayer = game.get("interface")

	path_player.set_process(false)
	path_player.play("gullhaven_departure")
	path_player.advance(2.0)

	transition.start(true, true, true, 1)

	path_player.play("gullhaven_arrival")

	assert_eq(path_player._odaffe3b4, "gullhaven_departure", "the departure sails on into the dark")

	await wait_seconds(2.0)

	assert_eq(path_player._odaffe3b4, "gullhaven_arrival", "the arrival took over in the teleport's dark")
	assert_eq(transition.colour_rect.color.a, 1.0, "still black, its own fade in left to the reveal")
	assert_false(interface.visible, "the HUD hidden")

	transition.start(false, true)

	await wait_seconds(Transition._o6afd11f9 * CameraPathPlayer._oa1b7d577 + 0.1)

	assert_true(path_player.is_playing(), "the arrival plays on as the screen comes back")
	assert_false(interface.visible, "the HUD waits for it")

	path_player.advance(10.0)

	assert_false(path_player.is_playing(), "the arrival done")
	assert_true(interface.visible, "the HUD is back")


func _o73330469() -> void :
	path_player.play("gullhaven_departure")
	path_player.play("gullhaven_arrival")

	game.remove_child(path_player)

	assert_false(path_player.is_playing(), "ended")
	assert_true(path_player.queued.is_empty(), "and nothing left to start")

	path_player.free()



func _o398757b0() -> void :
	var transition: Transition = give_opening()
	var map: Map = _od632f2ee()

	path_player.stages = _od32b99a6(true)
	path_player._o8280e77b()

	assert_eq(path_player._od570325f, "gullhaven_arrival", "the map keeps the arrival's route behind the black")
	assert_true(map._oeeedee9e.has_area(), "as a view on the region grid")
	assert_true(path_player._o7291e99a("gullhaven_arrival"), "a ship sailing with it waits too")

	assert_true(path_player.play("gullhaven_arrival"), "taken")
	assert_false(path_player.is_playing(), "but not played over an undrawn route")
	assert_true(transition.covered, "the black stays up")

	path_player._of688f76f()
	path_player._oad1ea379(CameraPathPlayer._o839c4b82 + 0.1)

	assert_false(path_player.is_playing(), "still drawing")
	assert_true(path_player.black_held, "and the black is not given up meanwhile")

	_o2f5d1116(map, "gullhaven_arrival")
	path_player._of688f76f()

	assert_eq(path_player._odaffe3b4, "gullhaven_arrival", "it plays once the route is drawn")
	assert_false(transition.covered, "opening from the black")

	path_player.advance(10.0)

	assert_eq(path_player._od570325f, "", "the route is let go at its end")
	assert_false(map._oeeedee9e.has_area())

	map.free()


func _o48659a94() -> void :
	give_opening()

	var map: Map = _od632f2ee()

	path_player.stages = _od32b99a6(true)
	path_player._o8280e77b()
	path_player.play("gullhaven_arrival")

	assert_false(path_player.is_playing(), "waiting")

	path_player._od5de9e46 = Time.get_ticks_msec() - 1
	path_player._of688f76f()

	assert_eq(path_player._odaffe3b4, "gullhaven_arrival", "played regardless")

	map.free()


func _o8b50eba8() -> void :
	give_opening()

	var map: Map = _od632f2ee()

	path_player.stages = _od32b99a6(true)
	path_player._o8280e77b()
	_o2f5d1116(map, "gullhaven_arrival")

	assert_false(path_player._o7291e99a("gullhaven_arrival"), "drawn already")
	assert_true(path_player.play("gullhaven_arrival"))
	assert_true(path_player.is_playing(), "it plays at once")

	path_player.advance(10.0)

	assert_false(path_player.black_held, "the black is gone")
	assert_false(path_player._o02f47b83("gullhaven_departure"), "the departure's route is not drawn")
	assert_true(path_player.play("gullhaven_departure"))
	assert_true(path_player.is_playing(), "yet over the open screen it plays at once")

	map.free()



func _o49125ff9() -> void :
	var tile: int = MapParser.tile_size
	var views: Array[Rect2] = path_player._oae4933e5("gullhaven_arrival")
	var size: Vector2 = path_player.get_viewport_rect().size / path_player._o10abb675()

	assert_eq(views.front().get_center(), CameraPathPlayer._obb874b47(Vector2(1549, 114)), "from the ship at sea")
	assert_eq(views.back().get_center(), CameraPathPlayer._obb874b47(Vector2(1573, 114)), "to the deck")
	assert_eq(views[0].size, size, "a screen at the game camera's zoom")

	for index in range(1, views.size()):
		assert_lte(views[index - 1].get_center().distance_to(views[index].get_center()), size.x * CameraPathPlayer._o50c2791e, "no gap between views")

	StateHub.camera_path_bounds["gullhaven_arrival"] = Rect2i(1545, 100, 60, 30)

	var kept: Rect2 = path_player._oae4933e5("gullhaven_arrival")[0]

	assert_gte(kept.position.x, 1545.0 * tile, "kept inside the bounds")


func _od632f2ee() -> Map:
	var map: Map = Map.new()

	path_player.game = RouteGame.make(game, map)

	return map





func _o2f5d1116(map: Map, key: String) -> void :
	for view in path_player._oae4933e5(key):
		var centre: Vector2i = Vector2i((view.get_center() / MapParser.tile_size).floor())

		for region in MapParser._oede3b1a5(MapParser._o13d780bb(centre)):

			if not map.regions_loaded.has(region):
				map.regions_loaded.append(region)




func _od32b99a6(received: bool) -> QuestStageData:
	var stages: QuestStageData = Fakes._od32b99a6(-1)

	stages.definitions.tutorial.stages[0]["camera"] = {"enter": "gullhaven_arrival"}
	stages.received = received

	Fakes._o5ee0127f(stages, 0)

	return stages


func _o3e75a8ab() -> Transition:
	var transition: Transition = _o1262ea26.instantiate() as Transition

	game.add_child(transition)
	game.set("transition", transition)

	return transition






class RouteGame extends GameBase:

	var camera: Camera2D
	var interface: CanvasLayer
	var transition: Transition
	var map: Map





	static func make(fake: GameBase, route_map: Map) -> RouteGame:
		var made: RouteGame = RouteGame.new()

		made.camera = fake.get("camera")
		made.interface = fake.get("interface")
		made.transition = fake.get("transition")
		made.map = route_map

		fake.add_child(made)

		return made
