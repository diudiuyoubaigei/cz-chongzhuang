class_name PointerController

extends Node2D














var camera: Camera2D


var pointers: Dictionary = {}


var mob_key: String = ""



var _o9ac81934: Rect2 = Rect2()



var mob_in_range: bool = false



var resource_key: String = ""
var _od4a8935e: Rect2i = Rect2i()
var _o3ac92aa7: String = ""



var _o2bd71ae1: Array[Pointer] = []
var guide_targets: Array[Node2D] = []



var lesson_pointer: Pointer
var lesson_target: Node2D


var quest_shown: bool = true


var edge_arrows: bool = true


var _ob4b54598: PackedScene = preload("res://scenes/game/pointer.tscn")






const MOB_CENTRE: String = "mob-centre"


const _o8b1b0b85: float = 10.0


const _o3260d330: String = "resource-centre"



const _oc61c93c9: float = 3.0






func _ready() -> void :
	await get_tree().process_frame

	camera = get_parent().camera

	set_process(false)


func add_pointer(instance: String, coordinate: Vector2, entity: Entity = null, small: bool = false) -> void :
	var pointer: Pointer = _ob4b54598.instantiate() as Pointer

	pointer.position = coordinate



	pointer.instance = instance

	pointers[instance] = pointer

	add_child(pointer)

	if entity:
		pointer.set_entity(entity)


	pointer._o4daa5d97(entity != null and entity.is_mob(), small)


	pointer.visible = false

	if pointers.size() > 0:
		set_process(true)


func remove_pointer(instance: String) -> void :
	if not pointers.has(instance):
		return

	var pointer: Pointer = pointers[instance]

	pointers.erase(instance)

	remove_child(pointer)
	pointer.queue_free()

	_o876229ad()






func _oa2125840(targets: Array[Node2D]) -> void :
	if targets == guide_targets:
		return

	for pointer in _o2bd71ae1:
		pointer.queue_free()

	_o2bd71ae1.clear()
	guide_targets = targets.duplicate()

	var small: bool = targets.size() > 1

	for target in targets:
		var pointer: Pointer = _ob4b54598.instantiate() as Pointer

		pointer.instance = "guide"

		add_child(pointer)

		pointer._o4daa5d97(false, small)

		if target is Entity:
			pointer.set_entity(target as Entity)
		else:
			pointer.follow(target)


		pointer.visible = false

		_o2bd71ae1.append(pointer)

	_o876229ad()




func set_lesson_target(target: Node2D) -> void :
	if target == lesson_target and (target == null or is_instance_valid(lesson_pointer)):
		return

	if is_instance_valid(lesson_pointer):
		lesson_pointer.queue_free()

	lesson_pointer = null
	lesson_target = target

	if target != null:
		lesson_pointer = _ob4b54598.instantiate() as Pointer
		lesson_pointer.instance = "lesson"

		add_child(lesson_pointer)

		lesson_pointer._o4daa5d97(target is Entity and (target as Entity).is_mob())

		if target is Entity:
			lesson_pointer.set_entity(target as Entity)
		else:
			lesson_pointer.follow(target)


		lesson_pointer.visible = false

	_o876229ad()




func _o8d715214(shown: bool) -> void :
	quest_shown = shown




func _o0ae2b241(allowed: bool) -> void :
	edge_arrows = allowed






func _o9ca3b772(point: Vector2, margin: float) -> bool:

	if camera == null:
		return true

	var size: Vector2 = camera.get_viewport_rect().size / camera.zoom

	return Rect2(camera.get_screen_center_position() - size / 2, size).grow( - margin).has_point(point)


func _o876229ad() -> void :
	set_process( not pointers.is_empty() or not _o2bd71ae1.is_empty() or not mob_key.is_empty()\
	or not resource_key.is_empty() or lesson_pointer != null)


func _o7553080f() -> Array[Rect2]:
	var to_world: Transform2D = get_viewport().get_canvas_transform().affine_inverse()
	var blocks: Array[Rect2] = []

	for control in LessonTargets._ob1312bb4():
		blocks.append(to_world * (control.get_global_transform_with_canvas() * Rect2(Vector2.ZERO, control.size)))

	return blocks









func _o2c818f59(key: String, area: Rect2i) -> void :
	clean()

	mob_key = key
	_o9ac81934 = Rect2(MapParser._o66ae2dbe(area.position), 
		MapParser._o66ae2dbe(area.size) - MapParser._o66ae2dbe(Vector2i.ZERO))

	refresh_mob_pointers()

	set_process(true)





func _ofc5e1cc9() -> bool:
	var player: Entity = get_parent().player

	if player == null:
		return false

	var tile: float = (MapParser._o66ae2dbe(Vector2i.ONE) - MapParser._o66ae2dbe(Vector2i.ZERO)).x

	return _o9ac81934.grow(_o8b1b0b85 * tile).has_point(player._oa3c5df1c())\
	or _o9ca3b772(_o9ac81934.get_center(), 0.0)









func refresh_mob_pointers() -> void :
	mob_in_range = _ofc5e1cc9()

	var wanted: Dictionary = _o6ae6e26b() if mob_in_range else {}


	if wanted.is_empty():
		wanted[MOB_CENTRE] = null


	if pointers.size() == wanted.size() and wanted.keys().all( func(instance: Variant) -> bool: return pointers.has(instance)):
		return

	_o41327ade()

	for instance in wanted:
		var entity: Entity = wanted[instance]

		if entity == null:
			add_pointer(instance, _o9ac81934.get_center())
		else:
			add_pointer(instance, entity._oa3c5df1c(), entity, true)


func _o6ae6e26b() -> Dictionary:
	var marked: Dictionary = {}

	for entity in get_parent().entities.entities.values():

		if not is_instance_valid(entity) or not entity.is_mob() or entity.key != mob_key or entity.dead:
			continue


		if _o9ac81934.has_point(entity._oa3c5df1c()):
			marked[entity.instance] = entity

	return marked









func _ob96693af(key: String, area: Rect2i) -> void :
	clean()

	resource_key = key
	_od4a8935e = area

	refresh_resource_pointer()

	set_process(true)



func refresh_resource_pointer() -> void :
	var resources: Array[Entity] = _od49c1c98()
	var picked: Entity = _o8f6000ec(resources)
	var wanted: String = picked.instance if picked != null else _o3260d330


	if pointers.size() == 1 and pointers.has(wanted):
		return

	_o41327ade()

	_o3ac92aa7 = wanted


	if picked == null:
		add_pointer(wanted, MapParser._o66ae2dbe(_od4a8935e.get_center()))

		return

	add_pointer(wanted, MapParser._o66ae2dbe(picked.grid_position))







func _o8f6000ec(resources: Array[Entity]) -> Entity:
	var from: Vector2 = Vector2(_o4664448f())
	var marked: Entity = null
	var nearest: Entity = null
	var nearest_standing: Entity = null

	for resource in resources:
		if resource.instance == _o3ac92aa7:
			marked = resource

		var distance: float = from.distance_to(Vector2(resource.grid_position))

		if nearest == null or distance < from.distance_to(Vector2(nearest.grid_position)):
			nearest = resource


		if _o7d32a740(resource):
			continue

		if nearest_standing == null or distance < from.distance_to(Vector2(nearest_standing.grid_position)):
			nearest_standing = resource


	if nearest_standing == null:
		return marked if marked != null else nearest


	if marked != null and not _o7d32a740(marked):
		var gain: float = from.distance_to(Vector2(marked.grid_position)) - from.distance_to(Vector2(nearest_standing.grid_position))

		if gain < _oc61c93c9:
			return marked

	return nearest_standing


func _od49c1c98() -> Array[Entity]:
	var found: Array[Entity] = []

	for entity in get_parent().entities.entities.values():

		if not is_instance_valid(entity) or not entity._o096f46ab() or entity.key != resource_key:
			continue


		if _od4a8935e.has_point(entity.grid_position):
			found.append(entity)

	return found




static func _o7d32a740(resource: Entity) -> bool:
	return resource.get("depleted") == true


func _o4664448f() -> Vector2i:
	var player: Node2D = get_parent().player

	if player == null:
		return _od4a8935e.get_center()

	return MapParser._o459270e2(Vector2i(player.global_position))


func _o41327ade() -> void :
	for instance in pointers.keys():
		remove_pointer(instance)


func clean() -> void :
	mob_key = ""
	resource_key = ""
	_o3ac92aa7 = ""


	for pointer in pointers.values():
		remove_child(pointer)
		pointer.queue_free()

	pointers.clear()

	_o876229ad()



func _process(_delta: float) -> void :


	if mob_key != "":
		refresh_mob_pointers()


	if resource_key != "":
		refresh_resource_pointer()


	if camera == null or (pointers.is_empty() and _o2bd71ae1.is_empty() and lesson_pointer == null):
		return


	var screen_centre: Vector2 = camera.get_screen_center_position()
	var screen_size: Vector2 = camera.get_viewport_rect().size / camera.zoom
	var blocks: Array[Rect2] = _o7553080f()


	for pointer in pointers.values():
		if pointer.stale:
			remove_pointer(pointer.instance)
			continue


		if not quest_shown:
			pointer._o6981c49b()
			continue

		pointer.update(screen_centre, screen_size, blocks, edge_arrows)

	for pointer in _o2bd71ae1:
		pointer.update(screen_centre, screen_size, blocks, edge_arrows)


	if is_instance_valid(lesson_pointer):
		lesson_pointer.update(screen_centre, screen_size, blocks, edge_arrows)

		if lesson_pointer.stale:
			set_lesson_target(null)


	if _o2bd71ae1.any( func(pointer: Pointer) -> bool: return pointer.stale):
		var none: Array[Node2D] = []

		_oa2125840(none)
