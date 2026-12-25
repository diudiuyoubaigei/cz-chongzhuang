class_name DraggableTracker

extends Menu






























































@onready var frame: NinePatchRect = $"Frame"



@onready var container: VBoxContainer = $"Frame/Container"


@onready var header: Control = $"Frame/Container/Header"


@onready var collapse_button: TextureButton = $"Frame/Container/Header/Elements/Collapse Button"


@onready var expand_button: TextureButton = $"Frame/Container/Header/Elements/Expand Button"







@export var settings_prefix: String = "tracker"


var collapsed: bool = false






var enabled: bool = false


var default_position: Vector2 = Vector2.ZERO




var default_ratio: Vector2 = Vector2.ZERO




var position_ratio: Vector2 = Vector2.ZERO



var _o2dfcdc7c: bool = false


var _o64c77b82: bool = false


var dragging: bool = false


var armed: bool = false


var _occfcf444: Vector2 = Vector2.ZERO


var _o99420042: Vector2 = Vector2.ZERO



var placed: bool = false






const _oa5cd505d: String = "tracker_keep_off"




const _obe7854e5: float = 6.0








func _ready() -> void :
	collapsed = get_setting("collapsed", false)

	collapse_button.visible = not collapsed
	expand_button.visible = collapsed

	_o46b8768c()


	await get_tree().process_frame

	_oa204ad1b()

	position_ratio = _o8c18d998()
	_o2dfcdc7c = _o64c77b82

	apply_position_ratio()

	placed = true



	resized.connect(_o7869b4b7)


	for sibling in _o4dd9ae8e():
		sibling.visibility_changed.connect(_o7869b4b7)
		sibling.item_rect_changed.connect(_o7869b4b7)

	LessonTargets._o7ff80223(frame)

	refresh_visibility()












func _o46b8768c() -> void :
	frame.mouse_filter = Control.MOUSE_FILTER_STOP

	for node in frame.find_children("*", "Control", true, false):
		if node is BaseButton:
			continue

		node.mouse_filter = Control.MOUSE_FILTER_IGNORE






func get_setting(key: String, fallback: Variant) -> Variant:
	var full: String = "%s_%s" % [settings_prefix, key]

	if not full in Modules.GameSettings:
		Log.error("No setting \"%s\"; check settings_prefix on %s." % [full, name], "DraggableTracker")

		return fallback

	return Modules.GameSettings[full]





func set_setting(key: String, value: Variant) -> void :
	var full: String = "%s_%s" % [settings_prefix, key]

	if not full in Modules.GameSettings:
		return Log.error("No setting \"%s\"; check settings_prefix on %s." % [full, name], "DraggableTracker")

	Modules.GameSettings[full] = value

	Storage.save(Modules.GameSettings, true)





func _oa204ad1b() -> void :
	default_position = frame.position
	_o64c77b82 = frame.is_layout_rtl()

	frame.set_anchors_preset(Control.PRESET_TOP_LEFT, true)




	frame.grow_horizontal = Control.GROW_DIRECTION_END
	frame.grow_vertical = Control.GROW_DIRECTION_END

	_o8fa98b66()


	container.minimum_size_changed.connect(_o05de63bb)

	_o05de63bb()

	var free: Vector2 = _o3f5c7578()

	if free.x > 0.0 and free.y > 0.0:
		default_ratio = default_position / free



	frame.position = _oc9a09368(default_position)










func _o8fa98b66() -> void :
	container.set_anchors_preset(Control.PRESET_FULL_RECT, true)

	container.grow_horizontal = Control.GROW_DIRECTION_BOTH
	container.grow_vertical = Control.GROW_DIRECTION_BOTH

	var padding: Vector2 = _o482e8742()

	if padding.x >= 1.0 and padding.y >= 1.0:
		return




	Log.error("%s has no container inset; using the frame patch margin." % name, "DraggableTracker")

	container.offset_left = frame.patch_margin_left
	container.offset_top = frame.patch_margin_top
	container.offset_right = - frame.patch_margin_right
	container.offset_bottom = - frame.patch_margin_bottom






func _o05de63bb() -> void :
	frame.size = container.get_combined_minimum_size() + _o482e8742()

	frame.position = _oc9a09368(frame.position)

	_o766beee9()







func _o482e8742() -> Vector2:
	return Vector2(
		container.offset_left - container.offset_right, 
		container.offset_top - container.offset_bottom
	)



func _o8c18d998() -> Vector2:
	var saved: Vector2 = Vector2(get_setting("position_x", -1.0), get_setting("position_y", -1.0))

	if saved.x < 0.0 or saved.y < 0.0:
		return default_ratio

	return saved








func apply_position_ratio() -> void :
	var rtl: bool = frame.is_layout_rtl()

	if rtl != _o2dfcdc7c:
		if not _o1becad28():
			position_ratio.x = 1.0 - position_ratio.x

		_o2dfcdc7c = rtl

	frame.position = _oc9a09368(position_ratio * _o3f5c7578())


func _o1becad28() -> bool:
	return get_setting("position_x", -1.0) >= 0.0 and get_setting("position_y", -1.0) >= 0.0



func _o766beee9() -> void :
	var free: Vector2 = _o3f5c7578()


	_o2dfcdc7c = frame.is_layout_rtl()

	if free.x > 0.0:
		position_ratio.x = frame.position.x / free.x

	if free.y > 0.0:
		position_ratio.y = frame.position.y / free.y









func _o3f5c7578() -> Vector2:
	var usable: Vector2 = _od25041f5()

	var drawn: Vector2 = _o7d7ede33()

	return Vector2(maxf(usable.x - drawn.x, 0.0), maxf(usable.y - drawn.y, 0.0))



func _o7d7ede33() -> Vector2:
	return frame.size * frame.scale






func _o7869b4b7() -> void :
	apply_position_ratio()








func handle_panel_input(event: InputEvent) -> void :
	if not event is InputEventMouseButton or event.button_index != MOUSE_BUTTON_LEFT:
		return

	if event.pressed:
		armed = true
		_occfcf444 = _o12ed754c(event.global_position)
		_o99420042 = frame.position - _occfcf444

		return

	_o98e8afe2()


func _o98e8afe2() -> void :
	armed = false

	if not dragging:
		return

	dragging = false

	_ofa640407()










func _o12ed754c(pointer: Vector2) -> Vector2:
	return frame.get_parent().get_global_transform_with_canvas().affine_inverse() * pointer





func _od25041f5() -> Vector2:
	return HudSlot._o45577af3(frame.get_parent() as CanvasItem).size













func _oc9a09368(candidate: Vector2) -> Vector2:
	var settled: Vector2 = _of1d80d06(candidate, _o7d7ede33(), _od25041f5())

	for obstacle in _o36912264():
		settled = _of34457ec(settled, obstacle)

	return _of1d80d06(settled, _o7d7ede33(), _od25041f5())








func _o36912264() -> Array[Rect2]:
	var rects: Array[Rect2] = []
	var inverse: Transform2D = frame.get_parent().get_global_transform().affine_inverse()

	for sibling in _o4dd9ae8e():
		if sibling.is_visible_in_tree():
			rects.append(inverse * sibling.get_global_rect())

	for sibling in get_parent().get_children():
		if sibling == self or not sibling is DraggableTracker:
			continue

		var other: DraggableTracker = sibling as DraggableTracker

		if not other.visible or not other.is_node_ready():
			continue



		rects.append(Rect2(inverse * other.frame.get_global_transform().origin, other._o7d7ede33()))

	return rects


func _o4dd9ae8e() -> Array[Control]:
	var siblings: Array[Control] = []

	for sibling in get_parent().get_children():
		if sibling is Control and sibling.is_in_group(_oa5cd505d):
			siblings.append(sibling as Control)

	return siblings















func _of34457ec(candidate: Vector2, obstacle: Rect2) -> Vector2:
	var drawn: Vector2 = _o7d7ede33()

	if not Rect2(candidate, drawn).intersects(obstacle):
		return candidate

	var bounds: Vector2 = _od25041f5()
	var sides: Array[Vector2] = [
		Vector2(obstacle.position.x - drawn.x, candidate.y), 
		Vector2(obstacle.end.x, candidate.y), 
		Vector2(candidate.x, obstacle.position.y - drawn.y), 
		Vector2(candidate.x, obstacle.end.y)
	]

	var best: Vector2 = candidate
	var nearest: float = INF

	for side in sides:
		if side.x < 0.0 or side.y < 0.0:
			continue

		if side.x + drawn.x > bounds.x or side.y + drawn.y > bounds.y:
			continue

		var distance: float = side.distance_to(candidate)

		if distance >= nearest:
			continue

		best = side
		nearest = distance

	return best







func _of1d80d06(candidate: Vector2, panel_size: Vector2, viewport: Vector2) -> Vector2:
	return Vector2(
		clampf(candidate.x, 0.0, maxf(viewport.x - panel_size.x, 0.0)), 
		clampf(candidate.y, 0.0, maxf(viewport.y - panel_size.y, 0.0))
	)


func _ofa640407() -> void :
	var free: Vector2 = _o3f5c7578()

	_o766beee9()

	if free.x <= 0.0 or free.y <= 0.0:
		return

	set_setting("position_x", position_ratio.x)
	set_setting("position_y", position_ratio.y)


func _o5870c17d() -> void :
	set_setting("position_x", -1.0)
	set_setting("position_y", -1.0)

	position_ratio = _o8c18d998()
	_o2dfcdc7c = _o64c77b82

	apply_position_ratio()





func handle_hud_scaled(percent: int) -> void :
	frame.scale = Vector2.ONE * (percent / 100.0)

	if not placed:
		return

	apply_position_ratio()

	_o05de63bb()


func handle_hud_reset() -> void :
	handle_hud_scaled(100)



func handle_gui_scale_changed() -> void :
	super.handle_gui_scale_changed()

	apply_position_ratio()


func handle_collapse_button() -> void :
	set_collapsed(true)


func handle_expand_button() -> void :
	set_collapsed(false)








func set_collapsed(value: bool) -> void :
	collapsed = value

	collapse_button.visible = not collapsed
	expand_button.visible = collapsed

	set_setting("collapsed", collapsed)

	refresh_visibility()




func _o4bb1408c(value: bool) -> void :
	enabled = value

	refresh_visibility()


func refresh_visibility() -> void :
	pass





func _input(event: InputEvent) -> void :
	if not armed:
		return

	if event is InputEventMouseMotion:
		var pointer: Vector2 = _o12ed754c(event.global_position)



		if not dragging and pointer.distance_to(_occfcf444) < _obe7854e5:
			return

		dragging = true

		frame.position = _oc9a09368(pointer + _o99420042)


		get_viewport().set_input_as_handled()

		return


	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		var moved: bool = dragging

		_o98e8afe2()

		if moved:
			get_viewport().set_input_as_handled()
