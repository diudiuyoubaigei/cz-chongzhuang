class_name Tooltip

extends Control









@export var tooltip_scene: PackedScene = preload("res://scenes/game/tooltip.tscn")


@export var tooltip_override: Control


@export var scaling: int = 1


@export var text: String = ""


@export var secondary_text: String = ""





@export var keybind_action: String = ""


@export var max_words_per_line: int = 6


@export var centre_text: bool = false


@export var vertical_offset: float = -8


@export var horizontal_offset: float = 0


@export var clamp_to_node: bool = false


@export var anchor_point: AnchorPoint = AnchorPoint.CENTER






@export var place_below: bool = false


var duration: float:
	get: return Modules.GameSettings.tooltip_duration






static var _oe2227eca: bool = false


var tooltip_node: Control



var built: bool = false


var timer: Timer


var touch_timer: Timer




var owner_button: BaseButton



var press_suppressed: bool = false



var focus_anchor: Control = null






enum AnchorPoint{
	TOP_LEFT, TOP_CENTER, TOP_RIGHT, 
	CENTER_LEFT, CENTER, CENTER_RIGHT, 
	BOTTOM_LEFT, BOTTOM_CENTER, BOTTOM_RIGHT
}




const _o0d831259: StringName = &"tooltips"




const _o8da530ad: float = 2.0



const _o1b572547: Array[int] = [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT, MOUSE_BUTTON_MIDDLE]


const _obcdc330a: float = 8.0


const _o32226903: float = 4.0







const _o9fecf06b: float = 28.0


const _oa152f227: float = 2.0







func _ready() -> void :
	set_process(false)




	set_process_unhandled_key_input(false)

	add_to_group(_o0d831259)

	mouse_entered.connect(handle_mouse_entered)
	mouse_exited.connect(handle_mouse_exited)




	owner_button = _od78a37ce()

	if owner_button != null:
		owner_button.button_down.connect(handle_button_down)
		owner_button.gui_input.connect(_oa74f2f76)




		owner_button.focus_entered.connect(_o1351914f)
		owner_button.focus_exited.connect(dismiss)







static func attach(_0: Control, _1: String) -> Tooltip:
	var _2: Tooltip = _0.get_node_or_null(_1) as Tooltip


	if _2 == null:
		_2 = Tooltip.new()
		_2.name = _1
		_2.mouse_filter = Control.MOUSE_FILTER_PASS

		_0.add_child(_2)
		_2.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	return _2







func ensure_built() -> void :
	if built:
		return

	built = true


	set_process_unhandled_key_input(true)

	timer = Timer.new()
	touch_timer = Timer.new()



	timer.one_shot = true
	touch_timer.one_shot = true

	add_child(timer)
	add_child(touch_timer)

	timer.timeout.connect(handle_timer_timeout)
	touch_timer.timeout.connect(dismiss)

	tooltip_node = tooltip_scene.instantiate()
	tooltip_node.hide()


	if tooltip_override != null:
		tooltip_override.replace_by(tooltip_node)
	else:
		add_child(tooltip_node)

	apply_text()




func _od78a37ce() -> BaseButton:
	var _3: Node = self

	while _3 != null:
		if _3 is BaseButton:
			return _3 as BaseButton

		_3 = _3.get_parent()

	return null




func handle_button_down() -> void :


	if Modules._o8fc0f70e:
		return

	press_suppressed = true

	dismiss()




func _oa74f2f76(_4: InputEvent) -> void :
	if not _4 is InputEventMouseButton:
		return

	var _5: InputEventMouseButton = _4 as InputEventMouseButton

	if not _5.pressed or not _5.button_index in _o1b572547:
		return

	handle_button_down()






func dismiss() -> void :
	focus_anchor = null



	if not built:
		return

	timer.stop()
	touch_timer.stop()
	set_process(false)
	tooltip_node.hide()








func close() -> void :
	handle_mouse_exited()


func _oc2ca97f6(_6: String) -> void :
	set_text(_6)


func set_text(_7: String) -> void :
	text = _7



	if not built:
		return

	apply_text()


func apply_text() -> void :
	var _8: Control = tooltip_node.get_node("Container")
	var _9: RichTextLabel = _8.get_node("Label")

	var _10: String = tr(text)
	var _11: String = Utils._o03a2f013(keybind_action)


	if _11 != "":
		_10 = Utils._o17a407cb("[" + _11 + "]") + " " + _10

	var _12: String = Utils._o98fb07fd(_10, max_words_per_line)

	if centre_text:
		_12 = "[center]" + _12 + "[/center]"

	_9.text = _12







func update_position() -> void :
	tooltip_node.scale = Vector2(scaling, scaling)

	var _13: Control = tooltip_node.get_node("Container")
	var _14: Vector2 = _13.size * scaling
	var _15: float = _o675b4abf() * scaling
	var _16: Rect2 = get_viewport_rect()
	var _17: Vector2 = _o2b6532e0()



	var _18: float = _o9fecf06b if Modules._o8fc0f70e else 0.0


	var _19: Vector2 = Vector2(
		_17.x - _14.x / 2 + horizontal_offset, 
		_17.y - _14.y - _15 + vertical_offset - _18
	)



	if place_below:
		_19.y = _17.y + _15 - vertical_offset + _18


	elif _19.y < _16.position.y + _o32226903 + _15:
		var _20: float = _16.end.x - _17.x
		var _21: float = _17.x - _16.position.x
		var _22: bool = _20 >= _21

		_19.x = _17.x + _obcdc330a if _22 else _17.x - _14.x - _obcdc330a
		_19.y = _17.y - _14.y / 2

	tooltip_node.position = _o63839a73(_19, _14, _16, _15)






func _o2b6532e0() -> Vector2:
	if not clamp_to_node and not InputDeviceManager._ode4fd6e0():
		return get_global_mouse_position()

	var _23: int = anchor_point % 3
	var _24: int = anchor_point / 3

	return global_position + Vector2(size.x * _23 * 0.5, size.y * _24 * 0.5)



func _o675b4abf() -> float:
	var _25: Control = tooltip_node.get_node_or_null("Container/Label/Frame")

	return _25.offset_bottom if _25 != null else 0.0




func _o63839a73(_26: Vector2, _27: Vector2, _28: Rect2, _29: float) -> Vector2:
	var _30: Vector2 = Vector2.ONE * (_o32226903 + _29)
	var _31: Vector2 = _28.position + _30
	var _32: Vector2 = _28.end - _27 - _30


	return Vector2(
		clampf(_26.x, _31.x, maxf(_31.x, _32.x)), 
		clampf(_26.y, _31.y, maxf(_31.y, _32.y))
	)






func _obe1c9fb2() -> void :
	ensure_built()

	if keybind_action != "":
		apply_text()

	timer.start(duration)


func handle_mouse_entered() -> void :
	if press_suppressed or _oe2227eca or text == "" or duration > _oa152f227:
		return

	_obe1c9fb2()



func handle_mouse_exited() -> void :
	press_suppressed = false

	dismiss()


func _o1351914f() -> void :
	display_from_focus(owner_button)




func display_from_focus(_33: Control) -> void :
	if text == "" or not InputDeviceManager._ode4fd6e0():
		return

	focus_anchor = _33
	press_suppressed = false

	_obe1c9fb2()


func handle_timer_timeout() -> void :
	set_process(true)
	timer.stop()





	tooltip_node.show()
	update_position()


	if Modules._o8fc0f70e:
		touch_timer.start(_o8da530ad)




func _o041d19f2() -> bool:
	if not is_visible_in_tree():
		return false


	if focus_anchor != null:
		return is_instance_valid(focus_anchor) and focus_anchor.has_focus()


	if Modules._o8fc0f70e:
		return true

	return get_global_rect().has_point(get_global_mouse_position())


func _o9486e072(_34: bool) -> void :
	if secondary_text.length() == 0:
		return

	set_text(secondary_text if _34 else text)


func _unhandled_key_input(_35: InputEvent) -> void :


	if not built or not tooltip_node.visible or _35.keycode != KEY_CTRL or _35.is_echo():
		return

	_o9486e072(_35.is_pressed())


func _unhandled_input(_36: InputEvent) -> void :
	if not built or not tooltip_node.visible or not _36.is_action("ui_tooltip"):
		return

	_o9486e072(_36.is_pressed())








func _notification(_37: int) -> void :
	if _37 == NOTIFICATION_DRAG_END:
		press_suppressed = false

		return

	if _37 == NOTIFICATION_VISIBILITY_CHANGED and not is_visible_in_tree():
		press_suppressed = false

		dismiss()



func _process(_38: float) -> void :
	if not _o041d19f2():
		dismiss()
		return

	update_position()
