class_name ShadeMother

extends BossMob



















var current_idle_animation: String = "idle"



var _oed58fd13: bool = false






func _ready() -> void :

	projectile_spawn_offset = Vector2(0, -16)

	super._ready()

	_o9ec69481 = true



func spawn() -> void :
	super.spawn()

	_oed58fd13 = false


	if not activated:
		death(true)


	if interactable:
		enable_interaction()
		dead = false


func death(skip_animations: bool = false) -> void :
	super.death(skip_animations)


	if skip_animations:
		animation.play("DEAD")


	dead = false


func _o66642375(action: Modules.Actions) -> void :
	match action:
		Modules.Actions.Summon:
			activated = false
			interactable = true
			_oed58fd13 = false

			spawn()

		Modules.Actions.Death:
			enter_dormant()

		Modules.Actions.Ready:
			wake()
			animation.play("ready")

		Modules.Actions.Activate:
			wake()
			animation.play("activate")

		Modules.Actions.Telegraph:
			play_combat_clip("telegraph")

		Modules.Actions.Attack:
			play_combat_clip("attack_normal")

		Modules.Actions.AttackBow:
			play_combat_clip("attack_special")


func wake() -> void :
	activated = true
	_oed58fd13 = false

	enable_interaction()





func play_combat_clip(clip: String) -> void :

	if _oed58fd13:
		return


	if not activated:
		wake()

	animation.play(clip)



func enter_dormant() -> void :
	var was_awake: bool = activated

	activated = false
	interactable = false
	_oed58fd13 = true

	disable_interaction()


	if was_awake:
		animation.play("death")
		return

	(animation as ShadeMotherAnimation)._o758a9d5d()




func _o1ac1d2bd() -> bool:

	if interactable and not activated:
		return false

	return super._o1ac1d2bd()


func handle_animation_finished(animation_name: String) -> void :

	if not activated:
		return

	if animation_name == "death" or animation_name == "DEAD":
		return
	elif animation_name == "telegraph":
		current_idle_animation = "telegraph_loop"
	elif animation_name == "ready":
		current_idle_animation = "ready_loop"
	else:
		current_idle_animation = "idle"

	animation.play(current_idle_animation)
