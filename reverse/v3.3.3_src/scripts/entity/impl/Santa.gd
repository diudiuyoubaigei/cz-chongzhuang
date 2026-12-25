class_name Santa

extends BossMob





func _ready() -> void :
	action_clips = {
		Modules.Actions.Attack: "attack_melee", 
		Modules.Actions.AttackBow: "attack_ranged", 
		Modules.Actions.Summon: "attack_summon"
	}

	super._ready()
