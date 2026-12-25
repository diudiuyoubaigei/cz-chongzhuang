class_name LeapingBoss

extends BossMob





















var leap_animation: LeapingBossAnimation






const _oabfd3473: String = "leap"
const _oe787a70e: String = "land"






func _ready() -> void :
	super._ready()

	leap_animation = animation as LeapingBossAnimation




func leap() -> void :
	leap_animation._oe20de3a5 = true

	animation.play(_oabfd3473)




func land() -> void :
	leap_animation._oe20de3a5 = true

	animation.play(_oe787a70e)

	set_on_field(true)



func cancel_leap() -> void :

	if leap_animation:
		leap_animation._oe20de3a5 = false

	set_on_field(true)



func _o66642375(action: Modules.Actions) -> void :
	if dead:
		return

	match action:
		Modules.Actions.Telegraph:
			leap()

		Modules.Actions.Activate:
			land()

		_:
			super._o66642375(action)



func handle_animation_finished(animation_name: String) -> void :
	if animation_name == _oabfd3473:
		set_on_field(false)
	elif animation_name == _oe787a70e:
		leap_animation._oe20de3a5 = false

	super.handle_animation_finished(animation_name)


func death(skip_animation: bool = false) -> void :
	cancel_leap()

	super.death(skip_animation)
