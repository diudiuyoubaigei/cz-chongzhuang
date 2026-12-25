class_name ControlFlash

extends RefCounted




























const _o643651b8: float = 0.35


const _o4aa4d482: float = 0.08



const _o755f2f97: Color = Color(1.6, 1.6, 1.6, 1)


const _o4308b434: PackedScene = preload("res://resources/control_arrow.tscn")


const _o3b3723b7: String = "Control Arrow"


const _oa9751ac9: String = "control_flash_arrow"


const _ob3119579: String = "Control Arrows"


const _odb2d0308: StringName = &"control_arrows_from_below"


const _o4a2f1b2f: StringName = &"control_arrows"




const _oab6084a7: float = 30.0
const _o93551a7e: float = 3.0
const _of23b7128: float = 32.0



const _o49690324: float = 9.0


const _ob99b4f47: String = "control_flash_tween"


const _oe64dec1c: String = "control_flash_resting"


const _oa2a3842d: String = "control_flash_tint"








static func apply(control: Control) -> void :
	if not is_instance_valid(control):
		return

	pulse(control)
	_o2152fd03(control)




static func pulse(control: Control) -> void :
	if not is_instance_valid(control):
		return

	stop(control)

	var tween: Tween = control.create_tween()

	control.set_meta(_ob99b4f47, tween)

	_oefce48fc(tween, control)







static func press(control: Control) -> void :
	if not is_instance_valid(control) or control.has_meta(_ob99b4f47) or Modules.GameSettings.reduced_effects:
		return

	var tween: Tween = control.create_tween()

	control.set_meta(_ob99b4f47, tween)

	_oefce48fc(tween, control, 1, _o4aa4d482)

	tween.finished.connect( func() -> void : stop(control))






static func stop(control: Control) -> void :
	if not is_instance_valid(control):
		return

	remove_arrow(control)

	if not control.has_meta(_ob99b4f47):
		return

	var tween: Tween = control.get_meta(_ob99b4f47) as Tween

	control.remove_meta(_ob99b4f47)

	if is_instance_valid(tween) and tween.is_running():
		tween.kill()

	if control.has_meta(_oa2a3842d):
		control.modulate = control.get_meta(_oa2a3842d)

		control.remove_meta(_oa2a3842d)

	if not control.has_meta(_oe64dec1c):
		return

	var button: TextureButton = control as TextureButton

	if button:
		button.texture_normal = control.get_meta(_oe64dec1c)

	control.remove_meta(_oe64dec1c)





static func _o2152fd03(control: Control) -> void :
	remove_arrow(control)

	var arrow: ControlArrow = _o4308b434.instantiate() as ControlArrow

	arrow.name = _o3b3723b7

	arrow.add_to_group(_o4a2f1b2f)

	_o54938e5a(control).add_child(arrow)

	control.set_meta(_oa9751ac9, arrow)

	arrow.follow(control)




static func _o54bb6f04(control: Control) -> ControlArrow:
	if not is_instance_valid(control) or not control.has_meta(_oa9751ac9):
		return null

	var arrow: Variant = control.get_meta(_oa9751ac9)


	if not is_instance_valid(arrow) or (arrow as Node).is_queued_for_deletion():
		return null

	return arrow as ControlArrow





static func _oaaafe6f3(container: Control) -> void :
	container.add_to_group(_odb2d0308)




static func _o5d0d1b01(control: Control) -> bool:
	var node: Node = control.get_parent()

	while node != null:
		if node.is_in_group(_odb2d0308):
			return true

		node = node.get_parent()

	return false





static func _o54938e5a(control: Control) -> Node:
	var layer: Node = control.get_canvas_layer_node()


	if layer == null:
		layer = control.get_viewport()

	var holder: Node = layer.get_node_or_null(NodePath(_ob3119579))

	if holder == null:
		holder = Node2D.new()
		holder.name = _ob3119579

		layer.add_child(holder)

	return holder







static func _o5df86b6f(arrow: Node2D, control: Control) -> void :
	var rect: Rect2 = control.get_global_rect()
	var direction: Vector2 = _o161c8756(control, rect)
	var anchor: Vector2 = Vector2(rect.get_center().x, rect.position.y)


	if direction == Vector2.UP:
		anchor = Vector2(rect.get_center().x, rect.end.y)


		if _o5d0d1b01(control):
			anchor.y -= _o49690324 * control.get_global_transform().get_scale().y
	elif direction == Vector2.RIGHT:
		anchor = Vector2(rect.position.x, rect.get_center().y)
	elif direction == Vector2.LEFT:
		anchor = Vector2(rect.end.x, rect.get_center().y)

	arrow.global_rotation = Vector2.DOWN.angle_to(direction)
	arrow.global_scale = control.get_global_transform().get_scale()
	arrow.global_position = anchor





static func _o161c8756(control: Control, rect: Rect2) -> Vector2:
	var column: Rect2 = _o68541d75(control)
	var reach: float = _oab6084a7 * control.get_global_transform().get_scale().y



	if _o5d0d1b01(control) and rect.end.y + reach <= control.get_viewport_rect().size.y:
		return Vector2.UP



	if column.has_area():
		return Vector2.RIGHT if column.get_center().x > control.get_viewport_rect().size.x * 0.5 else Vector2.LEFT


	return Vector2.UP if rect.position.y < reach else Vector2.DOWN




static func _obe4c902c(control: Control) -> bool:
	var centre: Vector2 = control.get_global_rect().get_center()
	var node: Node = control.get_parent()

	while node is Control:

		if (node as Control).clip_contents and not (node as Control).get_global_rect().has_point(centre):
			return false

		node = node.get_parent()

	return true




static func _o72ed4fcc(tree: SceneTree) -> bool:
	for arrow in tree.get_nodes_in_group(_o4a2f1b2f):

		if arrow is ControlArrow and (arrow as ControlArrow)._o5093d451():
			return true

	return false





static func _o68541d75(control: Control) -> Rect2:
	var rect: Rect2 = control.get_global_rect()

	for block in LessonTargets._ob1312bb4():
		var area: Rect2 = block.get_global_rect()


		if block != control and area.encloses(rect) and area.size.y > area.size.x:
			return area

	return Rect2()






static func _oe82eeac3(anchor: Vector2, direction: Vector2, scale: float = 1.0) -> Rect2:
	var across: Vector2 = Vector2(direction.y, direction.x).abs() * _of23b7128 * 0.5 * scale
	var near: Vector2 = anchor - direction * _o93551a7e * scale
	var far: Vector2 = anchor - direction * _oab6084a7 * scale

	return Rect2(near - across, Vector2.ZERO).expand(far + across).abs()




static func _o39af5cf8(control: Control) -> Rect2:
	var arrow: ControlArrow = _o54bb6f04(control)


	if arrow == null or not arrow._o5093d451():
		return Rect2()

	return _oe82eeac3(arrow.global_position, Vector2.DOWN.rotated(arrow.global_rotation), arrow.global_scale.y)




static func remove_arrow(control: Control) -> void :
	if not is_instance_valid(control):
		return

	var arrow: ControlArrow = _o54bb6f04(control)

	if control.has_meta(_oa9751ac9):
		control.remove_meta(_oa9751ac9)


	if arrow != null:
		arrow.queue_free()









static func _oefce48fc(tween: Tween, control: Control, loops: int = 0, duration: float = _o643651b8) -> void :
	var button: TextureButton = control as TextureButton
	var hover: Texture2D = button.texture_hover if button else null
	var resting: Texture2D = button.texture_normal if button else null
	var tint: Color = control.modulate


	control.set_meta(_oa2a3842d, tint)

	if hover:
		button.set_meta(_oe64dec1c, resting)


	tween.set_loops(loops)

	if hover:
		tween.tween_callback(button.set_texture_normal.bind(hover))

	tween.tween_property(control, "modulate", _o755f2f97, duration)

	if hover:
		tween.tween_callback(button.set_texture_normal.bind(resting))

	tween.tween_property(control, "modulate", tint, duration)
