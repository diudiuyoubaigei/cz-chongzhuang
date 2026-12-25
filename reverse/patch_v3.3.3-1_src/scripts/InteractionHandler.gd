class_name InteractionHandler

extends Node




















var game: Game



var _o17ad0063: PackedScene = preload("res://scenes/abstracts/interaction_zone.tscn")



var zones: Dictionary = {}



var _ofa9acf79: Node = null
var _od9dc6195: int = 0
var best_distance: float = 0.0



var candidate_count: int = 0
var stage_count: int = 0
var zone_count: int = 0



var stage_instances: Array[String] = []
var _o29e814c2: Array[Entity] = []
var stage_tiles: Array[Vector2i] = []



var stage_keys: Array[String] = []




var npcs_near: Array = []
var _o2b877462: Vector2i = Vector2i(-1, -1)
var _o0784fd1f: int = 0








const _o01f20b22: float = 2.414





const _o1734af33: float = 2.0



const _o7ea1660b: float = 3.0



const _o0d55de39: int = 6



const _obb2e11fe: float = 9.0






const _o9039677b: int = -1



const _o10ef0f5e: int = 0



const _o8ea6627f: int = 1



const _o1df6f021: int = 2



const _oec6e918e: int = 1





const _ocd2889a0: float = 3.0




const _of0c6ce16: int = 3
const _o7921c4c6: int = 250


const _oa5c798a8: String = "dock_post"
const _o6c81c4ee: float = 6.0


const _o527ffabf: Vector2 = Vector2(-40, -60)








func _init(game_instance: Game) -> void :
	name = "Interaction Handler"
	game = game_instance






func _of1cf2899(instance: String, event_position: Vector2) -> void :

	if game.is_screen_taken():
		return


	if not Cursor.armed_ability.is_empty():
		var armed_entity: Entity = game.entities.find(instance) as Entity

		if armed_entity:





			game.cast_armed_ability(armed_entity.position / float(MapParser.tile_size))
		elif event_position != Vector2.ZERO:




			game.cast_armed_ability(event_position / float(MapParser.tile_size))
		else:

			Cursor._oea6bfba3()

		return


	if instance == Modules.INSTANCE:
		return

	var entity: Entity = game.entities.find(instance) as Entity


	if entity and _of927b9e2(entity, event_position):
		return


	if entity is Decoration and Modules._o5e6ea8bc and game.build_controller != null:
		game.build_controller._o34e3f610(entity as Decoration)
		return

	if entity:
		handle_entity_interaction(entity, event_position)








func _of927b9e2(entity: Entity, event_position: Vector2) -> bool:

	if entity.type != Modules.EntityType.Boat or event_position == Vector2.ZERO:
		return false

	return game.fishing_cast._oa7c2a713(event_position)











func handle_entity_interaction(entity: Entity, event_position: Vector2 = Vector2.ZERO) -> void :
	if entity.instance == Modules.INSTANCE:
		return


	if game.interface.is_open("prompt"):
		return



	if entity.is_pet():
		if (entity as Pet)._o46ac097a():
			show_option_menu_over(entity, true)

		return








	if entity.is_player() and not Modules.PVP and game.player.movement_mode != Modules.MovementMode.Free:
		if event_position == Vector2.ZERO:
			return

		return game._of7cb4cad(event_position)


	if game.interface.npc_dialogue._o5ea6e232(entity.instance):
		return game.interface.npc_dialogue.handle_dialogue_click()



	if event_position != Vector2.ZERO:
		ClickTelemetry._oea2db008(event_position, entity)

	game.set_target(entity)



	if entity.is_npc() and StateHub.vehicle._oc2444c2a():
		Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
			"instance_string": entity.instance, 
			"x_short": 0, 
			"y_short": 0
		})

		return

	var is_combat_target: bool = entity.is_mob() or (entity.is_player() and Modules.PVP)



	if game.player.movement_mode == Modules.MovementMode.Free:
		handle_free_press(entity, is_combat_target, event_position)
		return




	if is_combat_target:
		Network.send(Packets.Combat, Opcodes.Combat.Target, {
			"instance_string": entity.instance
		})

	var target_grid: Vector2i = MapParser._o459270e2(Vector2i(entity.position))



	game.process_cursor_click(target_grid, true, true, entity.position, entity)




	if is_combat_target:
		game._o4b116ac0()
		game.interface.hover_info._off93953d(entity.display_name, entity.health, entity.max_health, entity.instance)
		return




	var in_reach: bool = _o6be6130c(entity, _o4b85fbad(entity))




	if in_reach:
		Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
			"instance_string": entity.instance, 
			"x_short": 0, 
			"y_short": 0
		})

		return


	approach_and_interact(entity, _oeecb59ec(entity))











func handle_free_press(entity: Entity, is_combat_target: bool, event_position: Vector2) -> void :
	if not is_combat_target:


		if _o6be6130c(entity, _o4b85fbad(entity)):
			Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
				"instance_string": entity.instance, 
				"x_short": 0, 
				"y_short": 0
			})

			return



	game.send_free_attack(event_position if event_position != Vector2.ZERO else entity.position, entity)




func approach_and_interact(entity: Entity, target_grid: Vector2i) -> void :
	Network.send(Packets.Interact, Opcodes.Interact.OptionMenu, {
		"instance_string": entity.instance, 
		"menuAction_string": "Pick_Up" if entity.is_item() else "Interact"
	})


	if _oc771fe38(entity):
		return



	if game.refuse_duel_movement() or game.player.movement_controller._o2f6fb371():
		return




	var bank: bool = entity._obf8e9984()
	var destination: Vector2i = game.map._oe9764e1a(target_grid, _o0d55de39) if bank else target_grid
	var path: Array[Vector2i] = game.map._o787554f5(game.player.grid_position, destination)




	if not bank and not entity.is_item() and not game.map.is_colliding(destination) and path.size() > 1:
		path.resize(path.size() - 1)

	if path.size() > 1:
		game.player.move(path, Vector2.ZERO, Enums.MovementOrigin.Click)
		return





	if game.player.movement_mode != Modules.MovementMode.Hybrid or game.map.is_colliding(destination):
		return

	var waypoints: Array[Vector2] = game.map._o916bb307(game.player.position, MapParser._od3833b97(destination))


	if not bank and not entity.is_item() and waypoints.size() > 1:
		waypoints.remove_at(waypoints.size() - 1)

	if waypoints.size() > 1:
		game.player.movement_controller.move_subtile(waypoints, Enums.MovementOrigin.Click)









func _o9c35301c(instance: String) -> void :

	if game.is_screen_taken():
		return




	if instance == Modules.INSTANCE and not StateHub.vehicle._oc2444c2a():
		return

	var selected_entity: Entity = game.entities.find(instance) as Entity

	if not selected_entity:
		return

	var aboard: bool = StateHub.vehicle._oc2444c2a()

	var entity_position: Vector2i = selected_entity.grid_position
	var entities_to_select: Array = []

	var mouse_position: Vector2 = game.get_global_mouse_position()

	for entity_instance in game.entities.entities:
		var entity = game.entities.entities[entity_instance]

		if not entity or entity.instance == Modules.INSTANCE:
			continue


		if game.entities.is_invisible(entity):
			continue






		if entity._oad359c04() or entity._oe04860aa():
			continue



		if entity.is_pet() and not selected_entity.is_pet():
			continue


		if entity is Pet and (entity as Pet)._o34859d9c():
			continue




		if aboard and entity.type == Modules.EntityType.Boat and entity.instance != StateHub.vehicle.boarded:
			continue



		if entity.grid_position == entity_position or entity.grid_position.distance_to(entity_position) <= 1.7:
			entities_to_select.push_back(entity)







	if aboard and (instance == Modules.INSTANCE or instance == StateHub.vehicle.boarded):
		var deck: Node2D = game.entities.find(StateHub.vehicle.boarded)

		if deck != null and not entities_to_select.has(deck):
			entities_to_select.push_back(deck)

	if entities_to_select.size() == 0:
		return




	var tile_size: int = MapParser.tile_size

	entities_to_select.sort_custom( func(a, b):
		var a_tile_pos = MapParser._o66ae2dbe(a.grid_position) - MapParser._o529613d4
		var b_tile_pos = MapParser._o66ae2dbe(b.grid_position) - MapParser._o529613d4
		var a_closest = Vector2(clamp(mouse_position.x, a_tile_pos.x, a_tile_pos.x + tile_size), clamp(mouse_position.y, a_tile_pos.y, a_tile_pos.y + tile_size))
		var b_closest = Vector2(clamp(mouse_position.x, b_tile_pos.x, b_tile_pos.x + tile_size), clamp(mouse_position.y, b_tile_pos.y, b_tile_pos.y + tile_size))
		return mouse_position.distance_to(a_closest) > mouse_position.distance_to(b_closest)
	)

	game.interface.option_menu.display(entities_to_select, game.player.level, game.map.is_colliding(entity_position))






func _oae9851ec() -> void :


	if game.interface.npc_dialogue.visible:
		if game.interface.npc_dialogue.is_settled():
			game.interface.npc_dialogue.handle_dialogue_click()

		return

	var selected: Node = resolve_interact_target()



	if StateHub.vehicle._oc2444c2a() and selected is Entity and (selected as Entity)._ob68735cf():
		Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
			"instance_string": (selected as Entity).instance, 
			"x_short": 0, 
			"y_short": 0
		})

		return




	if StateHub.vehicle._o77d30a25(Modules.INSTANCE):
		game._o8d3bebdd._o4f448301()

		return

	if selected == null:
		return



	if StateHub.vehicle._oc2444c2a() and selected is Entity and selected.instance == StateHub.vehicle.boarded:
		Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
			"instance_string": StateHub.vehicle.boarded, 
			"x_short": 0, 
			"y_short": 0
		})

		return

	if selected is Entity:
		var entity: Entity = selected as Entity


		if entity.is_player() and not Modules.PVP:


			var skip_walk_here: bool = game.player.movement_mode == Modules.MovementMode.Free
			show_option_menu_over(entity, skip_walk_here)
			return



		if entity.is_pet():
			show_option_menu_over(entity, true)
			return


		if entity.is_mob() or (entity.is_player() and Modules.PVP):
			handle_entity_interaction(entity)
			return


		if entity.is_interactable():
			game.set_target(entity)


			if game.player.movement_mode != Modules.MovementMode.Free and not _o6be6130c(entity, _o4b85fbad(entity)):
				approach_and_interact(entity, _oeecb59ec(entity))
				return

			Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
				"instance_string": entity.instance, 
				"x_short": 0, 
				"y_short": 0
			})
			return





	if selected is Area2D and selected.has_meta("zone_id"):
		var target_tile: Vector2i = _o12b94221(selected)

		Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
			"instance_string": "", 
			"x_short": target_tile.x, 
			"y_short": target_tile.y
		})

		game.player.clear_tab_selection()






func show_option_menu_over(entity: Entity, skip_walk_here: bool) -> void :
	game.interface.option_menu.display([entity], game.player.level, skip_walk_here)
	game.interface.option_menu.position = entity.get_global_transform_with_canvas().origin + _o527ffabf
	game.interface.option_menu._o2857aae7()







func _obf57527b() -> void :

	if CameraPathPlayer._o46a4116b(game) != null:
		game.player._o76cf44d7(null)

		return

	game.player._o76cf44d7(resolve_interact_target())



























func _o4b85fbad(entity: Entity) -> float:
	if entity.type == Modules.EntityType.Boat:
		return _obb2e11fe


	if entity._obf8e9984():
		return _o7ea1660b


	if entity._o096f46ab():
		return _o1734af33

	return _o01f20b22











func _oa28e2368(target_grid: Vector2i) -> float:
	var precise: Vector2 = game.player.position / float(MapParser.tile_size)

	return precise.distance_to(Vector2(target_grid) + Vector2(0.5, 0.5))










func _o6be6130c(entity: Entity, reach: float) -> bool:
	var footprint: Rect2i = entity.get_footprint()


	if footprint.size == Vector2i.ONE:
		return _oa28e2368(footprint.position) < reach

	return footprint.grow(1).has_point(_o4664448f())












func _oc771fe38(entity: Entity) -> bool:
	var bounds: Rect2i = entity.get_footprint()


	if bounds.size == Vector2i.ONE:
		return false

	return _ofd091865(bounds, _o4664448f())








static func _ofd091865(bounds: Rect2i, tile: Vector2i) -> bool:
	var player: Rect2i = Rect2i(tile, Vector2i.ONE)
	var overlaps_x: bool = player.position.x <= bounds.end.x and bounds.position.x <= player.end.x
	var overlaps_y: bool = player.position.y <= bounds.end.y and bounds.position.y <= player.end.y
	var near_x: bool = absi(bounds.end.x - player.position.x) <= 1 or absi(bounds.position.x - player.end.x) <= 1
	var near_y: bool = absi(bounds.end.y - player.position.y) <= 1 or absi(bounds.position.y - player.end.y) <= 1

	return (overlaps_x and near_y) or (overlaps_y and near_x)






func _oeecb59ec(entity: Entity) -> Vector2i:
	var footprint: Rect2i = entity.get_footprint()

	return _o4664448f().clamp(footprint.position, footprint.end - Vector2i.ONE)


func _o4664448f() -> Vector2i:
	return MapParser._o459270e2(Vector2i(game.player.position))


func resolve_interact_target() -> Node:
	var player: Player = game.player

	candidate_count = 0
	stage_count = 0
	zone_count = 0







	if player.tab_index >= 0 and player.tab_selected_node != null and is_instance_valid(player.tab_selected_node):
		return player.tab_selected_node






	if StateHub.vehicle._oc2444c2a():
		var manned: bool = StateHub.vehicle._obe7937f9()


		return _o3c35ed3b(manned, game.entities.find(StateHub.vehicle.boarded), _o649fa408() if manned else null)




	_ofa9acf79 = null
	_od9dc6195 = 0
	best_distance = 0.0

	_o81619a59()

	for zone in player.nearby_zones:
		if not is_instance_valid(zone):
			continue




		if not player._o5a2cb5d8(zone):
			continue

		var standing: bool = _of3141358(zone)
		var priority: int = _o10ef0f5e if standing else _o8ea6627f


		if _oc8baab78(_o9a079ffc(zone).grow(_oec6e918e), stage_tiles):
			priority = _o9039677b

		consider(zone, priority, player.position.distance_squared_to(zone.position))

	for entity in player._o64f3c9d9:
		if not _o0ad88b65(entity):
			continue

		consider_entity(entity)




	for node in _o30cb4b3d():

		if not is_instance_valid(node):
			continue

		var npc: Entity = node as Entity

		if not _o0ad88b65(npc) or player._o64f3c9d9.has(npc):
			continue

		if _o6be6130c(npc, _o4b85fbad(npc)):
			consider_entity(npc)

	for entity in _o29e814c2:

		if player._o64f3c9d9.has(entity) or entity.is_mob() or entity.is_player():
			continue


		if not _o6be6130c(entity, _ocd2889a0) or not _o0ad88b65(entity):
			continue

		consider(entity, _o9039677b, player.position.distance_squared_to(entity.position))

	return _ofa9acf79








static func _o3c35ed3b(manned: bool, deck: Node, post: Node) -> Node:
	return post if manned else deck





func _o0ad88b65(entity: Entity) -> bool:
	if entity == null or not is_instance_valid(entity) or entity.is_queued_for_deletion() or entity.dead:
		return false


	if not entity.is_interactable():
		return false



	if entity.is_pet():
		return false



	if entity is Decoration and not (entity as Decoration)._oeb3277f4():
		return false

	if not game.player._o5a2cb5d8(entity):
		return false



	return entity.type != Modules.EntityType.Boat or _o81296a18()




func is_stage_contested() -> bool:
	return _o23366534(candidate_count, stage_count, zone_count)







static func _o23366534(candidates: int, stage: int, zones: int) -> bool:
	return candidates >= 2 and stage > 0 and zones > 0





func _o81619a59() -> void :
	stage_instances.clear()
	_o29e814c2.clear()
	stage_tiles.clear()
	stage_keys.clear()


	if not game.pointers.resource_key.is_empty():
		stage_keys.append(game.pointers.resource_key)

	for objective in StateHub.quest_stages._o6b9b2f68(StageGuide._oda4c971d, "objectives", []):

		if int((objective as Dictionary).get("task", -1)) == Enums.QuestStageTask.Talk:
			for key in (objective as Dictionary).get("keys", []):
				stage_keys.append(str(key))

	for pointer in game.pointers.pointers.values():

		if not is_instance_valid(pointer):
			continue

		var entity: Entity = (pointer as Pointer).entity

		if is_instance_valid(entity):
			stage_instances.append(entity.instance)
			_o29e814c2.append(entity)
		else:
			stage_tiles.append(MapParser._o459270e2(Vector2i((pointer as Pointer).original_position)))

	for target in game.pointers.guide_targets:

		if is_instance_valid(target) and target is Entity:
			stage_instances.append((target as Entity).instance)
			_o29e814c2.append(target as Entity)





static func _oc8baab78(footprint: Rect2i, tiles: Array[Vector2i]) -> bool:
	return tiles.any( func(tile: Vector2i) -> bool: return footprint.has_point(tile))




static func _o9a079ffc(zone: Area2D) -> Rect2i:
	return Rect2i(zone.get_meta("zone_x"), zone.get_meta("zone_y"), zone.get_meta("zone_width", 1), zone.get_meta("zone_height", 1))





func consider_entity(entity: Entity) -> void :
	var priority: int = _o1df6f021 if entity._o20b391c1() else _o8ea6627f


	if stage_instances.has(entity.instance) or stage_keys.has(entity.key) or _oc8baab78(entity.get_footprint(), stage_tiles):
		priority = _o9039677b

	consider(entity, priority, game.player.position.distance_squared_to(entity.position))





func _o30cb4b3d() -> Array:
	var tile: Vector2i = _o4664448f()
	var now: int = Time.get_ticks_msec()

	if tile == _o2b877462 and now - _o0784fd1f < _o7921c4c6:
		return npcs_near

	_o2b877462 = tile
	_o0784fd1f = now
	npcs_near.clear()


	if game.entities == null:
		return npcs_near

	for entity in game.entities.entities.values():
		if entity is NPC and (entity as NPC).get_footprint().grow(_of0c6ce16).has_point(tile):
			npcs_near.append(entity)

	return npcs_near









func consider(node: Node, priority: int, distance: float) -> void :
	candidate_count += 1


	if priority == _o9039677b:
		stage_count += 1

	if node is Area2D:
		zone_count += 1

	if _ofa9acf79 != null:
		if priority > _od9dc6195:
			return

		if priority == _od9dc6195 and distance >= best_distance:
			return

	_ofa9acf79 = node
	_od9dc6195 = priority
	best_distance = distance







func _of3141358(zone: Area2D) -> bool:
	var anchor_x: int = zone.get_meta("zone_x")
	var anchor_y: int = zone.get_meta("zone_y")
	var width: int = zone.get_meta("zone_width", 1)
	var height: int = zone.get_meta("zone_height", 1)

	var player_grid: Vector2i = game.player.grid_position

	return player_grid.x >= anchor_x - 1 and player_grid.x <= anchor_x + width\
	and player_grid.y >= anchor_y - 1 and player_grid.y <= anchor_y + height








func _o12b94221(zone: Area2D) -> Vector2i:
	var anchor_x: int = zone.get_meta("zone_x")
	var anchor_y: int = zone.get_meta("zone_y")
	var width: int = zone.get_meta("zone_width", 1)
	var height: int = zone.get_meta("zone_height", 1)


	if width <= 1 and height <= 1:
		return Vector2i(anchor_x, anchor_y)

	var player_grid: Vector2i = game.player.grid_position


	var clamped_x: int = clampi(player_grid.x, anchor_x, anchor_x + width - 1)
	var clamped_y: int = clampi(player_grid.y, anchor_y, anchor_y + height - 1)

	return Vector2i(clamped_x, clamped_y)














func _o096d9e20(id: int, x: int, y: int, zone_width: int, zone_height: int, type: int) -> void :

	if id in zones:
		return

	var zone: Area2D = _o17ad0063.instantiate() as Area2D





	var half_tile: int = MapParser.tile_size / 2
	zone.position = MapParser._o66ae2dbe(Vector2i(x, y)) + Vector2i((zone_width - 1) * half_tile, (zone_height - 1) * half_tile)

	zone.name = "Zone_" + str(id)
	zone.set_meta("zone_id", id)
	zone.set_meta("zone_type", type)
	zone.set_meta("zone_x", x)
	zone.set_meta("zone_y", y)
	zone.set_meta("zone_width", zone_width)
	zone.set_meta("zone_height", zone_height)



	if zone_width > 1 or zone_height > 1:
		var shape_node: CollisionShape2D = zone.get_node("CollisionShape2D")
		var rect_shape: RectangleShape2D = RectangleShape2D.new()
		rect_shape.size = Vector2(zone_width * MapParser.tile_size, zone_height * MapParser.tile_size)
		shape_node.shape = rect_shape

	game.entities.add_child(zone)
	zones[id] = zone








func _o81296a18() -> bool:
	return _o649fa408() != null




func _o649fa408() -> Entity:
	var reach: float = _o6c81c4ee * MapParser.tile_size
	var nearest: Entity = null
	var nearest_distance: float = INF

	for entity in game.entities.entity_list:
		if entity == null or not is_instance_valid(entity) or not entity is Entity:
			continue


		if entity.get("key") != _oa5c798a8:
			continue

		var distance: float = game.player.position.distance_to(entity.position)

		if distance <= reach and distance < nearest_distance:
			nearest = entity as Entity
			nearest_distance = distance

	return nearest





func _oa3249b1b(id: int) -> void :
	if id not in zones:
		return

	var zone: Area2D = zones[id]



	game.player.hide_interact_prompt(zone)

	zone.queue_free()
	zones.erase(id)
