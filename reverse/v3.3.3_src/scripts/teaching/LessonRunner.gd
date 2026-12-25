class_name LessonRunner

extends Control

























var gui: Node


var lessons: LessonState


var lesson: Dictionary = {}
var lesson_id: String = ""
var replaying: bool = false
var leading: bool = false


var step_index: int = -1
var step_seconds: float = 0.0
var facts: Dictionary = {}


var cooling_seen: bool = false


var told_steps: Dictionary = {}



var shown_any: bool = false


var queue: Array[Dictionary] = []




var moments: Dictionary = {}


var hidden_seconds: float = 0.0


var held: Array[String] = []


var missing: Dictionary = {}


var _oa1e8bb39: Control


var _of082bf42: String = ""


var caption: LessonCaption


var _o3360bb3b: PackedScene = preload("res://resources/teaching/lesson_caption.tscn")






const _oe55c2fe8: String = "res://images/"


const _oaf16c9ab: String = "|"
const _od91ac573: String = "!"
const _o0720c881: String = "seconds:"
const _o8af84045: String = "cooldown_seen"
const _ode64e813: String = "interface:"
const _o77658f83: String = "key:"


const _oefd13a7a: String = "effect:%s"
const _o2167217a: String = "equipped:%s"
const _o90a215e6: String = "any"


const _o0d6c9b87: String = ":touch"


const _o6c2aa446: String = "lessons:SKIP"
const _o83a132fb: String = "lessons:OKAY"
const INFO_BUTTON: String = "INFO"


const _ofb8365bf: String = "map"


const _oe152186d: String = "okay"


const _o94477ea0: String = "arrow"


const _o4c3bddba: String = "side"
const _o599f1482: Dictionary = {"top": SIDE_TOP, "bottom": SIDE_BOTTOM, "left": SIDE_LEFT, "right": SIDE_RIGHT}


const _oecbf1917: String = "from_state"


const _o334819d2: Vector2 = Vector2(12, 12)


const _o86cd1079: float = 2.0



const _ofd6f2a20: Array[String] = [
	"npc_dialogue", "dialogue_choice", "request_prompt", "disclaimer_prompt", "display_name_prompt", 
	"character_customization", "account_type_selection", "movement_mode_selection", "death"
]









signal lesson_finished(id: String, skipped: bool)





signal step_changed(id: String, step: Dictionary)







func _init() -> void :
	name = "Lesson Runner"
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	layout_direction = Control.LAYOUT_DIRECTION_LTR





func initialize(interface: Node, state: LessonState) -> void :
	gui = interface
	lessons = state

	caption = _o3360bb3b.instantiate() as LessonCaption
	caption.visible = false
	caption.layout_direction = Control.LAYOUT_DIRECTION_LOCALE

	add_child(caption)

	caption.skipped.connect(_oa15df676)

	lessons.lesson_requested.connect(_ob37d7460)
	lessons.fact_reported.connect(_ob04e26e7)
	lessons.changed.connect(_ob0aa6f9f)
	lessons.seen_listed.connect(_o7a4d044b)
	lessons.cleared.connect(_o75de1306)
	lessons.definitions_replaced.connect(_od9fa12d6)

	NetEvents.effect_received.connect(_o1a43180e)
	NetEvents.equipment_updated.connect(_ob566aeff)

	set_process(false)











func request(id: String, first: bool = false, again: bool = false) -> void :

	if not LessonBook._odd71fa17(id):
		report_missing(id)

		return


	if not lessons.listed:

		if not held.has(id):
			held.append(id)

		return


	if lesson_id == id or (lessons._obc2be6f8(id) and not again):
		return


	if first:
		put_first(id)

	elif not _o6bcd1128(id):
		queue.append({"id": id, "replay": false})

	_o7f35d6d2()




func put_first(id: String) -> void :
	var entry: Dictionary = {"id": id, "replay": false, "first": true}

	queue = queue.filter( func(waiting: Dictionary) -> bool: return waiting.id != id)
	queue.push_front(entry)

	give_screen(entry)





func give_screen(entry: Dictionary) -> void :

	if lesson.is_empty() or replaying or not _o6d2c7e6b(entry):
		return

	queue.insert(queue.find(entry) + 1, {"id": lesson_id, "replay": false, "first": leading})

	end(false)




func report_missing(id: String) -> void :

	if missing.has(id):
		return

	missing[id] = true

	Log.error("No lesson named \"%s\"." % id, "Lessons")





func replay(ids: Array) -> void :

	if not lesson.is_empty():
		end(false)

	var series: Array[Dictionary] = []

	for id in ids:

		if LessonBook._odd71fa17(str(id)):
			series.append({"id": str(id), "replay": true})
		else:
			report_missing(str(id))

	queue = series + queue

	_o7f35d6d2()




func _o6bcd1128(id: String) -> bool:

	if lesson_id == id:
		return true

	return queue.any( func(entry: Dictionary) -> bool: return entry.id == id)




func _off727ee6(id: String) -> bool:
	return queue.any( func(entry: Dictionary) -> bool: return entry.id == id and not entry.replay)






func withdraw(id: String) -> void :
	queue = queue.filter( func(entry: Dictionary) -> bool: return entry.id != id or entry.replay)






func _o97a550fd(id: String) -> void :
	withdraw(id)


	if lesson_id == id and not replaying:
		end(true)







func _o75de1306(keep_stage: bool = false) -> void :
	var kept: Array[Dictionary] = []


	if keep_stage:
		kept = queue.filter( func(entry: Dictionary) -> bool: return entry.get("first", false) and not entry.replay)

		if not lesson.is_empty() and leading and not replaying:
			kept.push_front({"id": lesson_id, "replay": false, "first": true})

	queue.clear()
	held.clear()

	for id in moments:
		moments[id] = false


	if not lesson.is_empty():
		end(false)

	queue = kept

	_o7f35d6d2()




func _ob37d7460(id: String) -> void :
	lessons._oea025579()

	request(id)



func _o7a4d044b() -> void :
	queue = queue.filter( func(entry: Dictionary) -> bool: return entry.replay or not lessons._obc2be6f8(entry.id))


	if not lesson.is_empty() and not replaying and lessons._obc2be6f8(lesson_id):
		end(false)


func _ob0aa6f9f() -> void :

	if not lessons.listed or held.is_empty():
		return

	var waiting: Array[String] = held.duplicate()

	held.clear()

	for id in waiting:
		request(id)





func _od9fa12d6() -> void :
	queue = queue.filter( func(entry: Dictionary) -> bool: return LessonBook._odd71fa17(entry.id))


	missing.clear()


	if lesson.is_empty():
		return

	var replaced: Dictionary = LessonBook._o4baf6903(lesson_id)
	var steps: Array = replaced.get("steps", [])


	if steps.is_empty():
		end(false)

		return


	if replaced == lesson:
		return

	lesson = replaced
	step_index = mini(step_index, steps.size() - 1)

	stop_pulse()
	_o43030e4e()






func _od77086b0(id: String) -> void :

	if not moments.has(id):
		moments[id] = false




func _o4ca0729a(id: String) -> void :

	if moments.has(id):
		moments[id] = true

	var index: int = queue.find_custom( func(entry: Dictionary) -> bool: return entry.id == id and entry.get("first", false))


	if index >= 0:
		give_screen(queue[index])

	_o7f35d6d2()




func _o6d2c7e6b(entry: Dictionary) -> bool:
	return entry.replay or moments.get(entry.id, true)


func _o7f35d6d2() -> void :

	if not lesson.is_empty():
		return

	var index: int = queue.find_custom(_o6d2c7e6b)


	if index < 0:
		return

	var entry: Dictionary = queue.pop_at(index)

	lesson = LessonBook._o4baf6903(entry.id)
	lesson_id = entry.id
	replaying = entry.replay
	leading = entry.get("first", false)
	shown_any = false
	step_index = -1

	told_steps.clear()

	set_process(true)
	next_step()



func next_step() -> void :

	if _o80e89e89():
		go_to_state_step()

		return

	stop_pulse()

	var steps: Array = lesson.get("steps", [])

	step_index += 1
	step_seconds = 0.0
	hidden_seconds = 0.0
	facts.clear()
	cooling_seen = false


	if step_index >= steps.size():
		end(true)

		return


	if _oaac6bb77(get_step().get("until", "")):
		next_step()

		return

	_o43030e4e()


func _o80e89e89() -> bool:
	return lesson.get(_oecbf1917, false)



func go_to_state_step() -> void :
	var index: int = _o9e84d9ff()


	if index >= (lesson.get("steps", []) as Array).size():
		end(true)

		return


	if index == step_index:
		return

	stop_pulse()

	step_index = index
	step_seconds = 0.0
	hidden_seconds = 0.0
	facts.clear()
	cooling_seen = false

	_o43030e4e()



func _o9e84d9ff() -> int:
	var steps: Array = lesson.get("steps", [])


	if steps.is_empty() or _ofbf8352e(steps.size() - 1):
		return steps.size()

	for index in steps.size():

		if not _ofbf8352e(index):
			return index

	return steps.size()




func _ofbf8352e(index: int) -> bool:
	var steps: Array = lesson.get("steps", [])

	return told_steps.has(index) or _oaac6bb77(str((steps[index] as Dictionary).get("until", "")), index)


func get_step() -> Dictionary:
	var steps: Array = lesson.get("steps", [])

	return steps[step_index] if step_index >= 0 and step_index < steps.size() else {}


func _o43030e4e() -> void :
	show_caption()

	step_changed.emit(lesson_id, get_step())

	_o6f72f947()


func show_caption() -> void :
	var step: Dictionary = get_step()
	var strip: Texture2D = load(_oe55c2fe8 + str(step.strip)) as Texture2D if step.has("strip") else null

	_of082bf42 = _o98532967(step)

	caption._o43030e4e(tr(_of082bf42) if not _of082bf42.is_empty() else "", step.get("keys", []), strip, get_button(step))





func _o98532967(step: Dictionary) -> String:
	var stand_in: String = LessonTargets._o9763d3b7(_o28975742())

	return stand_in if not stand_in.is_empty() else str(step.get("caption", ""))



func _o6f72f947() -> void :

	if _o98532967(get_step()) != _of082bf42:
		show_caption()

	var target: String = _o28975742()
	var rect: Variant = _o719aabd1(target)


	if rect == null or _oc8782003() or is_covered():
		caption.visible = false
		stop_pulse()

		return

	var control: Control = LessonTargets._o2b136e48(target)


	if control != _oa1e8bb39:
		stop_pulse()

		_oa1e8bb39 = control


		if _oa1e8bb39 != null:
			flash_target(_oa1e8bb39)

	caption.visible = true

	var arrow: Rect2 = _o39af5cf8(control)


	_o0885534c(rect.merge(arrow) if arrow.has_area() else rect, control)





func flash_target(control: Control) -> void :
	var arrow: bool = get_step().get(_o94477ea0, true)

	for flashed in _oc230e4b3(control):

		if flashed == control and arrow:
			ControlFlash.apply(flashed)
		else:
			ControlFlash.pulse(flashed)





func _o39af5cf8(control: Control) -> Rect2:
	var area: Rect2 = ControlFlash._o39af5cf8(control) if control != null else Rect2()


	if not area.has_area():
		return Rect2()

	return get_global_transform().affine_inverse() * area








func _o0885534c(rect: Rect2, control: Control) -> void :
	var room: Rect2 = Rect2(Vector2.ZERO, _o84628250())
	var side: String = str(get_step().get(_o4c3bddba, ""))


	if _o599f1482.has(side) and caption._od30aae27(rect, room, _o599f1482[side]):
		return

	var blocks: Array[Rect2] = get_blocks()
	var window: Variant = _oafa8bad6(control)


	if window != null:
		var outside: Array[Rect2] = blocks.duplicate()

		outside.append(window)

		if caption._o3d076ba4(rect, room, outside):
			return

	caption._o3d076ba4(rect, room, blocks)





func _oafa8bad6(control: Control) -> Variant:
	if control == null:
		return null

	var node: Node = control.get_parent()

	while node != null and not node is Menu:
		node = node.get_parent()

	if node == null:
		return null

	var frame: Control = node.get_node_or_null(^"Frame") as Control


	if frame == null or not frame.is_visible_in_tree() or not frame.is_ancestor_of(control):
		return null

	return get_global_transform().affine_inverse() * frame.get_global_rect()







func _od881701e(delta: float) -> void :

	if caption.visible or _oc8782003() or is_covered():
		hidden_seconds = 0.0

		return


	if _o0ff6e0d4(_o28975742()):
		end(false)

		return

	hidden_seconds += delta


	if hidden_seconds < _o86cd1079 or not queue.any(_o6d2c7e6b):
		return

	queue.append({"id": lesson_id, "replay": replaying, "first": leading})

	end(false)






func _o0ff6e0d4(target: String) -> bool:

	if not LessonTargets._oa4d3556d(target) or LessonTargets._o4f171a1a(target).x >= 0:
		return false

	return not LessonTargets._oc80e9e40(target)


func _o829f6f9e() -> bool:
	return caption != null and caption.visible





func _oc8782003() -> bool:

	if gui == null:
		return false


	if is_inside_tree() and not is_visible_in_tree():
		return true


	if _oc23bf038():
		return true


	if is_screen_taken():
		return true

	var prompt: Control = gui.get("prompt") as Control


	if prompt != null and prompt.is_visible_in_tree():
		return true

	return _ofd6f2a20.any( func(key: String) -> bool: return gui.is_open(key))





func is_covered() -> bool:

	if gui == null or not gui.has_method("is_lesson_covered"):
		return false

	var target: String = _o28975742()

	return gui.call("is_lesson_covered", LessonTargets._o2b136e48(target), _o37d24067(target))




static func _o37d24067(target: String) -> bool:
	return LessonTargets._oa4d3556d(target) or (LessonTargets._o2b136e48(target) == null and LessonTargets._oe9bbf86a(target) != null)



func _oc23bf038() -> bool:
	var game: Node = _o1922588d()
	var transition: Transition = game.get("transition") as Transition if game != null else null

	return transition != null and transition._o005e9a57()



func is_screen_taken() -> bool:
	var game: Node = _o1922588d()

	return game != null and game.has_method("is_screen_taken") and game.call("is_screen_taken")




func is_on_screen() -> bool:
	return caption != null and caption.is_visible_in_tree() and not _oc8782003() and not is_covered()


func _o84628250() -> Vector2:
	var parent: Control = get_parent() as Control

	return parent.size if parent != null else get_viewport_rect().size



func get_blocks() -> Array[Rect2]:
	var inverse: Transform2D = get_global_transform().affine_inverse()
	var blocks: Array[Rect2] = []

	for block in LessonTargets._ob1312bb4():
		blocks.append(inverse * block.get_global_rect())

	var player: Node2D = get_player()


	if player != null and LessonTargets._oa4d3556d(_o28975742()):
		blocks.append(_o1c181249(Rect2(player.global_position + Player._o39b2399a.position, Player._o39b2399a.size)))

	return blocks


func _o1922588d() -> Node:
	return gui.get_parent() if gui != null else null


func get_player() -> Node2D:
	var game: Node = _o1922588d()

	return game.get("player") as Node2D if game != null else null




func _o1c181249(world: Rect2) -> Rect2:
	var inverse: Transform2D = get_global_transform_with_canvas().affine_inverse()
	var canvas: Transform2D = get_viewport().get_canvas_transform()

	return inverse * (canvas * world)





func _o28975742() -> String:
	var step: Dictionary = get_step()
	var target: String = str(step.get("target", ""))
	var then: String = str(step.get("then", ""))


	if not then.is_empty() and LessonTargets._o2b136e48(then) != null:
		target = then


	if InputGlyphs._oe3f89ae6() and LessonTargets.targets.has(target + _o0d6c9b87):
		return target + _o0d6c9b87

	return target





func _o719aabd1(target: String) -> Variant:

	if target.is_empty():
		return Rect2()

	var control: Control = LessonTargets._o2b136e48(target)


	if control != null:
		return get_global_transform().affine_inverse() * control.get_global_rect()

	var node: Node2D = LessonTargets._oe9bbf86a(target)
	var world: Rect2


	if node != null:
		world = node.call("get_world_rect") if node.has_method("get_world_rect") else Rect2(node.global_position, Vector2.ZERO)


		var prompt: Control = node.get_meta(Player._o6a37ab69) as Control if node.has_meta(Player._o6a37ab69) else null


		if is_instance_valid(prompt) and prompt.is_visible_in_tree():
			world = world.merge(prompt.get_global_rect())
	else:
		var tile: Vector2i = LessonTargets._o4f171a1a(target)


		if not LessonTargets._oa4d3556d(target) or tile.x < 0:
			return null

		world = Rect2(MapParser._o66ae2dbe(tile), Vector2.ZERO)

	var rect: Rect2 = _o1c181249(world).grow_individual(_o334819d2.x, _o334819d2.y, _o334819d2.x, _o334819d2.y)


	return rect if rect.intersects(Rect2(Vector2.ZERO, _o84628250())) else null





func end(counted: bool, skipped: bool = false) -> void :
	var id: String = lesson_id

	stop_pulse()

	caption.visible = false

	step_changed.emit(id, {})


	if counted and not replaying and shown_any:
		lessons._o6a65d5af(id)

	lesson = {}
	lesson_id = ""
	replaying = false
	leading = false
	step_index = -1

	set_process(false)


	if counted:
		lesson_finished.emit(id, skipped)

	_o7f35d6d2()



func _od3424b7f() -> void :

	if lesson.is_empty():
		return

	end(step_index >= (lesson.get("steps", []) as Array).size() - 1)



func skip() -> void :

	if lesson.is_empty():
		return

	shown_any = shown_any or caption.is_visible_in_tree()

	end(true, true)




static func get_button(step: Dictionary) -> String:

	if step.has(_ofb8365bf):
		return INFO_BUTTON

	return _o83a132fb if _o8cb5b866(step) else _o6c2aa446






static func _o8cb5b866(step: Dictionary) -> bool:

	if step.get(_oe152186d, false):
		return true

	var conditions: PackedStringArray = str(step.get("until", "")).split(_oaf16c9ab, false)


	if conditions.is_empty():
		return false

	for condition in conditions:
		var trimmed: String = condition.strip_edges()


		if not trimmed.begins_with(_o0720c881) and not trimmed.begins_with(_od91ac573)\
		and trimmed != _o8af84045:
			return false

	return true



func _oa15df676() -> void :

	if lesson.is_empty():
		return

	var step: Dictionary = get_step()

	shown_any = shown_any or caption.is_visible_in_tree()

	match get_button(step):
		INFO_BUTTON:
			show_map_marker(str(step.get(_ofb8365bf, "")))

			end(true)
		_o83a132fb:

			if _o80e89e89():
				told_steps[step_index] = true

			next_step()
		_:
			skip()




func show_map_marker(key: String) -> void :

	if gui != null and gui.has_method("show_map_marker"):
		gui.call("show_map_marker", key)




func _o444254dc(pressed: bool) -> bool:
	return caption._o444254dc(pressed) if caption != null else pressed


func stop_pulse() -> void :

	if is_instance_valid(_oa1e8bb39):
		for flashed in _oc230e4b3(_oa1e8bb39):
			ControlFlash.stop(flashed)

	_oa1e8bb39 = null





static func _oc230e4b3(control: Control) -> Array[Control]:
	var controls: Array[Control] = [control]


	if control is BoxContainer:
		for child in control.get_children():
			if child is BaseButton:
				controls.append(child as Control)

	return controls








func _oaac6bb77(until: String, index: int = -1) -> bool:

	if until.is_empty():
		return false

	for condition in until.split(_oaf16c9ab, false):

		if _ofb21a8e9(condition.strip_edges(), index < 0 or index == step_index):
			return true

	return false





func _ofb21a8e9(condition: String, current: bool = true) -> bool:

	if condition.begins_with(_od91ac573):
		return not _ofb21a8e9(condition.trim_prefix(_od91ac573), current)


	if condition.begins_with(_o0720c881):
		return current and step_seconds >= float(condition.trim_prefix(_o0720c881))


	if condition == _o8af84045:
		return current and _o6d2fb764()

	var answer: Callable = LessonTargets.get_state(condition)


	if answer.is_valid():
		return answer.call()


	if condition.begins_with(_ode64e813):
		return gui != null and gui.is_open(condition.trim_prefix(_ode64e813))

	return current and facts.has(condition)


func _o6d2fb764() -> bool:
	var slot: Control = LessonTargets._o2b136e48(_o28975742())


	if slot == null or not "cooldown" in slot:
		return false

	var cooling: bool = (slot.get("cooldown") as Control).visible


	if cooling:
		cooling_seen = true

	return cooling_seen and not cooling




func _ob04e26e7(fact: String) -> void :

	if lesson.is_empty():
		return

	facts[fact] = true




func _o1a43180e(info: Dictionary) -> void :

	if info.get("opcode") != Opcodes.Effect.Add:
		return

	var names: Array = Modules.Effects.keys()
	var effect: int = int(info.get("type", -1))


	if effect >= 0 and effect < names.size():
		lessons.report(_oefd13a7a % str(names[effect]).to_lower())




func _ob566aeff(info: Dictionary) -> void :

	if info.get("opcode") != Opcodes.Equipment.Equip:
		return

	lessons.report(_o2167217a % _o90a215e6)
	lessons.report(_o2167217a % str(info.get("key", "")))




func _input(event: InputEvent) -> void :

	if lesson.is_empty() or event.is_echo():
		return

	for condition in str(get_step().get("until", "")).split(_oaf16c9ab, false):

		if condition.begins_with(_o77658f83) and event.is_action_pressed(condition.trim_prefix(_o77658f83)):
			facts[condition] = true


func _exit_tree() -> void :
	stop_pulse()

	if NetEvents.effect_received.is_connected(_o1a43180e):
		NetEvents.effect_received.disconnect(_o1a43180e)

	if NetEvents.equipment_updated.is_connected(_ob566aeff):
		NetEvents.equipment_updated.disconnect(_ob566aeff)

	if lessons != null and lessons.cleared.is_connected(_o75de1306):
		lessons.cleared.disconnect(_o75de1306)

	if lessons != null and lessons.definitions_replaced.is_connected(_od9fa12d6):
		lessons.definitions_replaced.disconnect(_od9fa12d6)


func _process(delta: float) -> void :

	if lesson.is_empty():
		return


	var on_screen: bool = is_on_screen()

	if on_screen:
		shown_any = true


	if _o80e89e89():
		var before: int = step_index

		go_to_state_step()


		if lesson.is_empty() or step_index != before:
			return

	elif _oaac6bb77(str(get_step().get("until", ""))):
		next_step()

		return



	if on_screen:
		step_seconds += delta

	_o6f72f947()
	_od881701e(delta)
