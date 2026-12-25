extends Node

























var enabled: bool = false


var bot_name: String = "bot"


var heartbeat_interval: float = 2.0


var log_moves: bool = false


var wander_enabled: bool = false


var wander_radius: int = 8


var wander_interval: float = 4.0


var heartbeat_accum: float = 0.0
var wander_accum: float = 0.0


var packet_counts: Dictionary = {}


var game_seen: bool = false






const _o68498520: String = "--botlog"


const _oe27e1861: String = "BOT_LOG"


const _o707d68bd: String = "BOTLOG "


const _oe5c1726b: int = 12


const _o197c4bd9: int = 16


const _o871a05ca: int = 5






func _ready() -> void :
	enabled = _o5f606410()

	if not enabled:
		set_process(false)
		return

	_o54addcb3()
	_o4b009a97()

	emit_line("boot", {
		"heartbeat": heartbeat_interval, 
		"moves": log_moves, 
		"wander": wander_enabled, 
		"wander_radius": wander_radius, 
		"wander_interval": wander_interval
	})




func _o5f606410() -> bool:
	if OS.get_cmdline_args().has(_o68498520) or OS.get_cmdline_user_args().has(_o68498520):
		return true

	return OS.get_environment(_oe27e1861) == "1"


func _o54addcb3() -> void :
	var _0: PackedStringArray = OS.get_cmdline_args() + OS.get_cmdline_user_args()

	for _1 in _0:
		if _1 == "--botlog-moves":
			log_moves = true
		elif _1 == "--bot-wander":
			wander_enabled = true
		elif _1.begins_with("--botlog-heartbeat="):
			heartbeat_interval = maxf(0.25, float(_1.get_slice("=", 1)))
		elif _1.begins_with("--bot-wander-radius="):
			wander_radius = maxi(2, int(_1.get_slice("=", 1)))
		elif _1.begins_with("--bot-wander-interval="):
			wander_interval = maxf(0.5, float(_1.get_slice("=", 1)))
		elif _1.begins_with("--agent-user="):

			bot_name = _1.get_slice("=", 1)





func _o4b009a97() -> void :
	NetEvents.entity_received.connect(_oba980118)
	NetEvents.hit_received.connect(_obb338848)
	NetEvents.chat_received.connect(_o611ca5f7)
	NetEvents.notification_received.connect(_o2fc84c8c)
	NetEvents.packet_received.connect(_o2bb0e6c9)





func _oba980118(_2: Dictionary) -> void :
	for _3 in _2.get("spawns", []):
		emit_line("spawn", {
			"instance": str(_3.get("instance", "")), 
			"key": str(_3.get("key", "")), 
			"x": _3.get("x", -1), 
			"y": _3.get("y", -1)
		})

	for _4 in _2.get("despawns", []):
		emit_line("despawn", {"instance": str(_4.get("instance", _4))})


func _obb338848(_5: Dictionary) -> void :
	emit_line("hit", {
		"instance": str(_5.get("instance", "")), 
		"target": str(_5.get("target", "")), 
		"damage": _5.get("damage", 0)
	})



func _o611ca5f7(_6: Dictionary) -> void :
	emit_line("chat", {
		"source": str(_6.get("source", "")), 
		"message": str(_6.get("message", ""))
	})


func _o2fc84c8c(_7: Dictionary) -> void :
	emit_line("notify", {"message": str(_7.get("message", ""))})




func _o2bb0e6c9(_8: int, _9: Dictionary) -> void :
	packet_counts[_8] = int(packet_counts.get(_8, 0)) + 1

	if log_moves and _8 == Packets.Movement:
		emit_line("move", {
			"instance": str(_9.get("instance", "")), 
			"x": _9.get("x", -1), 
			"y": _9.get("y", -1)
		})





func _o8f828c76(_10: GameBase) -> void :
	var _11: Node2D = _10.player
	var _12: Array = _10.entities._odf409941(_11.grid_position, _o197c4bd9)
	var _13: Array = []

	for _14 in _12:
		if _14.instance == Modules.INSTANCE:
			continue

		_13.append({
			"instance": str(_14.instance), 
			"gx": _14.grid_position.x, 
			"gy": _14.grid_position.y, 
			"px": snappedf(_14.position.x, 0.1), 
			"py": snappedf(_14.position.y, 0.1)
		})

		if _13.size() >= _oe5c1726b:
			break

	emit_line("heartbeat", {
		"self_instance": str(_11.instance), 
		"gx": _11.grid_position.x, 
		"gy": _11.grid_position.y, 
		"px": snappedf(_11.position.x, 0.1), 
		"py": snappedf(_11.position.y, 0.1), 
		"moving": _11.movement_controller.is_moving() if _11.movement_controller else false, 
		"rtt": Network.rtt, 
		"jitter": Network.jitter, 
		"entities": _13, 
		"packets": packet_counts.duplicate()
	})

	packet_counts.clear()




func wander(_15: GameBase) -> void :
	var _16: Node2D = _15.player


	if _16.movement_mode == Modules.MovementMode.Free:
		var _17: Object = _16.movement_controller

		if _17 and _17.has_method("set_movement_vector"):
			_16._o2dfba0f7 = true
			_17.set_movement_vector(Vector2.from_angle(randf() * TAU))

		return

	if _16.movement_controller and _16.movement_controller.is_moving():
		return


	for _18 in _o871a05ca:
		var _19: Vector2i = Vector2i(randi_range( - wander_radius, wander_radius), randi_range( - wander_radius, wander_radius))
		var _20: Vector2i = _16.grid_position + _19

		if _15.map._o79947f6d(_20):
			continue

		var _21: Array[Vector2i] = _15.map._o787554f5(_16.grid_position, _20)

		if _21.size() <= 1:
			continue

		_16._o2dfba0f7 = false
		_16.move(_21, Vector2.ZERO, Enums.MovementOrigin.Click)

		emit_line("wander", {"gx": _20.x, "gy": _20.y, "path": _21.size()})
		return





func emit_line(_22: String, _23: Dictionary) -> void :
	var _24: Dictionary = {
		"t": int(Time.get_unix_time_from_system() * 1000.0), 
		"bot": bot_name, 
		"ev": _22
	}

	_24.merge(_23)

	print(_o707d68bd + JSON.stringify(_24))




func _process(_25: float) -> void :
	var _26: GameBase = get_tree().current_scene as GameBase

	if _26 == null or _26.player == null:
		return

	if not game_seen:
		game_seen = true
		emit_line("game_ready", {"self_instance": str(_26.player.instance)})

	heartbeat_accum += _25

	if heartbeat_accum >= heartbeat_interval:
		heartbeat_accum = 0.0
		_o8f828c76(_26)

	if wander_enabled:
		wander_accum += _25

		if wander_accum >= wander_interval:
			wander_accum = 0.0
			wander(_26)
