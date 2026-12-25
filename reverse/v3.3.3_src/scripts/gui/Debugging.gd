class_name Debugging

extends ListInterface
















@onready var _oab8d8f10: Label = $"Labels/Position"
@onready var _o4f2f4270: Label = $"Labels/Mouse Position"
@onready var character_info_label: Label = $"Labels/Character Info"
@onready var target_info_label: Label = $"Labels/Target Info"
@onready var _ob96b0599: Label = $"Labels/Packets"
@onready var _o5da19e7a: Label = $"Labels/Render"








const _o68becd74: String = "Main"






signal shader_parameter(name: String, value: Variant)






func _ready() -> void :
	list_container = $"Frame/Scroll/List"
	row_scene = preload("res://resources/debugging_teleport_category.tscn")

	super._ready()












func _oe256d0c5(_0: Array, _1: Array) -> void :
	var _2: Dictionary = {}

	for _3 in range(_0.size()):
		var _4: String = str(_1[_3]) if _3 < _1.size() else _o68becd74

		if not _2.has(_4):
			_2[_4] = []

		_2[_4].append({"name": str(_0[_3]), "index": _3})

	var _5: Array = []


	for _6 in _2:
		_5.append({"key": _6, "teleports": _2[_6]})

	set_items(_5)





func populate_row(_7: Node, _8: Dictionary) -> void :
	var _9: TeleportCategoryElement = _7 as TeleportCategoryElement

	_9.name = _8.key
	_9.populate(_8)

	if not _9.teleport_pressed.is_connected(_oa2cfb693):
		_9.teleport_pressed.connect(_oa2cfb693)




func _oa2cfb693(_10: int) -> void :
	Network.send(Packets.Teleporter, -1, {
		"index_short": _10
	})


func toggle() -> void :
	if is_visible():
		hide()
	else:
		show()


	position.x = 384 if Modules._o5e6ea8bc else 0


func _o51d2c43d(_11: Vector2i, _12: Vector2, _13: int) -> void :
	var _14: int = _11.x + _11.y * _13
	var _15: String = "%.2f" % (_12.x / MapParser.tile_size)
	var _16: String = "%.2f" % (_12.y / MapParser.tile_size)

	_oab8d8f10.text = "pos: " + _15 + ", " + _16 + " | grid: " + str(_11.x) + ", " + str(_11.y) + " | idx: " + str(_14)


func _o1710c725(_17: Vector2i, _18) -> void :
	var _19 = _17.x + _17.y * _18

	_o4f2f4270.text = "x: " + str(_17.x) + ", y: " + str(_17.y) + ", index: " + str(_19)


func _o25841773(_20: int, _21: int, _22: float) -> void :
	character_info_label.text = "Speed: " + str(_20) + "px/s | Atk: " + str(_21) + "ms | Range: " + str(_22)


func _o01b26d8f(_23: Vector2i, _24: String) -> void :
	target_info_label.text = "Target: " + _24 + ", x: " + str(_23.x) + ", y: " + str(_23.y)


func _o072162ae() -> void :
	target_info_label.text = "Target: None"


func _od1f77218(_25: Variant, _26: String) -> void :
	shader_parameter.emit(_26, _25)







func _odd922a1d() -> void :
	var _27: int = RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME)
	var _28: int = RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME)
	var _29: float = Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
	var _30: float = Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0

	_o5da19e7a.text = "FPS: %d | draws: %d | items: %d | proc: %.2fms | phys: %.2fms" % [
		Engine.get_frames_per_second(), _27, _28, _29, _30]



func _process(_31: float) -> void :
	super._process(_31)

	if not visible:
		return

	_ob96b0599.text = "In: " + str(Network.final_incoming_packets_per_second) + "b/s "
	_ob96b0599.text += "Out: " + str(Network.final_outgoing_packets_per_second) + "b/s"

	_odd922a1d()
