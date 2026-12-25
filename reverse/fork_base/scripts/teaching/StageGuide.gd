class_name StageGuide

extends Node2D
















var game: GameBase


var quest_stages: QuestStageData



var bubbles: Dictionary = {}


var demos: Dictionary = {}
var _o46b40acd: Dictionary = {}


var ladder: HintLadder
var ladder_quest: String = ""


var key_caps: KeyCapRow
var pulsed_control: Control


var companion: Companion



var _o5b11026f: String = ""


var refresh_elapsed: float = 0.0


var _o3c9c50ea: bool = false


var _o71e19bb1: String = ""


var arrived: bool = false


var _obd86973e: Dictionary = {}


var lead_lessons: Dictionary = {}


var hold: StageHold


var _ofbe9cecb: PackedScene = preload("res://resources/teaching/icon_bubble.tscn")
var _o73d3aee2: PackedScene = preload("res://resources/teaching/key_cap_row.tscn")
var _o32c7d3b3: PackedScene = preload("res://resources/teaching/companion.tscn")






const _o1b2defa3: float = 0.5


const _oda4c971d: String = "tutorial"


const _ocdd3d0b2: int = 60


const _ofc180d0b: Vector2 = Vector2(0.5, 0.5)


const _oc823e095: Vector2 = Vector2(12, -8)


const _o75a42487: float = 10.0


const _od01fb0bb: Vector2 = Vector2(0, -28)


const _o368ea86c: int = 10


const _o0588ad4a: float = 16.0


const _o7e2b7186: String = "interact"


const _of828c038: String = "item:"


const _oca16ceb6: String = "pointer"



const _ob587671e: String = "lessonAtLead"
const _o71c86957: int = 1









func initialize(new_game: GameBase, stages: QuestStageData) -> void :
	game = new_game
	quest_stages = stages

	z_index = _o368ea86c

	ladder = HintLadder.new()
	ladder._o7d81f924 = _o30520233

	add_child(ladder)

	companion = _o32c7d3b3.instantiate() as Companion

	game.entities.add_child(companion)

	companion._o6392efbc = _o4664448f
	companion._oe66ae9f5 = find_path
	companion._o98fdcc9c = _o9ca3b772

	quest_stages.stage_changed.connect(handle_stage_changed)
	quest_stages.definition_changed.connect(_o62c9ea2b)
	ladder.rung_changed.connect(_odd2aa8e4)

	hold = StageHold.new()
	hold.initialize(quest_stages, game.interface.hotbar)
	hold.walk_refused.connect(ladder._oea89cd55)

	NetEvents.effect_received.connect(_o1a43180e)
	NetEvents.hit_received.connect(_obb338848)
	StateHub.camera_path_requested.connect(_o70f5bd0f)
	StateHub.camera_path_ended.connect(_o6e9e69af)

	game.player.movement_controller.movement_started.connect(ladder.mark_used.bind(InputGlyphs._ofedab5c3))

	for index in game.interface.hotbar.grid.get_child_count():
		game.interface.hotbar.grid.get_child(index).pressed.connect(_o7aae9be3.bind(index))

	for quest_key in quest_stages._oef6fbbfe():
		start_ladder(quest_key)

	refresh()





func handle_stage_changed(quest_key: String, stage_id: String) -> void :
	start_ladder(quest_key)


	if quest_key == _oda4c971d:
		arrived = false

		companion._o5161970a()

	_ode464c19(quest_key)
	request_lesson(quest_key)

	refresh()





func _ode464c19(quest_key: String) -> void :
	var board: Variant = quest_stages._o91722125(quest_key)


	if board == null or not quest_stages.is_finished(quest_key):
		return

	var camera: Variant = quest_stages._o699bed54(quest_key).get("camera")


	if quest_key == _oda4c971d and camera is Dictionary:
		start_see_off(str(camera.get("finish", "")))

	var path: Array[Vector2i] = game.map._o787554f5(_o4664448f(), board)


	if path.size() <= 1:
		return


	game.player._o2dfba0f7 = false
	game.player.move(path, Vector2.ZERO, Enums.MovementOrigin.Click)







func _o62c9ea2b(quest_key: String, previous: Dictionary) -> void :
	var stage: Dictionary = quest_stages.get_stage(quest_key)


	if stage.get("inputs", []) != previous.get("inputs", []):
		start_ladder(quest_key)


	if str(stage.get("lesson", "")) != str(_obd86973e.get(quest_key, "")):
		request_lesson(quest_key)


	if quest_key == _oda4c971d and stage.get("lead") != previous.get("lead"):
		arrived = false

		companion._o5161970a()

	refresh()









func request_lesson(quest_key: String) -> void :
	var lesson: String = str(quest_stages._o6b9b2f68(quest_key, "lesson", ""))
	var previous: String = str(_obd86973e.get(quest_key, ""))
	var runner: Variant = game.interface.get("lesson_runner")

	_obd86973e[quest_key] = lesson

	lead_lessons.erase(quest_key)


	if not runner is LessonRunner:
		return


	if not previous.is_empty() and previous != lesson:
		(runner as LessonRunner)._o97a550fd(previous)


	if lesson.is_empty():
		return


	if quest_stages._o6b9b2f68(quest_key, _ob587671e, false) and not _o43350a04(quest_key):
		lead_lessons[quest_key] = lesson

		return

	(runner as LessonRunner).request(lesson, true, quest_key == _oda4c971d)


func refresh_lead_lessons() -> void :
	for quest_key in lead_lessons.keys():

		if not _o43350a04(quest_key):
			continue

		lead_lessons.erase(quest_key)

		(game.interface.lesson_runner as LessonRunner).request(str(_obd86973e.get(quest_key, "")), true, quest_key == _oda4c971d)





func _o43350a04(quest_key: String) -> bool:
	var lead: Variant = quest_stages._o38f2ae19(quest_key)


	if lead == null or game.player == null:
		return true

	return Utils._oc8e552cf(lead, _o4664448f()) <= _o71c86957


func refresh() -> void :
	refresh_elapsed = 0.0


	_ob89cac68()
	_o39b1974a()
	reconcile_demos()






func _o476794cc() -> Dictionary:
	var wanted: Dictionary = {}
	var pointer: Variant = _obcc14acd()

	for quest_key in quest_stages._oef6fbbfe():
		var entries: Array = quest_stages._o6b9b2f68(quest_key, "bubbles", [])

		for index in entries.size():
			var entry: Dictionary = entries[index]


			if entry.get("target") is String and entry.target == _oca16ceb6:
				if pointer == null:
					continue

				var tile: Vector2i = MapParser._o459270e2(Vector2i(pointer))

				entry = entry.duplicate()
				entry.target = [tile.x, tile.y]

			var id: String = "%s:%d:%d:%d" % [quest_key, quest_stages._o709c30f0(quest_key), index, hash(entry)]

			wanted[id] = entry

	return wanted


func _o39b1974a() -> void :
	var wanted: Dictionary = _o476794cc()

	for id in bubbles.keys():

		if wanted.has(id) and is_instance_valid(bubbles[id]):
			continue


		if is_instance_valid(bubbles[id]):
			(bubbles[id] as IconBubble).finish()

		bubbles.erase(id)

	for id in wanted:

		if bubbles.has(id):
			continue

		var bubble: IconBubble = _ocd9397f4(wanted[id])


		if bubble != null:
			bubbles[id] = bubble





func _ocd9397f4(entry: Dictionary) -> IconBubble:
	var target: Variant = entry.get("target")
	var bubble: IconBubble = _ofbe9cecb.instantiate() as IconBubble


	if target is Array:
		var holder: Node2D = Node2D.new()

		holder.scale = _ofc180d0b
		holder.position = _o54ac725a(Vector2i(int(target[0]), int(target[1])))

		add_child(holder)
		holder.add_child(bubble)


		bubble.tree_exited.connect(holder.queue_free)

		bubble._oa503da13(entry.get("icons", []))
		bubble.point_at(Vector2.ZERO)

		return bubble

	var npc: NPC = _o475ca005(str(target))


	if npc == null:
		bubble.free()

		return null

	npc.entity_info.add_child(bubble)


	npc.entity_info._o308976ef(true)
	bubble.tree_exiting.connect(npc.entity_info._o308976ef.bind(false))

	bubble._oa503da13(entry.get("icons", []))
	bubble.point_at(_o8f2f7ba4(npc.entity_info))

	return bubble



func _ofd19a663() -> void :

	if game.player == null:
		return

	var body: Rect2 = Rect2(game.player.global_position + Player._o39b2399a.position, Player._o39b2399a.size)

	for bubble in bubbles.values():

		if is_instance_valid(bubble):
			(bubble as IconBubble)._o70000ed0(body.intersects((bubble as IconBubble).get_global_rect()))




static func _o8f2f7ba4(info: EntityInfo) -> Vector2:
	var mark: Sprite2D = info.exclamation


	if mark == null:
		return _oc823e095

	var foot: Vector2 = mark.global_position + Vector2(0, mark.get_rect().end.y) * mark.global_scale

	return info.get_global_transform().affine_inverse() * foot




func _o54ac725a(tile: Vector2i) -> Vector2:
	return Vector2(MapParser._o66ae2dbe(tile)) - Vector2(0, _o75a42487)




func _o475ca005(npc_key: String) -> NPC:
	for entity in game.entities.entities.values():

		if is_instance_valid(entity) and entity is NPC and entity.key == npc_key:
			return entity as NPC

	return null







func _ob9f1a301(entry: Dictionary) -> NPC:
	var npc_key: String = str(entry.get("npc", ""))
	var path: Array = entry.get("path", [])


	if path.is_empty():
		return _o475ca005(npc_key)

	var first: Vector2i = Vector2i(int(path[0][0]), int(path[0][1]))
	var nearest: NPC = null
	var nearest_distance: int = 0

	for entity in game.entities.entities.values():

		if not is_instance_valid(entity) or not entity is NPC or entity.key != npc_key:
			continue

		var tile: Vector2i = (entity as NPC).grid_position


		if tile.x != first.x and tile.y != first.y:
			continue

		var distance: int = absi(tile.x - first.x) + absi(tile.y - first.y)


		if nearest == null or distance < nearest_distance:
			nearest = entity as NPC
			nearest_distance = distance

	return nearest




func _o62b91507() -> Dictionary:
	var wanted: Dictionary = {}

	for quest_key in quest_stages._oef6fbbfe():
		for entry in quest_stages._o6b9b2f68(quest_key, "demos", []):
			var demo: Dictionary = (entry as Dictionary).duplicate()

			demo["quest"] = quest_key
			wanted[str(demo.get("npc", ""))] = demo

	return wanted





func reconcile_demos() -> void :
	var wanted: Dictionary = _o62b91507()

	for npc_key in demos.keys():
		var running: Variant = demos[npc_key]



		if wanted.has(npc_key) and is_instance_valid(running) and is_instance_valid((running as NpcDemo).npc)\
		and (running as NpcDemo).demo == wanted[npc_key]:
			continue

		stop_demo(npc_key)


	if CameraPathPlayer._o46a4116b(game) != null:
		return

	for npc_key in wanted:

		if demos.has(npc_key):
			continue

		var npc: NPC = _ob9f1a301(wanted[npc_key])


		if npc == null or not npc._o1834e8d7():
			continue

		var demo: NpcDemo = NpcDemo.new()

		demo._o29d9d8f6 = game.get("player") as Node2D

		npc.add_child(demo)
		demo.start(npc, wanted[npc_key])

		demos[npc_key] = demo
		_o46b40acd[npc_key] = wanted[npc_key].quest




func stop_demo(npc_key: String) -> void :
	var demo: Variant = demos.get(npc_key)


	if is_instance_valid(demo):
		(demo as NpcDemo).stop()
		(demo as NpcDemo).queue_free()

	demos.erase(npc_key)
	_o46b40acd.erase(npc_key)




func replay_demos(quest_key: String) -> void :
	for npc_key in demos:

		if _o46b40acd.get(npc_key, "") == quest_key and is_instance_valid(demos[npc_key]):
			(demos[npc_key] as NpcDemo).replay()







func start_ladder(quest_key: String) -> void :
	var keys: Array = quest_stages._o6b9b2f68(quest_key, "inputs", []).map(_o460ce842)


	if not keys.is_empty():
		ladder_quest = quest_key
		ladder.start(keys)
	elif quest_key == ladder_quest:
		ladder_quest = ""
		ladder.stop()






func _odd2aa8e4(rung: HintLadder.Rung, key: String) -> void :
	clear_hints()


	if rung == HintLadder.Rung.NONE or _of44c7c4c():
		return

	show_rung_hints(rung, key)


	if rung == HintLadder.Rung.DEMO:
		replay_demos(ladder_quest)






func show_rung_hints(rung: HintLadder.Rung, key: String) -> void :
	var touch: bool = InputGlyphs._oe3f89ae6()

	key = _o460ce842(key)


	if not touch:
		show_key_caps(key)


	if touch or rung == HintLadder.Rung.PULSE:
		pulse_control(key, rung == HintLadder.Rung.PULSE)





func _o460ce842(key: Variant) -> String:
	var slot: int = hold._o43968dbb(hold._o1628163b()) if hold != null and not hold._o1628163b().is_empty() else -1


	if slot < 0 or InputGlyphs._of5273fdc(str(key)) < 0:
		return str(key)

	return InputGlyphs._oe8ef7de7 + str(slot + 1)




func show_key_caps(key: String) -> void :
	key_caps = _o73d3aee2.instantiate() as KeyCapRow

	game.player.entity_info.add_child(key_caps)

	key_caps.set_key(key)
	key_caps._o92f3aa4a(_od01fb0bb)





func pulse_control(key: String, with_arrow: bool) -> void :
	pulsed_control = game.interface._oedd4ba6a(key)


	if pulsed_control == null:
		return


	if pulsed_control is BaseButton:
		(pulsed_control as BaseButton).pressed.connect(ladder.mark_used.bind(key), CONNECT_ONE_SHOT)


	if with_arrow:
		ControlFlash.apply(pulsed_control)
	else:
		ControlFlash.pulse(pulsed_control)


func clear_hints() -> void :

	if is_instance_valid(key_caps):
		key_caps.queue_free()

	key_caps = null


	if is_instance_valid(pulsed_control):
		ControlFlash.stop(pulsed_control)


		if pulsed_control is BaseButton:
			for connection in (pulsed_control as BaseButton).pressed.get_connections():
				if connection.callable.get_object() == ladder:
					(pulsed_control as BaseButton).pressed.disconnect(connection.callable)

	pulsed_control = null




func _oc8782003() -> bool:
	var runner: Variant = game.interface.get("lesson_runner")


	if not runner is LessonRunner:
		return false


	if game.interface.has_method("is_play_covered") and game.interface.call("is_play_covered"):
		return true

	return (runner as LessonRunner)._oc8782003() or (runner as LessonRunner)._o829f6f9e()



func _oc3cc9161() -> void :
	var key: String = ladder._o85a26e9e()
	var panel: Variant = game.interface.get(key) if not key.is_empty() else null


	if panel is CanvasItem and (panel as CanvasItem).is_visible_in_tree():
		ladder.mark_used(key)




func _of44c7c4c() -> bool:
	if _oc8782003():
		return true

	return ladder != null and ladder._o85a26e9e() != _o7e2b7186 and _oc171dab7()



func _o0cfb253d() -> void :
	var waiting: bool = _of44c7c4c()


	if waiting == _o3c9c50ea:
		return

	_o3c9c50ea = waiting

	clear_hints()


	if waiting or ladder == null or ladder._o1cc93d28 == HintLadder.Rung.NONE:
		return

	show_rung_hints(ladder._o1cc93d28, ladder._o85a26e9e())


func _o6085e1bf() -> Variant:

	if ladder_quest.is_empty():
		return null

	var lead: Variant = quest_stages._o38f2ae19(ladder_quest)


	if lead != null:
		return Vector2(MapParser._o66ae2dbe(lead))

	return _obcc14acd()


func _obcc14acd() -> Variant:
	for pointer in game.pointers.pointers.values():

		if is_instance_valid(pointer):
			return (pointer as Node2D).global_position

	return null



func _o30520233() -> bool:

	if _oc8782003():
		return false

	var point: Variant = _o6085e1bf()


	if point == null:
		return true

	var camera: Camera2D = game.camera
	var half: Vector2 = camera.get_viewport_rect().size / camera.zoom * 0.5

	return Rect2(camera.get_screen_center_position() - half, half * 2.0).has_point(point)


func _o1a43180e(info: Dictionary) -> void :

	if info.opcode == Opcodes.Effect.Add and info.type == Modules.Effects.Mired:
		ladder._oea89cd55()


func _obb338848(info: Dictionary) -> void :

	if info.target_instance != Modules.INSTANCE:
		return

	var attacker: Variant = game.entities.entities.get(info.instance)


	if is_instance_valid(attacker) and (attacker as Entity).is_mob():
		ladder._oea89cd55()




func _o7aae9be3(index: int) -> void :
	ladder.mark_used(InputGlyphs._oe8ef7de7 + str(index + 1))






func _ob89cac68() -> void :

	if not _o5b11026f.is_empty():

		if CameraPathPlayer._o46a4116b(game) == null and Utils._oc8e552cf(_o4664448f(), companion.tile) > _ocdd3d0b2:
			end_see_off()

		return

	var lead: Variant = _obc100336(_oda4c971d)
	var path: Array[Vector2i] = quest_stages._odf0cab51(_oda4c971d)
	var playing: bool = CameraPathPlayer._o46a4116b(game) != null
	var shown: bool = lead != null and not playing and _o57ae3046(lead, path) <= _ocdd3d0b2


	if lead != null:
		companion._o3012154d(lead, _ocb0bb3d8(), path)

	companion.set_shown(shown)














func _o147ec2a0() -> void :

	var pointers: Variant = game.pointers
	var lesson_node: Node2D = _o6eea05f0()

	var targets: Array[Node2D] = []

	pointers.set_lesson_target(lesson_node)

	_o24e2e85b()


	if not companion.visible or not _o5b11026f.is_empty():
		companion.set_paused(false)

		pointers._oa2125840(targets)
		pointers._o8d715214( not _o02654c90())
		pointers._o0ae2b241( not companion.visible)

		return

	pointers._o0ae2b241(false)

	var fetch: Dictionary = get_fetch()
	var fetching: bool = _oc171dab7(fetch)
	var busy: bool = _o02654c90()
	var carried: bool = fetching and _o67b63dbb(StateHub.inventory.slots, _o9c760b06(fetch))
	var sources: Array[Node2D] = []


	if fetching and not carried:
		sources = _o7ea12d42(fetch)

	var sources_seen: bool = sources.any( func(npc: Node2D) -> bool: return _o9ca3b772(npc.global_position))


	var waiting: bool = carried or sources_seen

	companion.set_paused(busy or waiting)


	if companion._oe1f328fc() or _oa873f0b5():
		arrived = true

	var leading: bool = not quest_stages._odf0cab51(_oda4c971d).is_empty() and not arrived

	var drops: Array[Node2D] = _o7f08caf6()



	if not busy and not drops.is_empty():
		targets = drops
	elif not busy and sources_seen:
		targets = sources
	elif not busy and not waiting and (leading or is_holding()):
		targets = [companion]

	pointers._oa2125840(targets)
	pointers._o8d715214( not busy and not fetching and targets.is_empty())




func _o6eea05f0() -> Node2D:
	var runner: Variant = game.interface.get("lesson_runner")


	if not runner is LessonRunner or not (runner as LessonRunner)._o829f6f9e() or (runner as LessonRunner)._oc8782003():
		return null

	var target: String = (runner as LessonRunner)._o28975742()


	if not LessonRunner._o37d24067(target):
		return null

	var node: Node2D = LessonTargets._oe9bbf86a(target)


	if node == null or _oad7034eb(node):
		return null

	return node




func _oad7034eb(node: Node2D) -> bool:
	return game.pointers.pointers.values().any(
		func(pointer: Variant) -> bool: return is_instance_valid(pointer) and pointer.get("entity") == node
	)




func _o24e2e85b() -> void :
	var shown: bool = not _oc8782003() and not ControlFlash._o72ed4fcc(get_tree())
	var fetch: Dictionary = get_fetch()
	var armed: bool = not _oc171dab7(fetch)
	var wanted: Dictionary = _o476794cc()

	for id in bubbles:
		var bubble: Variant = bubbles[id]
		var target: Variant = (wanted.get(id, {}) as Dictionary).get("target")


		if is_instance_valid(bubble):
			(bubble as IconBubble).visible = shown and not (armed and target is String and fetch.has(target))




func _o02654c90() -> bool:

	if _ocf56e9ba():
		return ControlFlash._o72ed4fcc(get_tree())

	return _oc8782003() or ControlFlash._o72ed4fcc(get_tree())


func _ocf56e9ba() -> bool:
	var runner: Variant = game.interface.get("lesson_runner")


	if not runner is LessonRunner or not (runner as LessonRunner)._o829f6f9e() or (runner as LessonRunner)._oc8782003():
		return false

	var node: Node2D = LessonTargets._oe9bbf86a((runner as LessonRunner)._o28975742())


	if node == null:
		return false

	return _oad7034eb(node)


func get_fetch() -> Dictionary:
	return _odbdb100c(quest_stages)





static func _ode92f17e(stages: QuestStageData) -> bool:
	for objective in stages._o6b9b2f68(_oda4c971d, "objectives", []):

		if int((objective as Dictionary).get("task", -1)) == Enums.QuestStageTask.Kill:
			return true

	return false






static func _odbdb100c(stages: QuestStageData) -> Dictionary:
	var fetch: Dictionary = {}
	var objectives: Array = stages._o6b9b2f68(_oda4c971d, "objectives", [])


	if objectives.is_empty() or int((objectives[0] as Dictionary).get("task", -1)) != Enums.QuestStageTask.Kill:
		return fetch

	for entry in stages._o6b9b2f68(_oda4c971d, "bubbles", []):
		var target: Variant = (entry as Dictionary).get("target")
		var items: Array[String] = []

		for icon in (entry as Dictionary).get("icons", []):

			if str(icon).begins_with(_of828c038):
				items.append(str(icon).trim_prefix(_of828c038))


		if target is String and not items.is_empty():
			fetch[target] = items

	return fetch




func _oc171dab7(fetch: Variant = null) -> bool:
	return _o3942b0e3(get_fetch() if fetch == null else fetch)





static func _o3942b0e3(fetch: Dictionary) -> bool:
	return not fetch.is_empty() and not _o67b63dbb(StateHub.equipment.slots, _o9c760b06(fetch))




static func _o9c760b06(fetch: Dictionary) -> Array[String]:
	var items: Array[String] = []

	for npc_items in fetch.values():
		items.append_array(npc_items)

	return items



func _o7f08caf6() -> Array[Node2D]:
	var keys: Array[String] = []
	var drops: Array[Node2D] = []

	for objective in quest_stages._o6b9b2f68(_oda4c971d, "objectives", []):

		if int((objective as Dictionary).get("task", -1)) == Enums.QuestStageTask.Loot:
			for key in (objective as Dictionary).get("keys", []):
				keys.append(str(key))


	if keys.is_empty():
		return drops

	for entity in game.entities.entities.values():

		if is_instance_valid(entity) and entity.is_item() and keys.has(str(entity.key)) and LessonTriggers._o349fee93(entity)\
		and _o9ca3b772(entity.global_position):
			drops.append(entity)

	return drops




func _o7ea12d42(fetch: Dictionary) -> Array[Node2D]:
	var npcs: Array[Node2D] = []

	for npc_key in fetch:
		var npc: NPC = _o475ca005(str(npc_key))


		if npc != null:
			npcs.append(npc)

	return npcs





static func _o67b63dbb(slots: Array[Dictionary], items: Array[String]) -> bool:
	for slot in slots:
		if items.has(str(slot.get("key", ""))):
			return true

	return false



func is_holding() -> bool:
	return hold != null and hold._oc80e9e40()


func _o8d6babea() -> String:

	if not is_holding():
		return ""

	return InputGlyphs._oe8ef7de7 + str(hold._o43968dbb(hold._o1628163b()) + 1)





func _o398dbcd1() -> void :
	var key: String = _o8d6babea()


	if _of44c7c4c() or ladder._o1cc93d28 != HintLadder.Rung.NONE:
		key = ""


	if key == _o71e19bb1:
		return

	var was_up: bool = not _o71e19bb1.is_empty()

	_o71e19bb1 = key


	if was_up and ladder._o1cc93d28 == HintLadder.Rung.NONE:
		clear_hints()

	if not key.is_empty():
		show_rung_hints(HintLadder.Rung.CAP, key)



func _o1d80eed0() -> void :
	var facing: int = hold._o3ff5c169() if hold != null else StageHold._o6e132403
	var animation: Variant = game.player.get("animation") if game.player != null else null


	if facing == StageHold._o6e132403 or animation == null or int(animation.orientation) == facing:
		return

	game.player.set_orientation(facing as Orientation.Points)


func _oa873f0b5() -> bool:
	var lead: Variant = quest_stages._o38f2ae19(_oda4c971d)

	return lead != null and Utils._oc8e552cf(lead, _o4664448f()) <= Companion._o4a1cc066




func _o9ca3b772(point: Vector2) -> bool:
	return game.pointers._o9ca3b772(point, _o0588ad4a)





func _o57ae3046(lead: Vector2i, path: Array[Vector2i]) -> int:
	var player: Vector2i = _o4664448f()
	var nearest: int = Utils._oc8e552cf(lead, player)

	for waypoint in path:
		nearest = mini(nearest, Utils._oc8e552cf(waypoint, player))

	return nearest




func _o70f5bd0f(key: String) -> void :

	if key != _o5b11026f and not start_see_off(key):
		return


	_o86ba27ad.call_deferred()





func start_see_off(key: String) -> bool:
	var tile: Variant = quest_stages._o5e411c2c(_oda4c971d, key)


	if tile == null:
		return false

	_o5b11026f = key

	companion._oc01a8537(tile)

	return true





func _o6e9e69af(key: String) -> void :
	reconcile_demos()
	_ob89cac68()


	if key == _o5b11026f:
		end_see_off()


func _o86ba27ad() -> void :

	if CameraPathPlayer._o46a4116b(game) == null:
		end_see_off()


func end_see_off() -> void :

	if _o5b11026f.is_empty():
		return

	_o5b11026f = ""

	companion.set_shown(false)

	_ob89cac68()





func _obc100336(quest_key: String) -> Variant:

	if quest_stages._o709c30f0(quest_key) == QuestStageData._oe48c62e8:
		return null

	var lead: Variant = quest_stages._o38f2ae19(quest_key)


	if lead != null:
		return lead

	var pointer: Variant = _obcc14acd()

	return MapParser._o459270e2(Vector2i(pointer)) if pointer != null else null


func _ocb0bb3d8() -> Array:
	var tiles: Array = []

	for entry in _o476794cc().values():
		var target: Variant = entry.get("target")


		if target is Array:
			tiles.append(Vector2i(int(target[0]), int(target[1])))
		else:
			append_npc_tile(tiles, str(target))

	for npc_key in _o62b91507():
		append_npc_tile(tiles, npc_key)

	return tiles





func append_npc_tile(tiles: Array, npc_key: String) -> void :
	var npc: NPC = _o475ca005(npc_key)


	if npc != null:
		tiles.append(npc.grid_position)


func _o4664448f() -> Vector2i:
	return game.player.grid_position





func find_path(from: Vector2i, to: Vector2i) -> Array[Vector2i]:
	return game.map._o787554f5(from, to, true)




func _exit_tree() -> void :
	if hold != null:
		hold.release()

	if quest_stages != null and quest_stages.stage_changed.is_connected(handle_stage_changed):
		quest_stages.stage_changed.disconnect(handle_stage_changed)

	if quest_stages != null and quest_stages.definition_changed.is_connected(_o62c9ea2b):
		quest_stages.definition_changed.disconnect(_o62c9ea2b)

	if NetEvents.effect_received.is_connected(_o1a43180e):
		NetEvents.effect_received.disconnect(_o1a43180e)

	if NetEvents.hit_received.is_connected(_obb338848):
		NetEvents.hit_received.disconnect(_obb338848)

	if StateHub.camera_path_requested.is_connected(_o70f5bd0f):
		StateHub.camera_path_requested.disconnect(_o70f5bd0f)

	if StateHub.camera_path_ended.is_connected(_o6e9e69af):
		StateHub.camera_path_ended.disconnect(_o6e9e69af)

	for npc_key in demos.keys():
		stop_demo(npc_key)



func _process(delta: float) -> void :
	refresh_lead_lessons()
	_oc3cc9161()
	_o0cfb253d()
	_o398dbcd1()
	_o1d80eed0()
	_ofd19a663()
	_o147ec2a0()

	refresh_elapsed += delta


	if refresh_elapsed >= _o1b2defa3:
		refresh()
