class_name HudCustomizer

extends Control






















@onready var toolbar: NinePatchRect = $"Toolbar"


@onready var _o2e4bd3f9: Checkmark = $"Toolbar/Container/Content/Snap Row/CheckBox"


@onready var _oc7725eca: Button = $"Toolbar/Container/Content/Buttons/Reset"


@onready var _of2f5dd2b: Button = $"Toolbar/Container/Content/Buttons/Done"


@onready var close_button: TextureButton = $"Toolbar/Container/Header/Elements/Close Button"


@onready var _o55d2b46e: VBoxContainer = $"Toolbar/Container/Content/Selected"


@onready var _o67037a63: Label = $"Toolbar/Container/Content/Selected/Name"


@onready var _o1ce49064: TextureButton = $"Toolbar/Container/Content/Selected/Scale Row/Less"
@onready var _o8790af74: TextureButton = $"Toolbar/Container/Content/Selected/Scale Row/More"
@onready var _o66b62e0e: Label = $"Toolbar/Container/Content/Selected/Scale Row/Value"


@onready var _o01f38d13: Control = $"Toolbar/Container/Content/Selected/Fade Row"
@onready var _od711bb41: Control = $"Toolbar/Container/Content/Selected/Hide Row"


@onready var _o68ab8a80: TextureButton = $"Toolbar/Container/Content/Selected/Fade Row/Less"
@onready var _o06908c98: TextureButton = $"Toolbar/Container/Content/Selected/Fade Row/More"
@onready var _od5275882: Label = $"Toolbar/Container/Content/Selected/Fade Row/Value"


@onready var _o8b4b1c6d: Checkmark = $"Toolbar/Container/Content/Selected/Hide Row/CheckBox"






var slots: Array[HudSlot] = []


var dragging: HudSlot = null


var armed: bool = false


var _occfcf444: Vector2 = Vector2.ZERO


var _o99420042: Vector2 = Vector2.ZERO


var guides: Array[PackedVector2Array] = []


var selected: HudSlot = null









const _obe7854e5: float = 6.0


const _oa3db4970: float = 8.0


const _ofbe63ef4: int = 10


const _o9456c62e: Vector2i = Vector2i(50, 200)





const _ofb30e66a: Vector2i = Vector2i(10, 100)


const _o2efac92d: Color = Color(1, 1, 1, 0.5)


const _o3b65f865: Color = Color(1, 1, 0, 0.9)


const _o2976c043: Color = Color(1, 1, 0, 0.6)


const _o41671003: Color = Color(1, 0.4, 0.4, 0.5)


const _oac57aba4: Color = Color(0.4, 0.85, 1, 0.9)


const _o806ff8e1: Color = Color(0.4, 0.85, 1, 0.12)






signal mode_changed(active: bool)



signal layout_reset






func _ready() -> void :
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	set_anchors_preset(Control.PRESET_FULL_RECT, true)

	_o2e4bd3f9.button_pressed = Modules.GameSettings.hud_snapping
	_o2e4bd3f9.toggled.connect(_o713d3a46)

	_oc7725eca.pressed.connect(_od2ff3339)
	_of2f5dd2b.pressed.connect(_o1efad48e)
	close_button.pressed.connect(_o1efad48e)

	_o1ce49064.pressed.connect(_ob03f84e5.bind( - _ofbe63ef4))
	_o8790af74.pressed.connect(_ob03f84e5.bind(_ofbe63ef4))
	_o68ab8a80.pressed.connect(_o2448b257.bind( - _ofbe63ef4))
	_o06908c98.pressed.connect(_o2448b257.bind(_ofbe63ef4))

	_o8b4b1c6d.toggled.connect(_o34365cb2)




func _o713d3a46(_0: bool) -> void :
	Modules.GameSettings.hud_snapping = _0

	Storage.save(Modules.GameSettings, true)











func register(_1: String, _2: Control, _3: bool = true, _4: Control = null, 
		_5: bool = false) -> void :
	if _2 == null:
		return

	slots.append(HudSlot.new(_1, _2, _3, _4, _5))





func _o4d1dadd9(_6: String, _7: Control) -> void :
	if _7 == null:
		return

	slots.append(HudSlot.new(_6, _7, false, null, false, true))








func _ob81f3e7c(_8: String) -> bool:
	return _8 in Modules.GameSettings.hud_layout





func _oa59e7bc6() -> void :
	for _9 in slots:
		_9.apply()

	_o67ccc065()


func _od2ff3339() -> void :
	for _10 in slots:
		_10.reset()

	select(null)

	layout_reset.emit()

	queue_redraw()


func enter() -> void :
	if visible:
		return

	visible = true
	mouse_filter = Control.MOUSE_FILTER_STOP

	select(null)
	_o60c00c05(true)

	queue_redraw()

	mode_changed.emit(true)


func _o1efad48e() -> void :
	if not visible:
		return

	_o98e8afe2()
	select(null)
	_o60c00c05(false)

	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	mode_changed.emit(false)




func select(_11: HudSlot) -> void :
	selected = _11
	_o55d2b46e.visible = _11 != null

	if _11 == null:
		return

	_o67037a63.text = "HUD_SLOT_" + _11.id.to_upper()

	_of1508d18()

	queue_redraw()


func _of1508d18() -> void :
	if selected == null:
		return

	var _12: Dictionary = selected.get_layout()
	var _13: int = selected._ob7b347b9()
	var _14: int = int(_12.get("alpha", 100))

	_o66b62e0e.text = "%d%%" % _13
	_od5275882.text = "%d%%" % _14

	_o1ce49064.disabled = _13 <= _o9456c62e.x
	_o8790af74.disabled = _13 >= _o9456c62e.y
	_o68ab8a80.disabled = _14 <= _ofb30e66a.x
	_o06908c98.disabled = _14 >= _ofb30e66a.y

	_o8b4b1c6d.set_pressed_no_signal(_12.get("hidden", false))

	_o01f38d13.visible = not selected._o1debbd3b
	_od711bb41.visible = not selected._o1debbd3b


	_o8b4b1c6d.disabled = not selected._o3ff1f1aa





func _o354e33be() -> void :

	if selected._o1debbd3b:
		return

	selected._o907f72c8()
	selected.capture(selected.node.position)




func _ob03f84e5(_15: int) -> void :
	if selected == null:
		return

	_o354e33be()

	selected.set_scale(clampi(selected._ob7b347b9() + _15, _o9456c62e.x, _o9456c62e.y))

	_o67ccc065()

	_of1508d18()
	queue_redraw()




func _o2448b257(_16: int) -> void :
	if selected == null:
		return

	_o354e33be()

	selected._o51253455(clampi(int(selected.get_layout().get("alpha", 100)) + _16, 
		_ofb30e66a.x, _ofb30e66a.y))

	_of1508d18()




func _o34365cb2(_17: bool) -> void :
	if selected == null:
		return

	_o354e33be()

	selected.set_hidden(_17)

	_o67ccc065()

	_of1508d18()
	queue_redraw()







func _o60c00c05(_18: bool) -> void :
	for _19 in slots:
		var _20: Node = _19.node.get_parent()

		if _20 != null and _20.has_method("handle_hud_preview"):
			_20.handle_hud_preview(_18)














func _o4b86e30c(_21: InputEventMouseButton) -> void :
	if _21.button_index != MOUSE_BUTTON_LEFT:
		return



	if not _21.pressed:
		if dragging == null:
			return

		get_viewport().set_input_as_handled()

		return _o98e8afe2()

	if toolbar.get_global_rect().has_point(_21.global_position):
		return



	get_viewport().set_input_as_handled()

	var _22: HudSlot = _o9b000972(_21.global_position)

	if _22 == null:
		select(null)

		return


	if _22._o1debbd3b:
		select(_22)

		return



	_22._o907f72c8()
	select(_22)

	dragging = _22
	armed = true

	_22._of99d9295(true)
	_occfcf444 = _22._ob5a137dd(_21.global_position)
	_o99420042 = _22.node.position - _occfcf444


func _o98e8afe2() -> void :
	if dragging == null:
		return

	dragging._of99d9295(false)



	if not armed:


		keep_clear(dragging, false)
		dragging.capture(dragging.node.position)
		_o67ccc065()

	dragging = null
	armed = false
	guides.clear()

	queue_redraw()






func _o67ccc065() -> void :
	for _23 in slots:

		if _23._ob81f3e7c():
			keep_clear(_23)














func keep_clear(_24: HudSlot, _25: bool = true) -> void :
	if not _24._o0cce3fa2 or not _24.available():
		return

	var _26: Array[Rect2] = _oeec51b35(_24)
	var _27: Vector2 = _24._od84f1723() if _25 and _24._ob81f3e7c() else _24.rect().position

	for _28 in _26:
		_27 = _of34457ec(_27, _24, _28, _26)

	_24.node.position = _24.settle(_27 - _24._o97b45244())

	queue_redraw()





func _oeec51b35(_29: HudSlot) -> Array[Rect2]:
	var _30: Array[Rect2] = []

	for _31 in slots:


		if _31 == _29 or not _31.available() or not _31.node.visible or _31._o1debbd3b:
			continue


		_30.append(_ob01bc693(_31, _29, true))

	return _30












func _of34457ec(_32: Vector2, _33: HudSlot, _34: Rect2, _35: Array[Rect2]) -> Vector2:
	var _36: Vector2 = _33._ob112cad6()

	if not Rect2(_32, _36).intersects(_34):
		return _32


	var _37: Rect2 = _33._o2daa6189().grow(0.5)
	var _38: Array[Vector2] = [
		Vector2(_34.position.x - _36.x, _32.y), 
		Vector2(_34.end.x, _32.y), 
		Vector2(_32.x, _34.position.y - _36.y), 
		Vector2(_32.x, _34.end.y)
	]

	var _39: Vector2 = _32
	var _40: float = INF

	for _41 in _38:
		var _42: Rect2 = Rect2(_41, _36)



		if not _37.encloses(_42) or _o5c509593(_42.grow(-0.5), _35):
			continue

		var _43: float = _41.distance_to(_32)


		if _43 < _40:
			_39 = _41
			_40 = _43

	return _39






func _o5c509593(_44: Rect2, _45: Array[Rect2]) -> bool:
	for _46 in _45:
		if _44.intersects(_46):
			return true

	return false








func _o9b000972(_47: Vector2) -> HudSlot:
	for _48 in range(slots.size() - 1, -1, -1):
		var _49: HudSlot = slots[_48]

		if not _49.available():
			continue

		if _49.rect().has_point(_49._ob5a137dd(_47)):
			return _49

	return null











func snap(_50: Vector2, _51: HudSlot) -> Vector2:
	guides.clear()

	if not Modules.GameSettings.hud_snapping:
		return _50

	var _52: Vector2 = _51._ob112cad6()
	var _53: Vector2 = _51._o97b45244()
	var _54: Rect2 = _51._o2daa6189()
	var _55: Vector2 = _50



	var _56: Vector2 = _54.position - _53
	var _57: Vector2 = _51._oc2a93761()

	for _58 in [Vector2.AXIS_X, Vector2.AXIS_Y]:
		var _59: Array[float] = _o6d714481(_51, _58, _54)
		var _60: float = _oa3db4970
		var _61: float = _50[_58]
		var _62: float = -1.0



		for _63 in [_53[_58], _53[_58] + _52[_58] * 0.5, _53[_58] + _52[_58]]:
			for _64 in _59:
				var _65: float = _64 - _63
				var _66: float = absf(_65 - _50[_58])

				if _65 < _56[_58] - 0.5 or _65 > _56[_58] + _57[_58] + 0.5:
					continue

				if _66 < _60:
					_60 = _66
					_61 = _65
					_62 = _64

		if _62 >= 0.0:
			guides.append(_o787305c9(_62, _58, _54))

		_55[_58] = _61

	return _55







func _o6d714481(_67: HudSlot, _68: int, _69: Rect2) -> Array[float]:



	var _70: float = _69.position[_68]
	var _71: float = _69.size[_68]

	var _72: Array[float] = [_70, _70 + _71 / 3.0, _70 + _71 * 0.5, 
		_70 + _71 * 2.0 / 3.0, _70 + _71]

	for _73 in slots:
		if _73 == _67 or not _73.available() or not _73.node.visible:
			continue

		var _74: Rect2 = _ob01bc693(_73, _67)

		_72.append(_74.position[_68])
		_72.append(_74.position[_68] + _74.size[_68] * 0.5)
		_72.append(_74.end[_68])

	return _72












func _ob01bc693(_75: HudSlot, _76: HudSlot, _77: bool = false) -> Rect2:
	var _78: Rect2 = _75._oec3a8033() if _77 else _75.rect()

	if _75.node.get_parent() == _76.node.get_parent():
		return _78

	return (_obb171f55(_76).affine_inverse() * _obb171f55(_75)) * _78







func _o787305c9(_79: float, _80: int, _81: Rect2) -> PackedVector2Array:
	if _80 == Vector2.AXIS_X:
		return PackedVector2Array([Vector2(_79, _81.position.y), Vector2(_79, _81.end.y)])

	return PackedVector2Array([Vector2(_81.position.x, _79), Vector2(_81.end.x, _79)])










func _o90cd60d1(_82: HudSlot) -> Rect2:
	return _obb171f55(_82) * _82.rect()





func _obb171f55(_83: HudSlot) -> Transform2D:
	var _84: Transform2D = _83.node.get_parent().get_global_transform_with_canvas()

	return get_global_transform_with_canvas().affine_inverse() * _84




func _input(_85: InputEvent) -> void :
	if not visible:
		return

	if _85 is InputEventMouseButton:
		return _o4b86e30c(_85 as InputEventMouseButton)

	if dragging == null or not _85 is InputEventMouseMotion:
		return

	var _86: Vector2 = dragging._ob5a137dd(_85.global_position)

	if armed and _86.distance_to(_occfcf444) < _obe7854e5:
		return

	armed = false

	var _87: Vector2 = snap(_86 + _o99420042, dragging)

	dragging.node.position = dragging.settle(_87)

	queue_redraw()


func _draw() -> void :
	if not visible:
		return

	for _88 in slots:
		if not _88.available():
			continue

		var _89: Color = _o2efac92d

		if _88 == dragging:
			_89 = _o3b65f865
		elif _88 == selected:
			_89 = _oac57aba4
		elif not _88.node.visible:
			_89 = _o41671003

		var _90: Rect2 = _o90cd60d1(_88)



		if _88 == selected:
			draw_rect(_90, _o806ff8e1, true)

		draw_rect(_90, _89, false, 1.0)

	for _91 in guides:
		if dragging == null:
			continue

		var _92: Transform2D = _obb171f55(dragging)

		draw_line(_92 * _91[0], _92 * _91[1], _o2976c043, 1.0)
