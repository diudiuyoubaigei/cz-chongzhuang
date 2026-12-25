class_name Decoration

extends Entity










@onready var base_sprite: Sprite2D = $"Base Sprite"
@onready var outline: Sprite2D = $"Outline"


@onready var display_sprite: Sprite2D = $"Display Item"



@onready var sleeper_layer: Node2D = $"Sleepers"


@onready var interaction_area: Area2D = $"Interaction Area"


@onready var collision: CollisionShape2D = $"Interaction Area/Collision"






var flipped: bool = false
var _o591d824b: bool = false


var _o23e77e64: int = 0


var decoration_key: String = ""


var description: Array[String] = []


var tile_width: int = 1
var _o44aa9df8: int = 1


var has_collision: bool = false


var display_key: String = ""



var placed_by: String = ""


var occupied_tiles: Array[Vector2i] = []


var animation: AnimationPlayer


var _oe639dec7: bool = false


var sleepers: Dictionary = {}



var portal_destination: String = ""
var portal_name: String = ""


var _o2f3f52b7: Tween



static var departures: Dictionary = {}






const _oabe13c5e: String = "sleeper"
const _o4757b337: String = "sleeper_z"



const _o7f761fc5: String = "nightcaps/"
const _o24fc1443: String = "_right"


const _o6467bf6e: String = "sweetheart"


const _od6513bb6: int = 1
const _o44a0f89d: int = 2



const _o5d5e5e5e: Vector2 = Vector2(12, 23)


const _o52522ec0: float = 0.25



const _o44d626c1: float = 0.3
const _ode385f9c: float = 0.65


const _oa839fe25: float = 6.0
const _ob8d9232d: float = 4.0


const _o35ff2659: float = 0.1


const _of4341fd0: float = 160.0


const _of0fa3c8e: int = 1000








func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	var definition: Dictionary = Utils._oc4d05beb(info.key)

	key = info.key
	flipped = info.get("flipped", false)
	_o23e77e64 = info.get("rotation", 0)
	placed_by = info.get("placed_by", "")
	display_name = Utils._o2d088361(info.key)
	portal_destination = info.get("portal_destination", "")
	portal_name = info.get("portal_name", "")
	_o591d824b = definition.get("bottomLayer", false)
	has_collision = definition.get("collision", false)

	var dimensions: Vector2i = _o00da939a(definition)

	_o5c03d502(dimensions.x, dimensions.y)

	set_sprite("decoration", info.key)

	if not info.get("display_key", "").is_empty():
		set_display_item(info.display_key)

	_o9c700a79()
	_o8af3df4d()
	_o094b5ca0()





func _o8af3df4d() -> void :

	static_collision_active = has_collision and sleepers.is_empty()

	if static_collision_shape != null:
		static_collision_shape.shape.size = Vector2(tile_width * MapParser.tile_size, MapParser.tile_size)
		static_collision_shape.position.x = (tile_width - 1) * MapParser._o9a6d76b2

	_o0d2ce2fb()



func _o094b5ca0(_offset: int = 0) -> void :

	if entity_info == null or base_sprite == null or base_sprite.texture == null:
		return

	if portal_name.is_empty():
		entity_info.hide()
		return


	var rise: float = base_sprite.texture.get_height() / 2.0 - base_sprite.offset.y - MapParser._o9a6d76b2

	entity_info.position = Vector2(entity_info._o22468d68 + base_sprite.offset.x, entity_info._o23468efb - rise)
	entity_info.set_display_name(portal_name)
	entity_info.show()


func _o27655055() -> bool:
	return str(Utils._oc4d05beb(key).get("action", "")) == "portal"





func _o73b7a1c1(destination: String, new_name: String) -> void :
	portal_destination = destination
	portal_name = new_name

	_o094b5ca0()


func _o11645a9c() -> String:
	if not portal_name.is_empty():
		return portal_name

	return portal_destination if not portal_destination.is_empty() else display_name





func _oc3b0d926(action: String) -> String:
	if action == Modules._oa5ebe96e.Travel:
		return _o11645a9c()

	return portal_name if not portal_name.is_empty() else display_name



func set_sprite(_sprite_type: String, sprite_key: String, _sprite_info = null) -> void :
	decoration_key = sprite_key
	key = sprite_key

	var resolved_key: String = _o0199a9c3(sprite_key)

	var decoration_texture: Texture = Resources._o7fa4534d(resolved_key)

	if decoration_texture != null and decoration_texture != Resources.Items.get("undefined", null):
		base_sprite.texture = decoration_texture
	else:

		var suffix: String = _o5fdb6297()
		var suffixed_key: String = sprite_key + "_" + suffix

		decoration_texture = Resources._o7fa4534d(suffixed_key)

		if decoration_texture != null and decoration_texture != Resources.Items.get("undefined", null):
			base_sprite.texture = decoration_texture
		else:
			var sprite_path: String = "res://images/sprites/decorations/" + suffixed_key + ".png"

			if ResourceLoader.exists(sprite_path):
				base_sprite.texture = load(sprite_path)

	outline.texture = base_sprite.texture


	var expected_width: int = tile_width * MapParser.tile_size
	var texture_width: int = base_sprite.texture.get_width()


	var horizontal_frames: int = 1

	if texture_width > expected_width and expected_width > 0:
		horizontal_frames = texture_width / expected_width

	base_sprite.hframes = horizontal_frames
	outline.hframes = horizontal_frames


	if horizontal_frames > 1:
		animation = Utils._o86f9418a("Base Sprite", horizontal_frames)
		add_child(animation)
		animation.play("idle")


	var frame_width: int = texture_width / horizontal_frames
	var tiles_width: int = frame_width / MapParser.tile_size
	var tiles_height: int = base_sprite.texture.get_height() / MapParser.tile_size


	base_sprite.offset.x = (tiles_width - 1) * MapParser._o9a6d76b2
	base_sprite.offset.y = - (tiles_height - 1) * MapParser._o9a6d76b2
	outline.offset.x = base_sprite.offset.x
	outline.offset.y = base_sprite.offset.y

	interaction_area.position.x = base_sprite.offset.x
	interaction_area.position.y = base_sprite.offset.y


	collision.shape.size = Vector2(frame_width, base_sprite.texture.get_height())

	if _o591d824b:
		base_sprite.z_index = 1

	_o7bc29a0b()



func _o7bc29a0b() -> void :
	if base_sprite:
		var final_flip: bool = Utils._o255d8f83(_o23e77e64, flipped)
		base_sprite.flip_h = final_flip
		outline.flip_h = final_flip


	if display_sprite and display_sprite.visible:
		display_sprite.position = get_art_point("displayOffset")


	if sleeper_layer and sleeper_layer.visible:
		refresh_sleepers()


func set_flipped(is_flipped: bool) -> void :
	flipped = is_flipped
	_o7bc29a0b()


func _o83101c70() -> void :
	set_flipped( not flipped)


func _o0199a9c3(base_key: String) -> String:
	var definition: Dictionary = Utils._oc4d05beb(base_key)

	if not "rotations" in definition:
		return base_key

	var suffix: String = _o5fdb6297()
	var rotation_entry: Dictionary = definition.rotations.get(suffix, {})


	if "sprite" in rotation_entry and not rotation_entry.sprite.is_empty():
		return rotation_entry.sprite

	return base_key + "_" + suffix


func _o5fdb6297() -> String:
	match _o23e77e64:
		90, 270:
			return "right"
		180:
			return "up"
		_:
			return "down"


func show_outline() -> void :
	outline.show()


func hide_outline() -> void :
	outline.hide()


func _o679fa4e9() -> bool:
	return type == Modules.EntityType.Decoration and not decoration_key.is_empty()




func _o3f0519de(builder: String) -> bool:
	return not placed_by.is_empty() and placed_by == builder



func _oeb3277f4() -> bool:
	var definition: Dictionary = Utils._oc4d05beb(key)


	if int(definition.get("containerSize", 0)) > 0:
		return true

	return not str(definition.get("action", "")).is_empty()


func _oa16eb7ea() -> String:

	if Modules._o5e6ea8bc:
		return "crafting"


	if str(Utils._oc4d05beb(key).get("action", "")) == "tablets":
		return "tablets"

	return "talk"


func _o5c03d502(width: int, height: int) -> void :
	tile_width = width
	_o44aa9df8 = height





func _o00da939a(definition: Dictionary) -> Vector2i:
	var width: int = definition.get("width", 1)
	var height: int = definition.get("height", 1)

	if "rotations" in definition:
		var rotation_entry: Dictionary = definition.rotations.get(_o5fdb6297(), {})

		width = rotation_entry.get("width", width)
		height = rotation_entry.get("height", height)

	return Vector2i(width, height)



func get_footprint() -> Rect2i:
	var anchor: Vector2i = super.get_footprint().position
	var width: int = maxi(tile_width, 1)
	var height: int = maxi(_o44aa9df8, 1)

	return Rect2i(anchor.x, anchor.y - (height - 1), width, height)


func set_display_item(item_key: String) -> void :
	display_key = item_key

	if item_key.is_empty():
		display_sprite.visible = false
		return

	var texture: Texture = Resources.get_item_icon(item_key)

	if texture == null or texture == Resources.Items.get("undefined", null):
		display_sprite.visible = false
		return

	display_sprite.texture = texture
	display_sprite.position = get_art_point("displayOffset")
	display_sprite.visible = true






func get_art_point(field: String) -> Vector2:
	return _o8f38c33c(_o56792e73(field, {}))




func _o31a3eb27(pillow: int) -> Vector2:
	return _o8f38c33c(_o7b55142a(pillow))




func _o8f38c33c(art_offset: Dictionary) -> Vector2:
	var shift: Vector2 = Vector2(float(art_offset.get("x", 0)), float(art_offset.get("y", 0)))

	if base_sprite.flip_h:
		shift.x = - shift.x

	return base_sprite.offset + shift






func _o56792e73(field: String, fallback: Variant) -> Variant:
	var definition: Dictionary = Utils._oc4d05beb(key)
	var rotation_entry: Dictionary = definition.get("rotations", {}).get(_o5fdb6297(), {})

	return rotation_entry.get(field, definition.get(field, fallback))





func _o7b55142a(pillow: int) -> Dictionary:
	var pillows: Array = _o56792e73("restOffsets", [])

	return pillows[pillow] if pillow < pillows.size() else {}


func _o0ecd3c96() -> int:
	return maxi(_o56792e73("restOffsets", []).size(), 1)


func _o596eb7b6() -> bool:
	return Utils._oc4d05beb(key).get("action", "") == "rest"




func _o172595da(sleeper: Character) -> void :
	sleepers[sleeper.instance] = sleeper
	refresh_sleepers()




func _of6eebf5d(sleeper: String) -> void :
	sleepers.erase(sleeper)
	refresh_sleepers()




func refresh_sleepers() -> void :
	for layer in sleeper_layer.get_children():
		sleeper_layer.remove_child(layer)
		layer.queue_free()

	sleeper_layer.visible = not sleepers.is_empty()

	_o8af3df4d()

	var order: Array = _of6ae9dca()

	order.sort_custom( func(a: Character, b: Character) -> bool: return _o31a3eb27(_oc282c552(a)).y < _o31a3eb27(_oc282c552(b)).y)

	for sleeper in order:
		var pillow: int = _oc282c552(sleeper)
		var cap_flipped: bool = bool(_o7b55142a(pillow).get("capFlipped", false))

		add_layer(_oabe13c5e, _o31a3eb27(pillow), false, 0)
		add_layer(_oae8326b5(sleeper._o226a8a1d(), _o5fdb6297() == "right"), _o31a3eb27(pillow), cap_flipped != base_sprite.flip_h, 0)

	if _o300be1e8():
		add_layer(_o6467bf6e, get_art_point("sweetheartOffset"), false, _od6513bb6)

	for sleeper in order:
		add_layer(_o4757b337, _o31a3eb27(_oc282c552(sleeper)), false, _o44a0f89d)








func add_layer(texture_key: String, point: Vector2, mirrored: bool, layer: int) -> void :
	var texture: Texture = Resources._o0ffa3c53(texture_key)

	if texture == null:
		return

	var size: int = texture.get_height()
	var frames: int = maxi(texture.get_width() / size, 1)
	var sprite: Sprite2D = Sprite2D.new()

	sprite.texture = texture
	sprite.hframes = frames
	sprite.offset = Vector2(size, size) / 2.0 - _o5d5e5e5e
	sprite.position = point
	sprite.flip_h = mirrored
	sprite.z_index = layer

	var strip: AnimationPlayer = Utils._o5610db73(".", frames, _o52522ec0, frames * _o52522ec0)

	sprite.add_child(strip)
	sleeper_layer.add_child(sprite)
	strip.play("effect")






static func _oae8326b5(nightcap: String, facing_right: bool) -> String:
	var strip: String = _o7f761fc5 + nightcap

	if facing_right and (strip + _o24fc1443) in Resources._o5b851ce3:
		return strip + _o24fc1443

	return strip


func _of6ae9dca() -> Array:
	return sleepers.values().filter( func(sleeper: Character) -> bool: return is_instance_valid(sleeper))




func _oc282c552(sleeper: Character) -> int:
	return clampi(sleeper.pillow, 0, _o0ecd3c96() - 1)


func _o300be1e8() -> bool:
	var pair: Array = _of6ae9dca()

	return pair.size() == 2 and pair.all( func(sleeper: Character) -> bool: return sleeper.has_status_effect(Modules.Effects.Sweethearts))


func spawn() -> void :
	super.spawn()

	land()





func land() -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null or not game.interface.housing.is_inside_house:
		return

	if not game.build_controller.reveal_layer._o2440669d(_o4e0f22db()):
		return

	var departure: Dictionary = _oe81b4dc6()
	var glide: Vector2 = departure.position - position if not departure.is_empty() else Vector2.ZERO

	_o2f3f52b7 = create_tween()
	_o2f3f52b7.tween_method(_o53977297.bind(glide, not departure.is_empty()), 0.0, 1.0, _o44d626c1)
	_o2f3f52b7.tween_callback(pose.bind(Vector2.ZERO, Vector2.ONE))



func _oe81b4dc6() -> Dictionary:
	var departure: Dictionary = departures.get(key, {})

	departures.erase(key)

	if departure.is_empty() or Time.get_ticks_msec() - int(departure.at) > _of0fa3c8e:
		return {}

	return departure if Vector2(departure.position).distance_to(position) <= _of4341fd0 else {}







func _o53977297(progress: float, glide: Vector2, moved: bool) -> void :
	var air: float = minf(progress / _ode385f9c, 1.0)
	var floor_share: float = maxf(progress - _ode385f9c, 0.0) / (1.0 - _ode385f9c)
	var height: float = _ob8d9232d * sin(PI * air) if moved else _oa839fe25 * (1.0 - air * air)
	var squash: float = _o35ff2659 * sin(PI * floor_share)
	var shift: Vector2 = glide * (1.0 - ease(air, -2.0)) + Vector2.UP * height

	pose(shift, Vector2(1.0 + squash, 1.0 - squash))





func pose(shift: Vector2, squash: Vector2) -> void :
	var pivot: Vector2 = Vector2(base_sprite.offset.x, MapParser._o9a6d76b2)
	var rests: Dictionary = {
		base_sprite: Vector2.ZERO, 
		outline: Vector2.ZERO, 
		display_sprite: get_art_point("displayOffset"), 
		sleeper_layer: Vector2.ZERO
	}

	for sprite in rests:
		sprite.position = pivot + (rests[sprite] - pivot) * squash + shift
		sprite.scale = squash


func _o4e0f22db() -> Rect2:
	var size: Vector2 = Vector2(base_sprite.texture.get_width() / base_sprite.hframes, base_sprite.texture.get_height()) if base_sprite.texture else Vector2.ONE * MapParser.tile_size

	return Rect2(global_position + base_sprite.offset - size * 0.5, size)


func _o9c700a79() -> void :
	occupied_tiles.clear()

	for dx in range(tile_width):
		occupied_tiles.append(Vector2i(grid_position.x + dx, grid_position.y))


func _o1c05abcd() -> Array[Vector2i]:
	return occupied_tiles








func _o1d155c13() -> Array[Vector2i]:
	if _o591d824b:
		return []

	return _o97095027(base_sprite)


func handle_mouse_entered(_shape_idx: int) -> void :
	if Modules._o8fc0f70e:
		return

	var cursor_type: String = _oa16eb7ea()

	Cursor.update(cursor_type, instance, display_name)
	Cursor._o32cb5c09(cursor_type, instance, display_name)

	outline.show()


func handle_mouse_exited(_shape_idx: int) -> void :
	if Modules._o8fc0f70e:
		return

	Cursor.update()
	Cursor.mouse_left(instance)

	outline.hide()


func handle_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void :
	super.handle_input_event(viewport, event, shape_idx)


func _exit_tree() -> void :
	departures[key] = {"position": position, "at": Time.get_ticks_msec()}
