extends GutTest










var game: GameBase
var stages: QuestStageData
var controller: AmbientController


var saved_level: Variant
var _o6073e869: Variant






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const HOME: Vector2i = Vector2i(200, 200)






func _o7594f807() -> void :
	saved_level = Modules.GameSettings.get("ambient_life")
	_o6073e869 = Modules.GameSettings.get("particles")

	Modules.GameSettings.ambient_life = AmbientController.Level.FULL
	Modules.GameSettings.particles = true


func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()

	Modules.GameSettings.ambient_life = saved_level
	Modules.GameSettings.particles = _o6073e869





func build(raw: Dictionary, stage: int = -1) -> void :
	game = Fakes._ofd77f1e3(self, HOME)
	stages = Fakes._od32b99a6(stage)
	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary(raw), stages, PlayerState.new())
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)

	refresh()


func refresh() -> void :
	controller.step(AmbientController._o1b2defa3)







func area(kind: String, centre: Vector2i, count: int, time: String = "both") -> Dictionary:
	return {"kind": kind, "x": centre.x - 4, "y": centre.y - 3, "width": 8, "height": 6, "count": count, "time": time}


func _o4228101f() -> Array[AmbientCreature]:
	var live: Array[AmbientCreature] = []

	for entry in controller.areas:
		for creature in entry.creatures:
			live.append(creature)

	return live


func _oe0524612() -> void :
	build({"creatures": [area("crab", HOME, 30)]})

	var shown: int = _o4228101f().filter( func(creature: AmbientCreature) -> bool: return creature.visible).size()

	assert_eq(_o4228101f().size(), 30, "all thirty exist")
	assert_eq(shown, AmbientController._obb19cae8, "twelve show")
	assert_eq(controller._o09baf1d2, AmbientController._obb19cae8)


func _o2a69b23f() -> void :
	var near: Vector2i = HOME + Vector2i(21, 0)
	var far: Vector2i = HOME + Vector2i(60, 0)

	build({"creatures": [area("hen", near, 2), area("hen", far, 2)]})

	var near_hens: Array = controller.areas[0].creatures

	assert_eq(near_hens.size(), 2, "the area half a screen off spawns")
	assert_eq(controller.areas[1].creatures.size(), 0, "the far one does not")
	assert_false((near_hens[0] as AmbientCreature).processing, "off screen, it is paused")

	var before: Vector2 = (near_hens[0] as AmbientCreature).position

	for index in 40:
		controller.step(0.1)

	assert_eq((near_hens[0] as AmbientCreature).position, before, "and it has not moved")


func _o5d6edcc3() -> void :
	build({"creatures": [area("crab", HOME, 3)]})

	assert_eq(controller.areas[0].creatures.size(), 3)

	controller._of78400c8 = Fakes._o0cb082c0(HOME + Vector2i(80, 0))

	refresh()

	assert_eq(controller.areas[0].creatures.size(), 0, "freed once far behind")


func _ob5ae635c() -> void :
	build({"creatures": [area("crab", HOME, 4), area("hen", HOME + Vector2i(0, 4), 1)]})

	assert_eq(controller.areas[0].creatures.size(), 4, "full: all four")

	Modules.GameSettings.ambient_life = AmbientController.Level.REDUCED

	refresh()

	assert_eq(controller.areas[0].creatures.size(), 2, "reduced: half")
	assert_eq(controller.areas[1].creatures.size(), 1, "reduced: a single one stays")

	Modules.GameSettings.ambient_life = AmbientController.Level.OFF

	refresh()

	assert_eq(_o4228101f().size(), 0, "off: none")


func _o1277144f() -> void :
	build({"creatures": [area("butterfly", HOME, 2, "day"), area("firefly", HOME, 2, "night")]})

	assert_eq(controller.areas[0].creatures.size(), 2, "butterflies by day")
	assert_eq(controller.areas[1].creatures.size(), 0, "no fireflies")

	controller._o30e3e82d = Modules.DiurnalCycles.Night

	refresh()

	assert_eq(controller.areas[0].creatures.size(), 0, "no butterflies at night")
	assert_eq(controller.areas[1].creatures.size(), 2, "fireflies")
	assert_true(controller.areas[1].creatures[0] is Drifter and controller.areas[1].creatures[0].firefly, "drawn as fireflies")


func _o5a664d7b() -> void :
	build({"creatures": [area("firefly", HOME, 6, "night")]})

	controller._o30e3e82d = Modules.DiurnalCycles.Night

	refresh()

	assert_eq(controller._o849b5c51.size(), AmbientController._offab5131, "three carry a light")

	controller._o30e3e82d = Modules.DiurnalCycles.Day

	refresh()

	assert_eq(controller._o849b5c51.size(), 0, "given back at day")


func _oc7fecc6c() -> void :
	var emitters: Array = []

	for index in 10:
		emitters.append({"kind": "smoke", "x": HOME.x - 5 + index, "y": HOME.y})

	build({"emitters": emitters})

	var running: int = 0

	for id in controller.emitters:
		if (controller.emitters[id] as AmbientEmitter).emitting:
			running += 1

	assert_eq(controller.emitters.size(), 10, "all ten are built")
	assert_eq(running, AmbientController._o498a66cf, "six run")


func _o7c0021f1() -> void :
	build({"emitters": [{"kind": "embers", "x": HOME.x, "y": HOME.y, "quest": "tutorial", "stage": "camp_eat"}]}, 5)

	var embers: AmbientEmitter = controller.emitters[0]

	assert_false(embers.emitting, "before camp_eat, dark")

	Fakes._o5ee0127f(stages, 6)
	refresh()

	assert_true(embers.emitting, "at camp_eat, running")

	Fakes._o5ee0127f(stages, 8)
	refresh()

	assert_true(embers.emitting, "after it, still running")

	stages.fold({"key": "tutorial", "finished": true})
	refresh()

	assert_true(embers.emitting, "the quest done, still running")


func _o96dadb0b() -> void :
	build({"emitters": [{"kind": "smoke", "x": HOME.x, "y": HOME.y}]})

	assert_true((controller.emitters[0] as AmbientEmitter).emitting, "full: smoke")

	Modules.GameSettings.ambient_life = AmbientController.Level.REDUCED

	refresh()

	assert_false((controller.emitters[0] as AmbientEmitter).emitting, "reduced: none")

	Modules.GameSettings.ambient_life = AmbientController.Level.FULL
	Modules.GameSettings.particles = false

	refresh()

	assert_false((controller.emitters[0] as AmbientEmitter).emitting, "particles off: none")


func _o5668f81c() -> void :
	build({"lights": [{"x": HOME.x, "y": HOME.y, "colour": "rgba(217, 227, 179, 0.8)", "distance": 160, "flickerSpeed": 40, "quest": "tutorial", "stage": "dash", "time": "night"}]}, 0)

	var lights: Lights = game.get("lights")
	var name_key: String = AmbientController._o4d2d8db4 + "0"

	controller._o30e3e82d = Modules.DiurnalCycles.Night

	refresh()

	assert_false(lights.has_node(name_key), "before its stage, dark")

	Fakes._o5ee0127f(stages, 1)
	refresh()

	assert_true(lights.has_node(name_key), "at its stage, at night, lit")

	controller._o30e3e82d = Modules.DiurnalCycles.Day

	refresh()
	await wait_physics_frames(1)

	assert_false(lights.has_node(name_key), "out by day")

	controller._o30e3e82d = Modules.DiurnalCycles.Dusk

	refresh()

	assert_true(lights.has_node(name_key), "on again at dusk")

	controller._of78400c8 = Fakes._o0cb082c0(HOME + Vector2i(80, 0))

	refresh()
	await wait_physics_frames(1)

	assert_false(lights.has_node(name_key), "out once the player is far")


func _oa6abca53() -> void :
	build({"emitters": [{"kind": "spray", "x": HOME.x, "y": HOME.y, "rhythm": "on_dash"}]})

	var spray: AmbientEmitter = controller.emitters[0]
	var other: Node2D = (game as Fakes.FakeGame)._o65875b3c("other", HOME + Vector2i(2, 0))

	assert_false(spray.emitting, "quiet until a dash")

	controller._o7fb255fe._o860fd76d(other, HOME, HOME + Vector2i(3, 0))

	assert_false(spray.emitting, "not for someone else")

	controller._o7fb255fe._o860fd76d(game.get("player"), HOME, HOME + Vector2i(3, 0))

	assert_true(spray.emitting, "bursts on the local dash")



func _oa073a332() -> void :
	build({"emitters": [
		{"kind": "spray", "x": HOME.x, "y": HOME.y, "rhythm": "on_dash"}, 
		{"kind": "smoke", "x": HOME.x + 400, "y": HOME.y}
	]})

	assert_eq(controller.data.emitters.map( func(entry: Dictionary) -> int: return entry.id), [0, 1], "numbered in file order")
	assert_true(controller.emitters.has(0), "the spray in the active area is built")
	assert_false(controller.emitters.has(1), "the far smoke is not")

	controller._o7fb255fe._o860fd76d(game.get("player"), HOME, HOME + Vector2i(3, 0))

	assert_true((controller.emitters[0] as AmbientEmitter).emitting, "the dash bursts the spray")


func _o416780ac() -> void :
	build({"emitters": [{"kind": "sparks", "x": HOME.x, "y": HOME.y, "rhythm": "demo:garrow_hammer"}]})

	var sparks: AmbientEmitter = controller.emitters[0]

	controller.demo_struck.emit("tutorialbrask")

	assert_false(sparks.emitting, "not for another NPC")

	controller.demo_struck.emit("tutorialgarrow")

	assert_true(sparks.emitting, "for Garrow")


func _of0787c35() -> void :
	game = Fakes._ofd77f1e3(self, HOME)
	stages = Fakes._od32b99a6(-1)
	stages.definitions.tutorial.stages[0]["bubbles"] = [{"target": [HOME.x + 3, HOME.y], "icons": ["action:cook"]}]
	stages.definitions.tutorial.stages[0]["lead"] = {"x": HOME.x - 6, "y": HOME.y}
	Fakes._o5ee0127f(stages, 0)

	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary({}), stages, PlayerState.new())
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)
	refresh()

	assert_false(controller._o72bbca5d(Fakes.point(HOME + Vector2i(3, 1))), "beside the bubble")
	assert_false(controller._o72bbca5d(Fakes.point(HOME + Vector2i(-6, 2))), "beside the lead")
	assert_true(controller._o72bbca5d(Fakes.point(HOME + Vector2i(0, 8))), "away from both")
