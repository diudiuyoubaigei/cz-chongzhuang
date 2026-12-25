class_name Projectile

extends Entity








@onready var base_sprite: Sprite2D = $"Base Sprite"


@onready var mask_sprite: Sprite2D = $"Mask Sprite"


@onready var animation: AnimationPlayer






var speed: float = 150


var target: Entity
var target_instance: String = ""
var target_position: Vector2 = Vector2.ZERO


var owner_instance: String = ""


var last_position: Vector2 = Vector2.ZERO






var resolved_target_position: Vector2 = Vector2.ZERO



var _o00683794: bool = false


var hit_type: Modules.Hits = Modules.Hits.Normal
var damage: int = 0
var combat_style: int = Modules.CombatStyle.Archery
var rotates: bool = true


var _o713cd4c5: bool = false
var trail_elapsed: float = 0.0


var projectile_style: String = ""


var lobbed: bool = false


var lob_distance: float = 0.0
var _oec246b77: float = 0.0



static var trail_ghosts: Array = []






const _obbdf5cdb: Array[String] = ["soulstrike"]

const _oe760d556: float = 0.05

const _o1ca9f6c9: float = 0.3







const _of92a36b0: int = 24



const _oa6b819ce: int = 0
const _o6d5285ac: int = 4


const _o105602d0: String = "_back"




const _of216625b: float = 3.0


const _o447d5a69: float = deg_to_rad(30)


const _oa8270209: String = "lob"



const _o148c73fb: float = 0.3
const _o9c86f1f4: float = 12.0
const _o4a9b8b96: float = 56.0






signal impact






func _od7cf929e() -> bool:
	return target != null or target_position != Vector2.ZERO


func _o6badeff4() -> bool:
	return target != null and not target.is_queued_for_deletion()


func _od05d54c2() -> Modules.Effects:
	match key:
		"boulder":
			return Modules.Effects.Boulder

		"poisonball":
			return Modules.Effects.PoisonBall

		"iceball":
			return Modules.Effects.IceBall

		"terror":
			return Modules.Effects.TerrorBurst

		"balloon1":
			return Modules.Effects.Balloon1

		"balloon2":
			return Modules.Effects.Balloon2

		"balloon3":
			return Modules.Effects.Balloon3

		"balloon4":
			return Modules.Effects.Balloon4

		"balloon5":
			return Modules.Effects.Balloon5

	match hit_type:
		Modules.Hits.Explosive:
			return Modules.Effects.FireBall

		_:
			return Modules.Effects.None



func get_target_position() -> Vector2:
	if target_position != Vector2.ZERO:
		return target_position

	if not target or target.is_queued_for_deletion():
		return last_position





	if last_position != Vector2.ZERO and target.position.distance_to(last_position) > _of216625b * MapParser.tile_size:
		target_position = last_position
		target = null

		return target_position

	last_position = target.position

	return last_position




func _oe7a50971(despawn_info: Dictionary) -> void :
	if "impact_x" in despawn_info:
		var impact_pos: Vector2 = MapParser._o66ae2dbe(Vector2i(despawn_info.impact_x, despawn_info.impact_y))


		var current_direction: Vector2 = position.direction_to(get_target_position())
		var redirect_direction: Vector2 = position.direction_to(impact_pos)

		if current_direction.angle_to(redirect_direction) > _o447d5a69:
			impact.emit()
			return

		target_position = impact_pos
		target = null

		if "hit_type" in despawn_info:
			hit_type = despawn_info.hit_type


func set_rotates(new_rotation: bool) -> void :
	rotates = new_rotation

	rotation = 0



func _o5ca9bd99() -> void :
	if not rotates:
		return


	if not _o00683794:
		resolved_target_position = get_target_position()
		_o00683794 = true

	rotation = position.angle_to_point(resolved_target_position) - PI / 2



func set_sprite(new_key: String, frames: int = 8, duration_per_frame: float = 0.125) -> void :
	var texture: Texture = Resources._o25c49788(new_key)

	if texture == null:
		return

	key = new_key



	_o713cd4c5 = new_key in _obbdf5cdb and not Modules.GameSettings.reduced_effects

	base_sprite.texture = texture
	mask_sprite.texture = base_sprite.texture

	base_sprite.hframes = frames
	mask_sprite.hframes = frames


	animation = Utils._o5610db73("Base Sprite", frames, duration_per_frame, duration_per_frame * frames, true, "travel")

	add_child(animation)

	animation.play("travel")






func _o5167307e(new_style: String) -> void :
	projectile_style = new_style


	if projectile_style == _oa8270209:
		lobbed = true
		return


	if not AbilitySheets._oca1cb63f.has(projectile_style) or not rotates:
		return

	var wake: Dictionary = AbilitySheets._oca1cb63f[projectile_style]

	_o9ccb3feb(wake.sheet + _o105602d0, wake, _oa6b819ce)
	_o9ccb3feb(wake.sheet, wake, _o6d5285ac)


	if "alpha" in wake:
		base_sprite.modulate.a = wake.alpha
		mask_sprite.modulate.a *= wake.alpha






func _o9ccb3feb(sheet_key: String, wake: Dictionary, layer: int) -> void :
	var texture: Texture = Resources._o0ffa3c53(sheet_key)

	if texture == null:
		return

	var strip: Sprite2D = Sprite2D.new()

	strip.name = sheet_key
	strip.texture = texture
	strip.hframes = wake.frames
	strip.z_index = layer


	OmniaCompat.set_override_snap_2d_transforms(strip)
	add_child(strip)

	var seconds: float = float(wake.ms) / 1000.0
	var player: AnimationPlayer = Utils._o5610db73(".", wake.frames, seconds, seconds * wake.frames, true, "wake")

	strip.add_child(player)

	player.play("wake")



func _o7e65553a() -> void :
	var parent: Node = get_parent()

	if parent == null:
		return




	for index in range(trail_ghosts.size() - 1, -1, -1):
		if not is_instance_valid(trail_ghosts[index]):
			trail_ghosts.remove_at(index)

	if trail_ghosts.size() >= _of92a36b0:
		return

	var ghost: = Sprite2D.new()
	ghost.texture = base_sprite.texture
	ghost.hframes = base_sprite.hframes
	ghost.frame = base_sprite.frame
	ghost.global_position = global_position
	ghost.rotation = rotation
	ghost.z_index = z_index - 1
	ghost.modulate = Color(1.0, 1.0, 1.0, 0.55)

	parent.add_child(ghost)

	trail_ghosts.append(ghost)

	var tween: Tween = ghost.create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, _o1ca9f6c9)
	tween.tween_callback(ghost.queue_free)



func update_lob_lift(current_target: Vector2) -> void :
	var progress: float = clampf(1.0 - position.distance_to(current_target) / lob_distance, 0.0, 1.0)


	var lift: Vector2 = Vector2(0, - _oec246b77 * 4.0 * progress * (1.0 - progress)).rotated( - rotation)

	base_sprite.position = lift
	mask_sprite.position = lift


func _physics_process(delta: float) -> void :
	var current_target: Vector2 = get_target_position()

	resolved_target_position = current_target
	_o00683794 = true


	if lobbed and lob_distance <= 0.0:
		lob_distance = maxf(position.distance_to(current_target), 1.0)
		_oec246b77 = clampf(lob_distance * _o148c73fb, _o9c86f1f4, _o4a9b8b96)

	position += position.direction_to(current_target) * speed * delta


	if lobbed:
		update_lob_lift(current_target)

	if _o713cd4c5:
		trail_elapsed += delta

		if trail_elapsed >= _oe760d556:
			trail_elapsed = 0.0
			_o7e65553a()

	if position.distance_to(current_target) < 10 or position.distance_to(current_target) > 512:
		if _o6badeff4():
			target._oe69c2c5c(_od05d54c2())

		impact.emit()


func _process(_delta: float) -> void :
	mask_sprite.frame = base_sprite.frame

	_o5ca9bd99()
