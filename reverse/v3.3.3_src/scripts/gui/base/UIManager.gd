extends Node













var screens: Dictionary = {}


var layer_stack: Array[String] = []


var focus_session_key: String = ""


var gui_root: Control


var prepared_panels: Dictionary = {}


var _o8d2aff6e: Dictionary = {}


var dirty_roots: Dictionary = {}


var refresh_queued: bool = false


var stick_scroll_carry: Vector2 = Vector2.ZERO





var focus_extras: Array[Control] = []


var seed_attempted: bool = false



var _ofb5f2e5e: int = 0







const _o3d81a6a8: StringName = &"focus_exempt"



const _o47b3b268: float = 0.85


const _o3217754a: float = 720.0



const _o5f04eef9: Array[String] = [
	"BaseButton", "Slider", "LineEdit", "TextEdit", "OptionButton", "ItemList", "Tree", "TabBar"
]



const _oa1721feb: Array[StringName] = [
	&"Close Button", &"Info Button", &"Collapse Button", &"Expand Button", &"Back Button", &"Store Button"
]






signal focus_session_changed(active: bool)







func _ready() -> void :
	if is_instance_valid(get_node_or_null(^"/root/InputDeviceManager")):
		InputDeviceManager.device_changed.connect(_o30c05478)

	get_tree().node_added.connect(_o39c1a244)
	get_tree().node_removed.connect(_o39c1a244)






func _o30c05478(_0: int) -> void :
	if InputDeviceManager._ode4fd6e0():
		refresh_focus_session()
	elif _o7e35155a():
		end_focus_session()








func register(_1: String, _2: Control) -> void :

	var _3: Variant = screens.get(_1, null)

	if is_instance_valid(_3):
		if _3 == _2:
			return


		_o74a73740(_1)
	elif _1 in screens:
		screens.erase(_1)
		layer_stack.erase(_1)

	screens[_1] = _2


	_2.visibility_changed.connect(_o9f7099fd.bind(_1))


func _o74a73740(_4: String) -> void :
	if not _4 in screens:
		return

	var _5: Control = screens[_4]
	var _6: Callable = _o9f7099fd.bind(_4)


	if is_instance_valid(_5) and _5.visibility_changed.is_connected(_6):
		_5.visibility_changed.disconnect(_6)

	if focus_session_key == _4:
		focus_session_key = ""

	layer_stack.erase(_4)
	screens.erase(_4)
	prepared_panels.erase(_5.get_instance_id() if is_instance_valid(_5) else 0)


func _o79c4eac7(_7: String) -> bool:
	return _7 in screens





func prune_dead_screens() -> void :
	for _8 in screens.keys():
		if is_instance_valid(screens[_8]):
			continue

		screens.erase(_8)
		layer_stack.erase(_8)

		if focus_session_key == _8:
			focus_session_key = ""







func _ocbc7a7da(_9: String) -> Control:
	var _10: Variant = screens.get(_9, null)

	return _10 if is_instance_valid(_10) else null




func _o9f7099fd(_11: String) -> void :
	var _12: Control = _ocbc7a7da(_11)

	layer_stack.erase(_11)


	if is_instance_valid(_12) and _12.visible:
		layer_stack.append(_11)

	refresh_focus_session()




func _oda698b77(_13: Control) -> void :
	gui_root = _13



	prune_dead_screens()
	ItemCarry.cancel()




func _o140c8b0b(_14: Control) -> void :

	for _15 in range(focus_extras.size() - 1, -1, -1):
		if not is_instance_valid(focus_extras[_15]):
			focus_extras.remove_at(_15)

	if is_instance_valid(_14) and not _14 in focus_extras:
		focus_extras.append(_14)


func _o7e35155a() -> bool:
	return focus_session_key != ""





func _o74051cd3() -> String:
	for _16 in range(layer_stack.size() - 1, -1, -1):
		var _17: Control = _ocbc7a7da(layer_stack[_16])

		if is_instance_valid(_17) and _17.focusable and _17.visible:
			return layer_stack[_16]

	return ""







func begin_focus_session(_18: String) -> void :
	if focus_session_key == _18:
		return

	var _19: Control = _ocbc7a7da(_18)

	if not is_instance_valid(_19):
		return

	focus_session_key = _18
	seed_attempted = false
	_ofb5f2e5e = 0
	dirty_roots.clear()

	set_trap_enabled(_19, true)
	prepare_focus(_19)



	for _20 in _ofe954065(_18):
		prepare_focus(_20)



	seed_focus.call_deferred(_19)

	focus_session_changed.emit(true)





func end_focus_session() -> void :
	if not _o7e35155a():
		return


	ItemCarry.cancel()

	var _21: Control = _ocbc7a7da(focus_session_key)

	if is_instance_valid(_21):
		_21._o48137c48 = _21.get_viewport().gui_get_focus_owner()

		set_trap_enabled(_21, false)
		revert_focus(_21)

		for _22 in _ofe954065(focus_session_key):
			revert_focus(_22)


		for _23 in focus_extras:
			if is_instance_valid(_23):
				revert_focus(_23)

	focus_session_key = ""
	_ofb5f2e5e = 0
	dirty_roots.clear()

	get_viewport().gui_release_focus()

	focus_session_changed.emit(false)





func _o0d00a788() -> void :
	if not _o7e35155a():
		return

	var _24: Control = _ocbc7a7da(focus_session_key)

	if is_instance_valid(_24):
		set_trap_enabled(_24, true)


func set_trap_enabled(_25: Control, _26: bool) -> void :
	var _27: Control.FocusBehaviorRecursive = Control.FOCUS_BEHAVIOR_DISABLED if _26 else Control.FOCUS_BEHAVIOR_INHERITED
	var _28: Control.FocusBehaviorRecursive = Control.FOCUS_BEHAVIOR_ENABLED if _26 else Control.FOCUS_BEHAVIOR_INHERITED
	var _29: Array[Control] = _ofe954065(focus_session_key)

	_29.append(_25)



	if ItemCarry.is_active():
		for _30 in focus_extras:
			if is_instance_valid(_30) and not _30 in _29:
				_29.append(_30)
				prepare_focus(_30)

	for _31 in screens.values():
		if not is_instance_valid(_31) or _31 in _29:
			continue

		_31.focus_behavior_recursive = _27


	for _32 in focus_extras:
		if is_instance_valid(_32) and not _32 in _29:
			_32.focus_behavior_recursive = _27

	if is_instance_valid(gui_root):
		gui_root.focus_behavior_recursive = _27

	for _33 in _29:
		_33.focus_behavior_recursive = _28








func _ofe954065(_34: String) -> Array[Control]:
	var _35: Array[Control] = []

	if _34 == "":
		return _35

	for _36 in screens:
		if _36 == _34:
			continue

		var _37: Control = _ocbc7a7da(_36)

		if is_instance_valid(_37) and _37.visible and _37.focus_companion:
			_35.append(_37)

	return _35






func seed_focus(_38: Variant) -> void :

	if not _o7e35155a() or not is_instance_valid(_38):
		return

	var _39: Control = _38 as Control


	if not _39.visible:
		return



	var _40: Variant = _39._o6ab7cacd
	var _41: Variant = _39.focus_entry
	var _42: Control = _40 if is_instance_valid(_40) else null

	_39._o6ab7cacd = null


	var _43: bool = _o505c358b(_42) and _39.is_ancestor_of(_42)


	if not _43:
		_42 = _41 if is_instance_valid(_41) else null

	if not _o505c358b(_42):
		_41 = _39._o48137c48
		_42 = _41 if is_instance_valid(_41) else null



		if _o505c358b(_42) and ( not _39.is_ancestor_of(_42) or _od7f97152(_42)):
			_42 = null

	if not _o505c358b(_42):
		_42 = _o1b24f247(_39)

	if not _42:
		return


	_42.grab_focus( not InputDeviceManager._ode4fd6e0())


	_ofb5f2e5e = 0 if _43 else _42.get_instance_id()


func _o505c358b(_44: Control) -> bool:


	return is_instance_valid(_44) and _44.is_visible_in_tree() and _44.focus_mode == Control.FOCUS_ALL






func _o1b24f247(_45: Node) -> Control:
	var _46: Control = null
	var _47: Control = null

	for _48 in _45.find_children("*", "Control", true, false):
		var _49: Control = _48 as Control

		if _49.focus_mode == Control.FOCUS_NONE or not _49.is_visible_in_tree():
			continue


		if _49 is LineEdit or _49 is TextEdit or _49 is RichTextLabel:
			if _46 == null:
				_46 = _49

			continue

		if _od7f97152(_49):
			if _47 == null:
				_47 = _49

			continue

		return _49

	return _47 if _47 else _46








func _o69e24821(_50: InputEvent) -> bool:
	if not InputDeviceManager._ode4fd6e0():
		return false

	var _51: Node = get_viewport().gui_get_focus_owner()

	if not _51 is SlotElement:
		return false

	var _52: Node = _o6994405e(_51)

	if not _52:
		return false

	return _52.handle_slot_pad_action(_51.index, _51, _50)





func _o6994405e(_53: Node) -> Node:
	var _54: Node = _53.get_parent()

	while is_instance_valid(_54):
		if _54.has_method("handle_slot_pad_action"):
			return _54

		_54 = _54.get_parent()

	return null








func _of7773aee(_55: Control) -> bool:
	if not _55 is Button:
		return false

	var _56: StyleBox = _55.get_theme_stylebox("normal")

	if not _56:
		return false

	return _56 == _55.get_theme_stylebox("hover") and _56 == _55.get_theme_stylebox("pressed")








func _od7f97152(_57: Control) -> bool:
	if _oa1721feb.has(_57.name):
		return true


	var _58: Node = _57.get_parent()

	while _58 and _58 is Control:
		if _58.name == "Header":
			return true

		_58 = _58.get_parent()

	return false






func prepare_focus(_59: Node) -> void :
	var _60: int = _59.get_instance_id()

	if _60 in prepared_panels:
		return

	prepared_panels[_60] = []
	_o8d2aff6e[_60] = {}

	_od4c8c7a8(_59)






func _o084d80fa(_61: Node) -> void :
	if not _61.get_instance_id() in prepared_panels:
		prepare_focus(_61)
		return

	_o1dd55a98(_61)
	_od4c8c7a8(_61)


func _od4c8c7a8(_62: Node) -> void :
	var _63: int = _62.get_instance_id()
	var _64: Array = prepared_panels[_63]
	var _65: Dictionary = _o8d2aff6e[_63]

	for _66 in _62.find_children("*", "Control", true, false):
		var _67: Control = _66 as Control

		if _65.has(_67.get_instance_id()):
			continue

		_65[_67.get_instance_id()] = true

		if _67 is ScrollContainer and not _67.follow_focus:
			_64.append({"control": _67, "follow": false})
			_67.follow_focus = true

		if not _o24f3a89a(_67) or _67.is_in_group(_o3d81a6a8):




			if _67.focus_mode != Control.FOCUS_NONE and not _67 is ScrollContainer:
				_64.append({"control": _67, "mode": _67.focus_mode})
				_67.focus_mode = Control.FOCUS_NONE

			continue


		if _of7773aee(_67):
			if _67.focus_mode != Control.FOCUS_NONE:
				_64.append({"control": _67, "mode": _67.focus_mode})
				_67.focus_mode = Control.FOCUS_NONE

			continue


		FocusHover.attach(_67)



		if _67.focus_mode == Control.FOCUS_ALL:
			continue

		_64.append({"control": _67, "mode": _67.focus_mode})
		_67.focus_mode = Control.FOCUS_ALL

	_o8370791c(_62, _64)


func _o1dd55a98(_68: Node) -> void :
	var _69: Array = prepared_panels.get(_68.get_instance_id(), [])

	for _70 in range(_69.size() - 1, -1, -1):
		var _71: Dictionary = _69[_70]

		if not "side" in _71:
			continue

		if is_instance_valid(_71.control):
			_71.control.set_focus_neighbor(_71.side, ^"")

		_69.remove_at(_70)













func _o8370791c(_72: Node, _73: Array) -> void :
	for _74 in _72.find_children("*", "BoxContainer", true, false):
		var _75: BoxContainer = _74 as BoxContainer


		if _75.is_in_group(_o3d81a6a8):
			continue

		var _76: Array[Control] = []

		for _77 in _75.get_children():
			var _78: Control = _77 as Control

			if _78 and _o24f3a89a(_78) and not _78.is_in_group(_o3d81a6a8):
				_76.append(_78)

		if _76.size() < 2:
			continue

		for _79 in _76.size():
			var _80: NodePath = _76[_79 - 1].get_path() if _79 > 0 else ^""
			var _81: NodePath = _76[_79 + 1].get_path() if _79 < _76.size() - 1 else ^""

			if _75.vertical:
				assign_neighbour(_76[_79], SIDE_TOP, _80, _73)
				assign_neighbour(_76[_79], SIDE_BOTTOM, _81, _73)
			else:
				assign_neighbour(_76[_79], SIDE_LEFT, _80, _73)
				assign_neighbour(_76[_79], SIDE_RIGHT, _81, _73)











func _o951c474d(_82: Control, _83: Control = null, _84: Array[Control] = []) -> void :
	if not is_instance_valid(_82):
		return

	var _85: Array[Node] = _82.get_children()
	var _86: int = _85.size()

	if _86 == 0:
		return

	for _87 in _86:
		var _88: Control = _85[_87] as Control

		if not _88:
			continue


		_88.focus_neighbor_top = _85[_87 - 1].get_path() if _87 > 0 else ^""
		_88.focus_previous = _88.focus_neighbor_top


		if _87 < _86 - 1:
			_88.focus_neighbor_bottom = _85[_87 + 1].get_path()
		elif is_instance_valid(_83):
			_88.focus_neighbor_bottom = _83.get_path()
		else:
			_88.focus_neighbor_bottom = _88.get_path()

		_88.focus_next = _88.focus_neighbor_bottom


		_88.focus_neighbor_left = _88.get_path()
		_88.focus_neighbor_right = _88.get_path()

	var _89: Control = _85[_86 - 1] as Control

	if not _89:
		return


	for _90 in _84:
		if is_instance_valid(_90):
			_90.focus_neighbor_top = _89.get_path()










func assign_neighbour(_91: Control, _92: Side, _93: NodePath, _94: Array) -> void :
	if _93.is_empty() or not _91.get_focus_neighbor(_92).is_empty():
		return

	_94.append({"control": _91, "side": _92})

	_91.set_focus_neighbor(_92, _93)





func revert_focus(_95: Node) -> void :
	var _96: int = _95.get_instance_id()

	for _97 in prepared_panels.get(_96, []):

		var _98: Variant = _97.control

		if not is_instance_valid(_98):
			continue

		var _99: Control = _98

		if "follow" in _97:
			_99.follow_focus = _97.follow
		elif "side" in _97:
			_99.set_focus_neighbor(_97.side, ^"")
		else:
			_99.focus_mode = _97.mode

	prepared_panels.erase(_96)
	_o8d2aff6e.erase(_96)
	dirty_roots.erase(_95)





func _ocede837d(_100: Node) -> void :
	if not _o7e35155a() or not _100 is Control:
		prepared_panels.erase(_100.get_instance_id())
		_o8d2aff6e.erase(_100.get_instance_id())

		return

	queue_refresh(_100)


func queue_refresh(_101: Node) -> void :
	if not _o2e9ee0bf(_101):
		return

	dirty_roots[_101] = true

	if refresh_queued:
		return

	refresh_queued = true

	_oc12ae10c.call_deferred()


func _o2e9ee0bf(_102: Node) -> bool:
	if not _o7e35155a() or not _102 is Control:
		return false

	if _102 == _ocbc7a7da(focus_session_key) or _102 in _ofe954065(focus_session_key):
		return true

	return _102 in focus_extras and _102.get_instance_id() in prepared_panels







func _o39c1a244(_103: Node) -> void :
	if not _o7e35155a() or not _103 is Control:
		return

	var _104: Node = _103.get_parent()

	while is_instance_valid(_104):
		if _104.get_instance_id() in prepared_panels:
			queue_refresh(_104)

			return

		_104 = _104.get_parent()



func _oc12ae10c() -> void :
	refresh_queued = false

	if not _o7e35155a():
		dirty_roots.clear()

		return

	var _105: Control = _ocbc7a7da(focus_session_key)
	var _106: bool = false

	for _107 in dirty_roots.keys():
		if not is_instance_valid(_107):
			continue

		_o084d80fa(_107)


		if _107.has_method("discover_tab_rail"):
			_107.discover_tab_rail()

		_106 = _106 or _107 == _105

	dirty_roots.clear()

	var _108: Control = get_viewport().gui_get_focus_owner()

	if _106 and _of0e6709b(_108):
		seed_attempted = false
		seed_focus(_105)









func _of0e6709b(_109: Control) -> bool:
	if not is_instance_valid(_109):
		return true

	return _109.get_instance_id() == _ofb5f2e5e or _od7f97152(_109)


func _o24f3a89a(_110: Control) -> bool:
	for _111 in _o5f04eef9:
		if _110.is_class(_111):
			return true

	return false






func refresh_focus_session() -> void :
	prune_dead_screens()

	var _112: String = _o74051cd3()

	if _112 == "":
		end_focus_session()
		return

	if _o7e35155a() and focus_session_key != _112:
		end_focus_session()

	if not _o7e35155a() and InputDeviceManager._ode4fd6e0():
		begin_focus_session(_112)





func _o5e53fc6f(_113: float) -> void :
	var _114: Vector2 = InputDeviceManager._o316e6abe()

	if _114 == Vector2.ZERO:
		stick_scroll_carry = Vector2.ZERO

		return

	var _115: Control = _ocbc7a7da(focus_session_key) if _o7e35155a() else null

	if is_instance_valid(_115) and not _115.pad_pages_scroll:
		return

	var _116: ScrollContainer = _oe21e8b6b(get_viewport().gui_get_focus_owner(), _115)

	if not _116:
		return


	stick_scroll_carry += _114 * _o3217754a * _113

	var _117: Vector2i = Vector2i(stick_scroll_carry)

	stick_scroll_carry -= Vector2(_117)

	_116.scroll_vertical += _117.y
	_116.scroll_horizontal += _117.x






func recover_focus() -> void :
	if get_viewport().gui_get_focus_owner() != null:
		seed_attempted = false
		return

	if seed_attempted:
		return

	seed_attempted = true

	var _118: Control = _ocbc7a7da(focus_session_key)

	if is_instance_valid(_118) and _118.visible:
		seed_focus(_118)








func page_focused_scroll(_119: int) -> void :
	var _120: Control = _ocbc7a7da(focus_session_key)

	if not is_instance_valid(_120) or not _120.pad_pages_scroll:
		return

	var _121: ScrollContainer = _oe21e8b6b(get_viewport().gui_get_focus_owner(), _120)

	if not _121:
		return

	_121.scroll_vertical += _119 * int(_121.size.y * _o47b3b268)








func _oe21e8b6b(_122: Control, _123: Control) -> ScrollContainer:
	var _124: Node = _122

	while is_instance_valid(_124) and _124 != _123:

		if _124 is ScrollContainer and not _o0a4ebcd9(_124, _123):
			return _124

		_124 = _124.get_parent()

	if not is_instance_valid(_123):
		return null



	var _125: Node = _122
	_124 = _122.get_parent() if is_instance_valid(_122) and _123.is_ancestor_of(_122) else null

	while is_instance_valid(_124) and _124 != _123:
		for _126 in _124.get_children():

			if _126 == _125:
				continue

			var _127: ScrollContainer = _o507e6318(_126)

			if _127:
				return _127

		_125 = _124
		_124 = _124.get_parent()

	return _o507e6318(_123)





func _o0a4ebcd9(_128: ScrollContainer, _129: Control) -> bool:
	var _130: Control = _129.get("tab_rail") as Control if is_instance_valid(_129) else null

	return is_instance_valid(_130) and (_128 == _130 or _128.is_ancestor_of(_130))




func _o507e6318(_131: Node) -> ScrollContainer:
	if _131 is ScrollContainer and _131.is_visible_in_tree():
		return _131

	for _132 in _131.find_children("*", "ScrollContainer", true, false):
		if _132.is_visible_in_tree():
			return _132

	return null


func is_rebinding() -> bool:
	for _133 in screens:
		var _134: Control = _ocbc7a7da(_133)

		if is_instance_valid(_134) and _134.has_method("is_rebinding") and _134.is_rebinding():
			return true

	return false







func _input(_135: InputEvent) -> void :
	if not _o7e35155a():
		return

	if _135 is InputEventMouseButton and _135.pressed:

		if not is_rebinding():
			end_focus_session()

		return

	if not _135 is InputEventKey or not _135.pressed:
		return


	var _136: Control = get_viewport().gui_get_focus_owner()

	if _136 is LineEdit or _136 is TextEdit or is_rebinding():
		return

	end_focus_session()





func _unhandled_input(_137: InputEvent) -> void :
	if not _o7e35155a():
		return


	if _137.is_action_pressed("ui_accept") and InputDeviceManager._ode4fd6e0():
		var _138: Control = get_viewport().gui_get_focus_owner()

		if _138 is LineEdit or _138 is TextEdit:
			TextEntry.open(_138)

			get_viewport().set_input_as_handled()

			return

	if _o69e24821(_137):
		get_viewport().set_input_as_handled()

		return



	if InputDeviceManager._o2944b363(_137, "ui_page_down"):
		page_focused_scroll(1)
		get_viewport().set_input_as_handled()

		return

	if InputDeviceManager._o2944b363(_137, "ui_page_up"):
		page_focused_scroll(-1)
		get_viewport().set_input_as_handled()

		return

	var _139: int = 0

	if _137.is_action_pressed("ui_tab_next"):
		_139 = 1
	elif _137.is_action_pressed("ui_tab_prev"):
		_139 = -1

	if _139 == 0:
		return

	var _140: Control = _ocbc7a7da(focus_session_key)

	if is_instance_valid(_140) and _140._o1b80f41c(_139):
		get_viewport().set_input_as_handled()



func _process(_141: float) -> void :
	if not InputDeviceManager._ode4fd6e0():
		return

	_o5e53fc6f(_141)

	if _o7e35155a():
		recover_focus()
