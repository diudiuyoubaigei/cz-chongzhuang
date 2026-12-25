class_name EntityController

extends Node2D














@onready var _oe8335dae: Pool = get_node_or_null("Player Pool")
@onready var _o540e73f3: Pool = get_node_or_null("Mob Pool")
@onready var _o89fc0285: Pool = get_node_or_null("Trees Pool")
@onready var _o539e3e77: Pool = get_node_or_null("Bushes Pool")
@onready var _obc01c8e4: Pool = get_node_or_null("Item Pool")






var game: Node2D



var map: Map:
	get:
		return game.map if game != null else map


var entities: Dictionary = {}









var entity_list: Array = []




var _o767f9fe2: EntityInputRouter = null


var _oe42bf6a3: int = 0


var entity_queue: Array = []






var queue_head: int = 0


var _o1ee18fab: float = 0


var transition_queue: Array = []


var update_flag_queue: Dictionary = {}


var pathing_queue: Dictionary = {}


var stale_queue_timer: float = 0.0


var _o70a2a75f: Dictionary = {}



var _oc4a18790: Dictionary = {}

var _o1105e34f = preload("res://scenes/entities/chest.tscn")
var _o1f9722ea = preload("res://scenes/entities/mob.tscn")
var _oec78e6d1 = preload("res://scenes/entities/npc.tscn")
var _oa0708972 = preload("res://scenes/entities/rig_npc.tscn")
var _o0963230d = preload("res://scenes/entities/projectile.tscn")
var _o36450652 = preload("res://scenes/entities/bush.tscn")
var _oa9cd96a7 = preload("res://scenes/entities/rock.tscn")
var _o8c8604ac = preload("res://scenes/entities/tree.tscn")
var _o46916c43 = preload("res://scenes/entities/pet.tscn")
var _o8e7a6bfd = preload("res://scenes/entities/fish_spot.tscn")
var _o6bfcc96f = preload("res://scenes/entities/effect.tscn")
var _o5f3a28aa = preload("res://scenes/entities/decoration.tscn")
var _o5a40cd6e = preload("res://scenes/entities/boat.tscn")







var _o2b4f62e4: Dictionary = {}








const _ofd69d0fd: float = 192.0



const _o88c73e0e: int = 4








const _o93d6f8a0: float = 2.0


const _oeaa636f0: int = 5000






const _oe55b2be9: float = 8.0








const _o43316b4e: int = 2
const _oa64d8d63: int = 3


const _o974d0955: int = 64





const _od3417f56: float = 0.5


const _o8badd56c: float = 24.0


const _o01771750: float = 24.0


const _o3109d2b7: float = 0.4


const _oa6d2c0f0: float = 2.0
const _o5e31a21e: float = 0.08


const _o837ac874: int = 2


const _o0cbeff14: float = 1.0






func _ready() -> void :
	game = get_parent() as GameBase


	if game == null:
		return

	_o767f9fe2 = EntityInputRouter.new()
	_o767f9fe2.name = "Input Router"
	add_child(_o767f9fe2)






func _o3a4bd31c() -> void :
	entity_queue.append_array(transition_queue)
	transition_queue.clear()





func _oe89da291(instance: String) -> bool:
	for event in transition_queue:
		var held: String = event.info.instance if event.type == Opcodes.EntityOpcode.Spawn else event.get("instance", "")

		if held == instance:
			return true

	return false






func warm_pools() -> void :
	if not is_hidden():
		return

	var deadline: int = Time.get_ticks_usec() + int(_oe55b2be9 * 1000.0)

	for pool in [_oe8335dae, _o540e73f3, _obc01c8e4, _o89fc0285, _o539e3e77]:

		if pool != null and pool.warm(deadline):
			return


func _od375ac2d(info: Dictionary) -> void :
	var event: Dictionary = {"type": Opcodes.EntityOpcode.Spawn, "info": info}


	if _oe89da291(info.instance):
		transition_queue.append(event)
	else:
		entity_queue.append(event)


	_oa0841bf1(info)


func is_hidden() -> bool:
	return game != null and game.transition != null and game.transition._offc6b028()










func _o414cf57c(despawn_info: Dictionary) -> void :
	despawn_info["type"] = Opcodes.EntityOpcode.Despawn



	if game != null and game._o4610398e():
		transition_queue.append(despawn_info)
		return

	entity_queue.append(despawn_info)


func handle_spawn(info: Dictionary) -> void :

	if info.instance in entities:
		return Log.warning("Entity " + info.instance + " already exists.", "Entity")


	var entity: Entity


	match info.type:
		Modules.EntityType.Item, Modules.EntityType.LootBag:
			entity = _o5d2ce9cd(info)

		Modules.EntityType.Chest:
			entity = _o7af5f7bf(info)

		Modules.EntityType.Player:
			entity = _o006428b7(info)

		Modules.EntityType.Mob:
			entity = _o86d96800(info)

		Modules.EntityType.NPC:
			entity = _o61f36ac9(info)

		Modules.EntityType.Projectile:
			spawn_projectile(info)

		Modules.EntityType.Foraging:
			entity = _ob7a2e8e8(info)

		Modules.EntityType.Rock:
			entity = _o6584cbf7(info)

		Modules.EntityType.Tree:
			entity = _o350966f2(info)

		Modules.EntityType.Pet:
			entity = _o2743687b(info)

		Modules.EntityType.FishSpot:
			entity = _oe8530acd(info)

		Modules.EntityType.Effect:
			entity = _ofd850b83(info)

		Modules.EntityType.Decoration:
			entity = _o05d43ad0(info)

		Modules.EntityType.Boat:
			entity = _o1617e3ec(info)


	if entity:
		track_entity(entity.instance, entity)

		_of50e574b(entity)

		_o34bffe5b(entity)


func _oe7a50971(despawn_info: Dictionary) -> void :
	var instance: String = despawn_info.get("instance", "")
	var instant: bool = despawn_info.get("instant", false)

	if instance == null or instance == "":
		return Log.error("Received invalid despawn packet.", "Entity")

	var entity = find(instance)


	if entity and entity._oad359c04():
		entity._oe7a50971(despawn_info)
		return


	if entity and not instant:

		if game != null:
			play_despawn_feedback(entity, instance)


		if entity._o9ec69481:
			return

	remove(instance, instant, despawn_info)






func play_despawn_feedback(entity: Entity, instance: String) -> void :

	if entity.is_pet() and entity.owner_instance == Modules.INSTANCE:
		game.player.pets.erase(instance)

		game.interface._ob37cbd93(game.player._o11fafa38())

	if entity._o13ebea56() or entity.is_mob() or entity.is_player():

		if entity.has_been_in_combat():
			game.audio._o7c8d7735(entity.position)


	if entity._od8f305bc():
		game.audio._o85f5117c("chest", entity.position)


	if entity.instance == game.interface.hover_info.active_instance:
		game.interface.hover_info._off93953d(entity.display_name, 0, entity.max_health, entity.instance)


func _o2869cf70(instance: String, payload: IncomingPacket) -> void :

	var flag_count: int = payload.read_byte()

	var entity: Entity = find(instance)


	if not entity:
		add_update_flag_to_queue(instance, flag_count, payload)

	handle_entity_flags(entity, flag_count, payload)


func handle_entity_flags(entity: Entity, flag_count: int, payload: IncomingPacket) -> void :

	for i in range(flag_count):



		if payload.remaining() <= 0:
			Log.warning("Update flag payload ran out of data at flag %d/%d for %s." % [i, flag_count, entity.instance if entity else "?"], "Entity")
			return


		var flag_type: int = payload.read_byte()

		match flag_type:
			Modules.UpdateFlag.Points:
				handle_points_update_flag(entity, payload)

			Modules.UpdateFlag.Orientation:
				handle_orientation_update_flag(entity, payload)

			Modules.UpdateFlag.DisplayInfo:
				handle_display_info_update_flag(entity, payload)

			Modules.UpdateFlag.Guild:
				handle_guild_update_flag(entity, payload)

			Modules.UpdateFlag.Equipment:
				handle_equipment_update_flag(entity, payload)

			Modules.UpdateFlag.Appearance:
				handle_appearance_update_flag(entity, payload)

			Modules.UpdateFlag.Effect:
				handle_effect_update_flag(entity, payload)

			Modules.UpdateFlag.Blinking:
				handle_blinking_update_flag(entity, payload)

			Modules.UpdateFlag.ResourceState:
				handle_resource_state_update_flag(entity, payload)

			Modules.UpdateFlag.Identity:
				handle_identity_update_flag(entity, payload)

			Modules.UpdateFlag.EffectState:
				handle_effect_state_update_flag(entity, payload)

			Modules.UpdateFlag.DisplayItem:
				handle_display_item_update_flag(entity, payload)

			Modules.UpdateFlag.ElementStatus:
				handle_element_status_update_flag(entity, payload)

			Modules.UpdateFlag.Variety:
				handle_variety_update_flag(entity, payload)

			Modules.UpdateFlag.CombatLevel:
				handle_combat_level_update_flag(entity, payload)

			Modules.UpdateFlag.Portal:
				handle_portal_update_flag(entity, payload)


func handle_orientation_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var orientation: int = payload.read_byte()


	if not entity or not entity._ofe167e56():
		return

	entity.set_orientation(Orientation._o124704dc(orientation))


func handle_points_update_flag(entity: Entity, payload: IncomingPacket) -> void :
	var points_update_count: int = payload.read_byte()


	for i in range(points_update_count):
		var point_type: int = payload.read_byte()


		var value: int = payload.read_int()
		var max_value: int = payload.read_int()


		if not entity:
			continue


		match point_type:
			Modules.PointsType.Health:
				entity.health = value
				entity.max_health = max_value

				entity.update_health(value, max_value)


				if game != null and entity.instance == game.interface.hover_info.active_instance:
					game.interface.hover_info._off93953d(entity.display_name, value, max_value, entity.instance)


func handle_display_info_update_flag(entity: Entity, payload: IncomingPacket) -> void :
	var name_colour: String = payload.read_string()
	var exclamation: String = payload.read_string() if not name_colour.is_empty() else ""
	var entity_scale: float = payload.read_double() if not name_colour.is_empty() else 1.0



	if not entity:
		return

	var entity_info: EntityInfo = entity.entity_info


	if not entity_info:
		return


	if name_colour == "":
		entity_info._o08683018("#ffffff")
		entity_info._o7ca48434()
	else:
		entity._o444ded67({
			"colour": name_colour, 
			"scale": entity_scale, 
			"exclamation": exclamation
		})


func handle_guild_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var identifier: String = payload.read_string()
	var guild_name: String
	var guild_decoration: Dictionary
	var guild_type: int = Modules.GuildType.Social



	if identifier != "":
		guild_name = payload.read_string()
		guild_decoration = payload._o11777ddd()
		guild_type = payload.read_byte()



	if not entity:
		return


	var entity_info: EntityInfo = entity.entity_info

	if entity_info:
		entity_info._oe15ef717({
			"identifier": identifier, 
			"name": guild_name, 
			"decoration": guild_decoration, 
			"type": guild_type
		})


func handle_equipment_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var equipment_count: int = payload.read_byte()


	for i in range(equipment_count):
		var type: int = payload.read_byte()
		var key: String = payload.read_string()


		if key == "":
			if entity:
				entity.animation.unequip(type)
			continue


		var count: int = payload.read_int()
		var enchantments: Dictionary = payload.read_enchantments()

		if entity:
			entity.animation.equip(type, {
				"key": key, 
				"count": count, 
				"enchantments": enchantments
			})


func handle_appearance_update_flag(entity: Entity, payload: IncomingPacket) -> void :



	if not entity:
		return


	if not entity.is_player():
		return Log.error("Entity is not a player, cannot update equipment.", "Entity")

	var player: Player = entity


	var info: Dictionary = payload._o4da1c6e9()

	player.animation.update_appearance(info)
	player._o32aef861(info.get("nightcap", ""))


func handle_effect_update_flag(entity: Entity, payload: IncomingPacket) -> void :
	var effects: Array = payload._o104ca284()


	if not entity:
		return Log.error("Received invalid status effect update...", "Entity")


	if not entity.is_player() and not entity.is_mob():
		return Log.error("Received effect update flag for non-character entity.", "Entity")

	var character: Character = entity


	for effect in effects:
		if effect.flag == Modules.EffectUpdateFlag.Add:
			character._oe69c2c5c(effect.type)
		elif effect.flag == Modules.EffectUpdateFlag.Remove:
			character._o90cd75b7(effect.type)


		if effect.type == Modules.Effects.AdminInvisible:
			character.set_admin_invisible(effect.flag == Modules.EffectUpdateFlag.Add)



func handle_blinking_update_flag(entity: Entity, payload: IncomingPacket) -> void :
	var blinking: bool = payload.read_boolean()

	if not entity:
		return Log.error("No entity found...", "Entity")

	if not (entity is ItemObject or entity is Chest):
		return Log.error("Received blinking update flag for a non-ground entity.", "Entity")

	if blinking:
		entity.blink()
	else:
		entity._o40a86db7()


func handle_resource_state_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var info: Dictionary = payload._o32502fb5()


	if not entity or not entity._o096f46ab():
		return Log.error("Received invalid update flag for resource.", "Entity")


	if info.state == Modules.ResourceState.Depleted:
		entity.player_position = Vector2i(info.x, info.y)
		entity.deplete()
	else:

		entity.set_entity_position(info.x + 0.5, info.y + 0.5)
		entity.replenish()


func handle_effect_state_update_flag(entity: Entity, payload: IncomingPacket) -> void :
	var frame: int = payload.read_byte()

	if not entity or not entity._oe04860aa():
		return Log.error("Received invalid effect state update flag.", "Entity")

	entity.set_frame(frame)



func handle_identity_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var rank: int = payload.read_byte()
	var account_type: int = payload.read_byte()
	var name_icons: Array = payload._o663fed79()


	if not entity:
		return


	if not entity.is_player():
		Log.error("Yo how did this happen??", "Entity")
		return

	entity.rank = rank
	entity.account_type = account_type
	entity.name_icons = name_icons
	entity.entity_info._o56d99039(rank)
	entity.entity_info._oa9061ff9(name_icons)



	if entity.instance == Modules.INSTANCE and StateHub.player.account_type != account_type:
		StateHub.player.apply({"account_type": account_type})


func handle_display_item_update_flag(entity: Entity, payload: IncomingPacket) -> void :
	var item_key: String = payload.read_string()

	if not entity or not entity._o679fa4e9():
		return

	entity.set_display_item(item_key)



func handle_portal_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var destination: String = payload.read_string()
	var portal_name: String = payload.read_string()


	if not entity or not entity._o679fa4e9():
		return

	(entity as Decoration)._o73b7a1c1(destination, portal_name)



func handle_element_status_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var statuses: Array = payload._o4804e7d4()


	if not entity or not entity._ofe167e56():
		return

	entity.entity_info._o3a058654(statuses)


func handle_variety_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var variety_index: int = payload.read_byte()


	if not entity is Mob:
		return

	(entity as Mob)._o8eaabafe(variety_index)



func handle_combat_level_update_flag(entity: Entity, payload: IncomingPacket) -> void :

	var combat_level: int = payload.read_short()


	if not entity or not entity.is_player():
		return

	entity.level = combat_level
	entity._o094b5ca0()



func _o5d2ce9cd(entity_info: Dictionary) -> ItemObject:
	var item: ItemObject = _obc01c8e4._o32792480() as ItemObject

	item._o97410544(entity_info)
	item.spawn()

	var elapsed: float = _ofd791ee3(entity_info.get("toss_at", 0), Time.get_ticks_msec() / 1000.0)


	if elapsed >= _od3417f56:
		return item


	if Modules.GameSettings.reduced_effects:
		return item

	_o71892784(item, Vector2i(entity_info.toss_x, entity_info.toss_y), elapsed)

	return item


func _o7af5f7bf(entity_info: Dictionary) -> Chest:
	var chest: Chest = _o1105e34f.instantiate() as Chest

	add_child(chest)
	chest._o97410544(entity_info)

	return chest



func _o006428b7(entity_info: Dictionary) -> Player:
	var player: Player = _oe8335dae._o32792480()

	player._o6271739c(entity_info.get("movement_mode", Modules.MovementMode.Hybrid), map)
	player._o97410544(entity_info)
	player.spawn()
	player._ob465d7d0(entity_info)





	if game != null and entity_info.instance != Modules.INSTANCE:
		var callable: Callable = _o0a126872.bind(player)

		if not player.animation.animation_sound.is_connected(callable):
			player.animation.animation_sound.connect(callable)

	_o26a4d90e(player, entity_info.path)

	return player




func _o86d96800(entity_info: Dictionary) -> Character:
	var mob: Character = _ofe747dd6(Utils._o70ed786d(entity_info.key), _o540e73f3) as Character

	mob._o6271739c(Modules.MovementMode.Grid, map)
	mob._o97410544(entity_info)
	mob.spawn()
	mob._ob465d7d0(entity_info)

	_o26a4d90e(mob, entity_info.path)

	return mob


func _o61f36ac9(entity_info: Dictionary) -> NPC:
	var definition: Dictionary = Utils._o1538c7b6(entity_info.key)


	var npc: NPC = _ofe747dd6(definition, null, _oa0708972 if "appearance" in definition else _oec78e6d1) as NPC

	npc._o6271739c(Modules.MovementMode.Grid, map)
	npc._o97410544(entity_info)


	npc._oc740b328 = npc._o74f51e63()

	for cell in npc._oc740b328:
		map._o57fd7a55(cell.x, cell.y, true, true)

	_o26a4d90e(npc, entity_info.path)

	return npc


func spawn_projectile(entity_info: Dictionary) -> void :
	var projectile: Projectile = _o0963230d.instantiate() as Projectile

	projectile.instance = entity_info.instance
	projectile.name = entity_info.instance
	projectile.hit_type = entity_info.hit_type
	projectile.damage = entity_info.damage
	projectile.combat_style = entity_info.get("combat_style", Modules.CombatStyle.Archery)


	if "target_position" in entity_info:
		projectile.target_position = MapParser._o66ae2dbe(Vector2i(entity_info.target_position.x, entity_info.target_position.y))

	elif "target_instance" in entity_info:
		var target = find(entity_info.target_instance)


		if target:
			projectile.last_position = target.global_position
			projectile.target = target
			projectile.target_instance = entity_info.target_instance

			target._oddc1c760()



	if entity_info.get("flight_blocked", false):
		projectile.target = null
		projectile.target_instance = ""
		projectile.target_position = MapParser._o66ae2dbe(Vector2i(entity_info.block_position.x, entity_info.block_position.y))
		projectile.hit_type = Modules.Hits.Miss


	if not projectile._od7cf929e():
		Log.error("Could not create target for the projectile.: " + entity_info.target_instance, "Entity")
		projectile.queue_free()
		return



	if "owner_instance" in entity_info:
		var attacker: Entity = find(entity_info.owner_instance) as Entity


		if attacker:
			projectile.owner_instance = entity_info.owner_instance



			var first_of_cast: bool = entity_info.get("leads_batch", true)




			if entity_info.get("from_origin", false):
				projectile.global_position = MapParser._o66ae2dbe(Vector2i(floori(entity_info.x), floori(entity_info.y)))
			else:
				projectile.global_position = attacker.position + attacker._o1c44fc26()



			if attacker.instance == Modules.INSTANCE and not Modules._o8fc0f70e:
				attacker.movement_controller.stop_gracefully()



			var hears_remote_shot: bool = attacker.is_player() and Modules.GameSettings.hear_other_combat

			if game != null and first_of_cast and projectile.combat_style == Modules.CombatStyle.Archery and (attacker.instance == Modules.INSTANCE or hears_remote_shot):
				game.audio._o8d881af5(attacker.global_position)




			if first_of_cast and projectile._od7cf929e():
				var is_free_move_player: bool = game != null and attacker.instance == Modules.INSTANCE and game.player.movement_mode == Modules.MovementMode.Free

				if not is_free_move_player:
					attacker.set_orientation(Utils.get_orientation(attacker.position, projectile.get_target_position()))


			if first_of_cast:
				attacker._oddc1c760()


			if game != null and attacker._o13ebea56() and projectile.target_instance == Modules.INSTANCE:
				game.interface.hover_info._off93953d(attacker.display_name, attacker.health, attacker.max_health, attacker.instance)








			if first_of_cast and attacker._offa15941 > 0:
				await get_tree().create_timer(float(attacker._offa15941) / 1000).timeout
		else:


			projectile.global_position = Vector2(entity_info.x, entity_info.y) * MapParser.tile_size




	projectile.impact.connect(_o18a08a4d.bind(projectile))

	add_child(projectile)


	if "rotates" in entity_info:
		projectile.set_rotates(entity_info.rotates)

	projectile.set_sprite(entity_info.key, entity_info.frames if "frames" in entity_info else 8, entity_info.frame_duration if "frame_duration" in entity_info else 0.125)



	if "projectile_style" in entity_info:
		projectile._o5167307e(entity_info.projectile_style)


	if "speed" in entity_info and entity_info.speed > 0:
		projectile.speed = entity_info.speed


	projectile._o5ca9bd99()

	track_entity(entity_info.instance, projectile)





















func _o77cebb60(entity_info: Dictionary) -> Dictionary:


	if entity_info.x != floorf(entity_info.x) or entity_info.y != floorf(entity_info.y):
		return entity_info

	entity_info.x += 0.5
	entity_info.y += 0.5

	return entity_info



func _ob7a2e8e8(entity_info: Dictionary) -> Bush:
	var bush: Bush = _o539e3e77._o32792480() as Bush
	bush._o97410544(_o77cebb60(entity_info))

	_o4e7f4498(bush, entity_info)
	bush.spawn()
	bush.apply_resource_state(entity_info)

	return bush



func _o6584cbf7(entity_info: Dictionary) -> Rock:
	var rock: Rock = _oa9cd96a7.instantiate() as Rock
	add_child(rock)
	rock._o97410544(_o77cebb60(entity_info))

	_o4e7f4498(rock, entity_info)
	rock.apply_resource_state(entity_info)

	return rock



func _o350966f2(entity_info: Dictionary) -> TreeObject:
	var tree: TreeObject = _o89fc0285._o32792480() as TreeObject
	tree._o97410544(_o77cebb60(entity_info))

	tree.spawn()
	_o4e7f4498(tree, entity_info)
	tree.apply_resource_state(entity_info)

	return tree



func _o1617e3ec(entity_info: Dictionary) -> Boat:
	var boat: Boat = _oe70426de(entity_info.key).instantiate() as Boat
	add_child(boat)
	boat._o97410544(entity_info)

	return boat




func _oe70426de(key: String) -> PackedScene:
	if key in _o2b4f62e4:
		return _o2b4f62e4[key]

	var path: String = "res://scenes/entities/boats/%s.tscn" % key
	var scene: PackedScene = _o5a40cd6e

	if ResourceLoader.exists(path):
		scene = load(path) as PackedScene

	_o2b4f62e4[key] = scene

	return scene


func _oe8530acd(entity_info: Dictionary) -> FishSpot:
	var fish_spot: FishSpot = _o8e7a6bfd.instantiate() as FishSpot
	add_child(fish_spot)
	fish_spot._o97410544(_o77cebb60(entity_info))

	_o4e7f4498(fish_spot, entity_info)
	fish_spot.apply_resource_state(entity_info)

	return fish_spot



func _o2743687b(entity_info: Dictionary) -> Pet:
	var pet: Pet = _o46916c43.instantiate() as Pet
	add_child(pet)

	pet._o6271739c(Modules.MovementMode.Grid, map)
	pet._o97410544(entity_info)



	if entity_info.get("boarded", false):
		pet.animation._o527ac7e0(true)

		if pet.movement_controller:
			pet.movement_controller._of58a443f(true)



	if game != null and entity_info.owner_instance == Modules.INSTANCE:
		var pet_owner: Player = find(entity_info.owner_instance)


		if pet_owner and not pet_owner.pets.has(entity_info.instance):
			pet_owner.pets.append(entity_info.instance)

		game.interface._ob37cbd93(true)

	_o26a4d90e(pet, entity_info.path)

	return pet


func _ofd850b83(entity_info: Dictionary) -> EffectEntity:
	var effect: EffectEntity = _o6bfcc96f.instantiate() as EffectEntity
	add_child(effect)

	effect._o97410544(entity_info)

	return effect




func _o05d43ad0(entity_info: Dictionary) -> Decoration:
	var decoration: Decoration = _o5f3a28aa.instantiate() as Decoration

	add_child(decoration)
	decoration._o97410544(entity_info)

	if decoration.has_collision:
		for tile_pos in decoration._o1c05abcd():
			map._o57fd7a55(tile_pos.x, tile_pos.y, true, true)

	decoration.spawn()


	if decoration._o596eb7b6():
		for tile in decoration._o1c05abcd():
			for entity in _o49b4f72f(tile):
				if entity is Character and entity.has_status_effect(Modules.Effects.Resting):
					entity.lie_in(decoration, tile.x - decoration.grid_position.x)

	return decoration





func _ofe747dd6(definition: Dictionary, fallback_pool: Pool, fallback_scene: PackedScene = null) -> Node:
	var entity: Node
	var override_scene: PackedScene = _od2ffaea0(definition.scene) if "scene" in definition else null

	if override_scene != null:
		entity = override_scene.instantiate()
		add_child(entity)
	elif fallback_pool != null:
		entity = fallback_pool._o32792480()
	else:
		entity = fallback_scene.instantiate()
		add_child(entity)

	return entity






func _od2ffaea0(scene_key: String) -> PackedScene:
	if _oc4a18790.has(scene_key):
		return _oc4a18790[scene_key]

	var path: String = "res://scenes/entities/impl/" + scene_key + ".tscn"
	var scene: PackedScene = load(path) if ResourceLoader.exists(path) else null

	_oc4a18790[scene_key] = scene

	return scene



func _o4e7f4498(resource: ResourceEntity, info: Dictionary) -> void :
	if info.colliding and not info.instance in _o70a2a75f:
		map._o57fd7a55(resource.grid_position.x, resource.grid_position.y, true, true)

	_o70a2a75f.erase(info.instance)



	resource._o0d2ce2fb()


func track_entity(instance: String, entity: Node2D) -> void :

	if entities.has(instance):
		untrack_entity(entities[instance])

	entities[instance] = entity
	entity_list.append(entity)





func untrack_entity(entity: Node2D) -> void :
	var index: int = entity_list.find(entity)

	if index == -1:
		return

	entity_list[index] = entity_list[entity_list.size() - 1]
	entity_list.pop_back()


func find(instance: String) -> Node2D:
	return entities[instance] if entities.has(instance) else null


func _o87f4fcb8(info, instance_key_override = "instance") -> Entity:

	if not instance_key_override in info:
		return null

	var entity = find(info[instance_key_override])


	if not entity:
		return null


	if entity.dead:
		return null

	return entity


func _o49b4f72f(grid_position: Vector2i) -> Array:
	var found: Array = []

	for entity in entities.values():
		if entity.grid_position == grid_position:
			found.append(entity)
		elif entity._o679fa4e9() and grid_position in entity._o1c05abcd():
			found.append(entity)

	return found


func _odf409941(grid_position: Vector2i, radius: int) -> Array:
	var found: Array = []

	for entity in entities.values():
		var distance: int = abs(entity.grid_position.x - grid_position.x) + abs(entity.grid_position.y - grid_position.y)

		if distance <= radius:
			found.append(entity)


	found.sort_custom( func(a, b): return a.grid_position.distance_to(grid_position) < b.grid_position.distance_to(grid_position))

	return found


func has(instance: String) -> bool:
	return entities.has(instance)




func _o3dd3d308() -> void :
	for entity in entities.values():
		if entity is Entity and entity.entity_info:
			entity.entity_info._of42ee5ab()


func is_invisible(entity: Entity) -> bool:
	if not entity.is_player():
		return false

	return entity._o5f48a1d7(Modules.Effects.AdminInvisible) != null



func remove(instance: String, instant: bool = false, despawn_info: Dictionary = {}) -> void :

	if instance == Modules.INSTANCE:
		return

	_o51e268a8(instance)

	if not instance in entities:
		return


	var entity: Entity = entities[instance] as Entity


	if not entity:
		return


	if entity.is_queued_for_deletion():
		return


	Cursor.mouse_left(instance)


	entity.combat_outlined = false
	entity.hide_outline()


	if game != null and (entity == game.target or entity == game.last_selected_entity):
		game.clear_target()


	if game != null and entity == game.player.tab_selected_node:
		game.player.clear_tab_selection()

	entities.erase(instance)
	untrack_entity(entity)

	_o4b936712(entity)


	if entity._o096f46ab():
		map._o57fd7a55(entity.grid_position.x, entity.grid_position.y, false, true)


	if entity._o679fa4e9() and entity.has_collision:
		for tile_pos in entity._o1c05abcd():
			map._o57fd7a55(tile_pos.x, tile_pos.y, false, true)


	if entity.is_npc():
		for cell in entity._oc740b328:
			map._o57fd7a55(cell.x, cell.y, false, true)


	if (entity.is_mob() or entity.is_player() or entity.is_pet() or entity._od8f305bc()) and not instant:
		entity.death()
	elif entity.is_item() and not instant:

		var picker_instance: String = despawn_info.get("picker_instance", "")

		if not picker_instance.is_empty():
			play_item_pickup(entity, picker_instance)
		else:
			entity.destroy()
	else:

		if entity._o5344236c():
			entity.destroy()
		else:
			entity.queue_free()


func play_item_pickup(entity: Entity, picker_instance: String) -> void :
	var item: ItemObject = entity as ItemObject


	if item:
		item.kill_toss()


	var target_position: Vector2 = entity.position

	if picker_instance == Modules.INSTANCE and game != null:
		target_position = game.player.position
	else:
		var picker: Entity = find(picker_instance)

		if picker:
			target_position = picker.position


	if game != null:
		game.player.hide_interact_prompt(entity)


	entity.z_index += 2

	var tween: Tween = entity.create_tween().set_parallel(true)

	tween.tween_property(entity, "position", target_position, 0.3).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(entity, "scale", Vector2.ZERO, 0.3).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween.chain().tween_callback(entity.destroy)








func _o71892784(item: ItemObject, origin_tile: Vector2i, elapsed: float) -> void :
	var landing: Vector2 = item.position
	var origin: Vector2 = (Vector2(origin_tile) + Vector2(0.5, 0.5)) * MapParser.tile_size - Vector2(0.0, _o01771750)
	var progress: float = maxf(elapsed, 0.0) / _od3417f56
	var tween: Tween = item.create_tween()

	item.toss_tween = tween
	item.z_index = item._o8f16904a + _o837ac874
	item.shadow_sprite.hide()
	item._oc14f0a69.hide()

	_oca9c0a78(progress, item, origin, landing)


	if elapsed < 0.0:
		item.hide()

		tween.tween_interval( - elapsed)
		tween.tween_callback(item.show)

	tween.tween_method(_oca9c0a78.bind(item, origin, landing), progress, 1.0, _od3417f56 * (1.0 - progress))
	tween.tween_property(item, "position:y", landing.y - _oa6d2c0f0, _o5e31a21e).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(item, "position:y", landing.y, _o5e31a21e).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween.tween_callback(item._oe43550df)








func _oca9c0a78(progress: float, item: ItemObject, origin: Vector2, landing: Vector2) -> void :
	var lift: float = _o8badd56c * 4.0 * progress * (1.0 - progress)

	item.position = origin.lerp(landing, progress) - Vector2(0.0, lift)
	item.scale = Vector2.ONE * lerpf(_o3109d2b7, 1.0, progress)






static func _ofd791ee3(toss_at: int, now: float) -> float:

	if toss_at <= 0 or Modules._oa0f5cfbb == -1:
		return _od3417f56


	return maxf(now - Network._o8b3f8ebb(toss_at), - _o0cbeff14)


func _oaa64efcf(instances: Array) -> void :
	for instance in instances:
		remove(instance, true)


func clean() -> void :
	clear_early_collisions()
	update_flag_queue.clear()
	pathing_queue.clear()
	_oaa64efcf(entities.keys())


func _ofcf10533(hide_names: bool) -> void :
	for entity in entities.values():

		if entity.is_item():
			continue

		var info: EntityInfo = entity._o70ed819d()


		if info and not info.applied_self:
			info.toggle_name( not hide_names)


func _o96383d98() -> void :
	for entity in entities.values():
		var info: EntityInfo = entity._o70ed819d()


		if info:
			info._o07ee5b90(info._o6de1f5cd())


func _o549582a1(toggled_on: bool) -> void :
	for entity in entities.values():
		var info: EntityInfo = entity._o70ed819d()

		if info:
			info.visible = toggled_on


func _o0a9c3e69(instance: String, timestamp: int, packet: IncomingPacket) -> void :
	var update = true


	if instance in pathing_queue:
		update = timestamp >= pathing_queue[instance].timestamp


	if update:

		packet.reset()

		pathing_queue[instance] = {
			"timestamp" = timestamp, 
			"packet" = packet
		}


func _o4d98d1ee(instance: String, packet: IncomingPacket) -> void :

	packet.reset()


	if not instance in pathing_queue:
		pathing_queue[instance] = {
			"timestamp" = Time.get_ticks_msec() - Modules._oa0f5cfbb, 
			"packet" = packet
		}
		return



	pathing_queue[instance].packet = packet


func _o425756b5(instance: String, packet: IncomingPacket) -> void :
	var server_time: int = Time.get_ticks_msec() - Modules._oa0f5cfbb


	if instance in pathing_queue and server_time < pathing_queue[instance].timestamp:
		return

	packet.reset()

	pathing_queue[instance] = {
		"timestamp" = server_time, 
		"packet" = packet
	}


func add_update_flag_to_queue(instance: String, flag_count: int, payload: IncomingPacket) -> void :
	update_flag_queue[instance] = {
		"payload" = payload, 
		"flag_count" = flag_count, 
		"position" = payload.position, 
		"timestamp" = Time.get_ticks_msec()
	}



func _o0a126872(player: Player) -> void :
	var terrain: String = map.get_sound_effect(player.grid_position)
	var mounted: bool = player.animation.equipments[Modules.Equipment.Mount]._o911ab359()


	game.audio._ocaa034dc(terrain, player.position, player._o89b31401, "", mounted, true)


func _o18a08a4d(projectile: Projectile) -> void :



	var free_aim: bool = projectile.target_instance.is_empty()


	if game != null and (projectile.damage > 0 or free_aim):
		if projectile.target_instance == Modules.INSTANCE:
			game.audio._o04296adc(projectile.combat_style, projectile.last_position)
		elif projectile.owner_instance == Modules.INSTANCE and projectile.combat_style == Modules.CombatStyle.Archery:
			game.audio._o0ceab374(projectile.last_position)


	var color: Color
	var hit: int = projectile.hit_type

	if hit == Modules.Hits.Miss:
		color = Color(0.431, 0.431, 0.431, 1.0)
	elif hit == Modules.Hits.Block:
		color = Color(0.95, 0.85, 0.2)
	elif projectile.combat_style == Modules.CombatStyle.Magic:
		color = Color(0.3, 0.55, 0.9)
	else:
		color = Color(0.484, 0.371, 0.385, 1.0)

	Utils._oba56cef8(game, {
		"position": projectile.global_position, 
		"amount": 7, "lifetime": 0.3, "spread": 90.0, "gravity": Vector2(0, 80), 
		"velocity_min": 10.0, "velocity_max": 20.0, "scale_min": 1.5, "scale_max": 2.5, 
		"color": color, "z_index": 10
	})


	remove(projectile.instance)




func _oc499b359(delta: float) -> void :
	stale_queue_timer += delta

	if stale_queue_timer < _oeaa636f0 / 1000.0:
		return

	stale_queue_timer = 0.0

	var now: int = Time.get_ticks_msec()

	for instance in update_flag_queue.keys():
		if now - update_flag_queue[instance].timestamp > _oeaa636f0:
			update_flag_queue.erase(instance)

	var server_time_now: int = now - Modules._oa0f5cfbb

	for instance in pathing_queue.keys():
		if server_time_now - pathing_queue[instance].timestamp > _oeaa636f0:
			pathing_queue.erase(instance)


func _o34bffe5b(entity: Entity) -> void :

	if not entity.instance in update_flag_queue:
		return


	if Time.get_ticks_msec() - update_flag_queue[entity.instance].timestamp > _oeaa636f0:
		update_flag_queue.erase(entity.instance)
		return

	var flag_info: Dictionary = update_flag_queue[entity.instance]

	flag_info.payload.position = flag_info.position

	handle_entity_flags(entity, flag_info.flag_count, flag_info.payload)

	update_flag_queue.erase(entity.instance)


func _o26a4d90e(character: Character, path_info: Dictionary) -> void :

	if not character.instance in pathing_queue:
		return _o753ab602(character, path_info)

	var queue = pathing_queue[character.instance]


	if path_info.timestamp > queue.timestamp:
		return _o753ab602(character, path_info)


	var server_time_now: int = Time.get_ticks_msec() - Modules._oa0f5cfbb

	if server_time_now - queue.timestamp > _oeaa636f0:
		pathing_queue.erase(character.instance)
		return


	game.handler.handle_movement(queue.packet)

	pathing_queue.erase(character.instance)


func _oeb5a9609(_status: bool) -> void :
	for entity in entities.values():
		if entity.is_player():
			entity.handle_equipment_change()


func _o753ab602(character: Character, path_info: Dictionary) -> void :

	if path_info.timestamp == -1 or path_info.path.is_empty():
		return

	path_info["speed_per_tile"] = character.speed_per_tile


	character.move_synced(path_info)


func _o2b10d4df() -> void :
	for entity in entities.values():

		if entity.instance == Modules.INSTANCE or entity.is_player():
			continue

		var info: EntityInfo = entity._o70ed819d()

		if info:
			info._o08683018("#ffffff")
			info._o7ca48434()


func _o482e183d(scaling: int) -> void :
	for entity in entities.values():
		var info: EntityInfo = entity._o70ed819d()

		if info:
			info._o569e8b1c(scaling)


func _ob0e2d903(toggled_on: bool) -> void :

	if not toggled_on:
		return

	for entity in entities.values():

		if not entity.is_player() or entity.instance == Modules.INSTANCE:
			continue

		var info: EntityInfo = entity._o70ed819d()

		if info:
			info.hide_progress()


func _oa0841bf1(info: Dictionary) -> void :
	var is_resource: bool = info.type in [Modules.EntityType.Tree, Modules.EntityType.Rock, Modules.EntityType.Foraging]


	if is_resource and info.colliding:
		map._o57fd7a55(int(info.x), int(info.y), true, true)
		_o70a2a75f[info.instance] = {"x": int(info.x), "y": int(info.y)}



func _o51e268a8(instance: String) -> void :

	if not instance in _o70a2a75f:
		return

	var claim: Dictionary = _o70a2a75f[instance]

	map._o57fd7a55(claim.x, claim.y, false, true)
	_o70a2a75f.erase(instance)


func clear_early_collisions() -> void :
	for data in _o70a2a75f.values():
		map._o57fd7a55(data.x, data.y, false, true)

	_o70a2a75f.clear()













func _o96fcc970() -> void :
	if game == null or game.player == null:
		return

	var view: Rect2 = get_viewport().get_visible_rect()
	var centre: Vector2 = game.player.global_position
	var half: Vector2 = view.size * 0.5 / maxf(get_viewport().get_canvas_transform().get_scale().x, 0.001)
	var bounds: Rect2 = Rect2(centre - half, half * 2.0).grow(_ofd69d0fd)

	_oe42bf6a3 = (_oe42bf6a3 + 1) % _o88c73e0e



	if entity_list.size() != entities.size():
		entity_list = entities.values()

	for index in range(_oe42bf6a3, entity_list.size(), _o88c73e0e):
		var entity: Node2D = entity_list[index]





		if not is_instance_valid(entity):
			continue


		var on_screen: bool = entity == game.player or bounds.has_point((entity as Entity)._oe4abb84f())

		if entity.visibility_layer != (1 if on_screen else 0):
			entity.visibility_layer = 1 if on_screen else 0

			entity.set_process(on_screen)
			entity.set_physics_process(on_screen)

			var character: Character = entity as Character

			if character != null and character.animation != null:
				character.animation.set_process(on_screen)

		if on_screen:
			update_mask_visibility(entity as Character)



func _of50e574b(entity: Entity) -> void :
	if map == null:
		return

	entity._oa0ec1820 = entity._o1d155c13()

	if entity._oa0ec1820.is_empty():
		return

	map._ofb618d93(entity._oa0ec1820)


func _o4b936712(entity: Entity) -> void :
	if map == null or entity._oa0ec1820.is_empty():
		return

	map._ofe4c393e(entity._oa0ec1820)

	entity._oa0ec1820 = []






func update_mask_visibility(character: Character) -> void :
	if character == null or character.animation == null or character.animation.mask_sprite == null:
		return

	if map == null:
		return

	var overhung: bool = map._o262c31dd(character.grid_position)




	if character.is_pet() and character.animation.boarded:
		overhung = false



	if not character.animation.masked:
		overhung = false


	if not overhung and character.animation.masked and character.animation.boarded and not character.is_pet():
		overhung = _obf8eade8(character)

	if character.animation.mask_sprite.visible != overhung:
		character.animation.mask_sprite.visible = overhung




func _obf8eade8(character: Character) -> bool:
	var hull: Boat = find(StateHub._o113c0d02(character.instance)) as Boat

	return hull != null and hull._oe922da78(character)






func _o4c896a23() -> void :
	if queue_head >= entity_queue.size():
		entity_queue.clear()

		queue_head = 0
		return

	if queue_head < _o974d0955:
		return

	entity_queue = entity_queue.slice(queue_head)
	queue_head = 0


func _process(delta: float) -> void :


	ResourceEntity._oafd1065c()

	_o96fcc970()
	_oc499b359(delta)

	if queue_head >= entity_queue.size():
		warm_pools()
		return

	var budget: float = _oe55b2be9 if is_hidden() else _o93d6f8a0
	var deadline: int = Time.get_ticks_usec() + int(budget * 1000.0)





	var despawned: Dictionary = {}



	var minimum: int = _oa64d8d63 if is_hidden() else _o43316b4e
	var handled: int = 0

	while queue_head < entity_queue.size():
		var entity_data: Dictionary = entity_queue[queue_head]
		var is_spawn: bool = entity_data.type == Opcodes.EntityOpcode.Spawn



		if is_spawn and entity_data.info.instance in despawned:
			break

		queue_head += 1

		if is_spawn:
			handle_spawn(entity_data.info)
		else:
			despawned[entity_data.get("instance", "")] = true

			_oe7a50971(entity_data)

		handled += 1

		if handled >= minimum and Time.get_ticks_usec() >= deadline:
			break

	_o4c896a23()
