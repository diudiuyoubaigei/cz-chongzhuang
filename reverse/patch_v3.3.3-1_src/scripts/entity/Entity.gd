class_name Entity

extends EntityBase









@onready var entity_info: EntityInfo = get_node_or_null("Entity Info")


@onready var collision_shape: CollisionShape2D = get_node_or_null("Collision")





@onready var static_collision_shape: CollisionShape2D = get_node_or_null("StaticCollision/Shape")






@export var instance: String = "":
	set(value):
		instance = value




		_oecdf74c0 = absi(value.hash())



var _oecdf74c0: int = 0


@export var grid_position: Vector2i = Vector2i(0, 0)


@export var display_name: String = ""
@export var display_count: int = -1


@export var speed_per_tile: int = 220


var key: String = ""


var region: int = 0


var level: int = -1


var old_grid_position: Vector2i = Vector2i.ZERO



var _oa0ec1820: Array[Vector2i] = []


var dead = false


var variety: int = 1
var variety_index: int = 0


var _o9ec69481: bool = false


var combat_outlined: bool = false


var _o70384139: Vector2 = Vector2.ZERO


@export var type: Modules.EntityType = Modules.EntityType.Mob



var static_collision_active: bool = true


var boss: bool = false









func _o97410544(info: Dictionary, sync: bool = false) -> void :
	instance = info.instance

	if not sync:
		set_entity_position(info.x, info.y)






func _odb64b5b7(collision: Dictionary) -> void :

	if static_collision_shape == null:
		return

	var shape: Shape2D

	match collision.get("type", ""):
		"pill":
			shape = CapsuleShape2D.new()
			shape.radius = collision.get("width", 1.0) * MapParser.tile_size / 2.0
			shape.height = max(collision.get("height", 1.0) * MapParser.tile_size, shape.radius * 2.0)
		"box":
			shape = RectangleShape2D.new()
			shape.size = Vector2(collision.get("width", 1.0), collision.get("height", 1.0)) * MapParser.tile_size
		"circle":
			shape = CircleShape2D.new()
			shape.radius = collision.get("radius", 0.5) * MapParser.tile_size
		_:

			if not collision.is_empty():
				Log.warning("Unknown collision type for " + key + ": " + str(collision.get("type", "")), "Entity")

			static_collision_active = false
			_o0d2ce2fb()
			return

	var overhang: Vector2 = (shape.get_rect().size - Vector2.ONE * MapParser.tile_size).max(Vector2.ZERO)
	var definition_offset: Vector2 = Vector2(collision.get("offsetX", 0.0), collision.get("offsetY", 0.0)) * MapParser.tile_size

	static_collision_shape.shape = shape
	static_collision_shape.position = Vector2(overhang.x, - overhang.y) / 2.0 + definition_offset
	static_collision_active = true

	_o0d2ce2fb()



func _o0d2ce2fb() -> void :
	if static_collision_shape:
		static_collision_shape.set_deferred("disabled", not static_collision_active)







func reset() -> void :
	pass


func spawn() -> void :
	dead = false
	visible = true

	set_process(true)
	set_physics_process(true)


	if collision_shape:
		collision_shape.set_deferred("disabled", false)


	_o0d2ce2fb()




	if Modules.DEAD and entity_info:
		entity_info.visible = false


func destroy() -> void :
	dead = true
	visible = false

	set_process(false)
	set_physics_process(false)




	if collision_shape:
		collision_shape.set_deferred("disabled", true)

	if static_collision_shape:
		static_collision_shape.set_deferred("disabled", true)


	if _o096f46ab():
		replenish()



	var pool: Pool = get_parent() as Pool

	if pool != null:
		pool.release(self)



func _o444ded67(info: Dictionary) -> void :
	if not entity_info:
		return

	if "colour" in info:
		if info.colour == "":
			info.colour = "#ffffff"

		entity_info._o08683018(info.colour)

	if "exclamation" in info:
		if info.exclamation == "":
			entity_info._o7ca48434()
		else:
			entity_info._o7c861d3c(info.exclamation)


func _o094b5ca0(offset_y: int = 0) -> void :
	entity_info.position.y = entity_info._o23468efb - offset_y

	entity_info.set_display_name(display_name, level, display_count)


func update_health(health: int, max_health: int = -1) -> void :
	if entity_info:
		entity_info._o783649b7(health, max_health)



func _oddc1c760() -> void :

	if not Modules.GameSettings.hover_info and instance != Modules.INSTANCE:
		return

	if entity_info:
		entity_info._oddc1c760()


func hide_health_bar() -> void :
	if entity_info:
		entity_info.hide_health_bar()


func _oa3c5df1c() -> Vector2:
	return global_position



func _oe4abb84f() -> Vector2:
	return global_position




func _o6e04ede5() -> Vector2:
	return position



func _o1ac1d2bd() -> bool:
	return dead



func _o20b391c1() -> bool:
	return false




func set_entity_position(tile_x: float, tile_y: float) -> void :
	old_grid_position = grid_position
	grid_position = Vector2i(int(tile_x), int(tile_y))
	position = Vector2(tile_x * MapParser.tile_size, tile_y * MapParser.tile_size)


func set_admin_invisible(_state: bool) -> void :
	pass


func show_outline() -> void :
	pass


func show_combat_outline() -> void :
	pass


func hide_outline() -> void :
	pass


func replenish() -> void :
	pass


func _o1c44fc26() -> Vector2:
	return _o70384139


func is_mob() -> bool:
	return type == Modules.EntityType.Mob


func is_player() -> bool:
	return type == Modules.EntityType.Player


func _oad359c04() -> bool:
	return type == Modules.EntityType.Projectile


func is_npc() -> bool:
	return type == Modules.EntityType.NPC


func _od8f305bc() -> bool:
	return type == Modules.EntityType.Chest


func is_item() -> bool:
	return type == Modules.EntityType.Item


func _oc9918324() -> bool:
	return type == Modules.EntityType.Item or type == Modules.EntityType.LootBag


func _o1dc65a33() -> bool:
	return type == Modules.EntityType.Tree


func _o21e1cdbe() -> bool:
	return type == Modules.EntityType.Rock


func _o24c482ab() -> bool:
	return type == Modules.EntityType.Foraging


func _obf8e9984() -> bool:
	return type == Modules.EntityType.FishSpot


func is_pet() -> bool:
	return type == Modules.EntityType.Pet




func _of6648fe9() -> bool:
	return is_pet()


func _o679fa4e9() -> bool:
	return type == Modules.EntityType.Decoration


func _o13ebea56() -> bool:
	return is_mob() and boss


func _ofe167e56() -> bool:
	return is_player() or is_mob() or is_npc() or is_pet()


func _o096f46ab() -> bool:
	return _o1dc65a33() or _o21e1cdbe() or _o24c482ab() or _obf8e9984()


func _oe04860aa() -> bool:
	return type == Modules.EntityType.Effect


func _oeb5d0d9c() -> bool:

	if not Modules._o8fc0f70e:
		return false

	return not _oad359c04()








func _obbc1a89d() -> bool:
	if Modules._o8fc0f70e:
		return false

	var game: GameBase = get_tree().current_scene as GameBase

	return game != null and game.player != null and game.player.movement_mode == Modules.MovementMode.Free







func _o7f88ab01() -> bool:
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or game.fishing_cast == null:
		return false

	return game.fishing_cast.aiming or game.fishing_cast._o91133e04(get_global_mouse_position())







func _o81abffc3() -> bool:
	return StateHub.vehicle._o77d30a25(Modules.INSTANCE)


func _ob68735cf() -> bool:
	return is_npc() and key == InteractionHandler._oa5c798a8



func is_interactable() -> bool:

	if is_player() and not Modules.PVP:
		return false

	return not is_item()


func _o5344236c() -> bool:
	return is_mob() or is_player() or _o1dc65a33() or _o24c482ab() or is_item()



func get_footprint() -> Rect2i:
	return Rect2i(MapParser._o459270e2(Vector2i(position)), Vector2i.ONE)


func _off32b64d() -> bool:
	return get_footprint().size != Vector2i.ONE




func _of57b9172() -> Rect2:
	var size: Vector2 = Vector2(get_footprint().size * MapParser.tile_size)

	return Rect2(Vector2( - MapParser._o9a6d76b2, MapParser._o9a6d76b2 - size.y), size)



func _o167349af() -> Vector2:
	var footprint: Rect2i = get_footprint()

	return Vector2(footprint.size.x - 1, 1 - footprint.size.y) * MapParser._o9a6d76b2








func _o1d155c13() -> Array[Vector2i]:
	return []










func _o97095027(sprite: Sprite2D) -> Array[Vector2i]:
	if sprite == null or sprite.texture == null:
		return []


	var rect: Rect2 = sprite.get_rect()

	var start: Vector2i = MapParser._o459270e2(Vector2i((sprite.global_transform * rect.position).round()))
	var end: Vector2i = MapParser._o459270e2(Vector2i((sprite.global_transform * rect.end).round()))

	var cells: Array[Vector2i] = []

	for x in range(mini(start.x, end.x), maxi(start.x, end.x) + 1):
		for y in range(mini(start.y, end.y), maxi(start.y, end.y) + 1):
			cells.append(Vector2i(x, y))

	return cells


func _o70ed819d() -> EntityInfo:
	return entity_info


func _o240e27d0(splat_type: String, sub_type: int, amount: int) -> Hitsplat:
	var hitsplat = Utils._o83e8f56b().instantiate() as Hitsplat

	hitsplat._o7c49cc02 = str(amount) if splat_type == "damage" else "+" + str(amount)
	hitsplat.type = splat_type
	hitsplat.sub_type = sub_type
	hitsplat._o67cc17a5 = splat_type != "damage"

	if (splat_type == "experience" or splat_type == "healing") and amount < 0:
		hitsplat._o7c49cc02 = str(amount)

	hitsplat.position = Vector2(0, -20)

	return hitsplat


func _o4dc1c826(_splat_type: String, _sub_type: int, _amount: int, _skills = [], _is_aoe: bool = false) -> void :
	pass


func _oab4c2258(hitsplat: Hitsplat, skills: Array) -> void :
	for skill in skills:
		hitsplat.add_icon(skill)






func handle_input_event(viewport: Node, event: InputEvent, _shape_idx: int) -> void :
	if dead:
		return

	if event.is_echo() or instance == Modules.INSTANCE:
		return

	if not event is InputEventMouseButton:
		return

	if event.button_index != MOUSE_BUTTON_LEFT and event.button_index != MOUSE_BUTTON_RIGHT:
		return


	if Modules._o071b90d0:
		return


	if event.button_index == MOUSE_BUTTON_LEFT and _o7f88ab01():
		return






	if event.button_index == MOUSE_BUTTON_LEFT and _o81abffc3() and not _ob68735cf() and not Modules._o8fc0f70e:
		return




	if event.button_index == MOUSE_BUTTON_LEFT and _of6648fe9() and not Modules._o8fc0f70e:
		return

	if EntityInputRouter.active:
		EntityInputRouter.active._oc0979064(self, viewport, event)
