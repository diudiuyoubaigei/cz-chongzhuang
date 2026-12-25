class_name ShowcaseCrowd

extends RefCounted





















var controller: EntityController = null



var spawned: Dictionary = {}



var fixtures: Array[Dictionary] = []


var fixture_tiles: Dictionary = {}


var fixtures_shown: bool = false


var _oec1065e4: bool = false



var next_fixture: int = 0







const WALK_SPEED: int = 250


const _oaa6ee312: float = 0.5


const _o990ecf3e: String = "showcase-"


const _of9f48598: String = "showcase-fixture-"


const _oe465cdc6: String = "-leaving-"


const FIXTURE_ORIENTATION: int = 1


const _o0cc08daf: Vector2 = Vector2(0.5, 0.5)


const RESOURCE_TYPES: Dictionary = {
	"tree": Modules.EntityType.Tree, 
	"bush": Modules.EntityType.Foraging, 
	"rock": Modules.EntityType.Rock, 
	"fishspot": Modules.EntityType.FishSpot
}






func _init(entity_controller: EntityController) -> void :
	controller = entity_controller


func _ob4f52c02() -> void :
	controller._oe8335dae._o32792480().destroy()








func sync(playback: ShowcasePlayback, now: int, alpha: float) -> void :
	for departure in playback._o17fb53ef():
		depart(departure.handle, departure.fade)

	for handle in playback.shown:
		var entry: Dictionary = playback.shown[handle]
		var resting: bool = entry.look.kind == Enums.ShowcaseLookKind.Resource


		var pose: Dictionary = playback._ob57196e5(handle) if resting else playback.get_pose(handle, now)


		if pose.is_empty():
			continue


		if resting and not spawned.has(handle) and _o535bc31c(pose.position):
			continue


		if not spawned.has(handle):
			spawn(handle, entry.look, entry.revision, pose, now)
		elif spawned[handle].revision != entry.revision:
			apply_look(handle, entry.look, entry.revision, pose, now)


		if not spawned.has(handle) or spawned[handle].adopted:
			continue

		var shown: float = alpha * clampf((now - spawned[handle].born) / (_oaa6ee312 * 1000.0), 0.0, 1.0)


		if resting:
			move_resource(controller.find(spawned[handle].instance) as ResourceEntity, pose.position)

		_o7659c3c7(controller.find(spawned[handle].instance), pose, shown)









func spawn(handle: int, look: Dictionary, revision: int, pose: Dictionary, now: int) -> void :

	if look.kind == Enums.ShowcaseLookKind.Resource and _o0197edc2(handle, look, revision, pose.position, now):
		return

	var instance: String = _o990ecf3e + str(handle)
	var info: Dictionary = _o03f1033d(instance, look, pose)


	if info.is_empty():
		return

	controller.handle_spawn(info)

	var entity: Node2D = controller.find(instance)


	if entity == null:
		return

	spawned[handle] = {"instance": instance, "revision": revision, "born": now, "adopted": false}

	_oe431f2df(entity)
	entity.modulate.a = 0.0







static func _o03f1033d(instance: String, look: Dictionary, pose: Dictionary) -> Dictionary:
	match look.kind:
		Enums.ShowcaseLookKind.Player:
			return _odb889e83(instance, look, pose)
		Enums.ShowcaseLookKind.Resource:
			return _o56a2c39c(instance, look.key, look.state, look.variety, pose.position)
		Enums.ShowcaseLookKind.Pet:
			return _oba7cd3bd(instance, look, pose)

	return _o9e517703(instance, look.key, pose)










func apply_look(handle: int, look: Dictionary, revision: int, pose: Dictionary, now: int) -> void :
	var entity: Entity = controller.find(spawned[handle].instance) as Entity

	if entity is Player and look.kind == Enums.ShowcaseLookKind.Player:
		(entity as Player)._o97410544(_odb889e83(spawned[handle].instance, look, pose), true)
	elif entity is Pet and look.kind == Enums.ShowcaseLookKind.Pet and entity.key == look.key and (entity as Pet).owner_instance == get_owner_instance(look):
		(entity as Pet)._oc6866f4a(look.slot, look.formation)
	elif entity is ResourceEntity and look.kind == Enums.ShowcaseLookKind.Resource and entity.key == look.key:
		apply_resource_state(entity as ResourceEntity, look.state)
	else:
		depart(handle, false)
		spawn(handle, look, revision, pose, now)
		return

	spawned[handle].revision = revision





static func apply_resource_state(resource: ResourceEntity, state: int) -> void :
	var depleted: bool = state == Modules.ResourceState.Depleted


	if resource.depleted == depleted:
		return

	if depleted:
		resource.deplete()
	else:
		resource.replenish()





func depart(handle: int, fade: bool) -> void :

	if not spawned.has(handle):
		return


	if spawned[handle].adopted:
		release_fixture(controller.find(spawned[handle].instance) as ResourceEntity)
		spawned.erase(handle)
		return

	remove(spawned[handle].instance, fade)

	spawned.erase(handle)





func remove(instance: String, fade: bool) -> void :
	var entity: Node2D = controller.find(instance)


	if entity == null:
		return


	if not fade:
		controller.remove(instance, true)
		return



	var leaving: String = instance + _oe465cdc6 + str(entity.get_instance_id())

	controller.entities.erase(instance)
	controller.untrack_entity(entity)
	controller.track_entity(leaving, entity)

	var tween: Tween = entity.create_tween()

	tween.tween_property(entity, "modulate:a", 0.0, _oaa6ee312)
	tween.tween_callback(controller.remove.bind(leaving, true))








static func _o7659c3c7(entity: Node2D, pose: Dictionary, alpha: float) -> void :

	if entity == null:
		return

	entity.modulate.a = alpha

	var character: Character = entity as Character


	if character == null:
		return

	var pet: Pet = entity as Pet


	if pet != null and pet._ob3e6841d(pet._o4447f32e()):
		return

	character.set_entity_position(pose.position.x, pose.position.y)
	character.set_orientation(Orientation._o124704dc(pose.orientation))
	character.animation.play("walk" if pose.moving else "idle")






func move_resource(resource: ResourceEntity, tile: Vector2) -> void :

	if resource == null:
		return

	var centred: Dictionary = controller._o77cebb60({"x": tile.x, "y": tile.y})
	var target: Vector2 = Vector2(centred.x, centred.y) * MapParser.tile_size


	if resource.position.is_equal_approx(target):
		return

	resource.set_entity_position(centred.x, centred.y)



static func fade_in(entity: Node2D) -> void :
	entity.modulate.a = 0.0
	entity.create_tween().tween_property(entity, "modulate:a", 1.0, _oaa6ee312)


static func _oe431f2df(entity: Node2D) -> void :
	var info: EntityInfo = (entity as Entity)._o70ed819d() if entity is Entity else null


	if info != null:
		info.visible = false






func _of9e25785(list: Array[Dictionary]) -> void :
	fixtures = list
	fixture_tiles = {}

	for index in fixtures.size():

		if fixtures[index].kind == ShowcasePack._o788ea8c0:
			fixture_tiles[Vector2i(fixtures[index].x, fixtures[index].y)] = index






func _odb5d4f12(shown: bool) -> void :

	if shown != fixtures_shown:
		fixtures_shown = shown

		if shown:
			next_fixture = 0
		else:
			remove_fixtures()

	_of5840831()



func _of5840831() -> void :
	var deadline: int = Time.get_ticks_usec() + int(EntityController._o93d6f8a0 * 1000.0)
	var stood: int = 0

	while next_fixture < fixtures.size():
		spawn_fixture(_of9f48598 + str(next_fixture), fixtures[next_fixture])

		next_fixture += 1
		stood += 1


		if stood >= EntityController._o43316b4e and Time.get_ticks_usec() >= deadline:
			return

	_oec1065e4 = true


func remove_fixtures() -> void :
	for index in next_fixture:

		if fixtures[index].kind != ShowcasePack._o788ea8c0:
			remove(_of9f48598 + str(index), true)




func _o535bc31c(tile: Vector2) -> bool:
	return not _oec1065e4 and fixture_tiles.has(Vector2i(tile))










func _o0197edc2(handle: int, look: Dictionary, revision: int, tile: Vector2, now: int) -> bool:

	if not fixture_tiles.has(Vector2i(tile)):
		return false

	var instance: String = _of9f48598 + str(fixture_tiles[Vector2i(tile)])
	var resource: ResourceEntity = controller.find(instance) as ResourceEntity


	if resource == null or resource.key != look.key or _oef95f7aa(instance):
		return false

	spawned[handle] = {"instance": instance, "revision": revision, "born": now, "adopted": true}


	if look.state == Modules.ResourceState.Depleted:
		resource.apply_resource_state({"state": look.state})
	else:
		apply_resource_state(resource, look.state)

	return true




func _oef95f7aa(instance: String) -> bool:
	for handle in spawned:

		if spawned[handle].instance == instance:
			return true

	return false




static func release_fixture(resource: ResourceEntity) -> void :

	if resource == null:
		return

	apply_resource_state(resource, Modules.ResourceState.Default)






func spawn_fixture(instance: String, fixture: Dictionary) -> void :

	if controller.find(instance) != null or (fixture.kind != ShowcasePack._o788ea8c0 and not fixtures_shown):
		return

	var tile: Vector2 = Vector2(fixture.x, fixture.y)
	var info: Dictionary = {}


	if fixture.kind == ShowcasePack._o788ea8c0:
		info = _o56a2c39c(instance, fixture.key, Modules.ResourceState.Default, fixture.variety, tile)
	else:
		info = _o9e517703(instance, fixture.key, {"position": tile + _o0cc08daf, "orientation": FIXTURE_ORIENTATION})


	if info.is_empty():
		return

	controller.handle_spawn(info)

	var entity: Node2D = controller.find(instance)


	if entity == null:
		return

	_oe431f2df(entity)
	fade_in(entity)







static func _odb889e83(instance: String, look: Dictionary, pose: Dictionary) -> Dictionary:
	var equipments: Dictionary = {}

	for gear in look.equipment:
		equipments[gear.slot] = {"key": gear.key}


	if equipments.has(Modules.Equipment.Mount):
		equipments[Modules.Equipment.Mount]["mounted"] = look.mounted

	var info: Dictionary = _of12dd033(Modules.EntityType.Player, instance, "", pose)

	info.merge({
		"name": "", 
		"level": -1, 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": 0, 
		"name_icons": [], 
		"guild": {}, 
		"pet": look.pet, 
		"appearance": look.appearance, 
		"equipments": equipments, 
		"movement_mode": Modules.MovementMode.Grid
	})

	return info






static func _o9e517703(instance: String, key: String, pose: Dictionary) -> Dictionary:
	return _of12dd033(Modules.EntityType.NPC, instance, key, pose)










static func _o56a2c39c(instance: String, key: String, state: int, variety: int, tile: Vector2) -> Dictionary:
	var kind: String = Utils._o8053ff6d(key).get("type", "")


	if not RESOURCE_TYPES.has(kind):
		Log.warning("No showcase spawn for resource %s." % key, "Showcase")
		return {}

	return {
		"type": RESOURCE_TYPES[kind], 
		"instance": instance, 
		"key": key, 
		"x": tile.x, 
		"y": tile.y, 
		"width": 1, 
		"height": 1, 
		"colliding": false, 
		"state": state, 
		"variety_index": variety
	}







static func _oba7cd3bd(instance: String, look: Dictionary, pose: Dictionary) -> Dictionary:
	var info: Dictionary = _of12dd033(Modules.EntityType.Pet, instance, look.key, pose)

	info.merge({
		"owner_instance": get_owner_instance(look), 
		"name": "", 
		"den_id": PetHandler._o45c397c3, 
		"slot": look.slot, 
		"formation": look.formation
	})

	return info




static func get_owner_instance(look: Dictionary) -> String:
	return _o990ecf3e + str(look.owner)



static func _of12dd033(type: Modules.EntityType, instance: String, key: String, pose: Dictionary) -> Dictionary:
	return {
		"type": type, 
		"instance": instance, 
		"key": key, 
		"x": pose.position.x, 
		"y": pose.position.y, 
		"movement_speed": WALK_SPEED, 
		"orientation": pose.orientation, 
		"path": {"timestamp": -1, "path": []}, 
		"status_effects": [], 
		"element_statuses": []
	}
