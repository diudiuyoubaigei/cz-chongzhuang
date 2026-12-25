class_name Balonus

extends BossMob







func attack() -> void :
	animation.play("attack_ranged")


func attack_bow() -> void :
	animation.play("attack_ranged")



func _o66642375(_0: Modules.Actions) -> void :
	match _0:
		Modules.Actions.Attack:
			animation.play("attack_melee")

		Modules.Actions.Summon:
			if animation.current_animation == "attack_summon":
				return

			animation.play("attack_summon")
