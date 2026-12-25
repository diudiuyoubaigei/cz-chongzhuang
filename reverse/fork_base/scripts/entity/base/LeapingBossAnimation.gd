class_name LeapingBossAnimation

extends BossAnimationBase










func _ready() -> void :
	directional = true
	mask_sync = MaskedSprite.SyncMode.BOTH

	super._ready()



func set_orientation(new_orientation: Orientation.Points) -> void :

	if character.dead or _oe20de3a5:
		return


	if Orientation._o498becdb(new_orientation).x == 0:
		orientation = new_orientation
		return

	super.set_orientation(new_orientation)
