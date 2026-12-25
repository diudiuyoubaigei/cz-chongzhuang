class_name Player

extends Character













@export var main_player: bool = false




var rank: Modules.Ranks = Modules.Ranks.None


var account_type: int = 0


var name_icons: Array = []


var nightcap: String = _o93a24352


var membership_expiration_time: int = -1


var pets: Array[String] = []


var _of36be852: Dictionary = {}




var _o2dfba0f7: bool = false


var queue_teleport: bool = false


var map: Map



var walk_up_leader: Entity = null


var _of45618ed: int = 0




var light: PointLight = load("res://resources/lights/light_element.tscn").instantiate()


var _o6539a2b4: PackedScene = preload("res://scenes/abstracts/interact_prompt.tscn")


var _oa7e4f681: PackedScene = preload("res://scenes/abstracts/selection_arrow.tscn")




var _o64f3c9d9: Array[Entity] = []


var nearby_zones: Array[Area2D] = []


var active_prompt_node: Node = null


var interaction_detector: Area2D


var tab_index: int = -1


var tab_selected_node: Node = null


var active_selection_arrow: SelectionArrow = null







const _o5d67ea48: float = 0.2


const _o045e61af: int = 2


const _o564e2b47: int = 1


const _of9c6251e: float = 0.4


const _o59561e55: int = 1





const _o77f54a69: int = 0


const _ofe719a4a: int = 4



const _od6a284b0: float = 13.0
const _o8ccc0bf1: float = 34.0



const _o39b2399a: Rect2 = Rect2(-8, -24, 16, 34)


const _o6a37ab69: StringName = &"interact_prompt"






signal nearby_count_changed(count: int)




signal selection_changed(node: Node)






func _ready() -> void :
	animation = $"Player Animation"





	$"Animation".set_process(false)

	add_child(light)


	InputDeviceManager.device_changed.connect(_o30c05478)


	if main_player:
		create_interaction_detector()


		StateHub.vehicle.changed.connect(_o97b6657c)


	super._ready()

	animation.equipment_updated.connect(handle_equipment_change)
	animation.animation.animation_finished.connect(handle_animation_finished)

	if not Modules.GameSettings.dynamic_lights:
		light.hide()

	_o094b5ca0()



func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)



	if not sync and movement_controller:
		movement_controller.stop(false)


	if not main_player:
		var aboard: bool = StateHub._oe4cc8d9e(info.instance)

		animation._o527ac7e0(aboard)

		if movement_controller:
			movement_controller._of58a443f(aboard)


	display_name = info.name
	name = info.name + ";" + info.instance
	rank = info.rank
	account_type = info.account_type
	name_icons = info.name_icons
	animation.pvp = info.pvp

	if "membership_expiration_time" in info:
		membership_expiration_time = info.membership_expiration_time

	_o094b5ca0()


	animation.held_tool = info.get("held_tool", "")
	animation._o884ba5ff()
	if info.equipments.size() > 0:
		for i in range(Modules.Equipment.size()):
			if not i in info.equipments:
				animation.unequip(i)
				continue
			animation.equip(i, info.equipments[i])


	animation.update_appearance(info.appearance)
	_o32aef861(info.appearance.get("nightcap", ""))
	entity_info._oe15ef717(info.guild)
	entity_info._o56d99039(info.rank)
	entity_info._oa9061ff9(name_icons)


	if instance == Modules.INSTANCE:
		disable_interaction()

	animation.update_equipment_appearance()


func _o226a8a1d() -> String:
	return nightcap




func _o32aef861(key: String) -> void :

	if key.is_empty() or key == nightcap:
		return

	nightcap = key

	if is_instance_valid(bed):
		bed.refresh_sleepers()



func _ob465d7d0(info: Dictionary) -> void :
	super._ob465d7d0(info)

	if not "status_effects" in info:
		return

	for effect in info.status_effects:
		if effect.type == Modules.Effects.AdminInvisible:
			set_admin_invisible(true)


func destroy() -> void :
	set_admin_invisible(false)


	entity_info._oe15ef717({})
	entity_info._oa9061ff9([])

	light.hide()

	super.destroy()



func attack() -> void :
	if dead:
		return


	if (animation as PlayerAnimation)._od8ff61f1():
		attack_bow()
	else:
		animation.play("attack")


func attack_bow() -> void :
	if dead:
		return

	animation.play("attack_bow")






func _o9d747ab6(server_path: Array[Vector2i]) -> void :
	if server_path.is_empty():
		return






	if _oadbe42d0() != Vector2.ZERO:
		return

	var destination: Vector2i = server_path[-1]


	if grid_position == destination:
		return


	if _o9ea4b558(destination):
		return


	var path_to_destination: Array[Vector2i] = map._o787554f5(grid_position, destination)

	if not path_to_destination.is_empty():
		move(path_to_destination)





func _o617f0b2e(leader: Entity, reach: int) -> void :
	walk_up_leader = leader
	_of45618ed = reach


func _o57c9702f() -> void :
	walk_up_leader = null
	_of45618ed = 0






func _o9ea4b558(destination: Vector2i) -> bool:

	if walk_up_leader == null or not is_instance_valid(walk_up_leader):
		return false

	var leader: Vector2i = walk_up_leader.grid_position
	var standing: int = Utils._oc8e552cf(grid_position, leader)


	if standing <= _of45618ed:
		return true


	return Utils._oc8e552cf(destination, leader) >= standing






func _o00de4a96() -> bool:
	if not movement_controller:
		return false

	return movement_controller._o00de4a96()


func _o6787fa8e() -> Array[Dictionary]:
	var equipments: Array[Dictionary] = []

	for i in animation.equipments:
		equipments.append(animation.equipments[i]._of7e17d14())

	return equipments


func _oa562541a() -> Dictionary:
	return {
		skin_type = animation.skin_type, 
		skin_colour = animation.skin_colour, 
		hair_type = animation.hair_type, 
		hair_colour = animation.hair_colour, 
		eyes_type = animation.eyes_type, 
		eyes_colour = animation.eyes_colour, 
		chest_type = animation.chest_type, 
		chest_colour = animation.chest_colour, 
		legs_type = animation.legs_type
	}


func _o010af6be() -> String:
	return _o6787fa8e()[Modules.Equipment.Helmet].key











func _od930c0f5(entity: Entity) -> Orientation.Points:

	if entity.grid_position != grid_position:
		return Utils.get_orientation(grid_position, entity.grid_position)

	var offset: Vector2 = entity.position - position


	if offset.is_zero_approx():
		return animation.orientation


	return Utils._obaf59835(offset)


func _o9e6690fc() -> Vector2i:

	if not main_player:
		return Vector2(0, 0)

	return Utils._o0f6563aa(\
	Input.get_action_strength("right") - Input.get_action_strength("left"), \
	Input.get_action_strength("down") - Input.get_action_strength("up"))







func _oadbe42d0() -> Vector2:
	if not main_player:
		return Vector2.ZERO





	return Input.get_vector("left", "right", "up", "down", _o5d67ea48)


func _o97b6657c() -> void :
	var aboard: bool = StateHub.vehicle._oc2444c2a()

	collision_mask = _o77f54a69 if aboard else _o59561e55

	animation._o527ac7e0(aboard)



func create_interaction_detector() -> void :
	interaction_detector = Area2D.new()
	interaction_detector.name = "InteractionDetector"
	interaction_detector.collision_layer = 0
	interaction_detector.collision_mask = _ofe719a4a

	var shape: CollisionShape2D = CollisionShape2D.new()
	var capsule: CapsuleShape2D = CapsuleShape2D.new()
	capsule.radius = _od6a284b0
	capsule.height = _o8ccc0bf1
	shape.shape = capsule

	interaction_detector.add_child(shape)
	add_child(interaction_detector)

	interaction_detector.area_entered.connect(_o66b77fa0)
	interaction_detector.area_exited.connect(_o9324d960)


func _o66b77fa0(area: Area2D) -> void :
	if area.has_meta("zone_id"):


		if area in nearby_zones:
			return

		nearby_zones.append(area)
	else:
		var entity: Entity = area.get_parent() as Entity

		if not entity or entity.instance == Modules.INSTANCE:
			return




		if entity in _o64f3c9d9:
			return




		if entity != active_prompt_node:
			hide_interact_prompt(entity)

		_o64f3c9d9.append(entity)

	nearby_count_changed.emit(_o64f3c9d9.size() + nearby_zones.size())


func _o9324d960(area: Area2D) -> void :
	if area.has_meta("zone_id"):
		nearby_zones.erase(area)
	else:
		var entity: Entity = area.get_parent() as Entity

		if not entity:
			return

		if not entity.combat_outlined:
			entity.hide_outline()

		_o64f3c9d9.erase(entity)

	nearby_count_changed.emit(_o64f3c9d9.size() + nearby_zones.size())


	var left_node: Node = area if area.has_meta("zone_id") else area.get_parent()

	if left_node == tab_selected_node:
		clear_tab_selection()
	elif left_node != null:




		hide_interact_prompt(left_node)









func _o76cf44d7(nearest_node: Node) -> void :

	if nearest_node == tab_selected_node and (tab_selected_node == null or is_instance_valid(tab_selected_node)):
		return


	clear_selection()


	tab_selected_node = nearest_node
	active_prompt_node = nearest_node

	if nearest_node != null:
		apply_selection_visuals()

	selection_changed.emit(nearest_node)



func apply_selection_visuals() -> void :
	if active_prompt_node == null or not is_instance_valid(active_prompt_node):
		return



	_o6588df3d(active_prompt_node)


	if active_prompt_node is Entity and not active_prompt_node.is_mob():
		active_prompt_node.show_outline()


	if Modules.GameSettings.show_interact_prompts:
		update_selection_arrow()
	else:
		clear_selection_arrow()


func clear_selection_arrow() -> void :
	if active_selection_arrow and is_instance_valid(active_selection_arrow):
		active_selection_arrow.queue_free()

	active_selection_arrow = null



func clear_selection() -> void :
	if active_prompt_node != null and is_instance_valid(active_prompt_node):
		hide_interact_prompt(active_prompt_node)

		if active_prompt_node is Entity and not active_prompt_node.combat_outlined:
			active_prompt_node.hide_outline()

	active_prompt_node = null
	tab_selected_node = null

	clear_selection_arrow()






func _o6588df3d(node: Node) -> void :

	hide_interact_prompt(node)

	if not Modules.GameSettings.show_interact_prompts:
		return



	if not Modules.GameSettings.show_interact_key_hint:
		return

	var prompt: Label = _o6539a2b4.instantiate() as Label


	var attackable: bool = node is Entity and (node.is_mob() or (node.is_player() and Modules.PVP))

	if attackable:
		prompt.text = tr("E_ATTACK")
		prompt.add_theme_color_override("font_color", Color(1, 0.2, 0.15, 1))
	else:
		prompt.text = tr("E_INTERACT")




	prompt.text = prompt.text.trim_prefix("[E] ")

	if not Modules._o8fc0f70e:
		var key_text: String = _o965f1093()

		if key_text != "":
			prompt.text = "[" + key_text + "] " + prompt.text




	if node is Entity and node.type == Modules.EntityType.Boat and node._oeb5d0d9c():
		prompt.text += "\n" + tr("LONG_PRESS_OPTIONS")

	node.add_child(prompt)
	node.set_meta(_o6a37ab69, prompt)


	if node is Entity:
		prompt.position += node._o167349af()








func _o965f1093() -> String:
	return Utils._o03a2f013("interact")



func refresh_interact_prompt() -> void :
	apply_selection_visuals()


func _o30c05478(_new_device: int) -> void :
	refresh_interact_prompt()





func _oacb8e041(splat_type: String, amount: int) -> void :
	if not main_player or splat_type == "healing":
		return

	if amount <= 0:
		InputDeviceManager._o5108e181(0.35, 0.0, 0.08)
		return

	var severity: float = clampf(float(amount) / maxf(1.0, float(max_health)) * 3.0, 0.2, 1.0)

	InputDeviceManager._o5108e181(severity * 0.5, severity, 0.15)












func _o5a2cb5d8(node: Node) -> bool:

	if not node is Entity:
		return Modules.GameSettings.show_door_interaction\
		if node.get_meta("zone_type", -1) == FreeMovementController._o15f87026 else true

	var entity: Entity = node as Entity

	if entity.is_mob():
		return Modules.GameSettings.show_mob_interaction

	if entity.is_player():
		return Modules.GameSettings.show_player_interaction

	if entity.is_npc():
		return Modules.GameSettings.show_npc_interaction

	if entity._o096f46ab():
		return Modules.GameSettings.show_resource_interaction


	return Modules.GameSettings.show_object_interaction


func hide_interact_prompt(node: Node) -> void :
	if not node.has_meta(_o6a37ab69):
		return

	var label: Label = node.get_meta(_o6a37ab69)

	if is_instance_valid(label):
		label.queue_free()

	node.remove_meta(_o6a37ab69)


func _o8be350de() -> Entity:
	var closest: Entity = null
	var closest_distance: float = INF

	for entity in _o64f3c9d9:
		if entity == null or entity.is_queued_for_deletion() or entity.dead:
			continue

		var distance: float = position.distance_to(entity.position)

		if distance < closest_distance:
			closest_distance = distance
			closest = entity

	return closest



func _o810dccd5() -> Array:
	var candidates: Array = []

	for entity in _o64f3c9d9:
		if entity == null or entity.is_queued_for_deletion() or entity.dead:
			continue






		if not entity.is_interactable():
			continue

		candidates.append(entity)

	for zone in nearby_zones:
		if not is_instance_valid(zone):
			continue
		candidates.append(zone)

	_o9739e081(candidates)

	return candidates






func _o9739e081(candidates: Array) -> void :


	var tilt: Vector2 = InputDeviceManager._of552260a() if InputDeviceManager._ode4fd6e0() else Vector2.ZERO

	if tilt.length() < _of9c6251e:
		candidates.sort_custom( func(a, b):

			if _o19f55eb6(a) != _o19f55eb6(b):
				return _o19f55eb6(b)

			return position.distance_to(a.position) < position.distance_to(b.position)
		)
		return

	var facing: float = tilt.angle()

	candidates.sort_custom( func(a, b):
		return absf(angle_difference(facing, position.angle_to_point(a.position)))\
		< absf(angle_difference(facing, position.angle_to_point(b.position)))
	)




func _o19f55eb6(candidate: Node) -> bool:
	return candidate is Entity and candidate.is_pet()





func _o488926e1(step: int = 1) -> void :
	var candidates: Array = _o810dccd5()

	if candidates.is_empty():
		clear_tab_selection()
		return


	var current_index: int = candidates.find(tab_selected_node) if tab_selected_node != null else -1


	tab_index = posmod(current_index + step, candidates.size())
	var selected: Node = candidates[tab_index]

	clear_selection()

	tab_selected_node = selected
	active_prompt_node = selected

	_o6588df3d(selected)

	if selected is Entity and not selected.is_mob():
		selected.show_outline()

	update_selection_arrow()


	selection_changed.emit(selected)


func update_selection_arrow() -> void :
	if tab_selected_node == null:
		if active_selection_arrow:
			active_selection_arrow.queue_free()
			active_selection_arrow = null
		return


	if active_selection_arrow and active_selection_arrow.get_parent() != tab_selected_node:
		active_selection_arrow.queue_free()
		active_selection_arrow = null

	if active_selection_arrow == null:
		active_selection_arrow = _oa7e4f681.instantiate() as SelectionArrow
		tab_selected_node.add_child(active_selection_arrow)


		if tab_selected_node is Entity:
			active_selection_arrow.position = tab_selected_node._o167349af()


	var attackable: bool = false

	if tab_selected_node is Entity:
		attackable = tab_selected_node.is_mob() or (tab_selected_node.is_player() and Modules.PVP)

	active_selection_arrow.set_color(attackable)



func clear_tab_selection() -> void :
	tab_index = -1

	clear_selection()

	selection_changed.emit(null)


func _oef0d50b2() -> Node:
	if tab_selected_node != null and is_instance_valid(tab_selected_node):
		return tab_selected_node

	return _o8be350de()


func set_map(new_map: Map) -> void :
	map = new_map


func set_admin_invisible(state: bool) -> void :
	animation.visible = not state
	entity_info.visible = not state


	status_effects.visible = not state

	if status_aura:
		status_aura.visible = not state


	if not state:
		handle_equipment_change()
	else:
		light.hide()



func handle_equipment_change() -> void :
	var light_info: Dictionary = {}

	for equipment_type in animation.equipments:
		var equipment = animation.equipments[equipment_type]


		if equipment.light.size() == 0:
			continue



		if light_info.size() == 0:
			light_info = equipment.light
		elif light_info.distance < equipment.light.distance:
			light_info = equipment.light



	for set_light in _oedc14631():
		if light_info.size() == 0 or light_info.distance < set_light.distance:
			light_info = set_light

	if light_info.size() == 0:
		return light.hide()


	var distance: float = float(light_info.distance) + _oe5068685() * MapParser.tile_size

	light.texture_scale = distance / light.distance
	light._oeeda4fc7(Utils._o6ba3064c(light_info.colour))
	light.flicker_speed = light_info.flickerSpeed / 40.0

	light.visible = Modules.GameSettings.dynamic_lights and not has_status_effect(Modules.Effects.AdminInvisible)



func _oe5068685() -> float:
	var helmet = animation.equipments.get(Modules.Equipment.Helmet)

	if helmet == null or helmet.is_empty():
		return 0.0

	return EnchantData._o48f2247e(helmet.enchantments, Enums.Enchantment.Lantern, helmet.key)



func _oedc14631() -> Array:
	var lights: Array = []

	for set_key in Utils.set_definitions:
		var definition: Dictionary = Utils.set_definitions[set_key]

		if not _od0f6b50a(definition):
			continue

		for effect in definition.get("effects", []):
			if effect.get("type", "") == "light" and "light" in effect:
				lights.append(effect.light)

	return lights



func _od0f6b50a(definition: Dictionary) -> bool:
	var requires: Dictionary = definition.get("requires", {})

	for slot_name in requires:
		var slot_type: int = Utils._o234cf237(slot_name)

		if not slot_type in animation.equipments:
			return false

		var equipment = animation.equipments[slot_type]

		if equipment.is_empty() or not equipment.key in requires[slot_name]:
			return false

	return true



func _o4d215524() -> void :
	queue_teleport = true



func _o9c88b52d() -> bool:
	return queue_teleport and teleport_departed








func _o8c27f448() -> void :
	if not queue_teleport:
		return

	Network.send(Packets.Movement, Opcodes.Movement.Teleport)




func show_outline() -> void :
	pass


func _off0efd6b() -> void :
	super._off0efd6b()

	animation.last_sound_frame = -1


func handle_animation_finished(animation_name: String) -> void :


	if fishing and animation_name.begins_with("attack"):
		animation.play("idle")
		animation.last_sound_frame = -1
		return

	super.handle_animation_finished(animation_name)

	animation.last_sound_frame = -1


func _o11fafa38() -> bool:
	return not pets.is_empty()


func _o7cca90d3() -> bool:
	return rank == Modules.Ranks.Admin or rank == Modules.Ranks.HollowAdmin or rank == Modules.Ranks.Moderator or rank == Modules.Ranks.Artist or \
	rank == Modules.Ranks.TierOne or rank == Modules.Ranks.TierTwo or rank == Modules.Ranks.TierThree or rank == Modules.Ranks.TierFour or \
	rank == Modules.Ranks.TierFive or rank == Modules.Ranks.TierSix or rank == Modules.Ranks.TierSeven
