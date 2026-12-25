class_name ResourceEntity

extends Entity


















static var _o0a9ea566: Dictionary = {}



static var particle_colour_cache: Dictionary = {}





static var sway_enabled: bool = true
static var _o4c40f2e0: float = 0.0


var depleted: bool = false


var shaking: bool = false


var hovering: bool = false


var current_angle_index: int = 0


var angle_indexes: Array[float] = [1, 2, 3, 4, 5, 4, 3, 2, 1, 0, -1, -2, -3, -4, -5, -4, -3, -2, -1, 0]


var _o391b1140: float = 0


var _o62ca5e12: float = 0.005


var player_position: Vector2i = Vector2i.ZERO



var shadow_caster: ShadowCaster = ShadowCaster.new()


var _o50048166: bool = false



var _o3413f795: bool = false


var _o2afdc132: bool = true


var _o531870e6: String = ""






const _o50c9e012: float = PI / 180



const _o634b530b: float = 0.002






static func _oafd1065c() -> void :
	sway_enabled = Modules.GameSettings.trees_sway
	_o4c40f2e0 = Time.get_ticks_msec() / 1000.0





func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	var definition: Dictionary = Utils._o8053ff6d(info.key)

	key = info.key
	display_name = definition.get("name", "")
	name = display_name + ";" + info.instance
	_o2afdc132 = definition.get("particles", true)
	_o531870e6 = definition.get("particleColour", "")



	static_collision_active = info.get("colliding", true)



func apply_resource_state(info: Dictionary) -> void :
	if info.get("state", Modules.ResourceState.Default) == Modules.ResourceState.Depleted:
		deplete()


func shake() -> void :

	if key.begins_with("sleigh"):
		return

	if shaking or depleted:
		return

	current_angle_index = 0
	shaking = true

	hide_outline()
	_o6dbddd70()


func _o6dbddd70() -> void :
	if not Modules.GameSettings.particles or not _o2afdc132:
		return

	Utils._oba56cef8(self, {
		"position": get_particle_offset(), 
		"color": get_particle_color(), 
		"z_index": 4
	})


func deplete(_var1: bool = false) -> void :
	pass


func is_interactable() -> bool:
	return not depleted





func _odea3c5a8(target_sprite: Sprite2D) -> Color:
	if not target_sprite or not target_sprite.texture:
		return Color(0.6, 0.6, 0.6)

	var cache_key: Array = [target_sprite.texture.get_rid(), target_sprite.hframes, target_sprite.vframes]

	if particle_colour_cache.has(cache_key):
		return particle_colour_cache[cache_key]

	var image: Image = target_sprite.texture.get_image()

	if not image:
		return Color(0.6, 0.6, 0.6)

	var frame_width: int = image.get_width() / max(target_sprite.hframes, 1)
	var frame_height: int = image.get_height() / max(target_sprite.vframes, 1)


	var pixels: Array[Color] = []

	for x in range(0, frame_width, 2):
		for y in range(0, frame_height, 2):
			var pixel: Color = image.get_pixel(x, y)

			if pixel.a < 0.5 or pixel.v < 0.15:
				continue

			pixels.append(pixel)


	if pixels.is_empty():
		particle_colour_cache[cache_key] = Color(0.6, 0.6, 0.6)

		return particle_colour_cache[cache_key]


	pixels.sort_custom( func(a: Color, b: Color): return a.s > b.s)


	var top_count: int = max(pixels.size() / 4, 1)
	var total_r: float = 0.0
	var total_g: float = 0.0
	var total_b: float = 0.0

	for i in range(top_count):
		total_r += pixels[i].r
		total_g += pixels[i].g
		total_b += pixels[i].b

	var result: Color = Color(total_r / top_count, total_g / top_count, total_b / top_count)


	result.v = clampf(result.v * 1.3, 0.5, 1.0)

	particle_colour_cache[cache_key] = result

	return result


func _oe04ac4d3() -> Sprite2D:
	return null


func get_particle_offset() -> Vector2:
	return Vector2.ZERO



func get_particle_color() -> Color:
	if _o531870e6 != "":
		return Color.html(_o531870e6)

	return _odea3c5a8(_oe04ac4d3())







func _o9abd544d(texture: Texture2D, vframes: int, frame_row: int) -> float:
	var frame_height_uv: float = 1.0 / vframes
	var fallback: float = frame_height_uv * (frame_row + 0.5)

	if not texture:
		return fallback

	var cache_key: Array = ["lower", texture.get_rid(), vframes, frame_row]

	if _o0a9ea566.has(cache_key):
		return _o0a9ea566[cache_key]

	var image: Image = texture.get_image()

	if not image:
		return fallback

	var tex_height: int = image.get_height()
	var frame_h: int = tex_height / vframes
	var y_start: int = frame_row * frame_h
	var result: float = fallback

	for y in range(y_start + frame_h - 1, y_start - 1, -1):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a > 0.1:
				result = float(y + 1) / float(tex_height)


				_o0a9ea566[cache_key] = result

				return result



	_o0a9ea566[cache_key] = result

	return result







func _o50bdc514(texture: Texture2D, vframes: int, frame_row: int) -> float:
	var frame_height_uv: float = 1.0 / vframes
	var fallback: float = frame_height_uv * (frame_row + 0.5)

	if not texture:
		return fallback

	var cache_key: Array = ["upper", texture.get_rid(), vframes, frame_row]

	if _o0a9ea566.has(cache_key):
		return _o0a9ea566[cache_key]

	var image: Image = texture.get_image()

	if not image:
		return fallback

	var tex_height: int = image.get_height()
	var frame_h: int = tex_height / vframes
	var y_start: int = frame_row * frame_h
	var result: float = fallback

	for y in range(y_start, y_start + frame_h):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a > 0.1:
				result = float(y) / float(tex_height)

				_o0a9ea566[cache_key] = result

				return result

	_o0a9ea566[cache_key] = result

	return result


func show_outline() -> void :
	pass


func hide_outline() -> void :
	pass





func _o90750592() -> Array[Sprite2D]:
	return []





func _o42ea4f76() -> bool:
	var sources: Array[Sprite2D] = _o90750592()

	if sources.is_empty() or sources[sources.size() - 1].texture == null:
		return false




	if not _o3413f795:

		shadow_caster._o6d817a64(sources[sources.size() - 1])

		_o3413f795 = true

	if _o50048166:
		return true

	for source in sources:
		var layer: Sprite2D = Sprite2D.new()

		layer.name = source.name + " Shadow"
		OmniaCompat.set_override_snap_2d_transforms(layer)
		layer.z_as_relative = false
		layer.z_index = 1

		add_child(layer)
		move_child(layer, 0)

		shadow_caster.add_layer(layer, source)

	_o50048166 = true

	return true


func destroy() -> void :
	shadow_caster._oed4c866e()


	_o3413f795 = false

	super.destroy()
