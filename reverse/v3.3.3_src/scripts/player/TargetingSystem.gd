class_name TargetingSystem

extends RefCounted






































var player: Player


var _o1bf02c33: TargetingIndicator


var active: bool = false




var aim_direction: Vector2 = Vector2.RIGHT



var sensitivity: float = 1.0



var highlighted_entity: Character = null








const _obd624db8: float = 7.0






const _o0353c4c4: float = 2.5



const _o212ca947: float = 0.2




const _of48a60c6: float = 0.99



const _o961a111d: float = 7.0




const _o59ec7f40: int = 4







func initialize(p_player: Player, p_indicator: TargetingIndicator) -> void :
	player = p_player
	_o1bf02c33 = p_indicator

	_o1bf02c33.visible = false
	_o1bf02c33.aim_direction = aim_direction



	sensitivity = Modules.GameSettings.get("targeting_sensitivity", 1.0)



func _ob07b8b1e(value: float) -> void :
	sensitivity = maxf(value, 0.01)



func toggle() -> void :
	if not active and not _o73a228c4():
		return

	set_active( not active)



func set_active(value: bool) -> void :
	if active == value:
		return

	active = value
	_o1bf02c33.visible = active

	if active:


		var facing: Vector2i = Orientation._o498becdb(player.animation.orientation)

		if facing != Vector2i.ZERO:
			aim_direction = Vector2(facing).normalized()
			_o1bf02c33.aim_direction = aim_direction
	else:


		clear_highlight()



func deactivate() -> void :
	set_active(false)




func _o73a228c4() -> bool:
	if player == null or player.dead:
		return false

	if player.movement_mode != Modules.MovementMode.Free:
		return false

	return true


func is_active() -> bool:
	return active



func process(delta: float) -> void :
	if not active:
		return


	if player.movement_mode != Modules.MovementMode.Free:
		deactivate()
		return

	_ocabf4b49(delta)
	_o83406fa0()



func _ocabf4b49(delta: float) -> void :
	var up: float = Input.get_action_strength("aim_up")
	var down: float = Input.get_action_strength("aim_down")
	var left: float = Input.get_action_strength("aim_left")
	var right: float = Input.get_action_strength("aim_right")




	if _o90f319cc(up, down, left, right):
		var stick: Vector2 = Vector2(right - left, down - up)

		if stick.length() >= _o212ca947:
			aim_direction = stick.normalized()
			_o1bf02c33.aim_direction = aim_direction

		return




	var target: Vector2 = Vector2(right - left, down - up)

	if target.length() < 0.01:
		return

	var target_direction: Vector2 = target.normalized()
	var angle_to_target: float = aim_direction.angle_to(target_direction)



	if is_zero_approx(angle_to_target):
		return






	var max_step: float = _o0353c4c4 * sensitivity * delta
	var applied: float = clampf(angle_to_target, - max_step, max_step)

	aim_direction = aim_direction.rotated(applied)
	_o1bf02c33.aim_direction = aim_direction





func _o90f319cc(up: float, down: float, left: float, right: float) -> bool:
	for strength in [up, down, left, right]:
		if strength > 0.0 and strength < _of48a60c6:
			return true

	return false




func _o83406fa0() -> void :
	var new_target: Character = _o8c6fdd91()

	if new_target == highlighted_entity:
		return



	if highlighted_entity and is_instance_valid(highlighted_entity):
		if not highlighted_entity.combat_outlined:
			highlighted_entity.hide_outline()

	highlighted_entity = new_target

	if highlighted_entity and is_instance_valid(highlighted_entity):
		if not highlighted_entity.combat_outlined:
			highlighted_entity.show_outline()




func _o8c6fdd91() -> Character:
	if player == null or player.get_world_2d() == null:
		return null

	var space_state: PhysicsDirectSpaceState2D = player.get_world_2d().direct_space_state
	var from: Vector2 = player.position
	var to: Vector2 = from + aim_direction * _o961a111d * MapParser.tile_size

	var query: PhysicsRayQueryParameters2D = PhysicsRayQueryParameters2D.create(from, to)
	query.collision_mask = _o59ec7f40
	query.collide_with_areas = true
	query.collide_with_bodies = false


	if player.interaction_area:
		query.exclude = [player.interaction_area.get_rid()]

	var result: Dictionary = space_state.intersect_ray(query)

	if result.is_empty():
		return null

	var collider: Object = result.get("collider")

	if collider == null:
		return null


	var entity: Node = collider.get_parent() if collider is Node else null

	if entity is Character and not entity.dead and entity != player:
		return entity

	return null



func clear_highlight() -> void :
	if highlighted_entity and is_instance_valid(highlighted_entity):
		if not highlighted_entity.combat_outlined:
			highlighted_entity.hide_outline()

	highlighted_entity = null





func fire() -> bool:
	if not active:
		return false

	if not player.is_ranged():
		return false





	var tile_size: int = MapParser.tile_size
	var target_absolute: Vector2 = player.position + aim_direction * _obd624db8 * tile_size

	var opcode = Opcodes.Combat.Magic if player.is_magic() else Opcodes.Combat.Archery

	Network.send(Packets.Combat, opcode, {
		"x_int": int(target_absolute.x / tile_size * 100), 
		"y_int": int(target_absolute.y / tile_size * 100)
	})

	return true
