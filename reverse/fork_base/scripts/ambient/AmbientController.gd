class_name AmbientController

extends Node2D











var game: GameBase
var data: AmbientData
var quest_stages: QuestStageData


var _oc5e0fc65: PlayerState


var _o7fb255fe: AmbientReactions
var strips: AmbientStrips
var _od49a539d: AmbientShips


var rng: RandomNumberGenerator = RandomNumberGenerator.new()


var areas: Array[Dictionary] = []


var emitters: Dictionary = {}
var emitter_allowed: Dictionary = {}


var lit: Dictionary = {}


var perches_taken: Dictionary = {}
var _o849b5c51: Dictionary = {}


var threats: Array[Vector2] = []
var calm_points: Array[Vector2] = []


var walkers: Array[Node2D] = []


var _o8492b8d5: Dictionary = {}


var level: Level = Level.FULL


var refresh_elapsed: float = _o1b2defa3
var threat_elapsed: float = _o131b89e4


var _of78400c8: Rect2 = Rect2()
var _o30e3e82d: int = -1


var _o66fd4b8c: Color = Color.WHITE


var _o19f8f289: Rect2 = Rect2()
var _o74d509fb: bool = true


var _o09baf1d2: int = 0
var shown_emitters: int = 0






enum Level{FULL, REDUCED, OFF}


const _o93564849: float = 1.5


const _obb19cae8: int = 12
const _o498a66cf: int = 6


const _o1b2defa3: float = 0.25
const _o131b89e4: float = 0.1


const _ob89c88a8: float = 4.0


const _of4d47e70: int = 4
const _oed7e37e2: float = 4.0


const _offab5131: int = 3
const _o907f790a: int = 16


const _of36bcf9d: Color = Color("#eef078")
const _oed005642: int = 36


const _o33d61e39: float = 0.21


const _oeb053a55: Array[String] = ["crab", "hen"]
const _o681be11b: int = 8




const _o93d88a99: float = 6.0
const _oc4f4ab3d: float = 4.0


const _o3feea64d: float = 0.1


const _od5eaebde: String = "demo:"
const _oe8a036db: String = "on_dash"


const _o4d2d8db4: String = "ambient_light_"
const _oa0b2f029: String = "ambient_firefly_"








signal demo_struck(npc_key: String)






func _ready() -> void :
	rng.randomize()

	level = _o97a05584()

	_o7fb255fe = AmbientReactions.new()
	_o7fb255fe.initialize(self)

	add_child(_o7fb255fe)

	strips = AmbientStrips.new()
	strips.initialize(self, _oc5e0fc65)

	add_child(strips)

	_od49a539d = AmbientShips.new()
	_od49a539d.initialize(self)

	add_child(_od49a539d)

	_o7fb255fe.local_dashed.connect(_oa1bae067.bind(_oe8a036db))
	demo_struck.connect(_odce0bbf3)




static func create(new_game: GameBase) -> AmbientController:
	return _ofaaa954f(new_game, AmbientData.read(), StateHub.quest_stages, StateHub.player)







static func _ofaaa954f(new_game: GameBase, new_data: AmbientData, stages: QuestStageData, state: PlayerState) -> AmbientController:
	var controller: AmbientController = AmbientController.new()

	controller.game = new_game
	controller.data = new_data
	controller.quest_stages = stages
	controller._oc5e0fc65 = state
	controller.name = "Ambient"
	controller.y_sort_enabled = true

	for entry in new_data.creatures:
		controller.areas.append({"entry": entry, "creatures": []})

	controller._o19f8f289 = _o72f0eda0(new_data)

	return controller




static func _o72f0eda0(new_data: AmbientData) -> Rect2:
	var rects: Array[Rect2i] = []

	for entry in new_data.creatures:
		rects.append(entry.rect)

	rects.append_array(new_data.splash)
	rects.append_array(new_data.rustle)

	for perch in new_data.perches:
		rects.append(Rect2i(perch, Vector2i.ONE))

	for entry in new_data.emitters + new_data.lights:
		rects.append(Rect2i(entry.tile, Vector2i.ONE))

	if rects.is_empty():
		return Rect2()

	var bounds: Rect2i = rects[0]

	for rect in rects:
		bounds = bounds.merge(rect)

	return _o6641a3c4(bounds).grow(MapParser.tile_size)




func get_player() -> Node2D:
	return game.get("player") as Node2D


func get_map() -> Node:
	return game.get("map") as Node


func _o8069c854() -> Dictionary:
	var entities: Node = game.get("entities") as Node


	if entities == null or not "entities" in entities:
		return {}

	return entities.entities




func _oadefd269(instance: String) -> Node2D:
	var found: Variant = _o8069c854().get(instance)

	return found as Node2D if is_instance_valid(found) else null


func _o97a05584() -> Level:
	return clampi(int(Modules.GameSettings.get("ambient_life", Level.FULL)), Level.FULL, Level.OFF) as Level


func _oc9fc09b4() -> bool:
	return level == Level.FULL and bool(Modules.GameSettings.get("particles", true))


func _o51f02894() -> float:
	return 2.0 if level == Level.REDUCED else 1.0


func _od7317ae9() -> Rect2:
	if _of78400c8.has_area():
		return _of78400c8

	return Utils._of268765f(self)


func _o1960ad80() -> Rect2:
	var view: Rect2 = _od7317ae9()
	var size: Vector2 = view.size * _o93564849

	return Rect2(view.get_center() - size / 2.0, size)


func _o91e93887() -> int:
	if _o30e3e82d >= 0:
		return _o30e3e82d

	var cycle: Variant = game.get("diurnal_cycle")

	return Modules.DiurnalCycles.Day if cycle == null or cycle == Modules.DiurnalCycles.Unset else int(cycle)




func _of5b2682a(time: String) -> bool:
	var night: bool = _o91e93887() in [Modules.DiurnalCycles.Night, Modules.DiurnalCycles.Dusk]

	match time:
		"day":
			return not night

		"night":
			return night

	return true




func _o00538823(time: String) -> bool:
	var day: bool = _o91e93887() == Modules.DiurnalCycles.Day

	match time:
		"day":
			return day

		"night":
			return not day

	return true






func _oc6b31bf6(quest_key: String, stage_id: String) -> bool:
	if quest_key.is_empty():
		return true

	if quest_stages.is_finished(quest_key):
		return true

	var index: int = quest_stages._o709c30f0(quest_key)
	var target: int = quest_stages._o49fd3a90(quest_key, stage_id) if not stage_id.is_empty() else 0

	return index != QuestStageData._oe48c62e8 and target != QuestStageData._oe48c62e8 and index >= target






func _ofc515293(point: Vector2) -> float:
	var nearest: float = INF

	for threat in threats:
		nearest = minf(nearest, point.distance_to(threat))

	return nearest




func _oe66469dc(point: Vector2) -> Variant:
	var nearest: Variant = null

	for threat in threats:
		if nearest == null or point.distance_to(threat) < point.distance_to(nearest):
			nearest = threat

	return nearest




func _o72bbca5d(point: Vector2) -> bool:
	var reach: float = _ob89c88a8 * MapParser.tile_size

	for calm in calm_points:
		if point.distance_to(calm) < reach:
			return false

	return true




func is_water(point: Vector2) -> bool:
	var map: Node = get_map()

	if map == null or not map.has_method("is_water"):
		return true

	return map.is_water(Vector2i((point / MapParser.tile_size).floor()))







func _oe0e04c80(point: Vector2) -> bool:
	var map: Node = get_map()

	if map == null:
		return true

	var cell: Vector2i = Vector2i((point / MapParser.tile_size).floor())

	if map.has_method("is_colliding") and map.is_colliding(cell):
		return false

	if map.has_method("is_water") and map.is_water(cell):
		return false


	if map.has_method("is_covered") and map.is_covered(cell):
		return false



	if strips != null and strips._o3884f75a(cell):
		return false

	return not _od31b21b7(map, cell)





func _oc5ef55a1(point: Vector2) -> bool:
	for offset in [0.0, - _o93d88a99, _o93d88a99]:

		if not _oe0e04c80(point + Vector2(offset, 0.0)):
			return false

	return true






func _o66de870e(from: Vector2, to: Vector2) -> bool:
	var steps: int = maxi(ceili(from.distance_to(to) / _oc4f4ab3d), 1)

	for index in range(1, steps + 1):

		if not _oc5ef55a1(from.lerp(to, float(index) / steps)):
			return false

	return true






static func _od31b21b7(map: Node, cell: Vector2i) -> bool:
	var layers: Array[TileMapLayer] = CellCover.get_layers(map)


	for index in range(1, layers.size()):
		var data: TileData = layers[index].get_cell_tile_data(cell)


		if data != null and data.z_index > 0:
			return true

	return false


func _o1d592c85() -> Color:
	var overlay: CanvasModulate = game.get("overlay") as CanvasModulate

	if overlay == null or not overlay.visible:
		return Color.WHITE

	var tint: Color = overlay.color

	return Color(1.0 / maxf(tint.r, _o3feea64d), 1.0 / maxf(tint.g, _o3feea64d), 1.0 / maxf(tint.b, _o3feea64d))




func _ob16b235d(gull: Gull) -> Variant:
	var reach: Rect2 = gull.area.grow(_of4d47e70 * MapParser.tile_size)
	var free: Array[Vector2i] = []

	for perch in data.perches:
		var point: Vector2 = Vector2(MapParser._o66ae2dbe(perch))

		if perches_taken.has(perch) or not reach.has_point(point) or not _o72bbca5d(point):
			continue

		if _ofc515293(point) <= _oed7e37e2 * MapParser.tile_size:
			continue

		free.append(perch)

	if free.is_empty():
		return null

	var chosen: Vector2i = free[rng.randi_range(0, free.size() - 1)]

	perches_taken[chosen] = gull

	return Vector2(MapParser._o66ae2dbe(chosen))




func _of1ee063c(point: Vector2) -> void :
	perches_taken.erase(Vector2i((point / MapParser.tile_size).floor()))





func _o929a95d4(path: String, point: Vector2) -> void :
	var texture: Texture2D = Resources._o122c3a96(path)

	if texture == null:
		return

	var strip: PropStrip = PropStrip.create(texture, PropStrip._obb3934f7(texture))

	strip._o16b5193f(point)

	add_child(strip)




func reconcile() -> void :
	var setting: Level = _o97a05584()


	if setting != level:
		level = setting

		for area in areas:
			despawn(area)

	var view: Rect2 = _od7317ae9()
	var active: Rect2 = _o1960ad80()

	_o66fd4b8c = _o1d592c85()

	_od80d3d51()
	_o59ab20eb(view, active)
	_of2ef84e3(view)
	_oab26da6c(view, active)
	_oe5ec9d76(active)
	_o60b2397c(view)
	_o1fce40c6()

	strips.reconcile(active)
	_od49a539d.reconcile(active)






func _o59ab20eb(view: Rect2, active: Rect2) -> void :
	for area in areas:
		var entry: Dictionary = area.entry
		var rect: Rect2 = _o6641a3c4(entry.rect)
		var wanted: bool = level != Level.OFF and rect.intersects(active) and _of5b2682a(entry.time)

		if not wanted:
			despawn(area)
			continue


		if area.creatures.is_empty() and ( not entry.kind in _oeb053a55 or _oc0eda819(rect, active)):
			spawn(area, rect, active)

		for creature in area.creatures:
			(creature as AmbientCreature).processing = rect.intersects(view)







func _oc0eda819(rect: Rect2, active: Rect2) -> bool:
	var map: Node = get_map()


	if map == null or not map.has_method("is_area_ready"):
		return true

	return map.is_area_ready(Vector2i((_o6b148973(rect, active).get_center() / MapParser.tile_size).floor()))






func spawn(area: Dictionary, rect: Rect2, active: Rect2) -> void :
	var entry: Dictionary = area.entry
	var count: int = get_count(int(entry.count))
	var start_area: Rect2 = _o6b148973(rect, active)

	for index in count:
		var start: Variant = get_start(start_area, entry.kind in _oeb053a55)


		if start == null:
			continue

		var creature: AmbientCreature = _o818d56f6(entry.kind)

		creature.setup(self, rect, start, rng)

		add_child(creature)

		area.creatures.append(creature)





static func _o6b148973(rect: Rect2, active: Rect2) -> Rect2:

	return rect.intersection(active) if rect.intersects(active) else rect






func get_start(rect: Rect2, grounded: bool) -> Variant:
	for attempt in _o681be11b:
		var start: Vector2 = rect.position + Vector2(rng.randf() * rect.size.x, rng.randf() * rect.size.y)


		if not grounded or _oc5ef55a1(start):
			return start

	return null




static func _o818d56f6(kind: String) -> AmbientCreature:
	match kind:
		"gull":
			return Gull.new()

		"crab":
			return Crab.new()

		"hen":
			return Hen.new()

		"fish_jump":
			return FishJump.new()

	var drifter: Drifter = Drifter.new()

	drifter.firefly = kind == "firefly"

	return drifter




func get_count(count: int) -> int:
	if count <= 0:
		return 0

	return count if level == Level.FULL else maxi(ceili(count / 2.0), 1)




func despawn(area: Dictionary) -> void :
	for creature in area.creatures:
		if is_instance_valid(creature):
			(creature as AmbientCreature).release()
			(creature as AmbientCreature).queue_free()

	area.creatures.clear()




func _of2ef84e3(view: Rect2) -> void :
	var on_screen: Array[AmbientCreature] = []
	var centre: Vector2 = view.get_center()
	var margin: Rect2 = view.grow(MapParser.tile_size)

	for area in areas:
		for creature in area.creatures:
			var live: AmbientCreature = creature as AmbientCreature


			if live is FishJump:
				continue

			live.visible = false

			if live.processing and margin.has_point(live.position):
				on_screen.append(live)

	on_screen.sort_custom( func(a: AmbientCreature, b: AmbientCreature) -> bool: return a.position.distance_squared_to(centre) < b.position.distance_squared_to(centre))

	_o09baf1d2 = mini(on_screen.size(), _obb19cae8)

	for index in _o09baf1d2:
		on_screen[index].visible = true






func _oab26da6c(view: Rect2, active: Rect2) -> void :
	var candidates: Array[Dictionary] = []
	var centre: Vector2 = view.get_center()
	var margin: Rect2 = view.grow(MapParser.tile_size * 2.0)

	for entry in data.emitters:

		if entry.kind == AmbientData._o809affab or entry.kind == AmbientData._o80a89647:
			continue

		var point: Vector2 = Vector2(MapParser._o66ae2dbe(entry.tile))
		var id: int = entry.id

		if not active.has_point(point):
			remove_emitter(id)
			continue

		if not emitters.has(id):
			add_emitter(entry, point)

		emitter_allowed[id] = false

		if _oc9fc09b4() and margin.has_point(point) and _oc6b31bf6(str(entry.get("quest", "")), str(entry.get("stage", ""))):
			candidates.append(entry)

	candidates.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return Vector2(MapParser._o66ae2dbe(a.tile)).distance_squared_to(centre) < Vector2(MapParser._o66ae2dbe(b.tile)).distance_squared_to(centre))

	for index in mini(candidates.size(), _o498a66cf):
		emitter_allowed[candidates[index].id] = true

	shown_emitters = 0

	for id in emitters:
		(emitters[id] as AmbientEmitter).set_shown(emitter_allowed.get(id, false))

		if emitter_allowed.get(id, false):
			shown_emitters += 1





func add_emitter(entry: Dictionary, point: Vector2) -> void :
	var emitter: AmbientEmitter = AmbientEmitter.create(entry.kind, entry.has("rhythm"))

	emitter.position = point

	add_child(emitter)

	emitters[entry.id] = emitter




func remove_emitter(id: int) -> void :
	if emitters.has(id):
		(emitters[id] as AmbientEmitter).queue_free()

	emitters.erase(id)
	emitter_allowed.erase(id)




func _oa1bae067(rhythm: String) -> void :
	for entry in data.emitters:
		if str(entry.get("rhythm", "")) == rhythm and emitter_allowed.get(entry.id, false):
			(emitters[entry.id] as AmbientEmitter).fire()




func _odce0bbf3(npc_key: String) -> void :
	for entry in data.emitters:
		var rhythm: String = str(entry.get("rhythm", ""))


		if not rhythm.begins_with(_od5eaebde):
			continue

		var npc: String = _o8925bac7(rhythm)


		if AmbientStrips._o05ca2d20(AmbientData._o48aaee62, npc_key, npc) and emitter_allowed.get(entry.id, false):
			(emitters[entry.id] as AmbientEmitter).fire()




func _oe5ec9d76(active: Rect2) -> void :
	var lights: Lights = game.get("lights") as Lights

	if lights == null:
		return

	for entry in data.lights:
		var point: Vector2 = Vector2(MapParser._o66ae2dbe(entry.tile))
		var name_key: String = _o4d2d8db4 + str(entry.id)
		var wanted: bool = active.has_point(point) and _o00538823(entry.time) and _oc6b31bf6(entry.quest, entry.stage)

		if wanted and not lights.has_node(name_key):

			lights._of9afbf81(name_key, point, entry.colour, entry.distance, entry.flicker_speed)
		elif not wanted and lights.has_node(name_key):
			lights._oaccc6456([name_key])

		if lights.has_node(name_key):
			lit[entry.id] = name_key
		else:
			lit.erase(entry.id)




func _o60b2397c(view: Rect2) -> void :
	var lights: Lights = game.get("lights") as Lights

	if lights == null:
		return

	var fireflies: Array[Drifter] = []

	for area in areas:
		for creature in area.creatures:
			if creature is Drifter and (creature as Drifter).firefly and (creature as Drifter).visible and view.has_point(creature.position):
				fireflies.append(creature)

	for firefly in _o849b5c51.keys():
		if not is_instance_valid(firefly) or not firefly in fireflies:
			release_firefly_light(firefly)

	for firefly in fireflies:
		if _o849b5c51.size() >= _offab5131:
			return

		if _o849b5c51.has(firefly) or lights.get_child_count() >= Lights._o92d26f94 - _o907f790a:
			continue

		var name_key: String = _oa0b2f029 + str(firefly.get_instance_id())

		lights._of9afbf81(name_key, firefly._o0007b02c(), _of36bcf9d, _oed005642, 0)

		_o849b5c51[firefly] = name_key




func release_firefly_light(firefly: Variant) -> void :
	var lights: Lights = game.get("lights") as Lights

	if _o849b5c51.has(firefly) and lights != null:
		lights._oaccc6456([_o849b5c51[firefly]])

	_o849b5c51.erase(firefly)


func _o37493626() -> void :
	var lights: Lights = game.get("lights") as Lights

	if lights == null:
		return

	for firefly in _o849b5c51:
		var light: PointLight = lights.get_node_or_null(_o849b5c51[firefly]) as PointLight

		if light != null and is_instance_valid(firefly):
			light.position = (firefly as Drifter)._o0007b02c()
			light.energy = (firefly as Drifter)._oa5a0a432()


func _o1fce40c6() -> void :
	var names: Array[String] = _o8f1daad3()


	if names.is_empty():
		return

	for entity in _o8069c854().values():
		if not is_instance_valid(entity) or not entity is NPC or _o8492b8d5.has(entity.get_instance_id()):
			continue

		var npc: NPC = entity as NPC

		if not names.any( func(wanted: String) -> bool: return AmbientStrips._o05ca2d20(AmbientData._o48aaee62, npc.key, wanted)):
			continue

		_o8492b8d5[npc.get_instance_id()] = true

		npc.animation.animation.animation_started.connect(_oc27998bd.bind(npc.key))


func _o8f1daad3() -> Array[String]:
	var names: Array[String] = []

	for entry in data.emitters:
		var rhythm: String = str(entry.get("rhythm", ""))
		var trigger: PackedStringArray = AmbientData._o4ffbefa9(entry)


		if rhythm.begins_with(_od5eaebde):
			names.append(_o8925bac7(rhythm))
		elif trigger[0] == AmbientData._o48aaee62:
			names.append(trigger[1].trim_suffix(AmbientData._ocdbe9c51))

	return names





static func _o8925bac7(rhythm: String) -> String:
	return rhythm.trim_prefix(_od5eaebde).rsplit("_", true, 1)[0]





func _oc27998bd(clip: StringName, npc_key: String) -> void :
	if not String(clip).begins_with("attack"):
		return

	get_tree().create_timer(_o33d61e39).timeout.connect(demo_struck.emit.bind(npc_key))


func _oc6f779d3() -> void :
	var active: Rect2 = _o1960ad80()
	var player: Node2D = get_player()

	threats.clear()
	walkers.clear()


	if player != null:
		walkers.append(player)

	for entity in _o8069c854().values():

		if is_instance_valid(entity) and entity != player and entity.has_method("is_player") and entity.is_player() and active.has_point(entity.position):
			walkers.append(entity)

	for walker in walkers:
		threats.append(walker.position)

	var guide: Node = game.get("stage_guide") as Node
	var companion: Node2D = guide.get("companion") as Node2D if guide != null else null

	if is_instance_valid(companion) and companion.visible:
		threats.append(companion.position)


func _od80d3d51() -> void :
	calm_points.clear()

	for quest_key in quest_stages._oef6fbbfe():
		var lead: Variant = quest_stages._o38f2ae19(quest_key)


		if lead != null:
			calm_points.append(Vector2(MapParser._o66ae2dbe(lead)))

		for bubble in quest_stages._o6b9b2f68(quest_key, "bubbles", []):
			var point: Variant = _ob39bd4b8((bubble as Dictionary).get("target"))


			if point != null:
				calm_points.append(point)




func _ob39bd4b8(target: Variant) -> Variant:

	if target is Array and target.size() >= 2:
		return Vector2(MapParser._o66ae2dbe(Vector2i(int(target[0]), int(target[1]))))

	for entity in _o8069c854().values():

		if is_instance_valid(entity) and entity is NPC and entity.key == str(target):
			return entity.position

	return null




static func _o6641a3c4(rect: Rect2i) -> Rect2:
	return Rect2(Vector2(rect.position * MapParser.tile_size), Vector2(rect.size * MapParser.tile_size))





func step(delta: float) -> void :
	threat_elapsed += delta
	refresh_elapsed += delta

	if refresh_elapsed >= _o1b2defa3:
		refresh_elapsed = 0.0

		var nearby: bool = _o1960ad80().intersects(_o19f8f289)


		if nearby or _o74d509fb:
			reconcile()

		if not nearby:
			walkers.clear()
			threats.clear()

		_o74d509fb = nearby

	if _o74d509fb and threat_elapsed >= _o131b89e4:
		threat_elapsed = 0.0
		_oc6f779d3()

	for area in areas:
		for creature in area.creatures:
			if (creature as AmbientCreature).processing:
				(creature as AmbientCreature).step(delta)

	_o37493626()

	_o7fb255fe.step(delta)


	if strips != null:
		strips._of1513f10()




func _exit_tree() -> void :
	for firefly in _o849b5c51.keys():
		release_firefly_light(firefly)

	var lights: Lights = game.get("lights") as Lights

	if lights != null and not lit.is_empty():
		lights._oaccc6456(lit.values())


func _process(delta: float) -> void :
	step(delta)
