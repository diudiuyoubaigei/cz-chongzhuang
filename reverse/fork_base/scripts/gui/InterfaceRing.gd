class_name InterfaceRing

extends Menu

















@onready var slices: Control = $"Slices"


@onready var _o7e907775: Label = $"Selection"


@onready var _o62a9ec09: Label = $"Hints/Pointer"
@onready var _o6a205f3a: Label = $"Hints/Buttons"






var _oc6bfea2f: PackedScene = preload("res://resources/interface_ring_slice.tscn")


var buttons: Array[InterfaceRingSlice] = []


var selected_index: int = -1







const _o9838b478: int = 12






const _oc96461ef: Array[String] = [
	"inventory", "world_map", "skills", "abilities", 
	"quests", "chatbox", "profile", "settings", 
	"social", "guilds", "collection_log", "divinity"
]


const _oda9b733f: Array[String] = ["exchange"]



const _o6d1c85fa: Dictionary = {
	"friends": "social", 
	"equipment_screen": "profile"
}


const _ob67709ae: Dictionary = {
	"inventory": "INVENTORY", 
	"skills": "SKILLS", 
	"abilities": "ABILITIES", 
	"quests": "QUESTS", 
	"world_map": "WORLD_MAP", 
	"profile": "PROFILE", 
	"settings": "SETTINGS", 
	"social": "SOCIAL", 
	"guilds": "GUILDS", 
	"collection_log": "COLLECTION_LOG", 
	"divinity": "DIVINITY", 
	"adventuring": "ADVENTURING_NAME", 
	"exchange": "EXCHANGE", 
	"chatbox": "CHAT", 
	"housing": "HOUSING"
}


const _od568eb28: float = 0.27


const _oec04af8e: float = 12.0


const _o27735cfb: float = 8.0





const _o324d9827: float = 0.35







const _o98144608: float = 0.07






signal slice_selected(key: String)






func _ready() -> void :
	focusable = false

	slices.resized.connect(_o0eba40ce)


	InputDeviceManager.device_changed.connect(_o30c05478)

	_odfa75d78()


func open() -> void :
	selected_index = -1

	_oe45ef305()
	_o0eba40ce()
	_o6b9e0abb()
	refresh_hints()

	super ()






func refresh_hints() -> void :
	var _0: String = tr("OPEN") if Modules.GameSettings.interface_ring_toggle else tr("RELEASE_TO_OPEN")

	_o62a9ec09.text = tr("POINT_WITH_STICK")
	_o6a205f3a.text = "%s  %s   %s  %s" % [
		InputDeviceManager._oc11e5cab("interface_ring"), _0, 
		InputDeviceManager._oc11e5cab("ui_cancel"), tr("CANCEL")
	]


func _o30c05478(_1: int) -> void :
	refresh_hints()




func commit() -> void :
	var _2: String = _o2e754f62()

	close()

	if _2 != "":
		slice_selected.emit(_2)






func _occ27eabe() -> void :
	var _3: Vector2 = InputDeviceManager._ob91db638(true)

	if _3.length() < _o324d9827:
		_3 = InputDeviceManager._ob91db638(false)

	if _3.length() < _o324d9827:
		return

	var _4: float = _3.angle()
	var _5: float = TAU / _o9838b478


	if selected_index >= 0 and absf(angle_difference(_4, _o226adebd(selected_index))) <= _5 * 0.5 + _o98144608:
		return

	_of29597ed(int(round(fmod(_4 + PI * 0.5 + TAU, TAU) / _5)) % _o9838b478)


func _of29597ed(_6: int) -> void :
	if selected_index == _6:
		return

	selected_index = _6

	for _7 in buttons.size():
		buttons[_7]._ocf880670(_7 == _6)

	_o6b9e0abb()


func _o2e754f62() -> String:
	if selected_index < 0 or selected_index >= buttons.size():
		return ""

	return buttons[selected_index].interface_key


func _o6b9e0abb() -> void :
	var _8: String = _o2e754f62()

	_o7e907775.text = tr(_ob67709ae.get(_8, "")) if _8 != "" else ""


func _odfa75d78() -> void :
	for _9 in _o9838b478:
		var _10: InterfaceRingSlice = _oc6bfea2f.instantiate() as InterfaceRingSlice

		slices.add_child(_10)
		buttons.append(_10)

		_10.pressed.connect(_o8cad1438.bind(_9))

	_oe45ef305()


func _oe45ef305() -> void :
	var _11: Array = _o1231167c()

	for _12 in buttons.size():
		var _13: String = _11[_12] if _12 < _11.size() else ""

		buttons[_12].bind(_13, tr(_ob67709ae.get(_13, _13.to_upper())))
		buttons[_12]._ocf880670(false)
		buttons[_12].visible = _13 != ""






func _o1231167c() -> Array:
	var _14: Array = Modules.GameSettings.interface_ring
	var _15: Array = _o89b07c44(_14) if _14.size() == _o9838b478 else _oc96461ef

	if not is_inside_house() or _15.has("housing"):
		return _15

	var _16: Array = _15.duplicate()
	var _17: int = _16.find("collection_log")

	if _17 == -1:
		return _15

	_16[_17] = "housing"

	return _16







func _o89b07c44(_18: Array) -> Array:
	var _19: Array = _18.duplicate()

	for _20 in _19.size():
		if _19[_20] in _o6d1c85fa:
			_19[_20] = _o6d1c85fa[_19[_20]]


	for _21 in _19.size():
		if _19.find(_19[_21]) == _21 and not _19[_21] in _oda9b733f:
			continue

		_19[_21] = _oc80129a2(_19)

	return _19




func _oc80129a2(_22: Array) -> String:
	for _23 in _oc96461ef:
		if not _23 in _22:
			return _23

	return "world_map"






func is_inside_house() -> bool:
	var _24: Control = UIManager._ocbc7a7da("housing")

	return is_instance_valid(_24) and _24.is_inside_house





func _o0eba40ce() -> void :
	if buttons.is_empty():
		return

	var _25: Vector2 = slices.size * 0.5
	var _26: Vector2 = Vector2.ZERO

	for _27 in buttons:
		_27.size = _27.get_combined_minimum_size()
		_26 = _26.max(_27.size)

	var _28: float = minf(
		_25.x - _26.x * 0.5 - _oec04af8e, 
		_25.y - _26.y * 0.5 - _oec04af8e
	)



	var _29: float = (_26.x + _o27735cfb) / (2.0 * sin(PI / _o9838b478))
	var _30: float = maxf(minf(slices.size.x, slices.size.y) * _od568eb28, _29)
	var _31: float = minf(_30, maxf(_28, 0.0))

	for _32 in buttons.size():
		buttons[_32].position = _25 + Vector2.RIGHT.rotated(_o226adebd(_32)) * _31 - buttons[_32].size * 0.5


func _o226adebd(_33: int) -> float:
	return TAU * _33 / _o9838b478 - PI * 0.5


func _o8cad1438(_34: int) -> void :
	selected_index = _34

	commit()


func _process(_35: float) -> void :
	if not visible:
		return

	_occ27eabe()
