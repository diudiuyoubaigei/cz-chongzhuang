class_name Cupid

extends BossMob





func _ready() -> void :
	action_clips = {Modules.Actions.Summon: "summon", Modules.Actions.Attack: "attack"}


	uses_basic_attack = true

	super._ready()
