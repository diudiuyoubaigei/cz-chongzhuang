class_name Earthworm

extends Mob




























var burrowed: bool = false






const _od8d9751c: String = "attack_burrow"
const _o13960d19: String = "attack_unburrow"







func _o5344236c() -> bool:
	return false






func _o66642375(action: Modules.Actions) -> void :
	if dead:
		return

	match action:
		Modules.Actions.Telegraph:
			animation.play(_od8d9751c)

		Modules.Actions.Activate:
			surface()

		_:
			super._o66642375(action)







func surface() -> void :
	set_orientation(Orientation.Points.Right)

	animation.play(_o13960d19)

	burrowed = false

	set_on_field(true)








func handle_animation_finished(animation_name: String) -> void :
	if animation_name == _od8d9751c:
		burrowed = true

		set_on_field(false)

	super.handle_animation_finished(animation_name)



func death(skip_animation: bool = false) -> void :
	set_on_field(true)

	burrowed = false

	super.death(skip_animation)


func spawn() -> void :
	set_on_field(true)

	burrowed = false

	super.spawn()
