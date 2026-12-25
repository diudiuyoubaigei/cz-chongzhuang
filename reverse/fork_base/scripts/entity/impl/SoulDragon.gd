class_name SoulDragon

extends BossMob














const _od3cf9377: float = 6.0



const _odda7e1da: float = 1.5






func _ready() -> void :

	projectile_spawn_offset = Vector2(0, -12)

	super._ready()


func _o66642375(action: Modules.Actions) -> void :
	match action:
		Modules.Actions.Summon:
			animation.base_sprite.flip_h = false
			animation.play("spawn")

		Modules.Actions.Idle:
			animation.base_sprite.flip_h = false
			animation.play("idle")

		Modules.Actions.Telegraph:
			animation.play("angry_snort")

		Modules.Actions.Attack:
			animation.play("fire_breath")

		Modules.Actions.AttackBow:
			animation.play("center_slam")

		Modules.Actions.Activate:
			play_attack_slam(false)

		Modules.Actions.ActivateMirror:
			play_attack_slam(true)

		Modules.Actions.Ready:
			animation.play("fist_slam")

		Modules.Actions.Death:
			animation.base_sprite.flip_h = false
			animation.play("death")




func play_attack_slam(slam_left: bool) -> void :
	animation.base_sprite.flip_h = slam_left
	animation.play("attack_slam")



	var shake_direction: Vector2 = Vector2.LEFT if slam_left else Vector2.RIGHT
	get_tree().create_timer(_odda7e1da).timeout.connect(
		_ob31b3287.bind(shake_direction), CONNECT_ONE_SHOT)



func handle_animation_finished(animation_name: String) -> void :
	if animation_name == "death":
		queue_free()
		return

	animation.base_sprite.flip_h = false
	animation.play("idle")


func _ob31b3287(shake_direction: Vector2) -> void :
	var camera: Camera2D = get_viewport().get_camera_2d()
	if camera == null:
		return

	HitEffects._od791a5f1(camera, _od3cf9377, shake_direction)
