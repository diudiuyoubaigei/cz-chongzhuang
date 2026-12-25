class_name MaskedSprite

extends Node2D

















var base_sprite: Sprite2D


var mask_sprite: Sprite2D


var sync_mode: SyncMode = SyncMode.TRANSFORM



var syncing: bool = false






const _o52946f7d: float = 0.25



const _o0d2ef0fd: int = 3
const _od71683b0: int = 5





enum SyncMode{

	TRANSFORM, 

	FLIP, 

	BOTH, 

	FRAME, 
}







func create() -> void :
	base_sprite = Sprite2D.new()
	mask_sprite = Sprite2D.new()

	base_sprite.name = "Base Sprite"
	mask_sprite.name = "Mask Sprite"

	add_child(base_sprite)
	add_child(mask_sprite)

	_o60dda295()

	syncing = true



func bind(_0: Sprite2D, _1: Sprite2D) -> void :
	base_sprite = _0
	mask_sprite = _1

	_o60dda295()

	syncing = true



func _o60dda295() -> void :
	base_sprite.z_index = _o0d2ef0fd
	base_sprite.y_sort_enabled = true

	mask_sprite.modulate.a = _o52946f7d
	mask_sprite.z_index = _od71683b0
	mask_sprite.y_sort_enabled = true



func set_texture(_2: Texture, _3: Texture = null) -> void :
	base_sprite.texture = _2
	mask_sprite.texture = _3 if _3 != null else _2


func set_frames(_4: int, _5: int) -> void :
	base_sprite.hframes = _4
	base_sprite.vframes = _5
	mask_sprite.hframes = _4
	mask_sprite.vframes = _5


func set_offset(_6: Vector2) -> void :
	base_sprite.offset = _6
	mask_sprite.offset = _6



func _process(_7: float) -> void :
	if not syncing:
		return

	mask_sprite.frame = base_sprite.frame

	if sync_mode == SyncMode.FLIP or sync_mode == SyncMode.BOTH:
		mask_sprite.flip_h = base_sprite.flip_h

	if sync_mode == SyncMode.TRANSFORM or sync_mode == SyncMode.BOTH:
		mask_sprite.transform.y = base_sprite.transform.y
