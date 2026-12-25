class_name OgreLord

extends BossMob



















const _o76931d5a: String = "attack_slash"






func _ready() -> void :

	action_clips = {
		Modules.Actions.Telegraph: "attack_slam", 
		Modules.Actions.Summon: "attack_chain"
	}

	super._ready()







func _o66642375(action: Modules.Actions) -> void :
	if dead:
		return

	match action:
		Modules.Actions.Activate:
			play_slash(false)

		Modules.Actions.ActivateMirror:
			play_slash(true)

		Modules.Actions.Idle:
			animation.base_sprite.flip_h = false
			animation.play("idle")

		Modules.Actions.Death:


			animation.base_sprite.flip_h = false
			animation.play("death")

		_:



			if action_clips.has(action):
				animation.base_sprite.flip_h = false

			super._o66642375(action)



func play_slash(mirrored: bool) -> void :
	animation.base_sprite.flip_h = mirrored

	animation.play(_o76931d5a)


func handle_animation_finished(animation_name: String) -> void :
	if animation_name != "death":
		animation.base_sprite.flip_h = false

	super.handle_animation_finished(animation_name)
