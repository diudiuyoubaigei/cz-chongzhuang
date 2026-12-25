class_name Sidebar

extends Control










@onready var container: HBoxContainer = $"Container"


@onready var buttons: VBoxContainer = $"Container/Buttons"


@onready var _o7573ca23: TextureButton = $"Container/Hide"






var retracted: bool = false


var is_hidden: bool = false


var hide_tween: Tween



var container_default_offset_left: float = 0.0
var _o276fb5c2: float = 0.0
var container_width: float = 0.0
var container_height: float = 0.0




var _o1e0028f1: float = 0.0


var _o0679aabb: float = 0.0
var _o27ac7663: float = 0.0



var _o62db2bc8: float = 0.0


var _o4e719833: float = 0.0



var _od8391429: float = 1.0


var _o0c57f6f0: float = 0.0







var docked_edge: int = 1





var _o73142c32: Texture2D = preload("res://resources/hotbar/retract_hotbar_normal_flipped.tres")
var _oe01cc047: Texture2D = preload("res://resources/hotbar/retract_hotbar_hover_flipped.tres")
var _o6363fcbf: Texture2D = preload("res://resources/hotbar/retract_hotbar_pressed_flipped.tres")


var _o3c54b8fc: Texture2D
var _od2e6d761: Texture2D
var _oafb44289: Texture2D



var writing_layout: bool = false




var _o428150fe: bool = false


var dragging_cluster: bool = false




var _o7a067c2a: bool = false



var _ob91cf81e: int = 0



var handle_side: int = 1






const _o871468a4: float = 0.2


const _o56825cc3: Dictionary = {
	"inventory": "Inventory", 
	"skills": "Skills", 
	"profile": "Profile", 
	"equipment": "Profile", 
	"abilities": "Abilities", 
	"workbench": "Abilities", 
	"divinity": "Divinity", 
	"world_map": "World Map", 
	"chat": "Chat"
}






const _oc578f9ed: float = 24.0




const _o560b9056: int = 150






signal button_pressed(key: String)




signal placement_changed






func _ready() -> void :
	container_default_offset_left = container.offset_left
	_o276fb5c2 = container.offset_right
	container_width = container.offset_right - container.offset_left
	container_height = container.offset_bottom - container.offset_top


	_o1e0028f1 = container_width



	_oe0ed2bb9()

	_o0679aabb = container.offset_top
	_o27ac7663 = container.offset_bottom

	_o62db2bc8 = container.offset_bottom
	_o4e719833 = container.offset_right
	_od8391429 = container.scale.x

	is_hidden = Modules.GameSettings.sidebar_hidden


	_o3c54b8fc = _o7573ca23.texture_normal
	_od2e6d761 = _o7573ca23.texture_hover
	_oafb44289 = _o7573ca23.texture_pressed





	container.item_rect_changed.connect(_o6bfeb4de)



	apply_sidebar_scale(_o560b9056)

	_o1ca9bd65()




func _o1ca9bd65() -> void :
	LessonTargets._o7ff80223(container)

	for target in _o56825cc3:
		var button: Control = buttons.get_node_or_null(_o56825cc3[target]) as Control

		if button != null:
			LessonTargets.register(target, button)



func is_sidebar() -> bool:
	return true






func _od0a59ca5() -> float:
	return _o29472834() - container_width * _od8391429





func _o2eb14cfc(baseline: float) -> float:
	return baseline + _o62db2bc8






func _o758d8dfb() -> float:
	return _o62db2bc8 - _o3968823e()


func _o3968823e() -> float:
	var top: float = (container.anchor_top - 1.0) * get_parent_area_size().y + _o0679aabb
	var grown: float = container.pivot_offset.y * (1.0 - container.scale.y) + container_height * container.scale.y

	return top + grown



func _oe8b7b0dc() -> float:
	return _of8dc0781() - _o0d74e06f()








func _of8dc0781() -> float:
	var slack: float = _o1e0028f1 - container_width

	return _o4e719833 - slack * _od8391429


func _o0d74e06f() -> float:
	return _o68af24f8() + (container.anchor_right - 1.0) * get_parent_area_size().x







func _oe0ed2bb9() -> void :




	var needs: Vector2 = container.get_combined_minimum_size()

	if needs.x > 0.0:
		container_width = needs.x

	if needs.y > 0.0:
		container_height = needs.y


func _o29472834() -> float:
	return container_width * container.scale.x







func _o883b22c7() -> float:
	var row: float = _o0ebd7c5d() + _oc4eb50ca() * (1.0 - container.scale.x)




	var inset: float = buttons.position.x

	if container.is_layout_rtl():
		inset = container.size.x - buttons.position.x - buttons.size.x

	return row + inset * container.scale.x






func _oc4eb50ca() -> float:
	return Utils._o050e86da(container, container.pivot_offset.x)






func _o0ebd7c5d() -> float:
	if is_hidden or (hide_tween != null and hide_tween.is_running()):
		return container_default_offset_left

	return container.offset_left





func get_hud_slide() -> Vector2:
	var slide: float = container.offset_left - _o0ebd7c5d()

	return Vector2( - slide if container.is_layout_rtl() else slide, 0.0)


func _o68af24f8() -> float:
	return _o883b22c7() + get_column_width()




func _o27192f6b() -> Vector2:
	var right: float = _o0d74e06f()

	return Vector2(right - get_column_width(), right)



func _o15053817() -> float:
	return container_width * _od8391429





func get_column_width() -> float:
	var column: float = buttons.size.x if buttons.size.x > 0.0 else container_width - _o7573ca23.size.x

	return column * container.scale.x





func update_scale_pivot(edge: int) -> void :
	var wanted: Vector2 = Vector2(0.0 if edge < 0 else container_width, container_height)




	var shift: float = (_oc4eb50ca() - wanted.x) * (1.0 - container.scale.x)
	var previous: int = _ob91cf81e


	container.pivot_offset = Vector2(Utils._o050e86da(container, wanted.x), wanted.y)
	_ob91cf81e = -1 if edge < 0 else 1



	if previous == 0 or previous == _ob91cf81e or is_zero_approx(shift):
		return

	container_default_offset_left += shift
	_o276fb5c2 += shift






func refresh_hide_metrics() -> void :
	update_scale_pivot(docked_edge)
	_oaf3e0746(docked_edge)



	_o0c57f6f0 = container_default_offset_left + get_column_width() * docked_edge






func _oa7fffd54() -> void :
	docked_edge = _o1b2ac5fb()

	if docked_edge == 0:
		is_hidden = false






func _o6bfeb4de() -> void :




	if _o7a067c2a or dragging_cluster or writing_layout:
		return

	_oe0ed2bb9()




	update_scale_pivot(docked_edge)

	var edge: int = _o1b2ac5fb()

	if edge == docked_edge and edge == handle_side:
		return

	docked_edge = edge



	if edge == 0:
		is_hidden = false

	_o7a067c2a = true

	_oaf3e0746(edge)

	_o7a067c2a = false





func _o1b2ac5fb() -> int:
	if absf(_o883b22c7() - _odad3722d()) <= _oc578f9ed:
		return -1

	if absf(_o68af24f8() - _ofb2f6066()) <= _oc578f9ed:
		return 1

	return 0


func _odad3722d() -> float:
	return - get_parent_area_size().x if container.anchor_left > 0.0 else 0.0


func _ofb2f6066() -> float:
	return 0.0 if container.anchor_right > 0.0 else get_parent_area_size().x











func _oaf3e0746(edge: int) -> void :
	handle_side = edge






	var floating: bool = edge == 0

	_o7573ca23.modulate.a = 0.0 if floating else 1.0
	_o7573ca23.disabled = floating
	_o7573ca23.mouse_filter = Control.MOUSE_FILTER_IGNORE if floating else Control.MOUSE_FILTER_STOP

	if floating:
		return





	var slot_index: int = 0 if edge > 0 else container.get_child_count() - 1
	var swapped: bool = _o7573ca23.get_index() != slot_index

	container.move_child(_o7573ca23, slot_index)

	_odd1122bb()

	if not swapped or _o428150fe:
		return




	var span: float = maxf(container_width - buttons.size.x, 0.0) * container.scale.x
	var shift: float = span if edge < 0 else - span

	container_default_offset_left += shift
	_o276fb5c2 += shift

	writing_layout = true

	container.offset_left += shift
	container.offset_right += shift

	writing_layout = false





func _odd1122bb() -> void :

	var flip: bool = (handle_side < 0) != container.is_layout_rtl()

	_o7573ca23.texture_normal = _o73142c32 if flip else _o3c54b8fc
	_o7573ca23.texture_hover = _oe01cc047 if flip else _od2e6d761
	_o7573ca23.texture_pressed = _o6363fcbf if flip else _oafb44289







func apply_sidebar_scale(percentage: int) -> void :
	var factor: float = percentage / 100.0

	container.scale = Vector2(factor, factor)

	_oa7fffd54()
	_oe96edf93(false)




func _oe96edf93(animated: bool) -> void :


	refresh_hide_metrics()

	var target: float = _o0c57f6f0 if is_hidden else container_default_offset_left


	container.offset_top = _o0679aabb
	container.offset_bottom = _o27ac7663

	if hide_tween:
		hide_tween.kill()

	if not animated:
		slide_cluster_to(target)

		return


	var easing: Tween.EaseType = Tween.EASE_IN if is_hidden else Tween.EASE_OUT

	hide_tween = create_tween()
	hide_tween.set_trans(Tween.TRANS_QUAD).set_ease(easing)
	hide_tween.tween_method(slide_cluster_to, container.offset_left, target, _o871468a4)




func slide_cluster_to(left_edge: float) -> void :
	writing_layout = true

	container.offset_left = left_edge
	container.offset_right = left_edge + container_width

	writing_layout = false







func handle_hud_recached() -> void :
	container_default_offset_left = container.offset_left
	_o276fb5c2 = container.offset_right
	_o0679aabb = container.offset_top
	_o27ac7663 = container.offset_bottom







func handle_hud_placed(moved: bool = true) -> void :
	handle_hud_recached()



	if moved:
		is_hidden = false




	await get_tree().process_frame

	_oa7fffd54()



	_oe96edf93(false)

	placement_changed.emit()





func handle_hud_reset() -> void :


	handle_hud_recached()



	_ob91cf81e = 0
	_o428150fe = true

	apply_sidebar_scale(_o560b9056)

	_o428150fe = false

	placement_changed.emit()




func handle_hud_dragging(active: bool) -> void :
	dragging_cluster = active




func handle_hud_scaled(percent: int) -> void :
	apply_sidebar_scale(percent)

	placement_changed.emit()




func set_hidden(should_hide: bool) -> void :
	if is_hidden == should_hide:
		return

	is_hidden = should_hide

	_oe96edf93(true)

	_obca88280(should_hide)


func _obca88280(should_hide: bool) -> void :
	if Modules.GameSettings.sidebar_hidden == should_hide:
		return

	Modules.GameSettings.sidebar_hidden = should_hide

	Storage.save(Modules.GameSettings, true)


func handle_hide_pressed() -> void :
	set_hidden( not is_hidden)


func handle_button_pressed(key: String) -> void :
	button_pressed.emit(key)


func handle_retract_pressed() -> void :
	retracted = !retracted

	var tween: Tween = create_tween().set_parallel(true)
	var children: Array = buttons.get_children()


	children = children.slice(1, children.size() - 1)

	var count: int = children.size()
	var total_time: float = count * 0.01

	if retracted:

		for i in range(count):
			tween.tween_callback(children[i].hide).set_delay(i * 0.01)


		tween.tween_callback( func() -> void : buttons.mouse_filter = MOUSE_FILTER_IGNORE).set_delay(total_time)
	else:

		buttons.mouse_filter = MOUSE_FILTER_STOP


		for i in range(count - 1, -1, -1):
			tween.tween_callback(children[i].show).set_delay((count - 1 - i) * 0.01)





func refresh_layout_direction() -> void :
	update_scale_pivot(docked_edge)
	_odd1122bb()





func _notification(what: int) -> void :
	if what != NOTIFICATION_TRANSLATION_CHANGED and what != NOTIFICATION_LAYOUT_DIRECTION_CHANGED:
		return

	if is_node_ready():
		refresh_layout_direction.call_deferred()
