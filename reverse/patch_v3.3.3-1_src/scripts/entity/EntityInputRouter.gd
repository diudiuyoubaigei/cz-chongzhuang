class_name EntityInputRouter

extends Node





















static var active: EntityInputRouter = null


var state: PressState = PressState.IDLE



var _o99e1d0de: Entity = null
var _o0b0b65f6: String = ""



var _o4c7c1d71: Entity = null
var _o136b430d: String = ""





var _o3866c731: bool = false




var _o33709458: bool = false



var hovered_character: Character = null



var pinned_pointer: Vector2 = Vector2.ZERO
var pointer_pinned: bool = false


var pointer_on_interface: bool = false



var _o55c5c829: Vector2 = Vector2.ZERO


var _o416a0c27: int = 0


var _o511c2910: bool = false



var arbitrated_event: InputEvent = null



var consumed_release_event: InputEvent = null




var left_button_down: bool = false
var _of242d53b: InputEvent = null
var _obc3f66e6: Vector2 = Vector2.ZERO
var _oca51c57e: bool = false




var primary_touch_index: int = -1









var fingers_down: Dictionary = {}








const _o7bdd815d: int = 450


const _o53b682ab: float = 8.0


const _oce086f12: float = 16.0


const _o1008ee5b: float = 6.0


const _ofbb3535b: float = 160.0


const _o4e25ea35: int = 32



const _o60059e0a: float = 6.0



const _of312254e: float = 24.0


const _o23df5412: int = 30


const _obdff0255: float = 0.15




enum PressState{IDLE, PRESSED, FIRED}






func _enter_tree() -> void :
	active = self



func _ready() -> void :
	set_process(true)







func update_hover() -> void :

	if Modules._o8fc0f70e:
		return


	if is_screen_taken():
		set_hovered(null)
		return


	if ControlPicker._o09834644(get_viewport().gui_get_hovered_control()):
		pointer_on_interface = true

		set_hovered(null)



		if Cursor._o0614a9be.is_empty() and (Cursor._ode739e02 != "hand" or not Cursor.entities_hovered.is_empty()):
			Cursor._od2ff3339()

		return


	if pointer_on_interface:
		pointer_on_interface = false

		_of2d935f5()

	set_hovered(_o7d4a5bde(_o7be8e1d8(_oeef74af4()), _o6f782666()) as Character)



func _o367b2069() -> void :

	if Modules._o8fc0f70e or ControlPicker._o09834644(get_viewport().gui_get_hovered_control()):
		return


	if is_instance_valid(hovered_character):
		hovered_character.handle_hover_entered()

	_of2d935f5()



func _of2d935f5() -> void :
	var params: PhysicsPointQueryParameters2D = PhysicsPointQueryParameters2D.new()

	params.position = _o7be8e1d8(_oeef74af4())
	params.collide_with_areas = true
	params.collide_with_bodies = false

	for hit in get_space().intersect_point(params, _o4e25ea35):
		var area: Area2D = hit.collider as Area2D
		var entity: Entity = _o290e9a86(area) if area != null and area.input_pickable else null


		if entity == null or entity.dead:
			continue

		area.mouse_entered.emit()
		area.mouse_shape_entered.emit(hit.shape)


func _oeef74af4() -> Vector2:
	return pinned_pointer if pointer_pinned else get_viewport().get_mouse_position()



func is_screen_taken() -> bool:
	var controller: EntityController = get_parent() as EntityController

	if controller == null or controller.game == null or not controller.game.has_method("is_screen_taken"):
		return false

	return controller.game.call("is_screen_taken")




func _oce88637f(point: Vector2) -> void :
	pinned_pointer = point
	pointer_pinned = true

	update_hover()


func _o4ebe2e31() -> void :
	pointer_pinned = false

	update_hover()





func set_hovered(character: Character) -> void :
	if character == hovered_character:
		return

	if is_instance_valid(hovered_character):
		hovered_character.handle_hover_exited()

	hovered_character = character

	if character != null:
		character.handle_hover_entered()




func _oc0979064(entity: Entity, viewport: Node, event: InputEventMouseButton) -> void :
	var left_press: bool = event.button_index == MOUSE_BUTTON_LEFT and event.pressed



	if not left_press:
		viewport.set_input_as_handled()



	if event == arbitrated_event:

		if left_press and not _o33709458:
			viewport.set_input_as_handled()

		return

	if event.button_index == MOUSE_BUTTON_RIGHT:

		if event.pressed:
			arbitrated_event = event


			if not Cursor.armed_ability.is_empty():
				Cursor._oea6bfba3()
			else:
				begin_right_click(entity, event)

		return

	if event.pressed:
		arbitrated_event = event
		_od16ac9f3(entity, event)


		if not _o33709458:
			viewport.set_input_as_handled()

		return




	if event != consumed_release_event:
		Cursor._od2ff3339()




func begin_right_click(reporting_entity: Entity, event: InputEventMouseButton) -> void :
	var winner: Entity = _obb2da402(reporting_entity, event)

	Cursor.on_entity_right_click.emit(winner.instance)








func _od16ac9f3(reporting_entity: Entity, event: InputEventMouseButton) -> void :
	var winner: Entity = _obb2da402(reporting_entity, event)
	var held: Entity = _o682e1588(reporting_entity, event)



	Cursor._o002db90a = false

	_o33709458 = false



	if fingers_down.size() > 1:
		return

	_o99e1d0de = winner
	_o0b0b65f6 = winner.instance
	_o4c7c1d71 = held
	_o136b430d = held.instance
	_o3866c731 = winner._of6648fe9() or _o40365bf6(winner, _o7be8e1d8(event.position)) or _o6e445775(winner)
	_o33709458 = _o3866c731
	_o55c5c829 = event.position
	_o416a0c27 = Time.get_ticks_msec()
	_o511c2910 = held._oeb5d0d9c()



	if Modules._o8fc0f70e:
		set_hovered(null if _o3866c731 else winner as Character)


	if winner._obbc1a89d() and not _o3866c731:
		Cursor._o002db90a = true




		Cursor.on_entity_click.emit(winner.instance, _o7be8e1d8(event.position))

		_o511c2910 = false
		state = PressState.FIRED
	else:
		state = PressState.PRESSED



	if not left_button_down:
		consumed_release_event = _of242d53b

		_o26fb32b8(_obc3f66e6, _oca51c57e)




func process_raw_left_button(event: InputEventMouseButton) -> void :
	if event.pressed:
		left_button_down = true
		return

	left_button_down = false
	_of242d53b = event
	_obc3f66e6 = event.position
	_oca51c57e = event.is_canceled()

	if state == PressState.IDLE:
		return

	consumed_release_event = event

	_o26fb32b8(event.position, event.is_canceled())




func process_raw_touch(event: InputEventScreenTouch) -> void :


	if event.device == InputEvent.DEVICE_ID_EMULATION:
		return

	if event.pressed:
		fingers_down[event.index] = true

		if primary_touch_index == -1:
			primary_touch_index = event.index
		elif event.index != primary_touch_index and state == PressState.PRESSED:

			reset_press()
	else:
		fingers_down.erase(event.index)

		if event.index == primary_touch_index:
			primary_touch_index = -1



func process_raw_motion(event: InputEventMouseMotion) -> void :
	if state != PressState.PRESSED:
		return

	if event.position.distance_to(_o55c5c829) > _o47969407():
		reset_press()




func _o26fb32b8(release_position: Vector2, canceled: bool) -> void :
	if state == PressState.FIRED:
		Cursor._o002db90a = false

		reset_press()
		return

	if state != PressState.PRESSED:
		return



	var valid_tap: bool = not canceled and release_position.distance_to(_o55c5c829) <= _o47969407()


	if valid_tap and _o87021296() and not _o3866c731:
		Cursor.on_entity_click.emit(_o0b0b65f6, _o7be8e1d8(release_position))

	reset_press()


func _oeeffa861() -> void :

	if not is_instance_valid(_o4c7c1d71) or _o4c7c1d71.dead or _o4c7c1d71.instance != _o136b430d:
		reset_press()
		return

	state = PressState.FIRED

	Input.vibrate_handheld(_o23df5412)
	_ob851232e(_o4c7c1d71)

	Cursor.on_entity_right_click.emit(_o136b430d)




func _ob851232e(entity: Entity) -> void :
	if entity.combat_outlined:
		return

	entity.show_outline()

	get_tree().create_timer(_obdff0255).timeout.connect(_ocbde76d0.bind(entity))


func _ocbde76d0(entity: Entity) -> void :
	if is_instance_valid(entity) and not entity.combat_outlined:
		entity.hide_outline()








func _obb2da402(reporting_entity: Entity, event: InputEventMouseButton) -> Entity:
	var candidates: Array[Entity] = _o456e7d53(reporting_entity, event)


	if event.button_index == MOUSE_BUTTON_LEFT:
		candidates = candidates.filter( func(candidate: Entity) -> bool: return not candidate._of6648fe9())



	if event.button_index == MOUSE_BUTTON_LEFT and reporting_entity._o81abffc3():
		candidates = candidates.filter( func(candidate: Entity) -> bool: return candidate._ob68735cf())

	if candidates.is_empty():
		return reporting_entity

	return candidates[0]









func _o40365bf6(winner: Entity, world_point: Vector2) -> bool:
	if not Modules._o8fc0f70e:
		return false

	var controller: EntityController = get_parent() as EntityController


	if controller == null or controller.map == null:
		return false

	var tile: Vector2i = MapParser._o459270e2(Vector2i(world_point.floor()))

	return controller.map.get_object(tile) != null and not winner.get_footprint().has_point(tile)






func _o6e445775(winner: Entity) -> bool:
	return Modules._o8fc0f70e and winner._o81abffc3() and not winner._ob68735cf()



func _o682e1588(reporting_entity: Entity, event: InputEventMouseButton) -> Entity:
	var candidates: Array[Entity] = _o456e7d53(reporting_entity, event)

	return reporting_entity if candidates.is_empty() else candidates[0]






func _o456e7d53(reporting_entity: Entity, event: InputEventMouseButton) -> Array[Entity]:
	return _oa20d60a8(reporting_entity.get_canvas_transform().affine_inverse() * event.position)













func _o7d4a5bde(world_point: Vector2, tolerance: float = 0.0) -> Entity:
	var candidates: Array[Entity] = _oa20d60a8(world_point)



	if candidates.is_empty() and tolerance > 0.0:
		candidates = _o57a9fb2f(world_point, tolerance)

	for candidate in candidates:
		if not candidate._of6648fe9():
			return candidate

	return null if candidates.is_empty() else candidates[0]


func _oa20d60a8(world_point: Vector2) -> Array[Entity]:
	var params: PhysicsPointQueryParameters2D = PhysicsPointQueryParameters2D.new()

	params.position = world_point
	params.collide_with_areas = true
	params.collide_with_bodies = false

	var candidates: Array[Entity] = gather(get_space().intersect_point(params, _o4e25ea35))

	candidates.sort_custom(_of8ebc63c)

	_o92d62984(candidates, MapParser._o459270e2(Vector2i(world_point.floor())))

	return candidates









func _o92d62984(candidates: Array[Entity], tile: Vector2i) -> void :

	if candidates.is_empty() or candidates[0].grid_position == tile:
		return

	for index in range(1, candidates.size()):
		var candidate: Entity = candidates[index]


		if candidate._oc9918324() and candidate.grid_position == tile:
			candidates.remove_at(index)
			candidates.push_front(candidate)
			return






func _o57a9fb2f(world_point: Vector2, radius: float) -> Array[Entity]:
	var circle: CircleShape2D = CircleShape2D.new()

	circle.radius = radius

	var params: PhysicsShapeQueryParameters2D = PhysicsShapeQueryParameters2D.new()

	params.shape = circle
	params.transform = Transform2D(0.0, world_point)
	params.collide_with_areas = true
	params.collide_with_bodies = false

	var candidates: Array[Entity] = gather(get_space().intersect_shape(params, _o4e25ea35))

	candidates.sort_custom( func(a: Entity, b: Entity) -> bool:
		return a.global_position.distance_squared_to(world_point) < b.global_position.distance_squared_to(world_point)
	)

	return candidates





func gather(hits: Array[Dictionary]) -> Array[Entity]:
	var candidates: Array[Entity] = []

	for hit in hits:
		var area: Area2D = hit.collider as Area2D

		if area == null or not area.input_pickable:
			continue

		var entity: Entity = _o290e9a86(area)


		if entity == null or entity.dead or entity.instance == Modules.INSTANCE:
			continue


		if not entity.can_process() or candidates.has(entity):
			continue

		candidates.append(entity)

	return candidates


func get_space() -> PhysicsDirectSpaceState2D:
	return get_viewport().world_2d.direct_space_state



func _o6f782666() -> float:
	var screen_pixels: float = _of312254e if Modules._o8fc0f70e else _o60059e0a

	return screen_pixels * get_viewport().canvas_transform.affine_inverse().get_scale().x



func _o290e9a86(area: Area2D) -> Entity:
	for connection in area.input_event.get_connections():
		var target: Object = connection.callable.get_object()

		if target is Entity:
			return target

	return null




func _of8ebc63c(a: Entity, b: Entity) -> bool:
	if a.z_index != b.z_index:
		return a.z_index > b.z_index

	return a.is_greater_than(b)





func _o47969407() -> float:
	var physical: float = _o1008ee5b

	if Modules._o8fc0f70e:
		physical = maxf(_oce086f12, _o53b682ab * PlatformEmulation._oe6f19113() / _ofbb3535b)

	var scale: float = get_viewport().get_screen_transform().get_scale().x

	return physical / maxf(scale, 0.001)



func _o7be8e1d8(viewport_position: Vector2) -> Vector2:
	return get_viewport().canvas_transform.affine_inverse() * viewport_position



func _o87021296() -> bool:
	if not is_instance_valid(_o99e1d0de):
		return false

	return not _o99e1d0de.dead and _o99e1d0de.instance == _o0b0b65f6



func reset_press() -> void :
	state = PressState.IDLE
	_o99e1d0de = null
	_o0b0b65f6 = ""
	_o4c7c1d71 = null
	_o136b430d = ""
	_o3866c731 = false
	_o511c2910 = false


	if Modules._o8fc0f70e:
		set_hovered(null)


func _exit_tree() -> void :
	if active == self:
		active = null





func _input(event: InputEvent) -> void :
	if event is InputEventScreenTouch:
		process_raw_touch(event)
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			process_raw_left_button(event)
	elif event is InputEventMouseMotion:
		process_raw_motion(event)



func _notification(what: int) -> void :
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		reset_press()

		left_button_down = false
		primary_touch_index = -1
		fingers_down.clear()




func _process(_delta: float) -> void :
	update_hover()

	if state != PressState.PRESSED or not _o511c2910:
		return

	if Time.get_ticks_msec() - _o416a0c27 < _o7bdd815d:
		return

	_oeeffa861()
