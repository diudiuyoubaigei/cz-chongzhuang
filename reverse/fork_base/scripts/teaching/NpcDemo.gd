class_name NpcDemo

extends Node












var npc: NPC
var demo: Dictionary = {}


var home: Vector2 = Vector2.ZERO
var _od8fc58c4: Orientation.Points = Orientation.Points.Down


var tween: Tween


var running: bool = false


var rng: RandomNumberGenerator = RandomNumberGenerator.new()


var holding: bool = false



var _o29d9d8f6: Node2D


var _oe0b8b173: bool = false
var feet_depth: float = 0.0






const _o6988e785: float = 2.0



const _oc8cdda19: Dictionary = {
	"walk": "walk", 
	"run": "walk", 
	"attack": "attack", 
	"chop": "attack", 
	"mine": "attack", 
	"cook": "idle", 
	"cast": "attack", 
	"bow": "attack_bow", 
	"fish": "attack", 
	"idle": "idle"
}


const _o6c551ed1: Dictionary = {
	"up": Orientation.Points.Up, 
	"down": Orientation.Points.Down, 
	"left": Orientation.Points.Left, 
	"right": Orientation.Points.Right
}


const _ob22da92e: float = 0.45
const _oe848fbfe: float = 0.26


const _o5b3e0ab4: float = 0.8
const _oca4df19f: float = 0.6


const _oc0ced366: String = "dash"
const _oca97dd18: float = 0.24
const _od1549bd5: float = 1.2


const _o03b68c02: float = 0.5



const _o85f094ab: String = "fish"
const _o038f2572: float = 8.0
const _ob1172300: int = 4



const _o7028f705: String = "cook"
const _o86e92089: int = 3


const _o65666cb6: float = 6.0
const _o177b0ca4: float = 10.0


const _o1adbde23: Enums.Skills = Enums.Skills.Cooking









func start(_0: NPC, _1: Dictionary) -> void :
	npc = _0
	demo = _1
	home = npc.position
	_od8fc58c4 = npc.animation.orientation

	_o8160b8f7()





func _o3501a647(_2: String) -> void :
	var _3: PlayerAnimation = npc.animation as PlayerAnimation if is_instance_valid(npc) else null


	if _3 == null or (_2.is_empty() and not holding):
		return

	holding = not _2.is_empty()

	_3._ob6d7ccbb(_2)



func _o8160b8f7() -> void :
	stop_tween()

	running = true

	_o3501a647(str(demo.get("hold", "")))

	var _4: Array = demo.get("path", [])


	if _4.is_empty():
		perform_action()

	elif _o4e8464ca():
		perform_walk(_4)

	else:
		tween = create_tween()

		_o4c816e67(get_route(_4), home, _o0167be3b(_4))

		tween.finished.connect(perform_action)


func _o4e8464ca() -> bool:
	return _oc8cdda19.get(str(demo.get("play", "idle")), "idle") == "walk"




func perform_walk(_5: Array) -> void :
	var _6: bool = demo.get("loop", true)
	var _7: Array[Vector2] = get_route(_5)
	var _8: Array[bool] = _o0167be3b(_5)

	tween = create_tween()


	if _6:
		tween.set_loops()

	_o4c816e67(_7, home, _8)



	if _6:
		var _9: Array[Vector2] = _o38ecad4c(_7)
		var _10: Array[bool] = _8.duplicate()

		_10.reverse()

		_o4c816e67(_9, _7.back(), _10)

	tween.finished.connect(_ob4a5e2ab)


func perform_action() -> void :
	tween = create_tween()

	var _11: String = str(demo.get("play", ""))


	if _oc670f5a1():
		add_batch()
		tween.finished.connect(perform_action if demo.get("loop", true) else _ob4a5e2ab)

		return


	if demo.get("loop", true):
		tween.set_loops()


	if _11 == _o85f094ab:
		add_cast()
	else:
		add_swing()

	tween.finished.connect(_ob4a5e2ab)




func get_route(_12: Array) -> Array[Vector2]:
	var _13: Array[Vector2] = []

	for _14 in _12:
		_13.append(Vector2(MapParser._o66ae2dbe(Vector2i(int(_14[0]), int(_14[1])))))

	return _13





func _o38ecad4c(_15: Array[Vector2]) -> Array[Vector2]:
	var _16: Array[Vector2] = _15.duplicate()

	_16.pop_back()
	_16.reverse()
	_16.append(home)

	return _16




func _o0167be3b(_17: Array) -> Array[bool]:
	var _18: Array[bool] = []

	for _19 in _17:
		_18.append((_19 as Array).size() > 2 and str(_19[2]) == _oc0ced366)

	return _18


func _o3ff5c169() -> Orientation.Points:
	return _o6c551ed1.get(str(demo.get("facing", "down")), Orientation.Points.Down)


func add_swing() -> void :
	var _20: String = _oc8cdda19.get(str(demo.get("play", "idle")), "idle")
	var _21: Orientation.Points = _o3ff5c169()

	tween.tween_callback(npc.set_orientation.bind(_21))
	tween.tween_callback(play_clip.bind(_20))
	tween.tween_interval(_o03b68c02 + _oca4df19f)






func add_cast() -> void :
	var _22: Entity = _oead02bba()
	var _23: Orientation.Points = _o3ff5c169()


	if _22 != null:
		_23 = Utils.get_orientation(npc.grid_position, _22.grid_position)

	tween.tween_callback(npc.set_orientation.bind(_23))
	tween.tween_callback(play_clip.bind("attack"))
	tween.tween_callback(hold_rod.bind(_22.instance if _22 != null else ""))
	tween.tween_interval(_o03b68c02)
	tween.tween_callback(play_clip.bind("idle"))
	tween.tween_interval(_o038f2572)
	tween.tween_callback(_o7509326c)
	tween.tween_interval(_oca4df19f)



func _oc670f5a1() -> bool:
	var _24: String = str(demo.get("play", ""))


	if _24 == _o7028f705:
		return true

	return _24 != _o85f094ab and not str(demo.get("item", "")).is_empty()





func add_batch() -> void :
	var _25: Orientation.Points = _o3ff5c169()
	var _26: String = _oc8cdda19.get(str(demo.get("play", "idle")), "idle")
	var _27: bool = _26 != "idle"

	tween.tween_callback(npc.set_orientation.bind(_25))
	tween.tween_callback(play_clip.bind("idle"))
	tween.tween_interval(rng.randf_range(_o65666cb6, _o177b0ca4))

	for _28 in range(_o86e92089, 0, -1):
		tween.tween_callback(show_batch.bind(_28))


		if _27:
			tween.tween_callback(play_clip.bind(_26))

		tween.tween_interval(_o94fae624() / 1000.0)

	tween.tween_callback(show_batch.bind(0))
	tween.tween_callback(play_clip.bind("idle"))




func show_batch(_29: int) -> void :
	var _30: EntityInfo = npc.entity_info
	var _31: String = str(demo.get("item", ""))


	if _30 == null or _31.is_empty():
		return


	var _32: int = 0 if Modules.GameSettings.hide_others_crafting else _29

	_30._oecc1abbe(_31, _32, _o86e92089, _o94fae624(), _ofaef0856(_31))


	_30._o993e02fb(_32 > 0)





func _ofaef0856(_33: String) -> Enums.Skills:
	var _34: Dictionary = Utils._o7344b4e1 if Utils._o7344b4e1 is Dictionary else {}

	for _35 in _34:

		if (_34[_35] as Dictionary).has(_33):
			return Enums.Skills.get(str(_35).capitalize(), _o1adbde23)

	return _o1adbde23


func _o94fae624() -> int:
	return int(demo.get("ms", 0))



func _oead02bba() -> Entity:
	var _36: Node = npc.get_parent()
	var _37: Variant = _36.get("entities") if _36 != null else null


	if not _37 is Dictionary:
		return null

	var _38: Entity = null
	var _39: int = _ob1172300 + 1

	for _40 in (_37 as Dictionary).values():

		if not is_instance_valid(_40) or not _40 is Entity or not (_40 as Entity)._obf8e9984():
			continue

		var _41: int = Utils._oc8e552cf((_40 as Entity).grid_position, npc.grid_position)


		if _41 < _39:
			_38 = _40 as Entity
			_39 = _41

	return _38





func hold_rod(_42: String) -> void :
	npc.fishing = true
	npc.fishing_spot = _42


func _o7509326c() -> void :
	npc.fishing = false
	npc.fishing_spot = ""







func _o4c816e67(_43: Array[Vector2], _44: Vector2, _45: Array[bool] = []) -> void :
	var _46: float = _oe848fbfe if demo.get("play", "walk") == "run" else _ob22da92e
	var _47: Vector2 = _44
	var _48: float = float(MapParser.tile_size)

	for _49 in _43.size():
		var _50: Vector2 = _43[_49]
		var _51: float = maxf(_47.distance_to(_50) / _48, 1.0)


		if _47.is_equal_approx(_50):
			continue

		tween.tween_callback(_o8c84175c.bind(_47, _50))


		if _49 < _45.size() and _45[_49]:
			tween.tween_callback(burst.bind(_47, _50))
			tween.tween_property(npc, "position", _50, _oca97dd18).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
			tween.tween_callback(play_clip.bind("idle"))
			tween.tween_interval(_od1549bd5)
		else:
			tween.tween_callback(play_clip.bind("walk"))
			tween.tween_property(npc, "position", _50, _51 * _46)

		_47 = _50

	tween.tween_callback(play_clip.bind("idle"))
	tween.tween_interval(_o5b3e0ab4)






func burst(_52: Vector2, _53: Vector2) -> void :
	StateHub._o640ec88c(npc, roundi(_oca97dd18 * 1000.0), _53 - _52)

	var _54: GameBase = get_tree().current_scene as GameBase
	var _55: AmbientController = _54.get("ambient") as AmbientController if _54 != null else null


	if _55 != null and _55._o7fb255fe != null:
		var _56: float = float(MapParser.tile_size)

		_55._o7fb255fe._o860fd76d(npc, Vector2i((_52 / _56).floor()), Vector2i((_53 / _56).floor()))





func _o8c84175c(_57: Vector2, _58: Vector2) -> void :
	var _59: Vector2 = _58 - _57


	if _59.is_zero_approx():
		return

	npc.set_orientation(Utils._obaf59835(_59))




func play_clip(_60: String) -> void :
	npc.animation.play("idle" if _60 != "idle" else "walk")
	npc.animation.play(_60)


func replay() -> void :
	stop()
	_o8160b8f7()


func _ob4a5e2ab() -> void :
	running = false

	play_clip("idle")


func stop() -> void :
	stop_tween()

	running = false


	if not is_instance_valid(npc):
		return


	if _oe0b8b173 and npc.entity_info != null:
		npc.entity_info._o7253aea8(0.0)

	_oe0b8b173 = false

	npc.position = home
	npc.set_orientation(_od8fc58c4)

	_o7509326c()
	_o3501a647("")


	if _oc670f5a1():
		show_batch(0)

	play_clip("idle")




func refresh_plate() -> void :

	if not is_instance_valid(npc) or npc.entity_info == null:
		return

	var _61: bool = _o45d7756b()


	if _61 and not _oe0b8b173:
		feet_depth = _o82f5b3e9()


	if not _61 and not _oe0b8b173:
		return

	_oe0b8b173 = _61


	npc.entity_info._o7253aea8(feet_depth if _61 else 0.0)


func _o45d7756b() -> bool:

	if not is_instance_valid(_o29d9d8f6):
		return false

	var _62: Vector2 = npc.global_position - _o29d9d8f6.global_position
	var _63: float = float(MapParser.tile_size)

	return _62.y >= 0.0 and _62.y <= _63 * 1.5 and absf(_62.x) <= _63


func _o82f5b3e9() -> float:
	var _64: EntityInfo = npc.entity_info
	var _65: Rect2 = npc.measure_artwork_bounds()
	var _66: Sprite2D = npc.animation.base_sprite


	var _67: float = npc.to_local(_66.to_global(_66.offset + Vector2(0.0, _65.end.y))).y

	return maxf(_67 + _o6988e785 - _64.position.y, 0.0) / _64.scale.y


func stop_tween() -> void :

	if tween != null and tween.is_valid():
		tween.kill()

	tween = null


func _process(_68: float) -> void :
	refresh_plate()
