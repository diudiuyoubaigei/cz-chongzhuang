class_name HotbarChords

extends RefCounted

















var consumed: Dictionary = {}


var _o9f206f95: Dictionary = {}


var _o76784a49: Layer = Layer.NONE


var latched_layer: Layer = Layer.NONE






enum Layer{NONE, HOTBAR, UTILITY}




const _o3579f04e: Array[int] = [
	JOY_BUTTON_A, 
	JOY_BUTTON_B, 
	JOY_BUTTON_X, 
	JOY_BUTTON_Y, 
	JOY_BUTTON_DPAD_UP, 
	JOY_BUTTON_DPAD_RIGHT, 
	JOY_BUTTON_DPAD_DOWN, 
	JOY_BUTTON_DPAD_LEFT, 
	JOY_BUTTON_RIGHT_SHOULDER
]



const _oda350fca: Array[String] = [
	"heal", 
	"loot_all", 
	"mount", 
	"quick_divinity", 
	"zoom_in", 
	"cycle_target", 
	"zoom_out", 
	"cycle_target_previous", 
	""
]




const _ob43ce0f9: Array[String] = [
	"heal", 
	"loot_all", 
	"build_grid", 
	"build_eyedropper", 
	"zoom_in", 
	"build_redo", 
	"zoom_out", 
	"build_undo", 
	""
]








func _o66e85d24() -> Layer:
	if Modules.GameSettings.controller_toggle_modifiers:
		return _o09f8f8f0()

	if Input.is_action_pressed("hotbar_page_1"):
		return Layer.HOTBAR

	if Input.is_action_pressed("hotbar_page_2"):
		return Layer.UTILITY

	return Layer.NONE






func _o09f8f8f0() -> Layer:
	if Input.is_action_just_pressed("hotbar_page_1"):
		latched_layer = Layer.NONE if latched_layer == Layer.HOTBAR else Layer.HOTBAR
	elif Input.is_action_just_pressed("hotbar_page_2"):
		latched_layer = Layer.NONE if latched_layer == Layer.UTILITY else Layer.UTILITY

	return latched_layer







func process(_0: Node) -> bool:
	var _1: bool = false
	var _2: Layer = _o66e85d24()

	_of626be4c()

	if _2 != _o76784a49:
		consumed.clear()
		_o76784a49 = _2


		if _2 != Layer.NONE:
			for _3 in _o3579f04e:
				if is_button_pressed(_3):
					consumed[_3] = true

	if _2 == Layer.NONE:
		return false

	for _4 in _o3579f04e.size():
		var _5: int = _o3579f04e[_4]

		if not is_button_pressed(_5):
			consumed.erase(_5)
			continue

		if _5 in consumed:
			continue

		consumed[_5] = true
		_1 = true
		latched_layer = Layer.NONE

		_o4a24df70(_2, _4, _0)

	return _1


func is_holding() -> bool:
	return not _o9f206f95.is_empty()





func reset() -> void :
	consumed.clear()
	_o76784a49 = Layer.NONE
	latched_layer = Layer.NONE

	_o2e7dc503()


func _o4a24df70(_6: Layer, _7: int, _8: Node) -> void :
	match _6:
		Layer.HOTBAR:
			_8._off4c60ea(_7)

		Layer.UTILITY:
			press_utility_action(_o3579f04e[_7], _o5f08be8a()[_7])






func press_utility_action(_9: int, _10: String) -> void :
	if _10.is_empty():
		return

	Input.action_press(_10)

	_o9f206f95[_9] = _10


func _of626be4c() -> void :
	for _11 in _o9f206f95.keys():
		if not is_button_pressed(_11):
			Input.action_release(_o9f206f95[_11])
			_o9f206f95.erase(_11)


func _o2e7dc503() -> void :
	for _12 in _o9f206f95.values():
		Input.action_release(_12)

	_o9f206f95.clear()





func is_button_pressed(_13: int) -> bool:
	for _14 in Input.get_connected_joypads():
		if Input.is_joy_button_pressed(_14, _13):
			return true

	return false


func is_active() -> bool:
	return _o76784a49 != Layer.NONE


func _o64193bf0() -> bool:
	return _o76784a49 == Layer.HOTBAR


func _o9045160e() -> bool:
	return _o76784a49 == Layer.UTILITY



static func _o5f08be8a() -> Array[String]:
	return _ob43ce0f9 if Modules._o5e6ea8bc else _oda350fca




static func _o1e51b12e(_15: String) -> String:
	var _16: int = _o5f08be8a().find(_15)

	if _16 < 0:
		return ""

	return "%s + %s" % [InputDeviceManager._of47ba2ae(JOY_BUTTON_RIGHT_SHOULDER), InputDeviceManager._of47ba2ae(_o3579f04e[_16])]





static func _o4b357b85(_17: int) -> String:
	if _17 < 0 or _17 >= _o3579f04e.size():
		return ""

	return InputDeviceManager._of47ba2ae(_o3579f04e[_17])
