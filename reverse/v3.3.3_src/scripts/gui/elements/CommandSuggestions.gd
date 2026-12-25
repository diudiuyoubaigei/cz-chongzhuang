class_name CommandSuggestions

extends PanelContainer













@onready var list: VBoxContainer = $"List"


@onready var more: Label = $"List/More"







var matches: PackedStringArray = PackedStringArray()


var selected: int = -1


var window_start: int = 0



var head: String = ""



var muted: bool = false
var _obd322f0c: String = ""






var rows: Array[Button] = []







signal completion_picked






func _ready() -> void :
	for _0 in list.get_children():
		if _0 is Button:
			rows.append(_0)
			_0.pressed.connect(_o4ad0108a.bind(rows.size() - 1))








func refresh(_1: String) -> void :
	matches = PackedStringArray()
	selected = -1
	window_start = 0


	if not _1.begins_with("/"):
		return dismiss()

	var _2: PackedStringArray = _1.substr(1).split(" ", true)

	if _2.is_empty():
		return dismiss()


	var _3: String = _2[_2.size() - 1]
	var _4: String = _3.to_lower()

	head = _1.substr(0, _1.length() - _3.length())


	if muted:
		if head == _obd322f0c:
			visible = false
			return

		muted = false


	var _5: PackedStringArray = (
		PackedStringArray(Modules._o3921a4bc.keys()) if _2.size() == 1 else _oe4441638(_2)
	)

	var _6: PackedStringArray = PackedStringArray()
	var _7: PackedStringArray = PackedStringArray()
	var _8: PackedStringArray = PackedStringArray()

	for _9 in _5:
		var _10: String = _9.to_lower()


		if _10 == _4:
			_6.append(_9)
		elif _10.begins_with(_4):
			_7.append(_9)
		elif _10.contains(_4):
			_8.append(_9)

	if _6.is_empty() and _7.is_empty() and _8.is_empty():
		return dismiss()

	_7.sort()
	_8.sort()



	matches = _6
	matches.append_array(_7)
	matches.append_array(_8)

	render()





func _oe4441638(_11: PackedStringArray) -> PackedStringArray:
	var _12: String = _11[0].to_lower()

	if not Modules._o3921a4bc.has(_12):
		return PackedStringArray()

	var _13: Array = Modules._o3921a4bc[_12]
	var _14: int = _11.size() - 2


	if _14 < 0 or _14 >= _13.size():
		return PackedStringArray()

	var _15: Dictionary = _13[_14]


	if not _15.values.is_empty():
		return PackedStringArray(_15.values)

	return _o67203ade(_15.source)





func _o67203ade(_16: String) -> PackedStringArray:
	match _16:
		"player":
			return _o020b3c0a()
		"item":
			return PackedStringArray(Utils.item_definitions.keys())
		"mob":
			return PackedStringArray(Utils.mob_definitions.keys())
		"npc":
			return PackedStringArray(Utils.npc_definitions.keys())

	return PackedStringArray()







func _o020b3c0a() -> PackedStringArray:
	var _17: Game = get_tree().current_scene as Game
	var _18: PackedStringArray = PackedStringArray()

	if _17 == null:
		return _18

	for _19 in _17.entities.entities.values():
		if _19.is_player() and not _19.display_name.is_empty():
			_18.append(_19.display_name)

	return _18




func move(_20: int) -> void :
	if matches.is_empty():
		return


	if selected == -1:
		selected = 0 if _20 > 0 else matches.size() - 1
	else:
		selected = wrapi(selected + _20, 0, matches.size())

	render()


func render() -> void :
	if matches.is_empty():
		return dismiss()

	var _21: int = rows.size()


	if selected >= 0:
		if selected < window_start:
			window_start = selected
		elif selected >= window_start + _21:
			window_start = selected - _21 + 1

	window_start = clampi(window_start, 0, maxi(0, matches.size() - _21))

	for _22 in range(rows.size()):
		var _23: int = window_start + _22
		var _24: Button = rows[_22]

		_24.visible = _23 < matches.size()

		if not _24.visible:
			continue

		_24.text = matches[_23]
		_24.button_pressed = _23 == selected

	var _25: int = matches.size() - window_start - _21


	more.visible = _25 > 0
	more.text = "+%d" % _25

	visible = true


func dismiss() -> void :
	matches = PackedStringArray()
	selected = -1
	window_start = 0
	visible = false
	muted = false



func mute() -> void :
	var _26: String = head

	dismiss()

	muted = true
	_obd322f0c = _26


func _oe5fc0cd4() -> void :
	muted = false




func _ob957e14b() -> String:
	if selected < 0 or selected >= matches.size():
		return ""

	return head + matches[selected]










func _of8389c18(_27: String) -> bool:
	if not _27.begins_with("/"):
		return false

	var _28: PackedStringArray = _27.substr(1).split(" ", true)

	if _28.is_empty():
		return false

	var _29: String = _28[0].to_lower()

	if not Modules._o3921a4bc.has(_29):
		return false

	var _30: Array = Modules._o3921a4bc[_29]


	return _28.size() - 1 < _30.size()





func _o2758afff() -> String:
	if matches.is_empty():
		return ""

	if selected < 0:
		selected = 0

	return _ob957e14b()


func is_open() -> bool:
	return visible and not matches.is_empty()





func _oe0f30a95() -> bool:
	return is_open() and selected >= 0


func _oc8b2697f() -> int:
	return matches.size()




func _o4ad0108a(_31: int) -> void :
	selected = window_start + _31

	completion_picked.emit()
