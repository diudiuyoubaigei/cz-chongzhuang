class_name SkeletonKing

extends BossMob


























var boss_animation: BossAnimationBase = null






const _o1d790610: Dictionary = {
	"charge_raise": "charge_wait", 
	"charge_pulse1": "charge_mid1", 
	"charge_pulse2": "charge_mid2"
}


const _o8d757241: Array[String] = ["_down", "_right", "_up", "_left"]






func _ready() -> void :


	action_clips = {}




	uses_basic_attack = true



	has_died.connect(release_charge)

	super._ready()

	boss_animation = animation as BossAnimationBase



func seize_charge() -> void :
	boss_animation._oe20de3a5 = true


func release_charge() -> void :
	boss_animation._oe20de3a5 = false


func _o66642375(action: Modules.Actions) -> void :
	if dead:
		return

	match action:
		Modules.Actions.Ready:
			seize_charge()
			animation.play("charge_raise")

		Modules.Actions.Telegraph:
			seize_charge()
			animation.play("charge_pulse1")

		Modules.Actions.Summon:
			seize_charge()
			animation.play("charge_pulse2")

		Modules.Actions.Activate:
			seize_charge()
			animation.play("special")

		Modules.Actions.Idle:

			release_charge()
			animation.play("idle")

		Modules.Actions.Death:


			release_charge()

		_:
			super._o66642375(action)



func handle_animation_finished(animation_name: String) -> void :
	var base: String = _o7e922df2(animation_name)

	if _o1d790610.has(base):

		animation.play(_o1d790610[base])
		return

	if base == "special":

		release_charge()

	super.handle_animation_finished(animation_name)


func _o7e922df2(animation_name: String) -> String:
	for suffix in _o8d757241:
		if animation_name.ends_with(suffix):
			return animation_name.trim_suffix(suffix)

	return animation_name
