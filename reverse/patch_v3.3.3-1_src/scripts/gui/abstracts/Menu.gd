class_name Menu

extends Control









@onready var notification_popup: MenuNotification = get_node_or_null("Notification")






@export var blocks_movement: bool = false


@export var blocks_healing: bool = false


@export var blocks_zooming: bool = false


@export var blocks_hotbar: bool = false


@export var blocks_close_all: bool = false




@export var holds_prompts: bool = false









@export var darken_background: bool = true



@export var closes_on_dim_click: bool = true



@export_range(0.0, 1.0) var dim_strength: float = DarkenOverlay._o10857d65






@export var hide_joystick: bool = false


@export var close_while_moving: bool = false


@export var reset_cursor: bool = true



@export var focusable: bool = true



@export var focus_entry: Control









@export var focus_companion: bool = false





@export var tab_rail: Control


@export var container_synchronize: bool = false


@export var shift_frame: Control


@export var shift_max: float = 0.0






@export var supports_large_scale: bool = true


var supports_amount_buttons: bool = false


var _o30384def: bool = false







var _ofb0e8288: String = "1"


var fade_duration: float:
	get: return Modules.GameSettings.fade_duration


var _oa735fdcd: Control



var _oc92617fd: bool = false



var _ofd51a3c2: bool = false



var _o48137c48: Control




var _o6ab7cacd: Control



var popups: Array[Control] = []



var back_overlays: Array[Control] = []


var _o2ddac676: bool = false



var _o068b0d11: Dictionary[Control, Control] = {}






var pad_pages_scroll: bool = true


var overlay_return_focus: Control


var _o6153f5f3: float = 0.0



var _o36697b55: Vector4
var _o76e6836b: Vector4
var _ofaa52e0f: bool = false






var _o637bd815: Menu = null







var _o5aa1c99a: float = 1.0




var _oe37831ad: Array[Control] = []



var frame_offsets: Vector2 = Vector2.ZERO
var _o784e88bf: Dictionary[Control, Vector2] = {}


var fade_tween: Tween


var fading_out: bool = false






var process_while_hidden: bool = false






const _o8efdd8d0: Color = Color(0.5, 0.5, 0.5, 1)


const _o6a98f8eb: Color = Color(1, 1, 1, 1)


const _of5c2aa3d: float = 4.0



const _oec815297: float = 0.6







@warning_ignore("unused_signal")
signal docking_changed






func toggle() -> void :
	if visible and not fading_out:
		close()
	else:
		open()


func open() -> void :
	fade_in()

	if reset_cursor:
		reset_pointer_cursor()





func close(_unused = null) -> void :
	fade_out()

	if reset_cursor:
		reset_pointer_cursor()



func reset_pointer_cursor() -> void :
	Cursor._od2ff3339()


	if EntityInputRouter.active != null:
		EntityInputRouter.active._o367b2069()


func fade_in() -> void :
	if fading_out:
		fading_out = false

		if fade_tween:
			fade_tween.kill()

		fade_tween = create_tween()
		fade_tween.tween_property(self, "modulate:a", 1.0, fade_duration)
	else:
		show()


func fade_out() -> void :
	if not visible or fading_out:
		return

	if fade_duration <= 0.0:
		hide()
		return

	fading_out = true

	if fade_tween:
		fade_tween.kill()

	fade_tween = create_tween()
	fade_tween.tween_property(self, "modulate:a", 0.0, fade_duration)
	fade_tween.finished.connect(_o877bcea6)


func _ocdcd0984() -> void :
	pass






func show_notification(message: String, colour: String = "") -> void :

	if not notification_popup:
		return Log.error("Menu scene does not inherit the base menu scene.", "Menu")

	if not notification_popup.dismissed.is_connected(_o806562b0):
		notification_popup.dismissed.connect(_o806562b0)

	set_content_dimmed(true)

	notification_popup.display(message, colour)
















func ask_confirmation(message: String, on_accept: Callable, accept_key: String = "OK", 
		decline_key: String = "CANCEL", on_alternate: Callable = Callable(), alternate_key: String = "") -> void :

	if not notification_popup:
		return Log.error("Menu scene does not inherit the base menu scene.", "Menu")

	if not notification_popup.dismissed.is_connected(_o806562b0):
		notification_popup.dismissed.connect(_o806562b0)

	set_content_dimmed(true)

	notification_popup.ask(message, on_accept, accept_key, decline_key, on_alternate, alternate_key)










func retract_confirmation(on_accept: Callable = Callable()) -> void :

	if not notification_popup or not notification_popup.visible or not notification_popup.pending_accept.is_valid():
		return

	var pending: Callable = notification_popup.pending_accept


	if on_accept.is_valid() and (pending.get_object() != on_accept.get_object() or pending.get_method() != on_accept.get_method()):
		return

	notification_popup.dismiss()






func _o806562b0() -> void :
	set_content_dimmed(false)

	_ob4169e0e()




func set_content_dimmed(dimmed: bool) -> void :
	for child in get_children():
		if child == notification_popup or not child is CanvasItem:
			continue

		child.modulate = _o8efdd8d0 if dimmed else _o6a98f8eb








func _o18ba81da() -> bool:
	discover_overlays()

	if _o440b6794():
		return true

	return _o86ccef5c()






func _o86ccef5c() -> bool:
	discover_tab_rail()

	if not is_instance_valid(tab_rail) or not InputDeviceManager._ode4fd6e0():
		return false

	var owner_control: Control = get_viewport().gui_get_focus_owner()


	if not is_instance_valid(owner_control) or tab_rail.is_ancestor_of(owner_control):
		return false

	var buttons: Array[BaseButton] = get_tab_buttons()

	if buttons.is_empty():
		return false

	buttons[get_active_tab(buttons)].grab_focus()

	return true







func discover_overlays() -> void :
	if _o2ddac676:
		return

	_o2ddac676 = true

	if back_overlays.is_empty():
		for node in find_children("*", "Control", true, false):
			var control: Control = node as Control

			if _of4c5bc6f(control):
				back_overlays.append(control)



	for overlay in back_overlays:
		if not overlay.visibility_changed.is_connected(_ob7b69f30.bind(overlay)):
			overlay.visibility_changed.connect(_ob7b69f30.bind(overlay))









func _of4c5bc6f(control: Control) -> bool:
	if control.visible or not (_oced3b29d(control.name) or _oe8c98a3f(control)):
		return false



	if control is BaseButton or control is LineEdit or control is TextEdit or control is Label\
	or control is RichTextLabel or control is Range:
		return false


	if control.name.begins_with("@"):
		return false


	for claimed in back_overlays:
		if claimed.is_ancestor_of(control):
			return false

	return true







func _ob7b69f30(overlay: Control) -> void :
	if not InputDeviceManager._ode4fd6e0() or not is_visible_in_tree():
		return

	if overlay.visible:
		focus_overlay.call_deferred(overlay)
	elif is_instance_valid(overlay_return_focus):
		overlay_return_focus.grab_focus()
		overlay_return_focus = null






func _oe8c98a3f(control: Control) -> bool:
	return control.get_parent() == self and control.has_node(^"Frame")




func _oced3b29d(node_name: String) -> bool:
	var lowered: String = node_name.to_lower()




	if lowered.contains("confirm") or lowered.contains("popup") or lowered.contains("prompt"):
		return true

	return lowered in ["amount", "input menu", "action menu"] or lowered.ends_with(" amount")




func _o440b6794() -> bool:
	for index in range(back_overlays.size() - 1, -1, -1):
		var overlay: Control = back_overlays[index]


		if not is_instance_valid(overlay) or not overlay.is_visible_in_tree():
			continue


		overlay.hide()

		return true

	return false







func focus_overlay(overlay: Control) -> void :
	if not InputDeviceManager._ode4fd6e0() or not is_instance_valid(overlay) or not overlay.is_visible_in_tree():
		return

	overlay_return_focus = get_viewport().gui_get_focus_owner()

	UIManager._ocede837d(overlay)
	UIManager.prepare_focus(overlay)

	var first: Control = _o068b0d11.get(overlay)


	if not UIManager._o505c358b(first):
		first = UIManager._o1b24f247(overlay)

	if first:
		first.grab_focus.call_deferred()








func _o1b80f41c(direction: int) -> bool:
	discover_tab_rail()

	if not is_instance_valid(tab_rail):
		return false

	var buttons: Array[BaseButton] = get_tab_buttons()

	if buttons.size() < 2:
		return false

	var current: int = get_active_tab(buttons)
	var target: BaseButton = buttons[posmod(current + direction, buttons.size())]

	target.grab_focus()


	if target.toggle_mode:
		target.button_pressed = true

	target.pressed.emit()



	target.grab_focus.call_deferred()

	return true







func discover_tab_rail() -> void :
	if not is_instance_valid(tab_rail):
		find_tab_rail()

	if is_instance_valid(tab_rail):
		connect_rail_buttons()

	route_regions()


func find_tab_rail() -> void :
	for node in find_children("*", "Control", true, false):
		if not node.name.to_lower() in ["tabs", "tab row", "top tabs", "sections", "categories", "tab bar"]:
			continue

		var buttons: int = 0

		for child in node.get_children():
			if child is BaseButton:
				buttons += 1

		if buttons >= 2:
			tab_rail = node

			return


func connect_rail_buttons() -> void :
	for child in tab_rail.get_children():
		if child is BaseButton and not child.pressed.is_connected(_obdf72900):
			child.pressed.connect(_obdf72900)


func _obdf72900() -> void :
	route_regions.call_deferred()





func route_regions() -> void :
	var entry: Control = _oe1594b08(-1)

	_oe7678e16()
	_oe3a24f95(entry)








func _oe7678e16() -> void :
	if not is_instance_valid(tab_rail):
		return

	var buttons: Array[BaseButton] = get_tab_buttons()

	if buttons.is_empty():
		return

	var column: bool = _oe20c2d32()
	var side: int = SIDE_RIGHT if column else SIDE_BOTTOM
	var entry: Control = _oe1594b08(side)




	if not entry and column:
		side = SIDE_LEFT
		entry = _oe1594b08(SIDE_LEFT)

	for button in buttons:
		button.set_focus_neighbor(side, entry.get_path() if entry else ^"")










func _oe3a24f95(entry: Control) -> void :
	var header: Array[Control] = _occ90ce35()
	var buttons: Array[BaseButton] = []
	var column: bool = is_instance_valid(tab_rail) and _oe20c2d32()
	var below: Control = entry

	if is_instance_valid(tab_rail):
		buttons = get_tab_buttons()


	var rail_first: bool = not buttons.is_empty() and not column\
	and ( not entry or tab_rail.get_global_rect().end.y <= entry.get_global_rect().position.y)

	if rail_first:
		below = buttons[get_active_tab(buttons)]

	for control in header:
		control.set_focus_neighbor(SIDE_BOTTOM, below.get_path() if below else ^"")

	if header.is_empty() or buttons.is_empty():
		return


	var climbers: Array[BaseButton] = []

	if column:
		climbers.append(buttons[0])
	elif rail_first:
		climbers = buttons

	for button in climbers:
		button.set_focus_neighbor(SIDE_TOP, header[0].get_path())


func _occ90ce35() -> Array[Control]:
	var controls: Array[Control] = []

	for node in find_children("*", "Control", true, false):
		var control: Control = node as Control

		if not control.is_visible_in_tree() or control.get_focus_mode_with_override() != Control.FOCUS_ALL:
			continue

		if UIManager._od7f97152(control):
			controls.append(control)

	return FocusOrder.sorted(controls)




func _oe20c2d32() -> bool:
	if tab_rail is BoxContainer:
		return tab_rail.vertical

	if tab_rail is GridContainer:
		return tab_rail.columns == 1

	var rect: Rect2 = tab_rail.get_global_rect()

	return rect.size.y > rect.size.x








func _oe1594b08(side: int) -> Control:
	var has_rail: bool = is_instance_valid(tab_rail)
	var rail_rect: Rect2 = tab_rail.get_global_rect() if has_rail else Rect2()
	var best: Control = null

	for node in find_children("*", "Control", true, false):
		var control: Control = node as Control

		if not control.is_visible_in_tree() or control.get_focus_mode_with_override() != Control.FOCUS_ALL:
			continue

		if has_rail and (tab_rail.is_ancestor_of(control) or control == tab_rail):
			continue

		if UIManager._od7f97152(control):
			continue

		if has_rail and side >= 0 and not _o94d68e74(control.get_global_rect(), rail_rect, side):
			continue

		if not best or FocusOrder._o8278cea3(control, best):
			best = control

	return best






func _o94d68e74(rect: Rect2, anchor: Rect2, side: int) -> bool:
	if rect.intersects(anchor):
		return false

	var centre: Vector2 = rect.get_center()

	match side:
		SIDE_RIGHT:
			return centre.x > anchor.end.x
		SIDE_LEFT:
			return centre.x < anchor.position.x
		SIDE_BOTTOM:
			return centre.y > anchor.end.y
		SIDE_TOP:
			return centre.y < anchor.position.y

	return false



func get_tab_buttons() -> Array[BaseButton]:
	var buttons: Array[BaseButton] = []
	var toggles: Array[BaseButton] = []

	for child in tab_rail.get_children():
		if not child is BaseButton or not child.visible or child.disabled:
			continue

		if child.is_in_group(UIManager._o3d81a6a8):
			continue

		buttons.append(child)

		if child.toggle_mode:
			toggles.append(child)




	return toggles if not toggles.is_empty() else buttons



func get_active_tab(buttons: Array[BaseButton]) -> int:
	for index in buttons.size():
		if buttons[index].toggle_mode and buttons[index].button_pressed:
			return index

	for index in buttons.size():
		if buttons[index].has_focus():
			return index

	return 0









func bind_grid_neighbours(count: int, target: Control = null) -> void :

	if target == null or count == 0:
		return

	var columns: int = target.columns if target is GridContainer else count

	for index in count:
		var cell: Control = target.get_child(index)
		var column: int = index % columns



		cell.focus_neighbor_left = _o54d3b5d9(target, index - 1) if column > 0 else ^""
		cell.focus_neighbor_right = _o54d3b5d9(target, index + 1) if column < columns - 1 else ^""
		cell.focus_neighbor_top = _o54d3b5d9(target, index - columns)
		cell.focus_neighbor_bottom = _o54d3b5d9(target, index + columns)


		cell.focus_previous = _o54d3b5d9(target, index - 1)
		cell.focus_next = _o54d3b5d9(target, index + 1)

	UIManager._ocede837d(self)





func _o54d3b5d9(target: Control, index: int) -> NodePath:

	if index < 0 or index >= target.get_child_count():
		return ^""

	return target.get_child(index).get_path()







func register_popups(list: Array) -> void :
	popups = []

	for popup in list:
		popups.append(popup as Control)

	for popup in popups:
		popup.visibility_changed.connect(_ob4169e0e)

	_ob4169e0e()







func _ob4169e0e() -> void :
	var dim_target: Control = _oa5f59491()

	if dim_target == null:
		return

	dim_around_popups(dim_target, _o8efdd8d0 if _o036b8348() else _o6a98f8eb)





func _o036b8348() -> bool:
	for popup in popups:
		if popup.is_visible_in_tree():
			return true

	return false









func dim_around_popups(target: CanvasItem, colour: Color) -> void :
	var holds_popup: bool = false

	for popup in popups:

		if target == popup:
			return

		if target.is_ancestor_of(popup):
			holds_popup = true


	if not holds_popup:
		target.modulate = colour

		return

	target.modulate = _o6a98f8eb
	target.self_modulate = colour

	for child in target.get_children():

		if child is CanvasItem:
			dim_around_popups(child, colour)









func _oa5f59491() -> Control:
	var framed: Control = get_node_or_null(^"Frame") as Control


	if framed == null:
		framed = get_node_or_null(^"Container") as Control

	return framed





func is_menu() -> bool:
	return true


func _o13062d8d() -> bool:
	return visible


func _of9676708() -> bool:
	return blocks_movement and _o13062d8d()


func _odf32f58d() -> bool:
	return blocks_healing and _o13062d8d()


func _oaf76981e() -> bool:
	return blocks_zooming


func _o3bad6ae1() -> bool:
	return blocks_hotbar and _o13062d8d()


func _oddf89fbf() -> bool:
	return blocks_close_all and _o13062d8d()


func _occcf7c12() -> bool:
	return holds_prompts and _o13062d8d()


func _oc07dff3b() -> bool:
	return close_while_moving







func _o67871f8a() -> bool:
	return _oc92617fd and not _ofd51a3c2







func _o52b97ed1() -> float:

	if _o043e4cf6() == null or not _oa735fdcd or not _o67871f8a():
		return 0.0




	var footprint: Rect2 = _oa6a5c18d()
	var boundary: Rect2 = _o46ff2f60()

	var overlap_px: float = footprint.end.x - boundary.position.x

	if overlap_px <= 0.0:
		return 0.0




	var overlap: float = roundf(overlap_px / Utils._odd8e7250())

	if shift_max > 0.0:
		overlap = minf(overlap, shift_max)



	overlap = minf(overlap, floorf(maxf(footprint.position.x, 0.0) / Utils._odd8e7250()))

	return overlap







func _o043e4cf6() -> Control:
	if shift_frame != null:
		return shift_frame

	var frame: Control = get_frame()

	return frame if frame != null and _of0fef1f8(frame) else null


func _o46ff2f60() -> Rect2:
	var boundary_menu: Menu = _oa735fdcd.get_parent() as Menu
	var boundary_scale: float = boundary_menu._oba231ad7() if boundary_menu else _oba231ad7()

	return Rect2(_oa735fdcd.global_position, _oa735fdcd.size * boundary_scale)



func _o5ad8730a() -> bool:
	return get_frame() != null and _oa735fdcd != null and _o67871f8a()






func get_footprint() -> Rect2:
	var frame: Control = get_frame()

	if frame == null:
		return Rect2()

	var footprint: Rect2 = frame.get_rect()

	for panel in _oe37831ad:
		if panel.visible:
			footprint = footprint.merge(panel.get_rect())

	return footprint



func _oa6a5c18d() -> Rect2:
	var frame: Control = get_frame()
	var footprint: Rect2 = get_footprint()
	var drawn: float = _oba231ad7()

	return Rect2(frame.global_position + (footprint.position - frame.position) * drawn, footprint.size * drawn)










func _o9512845b(list: Array) -> void :
	var frame: Control = get_frame()

	if frame == null:
		return


	if _oe37831ad.is_empty():
		frame_offsets = Vector2(frame.offset_left, frame.offset_right)

	for panel in list:
		if not panel is Control or _oe37831ad.has(panel):
			continue

		_oe37831ad.append(panel)
		_o784e88bf[panel] = Vector2(panel.offset_left, panel.offset_right)


		(panel as Control).visibility_changed.connect(_o3866b1cc, CONNECT_DEFERRED)



func _o3866b1cc() -> void :
	place_side_panels()


	if not is_visible_in_tree() or fading_out:
		return


	if _o67871f8a() and _oa735fdcd != null:
		docking_changed.emit()

		return

	_oac2689fe()



func place_side_panels() -> void :
	if _oe37831ad.is_empty() or get_frame() == null:
		return

	_o922526d7(_o5ad8730a())









func _o922526d7(docked: bool) -> void :
	var frame: Control = get_frame()
	var centre: float = (frame_offsets.x + frame_offsets.y) * 0.5
	var drawn_direction: float = -1.0 if frame.is_layout_rtl() else 1.0
	var span: Vector2 = frame_offsets
	var placed: Dictionary[Control, Vector2] = {}

	for panel in _oe37831ad:
		var offsets: Vector2 = _o784e88bf[panel]
		var drawn_side: int = int(signf(((offsets.x + offsets.y) * 0.5 - centre) * drawn_direction))


		if docked and drawn_side > 0:
			offsets = Vector2(2.0 * centre - offsets.y, 2.0 * centre - offsets.x)

		placed[panel] = offsets


		if panel.visible:
			span = Vector2(minf(span.x, offsets.x), maxf(span.y, offsets.y))

	var shift: float = centre - (span.x + span.y) * 0.5

	frame.offset_left = frame_offsets.x + shift
	frame.offset_right = frame_offsets.y + shift

	for panel in placed:
		panel.offset_left = placed[panel].x + shift
		panel.offset_right = placed[panel].y + shift


func _o1a5b85ac() -> void :
	position.x += _o6153f5f3
	_o6153f5f3 = 0.0


	place_side_panels()

	if visible:
		var offset: float = _o52b97ed1()


		if offset != 0.0:
			position.x -= offset
			_o6153f5f3 = offset


	if notification_popup:
		notification_popup._o1c7ea4fd(_o6153f5f3)



func get_base_scale() -> float:
	if supports_large_scale and (_o637bd815 == null or _o637bd815.supports_large_scale):
		return Utils._odd8e7250()

	return minf(Utils._odd8e7250(), 1.0)




func _oba231ad7() -> float:
	return get_base_scale() * minf(_o5aa1c99a, _occe7e0a3())


func get_frame() -> Control:
	if shift_frame != null:
		return shift_frame

	return get_node_or_null("Frame") as Control











func _occe7e0a3() -> float:
	var frame: Control = get_frame()

	if frame == null or not _of0fef1f8(frame):
		return 1.0


	var top: float = frame.offset_top
	var bottom: float = frame.offset_bottom

	for panel in _oe37831ad:
		if panel.visible:
			top = minf(top, panel.offset_top)
			bottom = maxf(bottom, panel.offset_bottom)

	var drawn: float = get_base_scale()
	var needed: Vector2 = Vector2(get_footprint().size.x, 2.0 * maxf( - top, bottom)) * drawn

	if needed.x <= 0.0 or needed.y <= 0.0 or drawn <= 0.0:
		return 1.0

	var room: Vector2 = _oa9b23534().size

	return clampf(minf(room.x / needed.x, room.y / needed.y), _oec815297, 1.0)


func _oa9b23534() -> Rect2:
	return get_viewport_rect().grow( - _of5c2aa3d)




func _of0fef1f8(frame: Control) -> bool:
	return is_equal_approx(frame.anchor_left, 0.5) and is_equal_approx(frame.anchor_right, 0.5)\
	and is_equal_approx(frame.anchor_top, 0.5) and is_equal_approx(frame.anchor_bottom, 0.5)







func apply_large_scale_override() -> void :
	var scaling: float = Utils._odd8e7250()
	var drawn: float = _oba231ad7()

	if is_equal_approx(drawn, scaling):
		restore_authored_layout()

		return

	_o02c86a62()

	var viewport: Vector2 = get_viewport_rect().size
	var anchor_begin: Vector2 = Vector2(_o36697b55.x, _o36697b55.y)
	var anchor_end: Vector2 = Vector2(_o36697b55.z, _o36697b55.w)
	var offset_begin: Vector2 = Vector2(_o76e6836b.x, _o76e6836b.y)
	var offset_end: Vector2 = Vector2(_o76e6836b.z, _o76e6836b.w)




	var begin: Vector2 = anchor_begin * viewport + offset_begin * drawn
	var end: Vector2 = anchor_end * viewport + offset_end * drawn



	anchor_left = 0.0
	anchor_top = 0.0
	anchor_right = 0.0
	anchor_bottom = 0.0
	scale = Vector2.ONE * (drawn / scaling)
	size = (end - begin) / drawn
	position = begin / scaling
	_o6153f5f3 = 0.0






func _o02c86a62() -> void :
	if _ofaa52e0f:
		return

	_o36697b55 = Vector4(anchor_left, anchor_top, anchor_right, anchor_bottom)
	_o76e6836b = _o32237af8()
	_ofaa52e0f = true




func _o32237af8() -> Vector4:
	if _ofaa52e0f:
		return _o76e6836b

	return Vector4(offset_left + _o6153f5f3, offset_top, offset_right + _o6153f5f3, offset_bottom)





func restore_authored_layout() -> void :
	if not _ofaa52e0f:
		return

	scale = Vector2.ONE

	anchor_left = _o36697b55.x
	anchor_top = _o36697b55.y
	anchor_right = _o36697b55.z
	anchor_bottom = _o36697b55.w

	offset_left = _o76e6836b.x
	offset_top = _o76e6836b.y
	offset_right = _o76e6836b.z
	offset_bottom = _o76e6836b.w

	_o6153f5f3 = 0.0


func _oac2689fe() -> void :
	apply_large_scale_override()
	_o1a5b85ac()


func _ob80d8660(_index: int, _count: int = 1) -> void :
	pass


func _o5cacb5b5() -> void :
	pass


func _o877bcea6() -> void :
	fading_out = false
	hide()


func _notification(what: int) -> void :
	if what != NOTIFICATION_READY and what != NOTIFICATION_VISIBILITY_CHANGED:
		return






	if not process_while_hidden and has_method("_process"):
		set_process(is_visible_in_tree())

	if what == NOTIFICATION_READY or not is_node_ready():
		return

	if visible:



		discover_overlays()
		discover_tab_rail.call_deferred()

		if fading_out:
			return

		if fade_tween:
			fade_tween.kill()

		modulate.a = 0.0
		fade_tween = create_tween()
		fade_tween.tween_property(self, "modulate:a", 1.0, fade_duration)
	else:
		if fade_tween:
			fade_tween.kill()
			fade_tween = null



		fading_out = false
		modulate.a = 1.0


		_o6ab7cacd = null


		if notification_popup and notification_popup.visible:
			notification_popup.hide()
			set_content_dimmed(false)
