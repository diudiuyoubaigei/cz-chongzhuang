class_name Chest

extends Entity








@onready var animation: AnimationPlayer = $"Base Animation"


@onready var base_sprite: Sprite2D = $"Base Sprite"


@onready var mask_sprite: Sprite2D = $"Mask Sprite"






var outline = preload("res://shaders/outline.tres")


var _o2bd229e8: Texture = preload("res://images/sprites/death.png")




static var death_animation: Animation = null


var blinking: bool = false


var _o2d095677: float = 0.0






const _o43a068f4: float = 0.2


const _oebacf866: float = 1.25
const _of21452b6: float = 0.068






func _ready() -> void :
	var animation_library = animation.get_animation_library("")

	if animation_library:
		animation_library.add_animation("death", _oaf2c9ada())



func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	display_name = "Chest"

	set_sprite("chests", info.key)

	if info.get("blinking", false):
		blink()


static func _oaf2c9ada() -> Animation:
	if death_animation != null:
		return death_animation

	death_animation = Animation.new()

	var track_index: int = death_animation.add_track(Animation.TYPE_VALUE)

	death_animation.track_set_path(track_index, "Base Sprite:frame")
	death_animation.length = _oebacf866

	for frame in range(CharacterAnimation.DEATH_FRAMES):
		death_animation.track_insert_key(track_index, frame * _of21452b6, frame)

	return death_animation



func _o1d155c13() -> Array[Vector2i]:
	return _o97095027(base_sprite)


func show_outline() -> void :
	base_sprite.material = outline


func hide_outline() -> void :
	base_sprite.material = null


func blink() -> void :
	blinking = true
	_o2d095677 = 0.0


func _o40a86db7() -> void :
	blinking = false

	base_sprite.visible = true
	mask_sprite.visible = true


func death() -> void :
	dead = true


	_o40a86db7()

	_o494a2d21()



func set_sprite(_sprite_type: String, sprite_key: String, _sprite_info = null) -> void :
	var object_texture: Texture = Resources._obb3a6450(sprite_key)

	if object_texture == null:
		object_texture = Resources._obb3a6450("chest")

	base_sprite.texture = object_texture
	mask_sprite.texture = base_sprite.texture


func _o494a2d21() -> void :
	base_sprite.texture = _o2bd229e8
	mask_sprite.texture = base_sprite.texture

	base_sprite.hframes = CharacterAnimation.DEATH_FRAMES
	base_sprite.vframes = 1
	mask_sprite.hframes = CharacterAnimation.DEATH_FRAMES
	mask_sprite.vframes = 1

	base_sprite.frame = 0
	mask_sprite.frame = 0

	base_sprite.offset = Vector2.ZERO
	mask_sprite.offset = Vector2.ZERO

	animation.play("death")


func handle_animation_finished(animation_name: String) -> void :
	if animation_name == "death":
		queue_free()


func handle_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void :
	super.handle_input_event(viewport, event, shape_idx)


func handle_mouse_entered() -> void :
	if Modules._o8fc0f70e:
		return

	Cursor.update("loot", instance, display_name)
	Cursor._o32cb5c09("loot", instance, display_name)

	show_outline()


func handle_mouse_exited() -> void :
	if Modules._o8fc0f70e:
		return

	Cursor.update()
	Cursor.mouse_left(instance)

	hide_outline()


func _process(delta: float) -> void :
	mask_sprite.frame = base_sprite.frame
	mask_sprite.offset.y = base_sprite.offset.y

	if not blinking:
		return

	_o2d095677 += delta

	if _o2d095677 < _o43a068f4:
		return

	_o2d095677 = 0.0

	base_sprite.visible = not base_sprite.visible
	mask_sprite.visible = base_sprite.visible
