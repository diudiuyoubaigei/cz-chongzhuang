class_name EffectEntity

extends Entity








@onready var base_sprite: Sprite2D = $"Base Sprite"






var animation: AnimationPlayer


var pressure: bool = false


var _o26e3de79: float = 0.0



var back_sprite: Sprite2D
var layered: bool = false






const _o0a0d953d: int = 1


const _o4c9b0b5b: String = "_back"



const _o9311f89f: int = 2
const _od82c7373: int = 4








func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	pressure = info.get("pressure", false)

	var definition: Dictionary = Utils._o3fc11ae8(info.key)

	var loop: bool = not definition.get("oneTime", false)
	var animation_name: String = definition.get("animation", "")
	var frame_duration: float = info.frame_duration if info.frame_duration > 0 else definition.get("frameDuration", 0.15)


	set_sprite("effectentity", definition.get("sprite", info.key), animation_name, frame_duration, loop, 
		info.get("grow_duration", 0.0), info.get("dissolve_duration", 0.0), info.get("total_duration", 0.0))

	base_sprite.scale = _o96e68803(definition)





	base_sprite.flip_h = info.get("flip_horizontal", false)
	base_sprite.flip_v = info.get("flip_vertical", false)

	_o484c0ac5(definition.get("layered", false), definition.get("sprite", info.key))


	if pressure and "spike_state" in info:
		set_frame(info.spike_state)
		return

	_of55c5fa1(info.get("spawn_time", 0), loop)












func _o96e68803(definition: Dictionary) -> Vector2:
	var tiles: float = float(definition.get("size", 0.0))

	if tiles <= 0.0 or base_sprite.texture == null:
		return Vector2.ONE

	var frame: Vector2 = base_sprite.texture.get_size() / Vector2(maxi(base_sprite.hframes, 1), maxi(base_sprite.vframes, 1))

	if frame.x <= 0.0 or frame.y <= 0.0:
		return Vector2.ONE

	return Vector2(tiles, tiles) * MapParser.tile_size / frame
















func _of55c5fa1(spawn_time: int, loop: bool) -> void :
	if animation == null:
		return

	var elapsed: float = 0.0

	if spawn_time > 0 and Modules._oa0f5cfbb != -1:
		elapsed = Time.get_ticks_msec() / 1000.0 - Network._o8b3f8ebb(spawn_time)


	if elapsed > 0.0:
		animation.seek(elapsed, true)

	if loop:
		return

	if elapsed >= _o26e3de79:
		base_sprite.hide()
		return

	animation.animation_finished.connect( func(_name: StringName): base_sprite.hide(), CONNECT_ONE_SHOT)







func _o484c0ac5(is_layered: bool, sprite_key: String) -> void :
	layered = is_layered


	if not layered:
		sync_back()

		return


	if back_sprite == null:
		back_sprite = Sprite2D.new()
		back_sprite.name = "Back Sprite"

		add_child(back_sprite)

		base_sprite.frame_changed.connect(sync_back)
		base_sprite.visibility_changed.connect(sync_back)

	back_sprite.texture = _o88b09eed("effectentity", sprite_key + _o4c9b0b5b)
	back_sprite.z_index = _o9311f89f
	base_sprite.z_index = _od82c7373

	sync_back()


func sync_back() -> void :
	if back_sprite == null:
		return

	back_sprite.hframes = base_sprite.hframes
	back_sprite.vframes = base_sprite.vframes
	back_sprite.frame = base_sprite.frame
	back_sprite.position = base_sprite.position
	back_sprite.offset = base_sprite.offset
	back_sprite.scale = base_sprite.scale
	back_sprite.flip_h = base_sprite.flip_h
	back_sprite.flip_v = base_sprite.flip_v
	back_sprite.visible = layered and base_sprite.visible and back_sprite.texture != null





static func _o88b09eed(sprite_type: String, sprite_key: String) -> Texture:
	var effect_texture: Texture = Resources._o73b4469c(sprite_key)

	if effect_texture != null:
		return effect_texture

	var sprite_path: String = "res://images/sprites/" + sprite_type + "/" + sprite_key + ".png"

	return load(sprite_path) as Texture if ResourceLoader.exists(sprite_path) else null



func set_sprite(sprite_type: String, sprite_key: String, animation_override: String = "", duration_per_frame: float = 0.15, loop: bool = true, 
		grow: float = 0.0, dissolve: float = 0.0, total: float = 0.0) -> void :
	var effect_texture: Texture = _o88b09eed(sprite_type, sprite_key)

	if effect_texture != null:
		base_sprite.texture = effect_texture

	var sprite_info = Utils._oeca0ba78(sprite_type, animation_override)

	base_sprite.hframes = sprite_info.horizontal_frames
	base_sprite.vframes = sprite_info.vertical_frames if "vertical_frames" in sprite_info else 1

	var frames = base_sprite.hframes * base_sprite.vframes







	var total_duration = frames * duration_per_frame



	var phased: bool = grow > 0.0 or dissolve > 0.0
	var animation_player: AnimationPlayer

	if phased:
		total_duration = total



		var counts: Array = sprite_info.get("phase_frames", [base_sprite.hframes, base_sprite.hframes, base_sprite.hframes])

		animation_player = Utils._o5e59b483("Base Sprite", base_sprite.hframes, counts, 
			[grow, max(total - grow - dissolve, 0.0), dissolve], duration_per_frame, "effect", 
			sprite_info.get("hold_once", false))
	else:
		animation_player = Utils._o5610db73("Base Sprite", frames, duration_per_frame, total_duration, loop)

	_o26e3de79 = total_duration

	if "offset_x" in sprite_info:
		base_sprite.offset.x = sprite_info.offset_x


	base_sprite.z_index = sprite_info.get("z_index", _o0a0d953d)







	var sort_offset: float = float(sprite_info.get("sort_offset_y", 0.0))

	base_sprite.position.y = sort_offset
	base_sprite.offset.y = float(sprite_info.get("offset_y", 0.0)) - sort_offset

	add_child(animation_player)

	animation = animation_player


	if not pressure:
		animation.play("effect")


func set_frame(frame: int) -> void :
	if animation and animation.is_playing():
		animation.stop()

	base_sprite.frame = frame
