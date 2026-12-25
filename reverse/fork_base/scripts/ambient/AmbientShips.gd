class_name AmbientShips

extends Node2D











var controller: AmbientController






var _od49a539d: Array[Dictionary] = []



var crowd: Dictionary = {}






const _o572cd2c1: PackedScene = preload("res://scenes/entities/rig_npc.tscn")



const _o50aebed6: Vector2 = Vector2(0.75, -0.34)




const _o8815eb5f: Dictionary = {
	"gullhaven_ferry": {0: Vector2(80, -47), 1: Vector2(80, -44), 2: Vector2(120, -44)}, 
	"gullhaven_ferry_wharf": {2: Vector2(120, -44)}, 
	"gullhaven_supply_ship": {2: Vector2(144, -49)}
}


const _ob3962a33: float = 0.5



const _oac65b6db: float = 24.0


const _o1d39c66e: float = 0.22


const _oefc8ba53: String = ";"


const _o85850209: int = 1000






func _ready() -> void :
	StateHub.camera_path_requested.connect(_o2a581ad5)
	StateHub.camera_path_started.connect(_o2b9b9590)
	StateHub.camera_path_ended.connect(_obd7be009)




func initialize(owner_controller: AmbientController) -> void :
	controller = owner_controller

	y_sort_enabled = true

	for entry in controller.data.emitters:

		if entry.kind != AmbientData._o80a89647:
			continue

		var trigger: PackedStringArray = AmbientData._o4ffbefa9(entry)

		_od49a539d.append({
			"entry": entry, 
			"path": trigger[1] if trigger[0] == AmbientData._oc37af756 else "", 
			"waiting": false, 
			"node": null, 
			"course": null, 
			"route": null, 
			"leg": -1, 
			"passenger": null, 
			"rider": null, 
			"rider_alpha": 1.0
		})




func reconcile(active: Rect2) -> void :

	if _o6dd79708():
		hide_crowd()

	for ship in _od49a539d:
		var inside: bool = active.has_point(AmbientStrips.get_anchor(ship.entry))
		var drawn: bool = is_instance_valid(ship.node)


		if drawn and not inside and ship.course == null:
			remove(ship)
		elif inside and not drawn:
			draw(ship)




func draw(ship: Dictionary) -> void :
	var entry: Dictionary = ship.entry
	var node: AmbientShip = AmbientShip.create(str(entry.get("boat", "")), _o6f953a83(entry), int(entry.get("ms", AmbientShip._of740f33a)))

	node.position = AmbientStrips.get_anchor(entry)

	ship.node = node

	add_child(node)




func remove(ship: Dictionary) -> void :
	land(ship)

	(ship.node as AmbientShip).queue_free()

	ship.node = null




func sail(ship: Dictionary) -> void :

	if not controller._o1960ad80().has_point(AmbientStrips.get_anchor(ship.entry)):
		return

	_o7a4a4106(ship)





func _o7a4a4106(ship: Dictionary) -> void :
	var entry: Dictionary = ship.entry
	var berth: Vector2 = AmbientStrips.get_anchor(entry)


	if not is_instance_valid(ship.node):
		draw(ship)


	land(ship)

	var node: AmbientShip = ship.node as AmbientShip
	var arriving: bool = _oa733b657(entry)
	var seconds: float = maxf(float(entry.get("travel_ms", _o85850209)), 1.0) / 1000.0
	var route: Dictionary = _o375e26e0(entry)
	var climb: float = _od9f46132(ship)
	var course: Tween = node.create_tween()

	course.set_trans(Tween.TRANS_SINE)
	course.set_ease(Tween.EASE_IN_OUT if arriving else Tween.EASE_IN)


	if climb > 0.0:
		course.tween_interval(climb)
		course.tween_callback(node._od47287ca.bind(true, true))


	if route.length > 0.0:
		ship.route = route
		ship.leg = -1
		node._o4e719912 = route.length / MapParser.tile_size / seconds

		_oa5e550fb(0.0, ship)

		course.tween_method(_oa5e550fb.bind(ship), 0.0, 1.0, seconds)
	else:
		var travel: Vector2 = get_travel(entry)


		node.position = berth - travel if arriving else berth
		node._o4e719912 = travel.length() / MapParser.tile_size / seconds

		course.tween_property(node, "position", berth if arriving else berth + travel, seconds)


	if climb <= 0.0:
		node._od47287ca(true, not arriving)

	board(ship, climb)

	course.tween_callback(land.bind(ship))

	ship.course = course





func _oa5e550fb(progress: float, ship: Dictionary) -> void :
	var route: Dictionary = ship.route
	var node: AmbientShip = ship.node as AmbientShip
	var distance: float = progress * route.length
	var leg: int = _o8e04d44b(route, distance)

	node.position = _o3ed4dd65(route, distance)


	if leg != ship.leg:
		var row: int = node.row

		ship.leg = leg

		node.face(route.bearings[leg])


		if node.row != row and is_instance_valid(ship.passenger):
			(ship.passenger as Node2D).position = _oca8d7bb7(node)




func land(ship: Dictionary) -> void :

	if ship.course != null:
		(ship.course as Tween).kill()


	if is_instance_valid(ship.passenger):
		(ship.passenger as Node).queue_free()


	if is_instance_valid(ship.node):
		(ship.node as AmbientShip).position = AmbientStrips.get_anchor(ship.entry)
		(ship.node as AmbientShip)._od47287ca(false, _oa733b657(ship.entry))


	if is_instance_valid(ship.node) and ship.route != null:
		(ship.node as AmbientShip).face(_o6f953a83(ship.entry))

	ship.course = null
	ship.route = null
	ship.leg = -1
	ship.passenger = null

	_o657bc7bc(ship)


	if not _o6dd79708():
		show_crowd()






func board(ship: Dictionary, climb: float = 0.0) -> void :
	var node: AmbientShip = ship.node as AmbientShip
	var player: Node2D = controller.get_player()
	var passenger: NPC = _o572cd2c1.instantiate() as NPC
	var frame: Vector2 = node._o781cf218()
	var berth: Vector2 = AmbientStrips.get_anchor(ship.entry)
	var standing: Vector2 = player.global_position - (node.get_parent() as Node2D).to_global(berth) if player != null else Vector2.INF
	var heading: float = get_heading(ship.entry).x

	node.add_child(passenger)


	passenger.interaction_area.monitorable = false

	ship.passenger = passenger

	passenger.apply_appearance(controller._oc5e0fc65.appearance)

	for slot in StateHub.equipment.slots:
		(passenger.animation as PlayerAnimation).equip(int(slot.get("type", -1)), {"key": str(slot.get("key", ""))})


	if _oa733b657(ship.entry):
		heading = - heading

	var facing: Orientation.Points = Orientation.Points.Right if heading < 0.0 else Orientation.Points.Left
	var aboard: bool = Rect2(Vector2(0, - frame.y), frame).has_point(standing)
	var berthed: bool = node.row == AmbientShip._o91394165(_o6f953a83(ship.entry), node._o06fabd7a).x
	var climbing: bool = climb > 0.0

	passenger.set_orientation(facing)


	passenger.position = standing if (aboard and berthed) or climbing else _oca8d7bb7(node)


	if climbing:
		climb_aboard(passenger, _oca8d7bb7(node), climb, facing)


	if player == null or not player.visible:
		return

	ship.rider = player
	ship.rider_alpha = player.modulate.a


	if _oa733b657(ship.entry):
		hide_crowd()



	if aboard or climbing or _oa733b657(ship.entry):
		player.visible = false

		return


	var fade: Tween = passenger.create_tween().set_parallel(true)

	passenger.modulate.a = 0.0

	fade.tween_property(passenger, "modulate:a", 1.0, _ob3962a33)
	fade.tween_property(player, "modulate:a", 0.0, _ob3962a33)
	fade.chain().tween_callback(_o53e39271.bind(ship))







func climb_aboard(passenger: NPC, deck: Vector2, seconds: float, facing: Orientation.Points) -> void :
	var walk: Tween = passenger.create_tween()

	passenger.set_orientation(Utils._obaf59835(deck - passenger.position))
	passenger.animation.play("walk")

	walk.tween_property(passenger, "position", deck, seconds)
	walk.tween_callback(passenger.set_orientation.bind(facing))
	walk.tween_callback(passenger.animation.play.bind("idle"))






func _od9f46132(ship: Dictionary) -> float:
	var player: Node2D = controller.get_player()


	if player == null or not player.visible or _oa733b657(ship.entry):
		return 0.0

	var node: AmbientShip = ship.node as AmbientShip
	var frame: Vector2 = node._o781cf218()
	var standing: Vector2 = player.global_position - (node.get_parent() as Node2D).to_global(AmbientStrips.get_anchor(ship.entry))


	if standing.x < 0.0 or standing.x > frame.x or standing.y < 0.0 or standing.y > _oac65b6db:
		return 0.0

	return standing.distance_to(_oca8d7bb7(node)) / MapParser.tile_size * _o1d39c66e





func _o53e39271(ship: Dictionary) -> void :

	if not is_instance_valid(ship.rider):
		return

	var rider: Node2D = ship.rider as Node2D

	rider.visible = false
	rider.modulate.a = ship.rider_alpha




func _o657bc7bc(ship: Dictionary) -> void :

	if is_instance_valid(ship.rider):
		var rider: Node2D = ship.rider as Node2D

		rider.modulate.a = ship.rider_alpha
		rider.visible = true

	ship.rider = null


func _o6dd79708() -> bool:
	return _od49a539d.any( func(ship: Dictionary) -> bool: return ship.course != null and ship.rider != null and _oa733b657(ship.entry))


func hide_crowd() -> void :
	for entity in controller._o8069c854().values():

		if not is_instance_valid(entity) or not entity is Character or not (entity as Character).is_player():
			continue

		if (entity as Character).instance == Modules.INSTANCE or not (entity as Character).visible:
			continue

		(entity as Character).visible = false

		crowd[(entity as Character).get_instance_id()] = entity


func show_crowd() -> void :
	for entity in crowd.values():
		if is_instance_valid(entity):
			(entity as Character).visible = true

	crowd.clear()





static func _oca8d7bb7(node: AmbientShip) -> Vector2:
	var points: Dictionary = _o8815eb5f.get(node.key, {})


	if points.has(node.row):
		return points[node.row]

	return _o50aebed6 * node._o781cf218()




static func get_travel(entry: Dictionary) -> Vector2:
	return Vector2(float(entry.get("travel_x", 0)), float(entry.get("travel_y", 0))) * MapParser.tile_size





static func _o6f953a83(entry: Dictionary) -> float:
	return get_heading(entry).angle()





static func get_heading(entry: Dictionary) -> Vector2:
	var waypoints: Array[Vector2] = get_waypoints(entry)


	if waypoints.is_empty():
		return Vector2(float(entry.get("travel_x", 0)), float(entry.get("travel_y", 0)))


	return - waypoints.back() if _oa733b657(entry) else waypoints.front()





static func get_waypoints(entry: Dictionary) -> Array[Vector2]:
	var waypoints: Array[Vector2] = []

	for pair in str(entry.get("course", "")).split(_oefc8ba53, false):

		if pair.strip_edges().is_empty():
			continue

		var parts: PackedStringArray = pair.strip_edges().split(",")


		if parts.size() != 2 or not parts[0].strip_edges().is_valid_float() or not parts[1].strip_edges().is_valid_float():
			Log.warning("A ship course point \"%s\" is not \"x,y\", left out." % pair, "AmbientShips")
			continue

		waypoints.append(Vector2(parts[0].strip_edges().to_float(), parts[1].strip_edges().to_float()))

	return waypoints









static func _o375e26e0(entry: Dictionary) -> Dictionary:
	var berth: Vector2 = AmbientStrips.get_anchor(entry)
	var waypoints: Array[Vector2] = []
	var points: Array[Vector2] = []

	for waypoint in get_waypoints(entry):
		waypoints.append(berth + waypoint * MapParser.tile_size)


	if _oa733b657(entry):
		waypoints.append(berth)
	else:
		waypoints.push_front(berth)

	for point in waypoints:

		if points.is_empty() or not points.back().is_equal_approx(point):
			points.append(point)

	var corner: float = ShowcasePath._o4d388e55 * MapParser.tile_size
	var segments: Array[Dictionary] = []
	var starts: Array[float] = []
	var bearings: Array[float] = []
	var length: float = 0.0

	for index in points.size() - 1:
		var before: Variant = points[index - 1] if index > 0 else null
		var after: Variant = points[index + 2] if index + 2 < points.size() else null
		var segment: Dictionary = ShowcasePath._o9e1e553c(before, points[index], points[index + 1], after, corner)

		segments.append(segment)
		starts.append(length)
		bearings.append((points[index + 1] - points[index]).angle())

		length += segment.length

	return {"segments": segments, "starts": starts, "bearings": bearings, "length": length}





static func _o8e04d44b(route: Dictionary, distance: float) -> int:
	for index in route.starts.size():

		if distance <= route.starts[index] + route.segments[index].length:
			return index

	return route.starts.size() - 1





static func _o3ed4dd65(route: Dictionary, distance: float) -> Vector2:
	var leg: int = _o8e04d44b(route, distance)
	var segment: Dictionary = route.segments[leg]
	var fraction: float = clampf((distance - route.starts[leg]) / segment.length, 0.0, 1.0) if segment.length > 0.0 else 1.0

	return ShowcasePath._o24d17cb1(segment, fraction)




static func _oa733b657(entry: Dictionary) -> bool:
	return bool(entry.get("arrive", false))




func _o2a581ad5(key: String) -> void :
	for ship in _od49a539d:

		if ship.path != key:
			continue


		if _oca749078(key):
			ship.waiting = true
		else:
			sail(ship)






func _o2b9b9590(key: String) -> void :
	for ship in _od49a539d:

		if ship.path == key and ship.waiting:
			ship.waiting = false

			_o7a4a4106.call_deferred(ship)





func _oca749078(key: String) -> bool:
	var path_player: CameraPathPlayer = controller.game.get("camera_path") as CameraPathPlayer

	return path_player != null and path_player._odaffe3b4 != key and path_player._o7291e99a(key)





func _obd7be009(key: String) -> void :
	for ship in _od49a539d:

		if ship.path == key:
			ship.waiting = false

			land(ship)


func _exit_tree() -> void :
	if StateHub.camera_path_requested.is_connected(_o2a581ad5):
		StateHub.camera_path_requested.disconnect(_o2a581ad5)

	if StateHub.camera_path_started.is_connected(_o2b9b9590):
		StateHub.camera_path_started.disconnect(_o2b9b9590)

	if StateHub.camera_path_ended.is_connected(_obd7be009):
		StateHub.camera_path_ended.disconnect(_obd7be009)
