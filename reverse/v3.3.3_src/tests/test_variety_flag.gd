extends GutTest










const _o0b2c96d0: String = "res://scenes/entities/impl/spirit_of_celebration.tscn"


const _oa07efba3: String = "res://scenes/entities/mob.tscn"


const SPIRIT_KEY: String = "spirit_of_celebration"


const COW_KEY: String = "cow"


const SPIRIT_INSTANCE: String = "1-spirit"


const COW_INSTANCE: String = "1-cow"


const _o6496500d: String = "1-unspawned"


const _o68a6ca14: int = 17


const MOVEMENT_SPEED: int = 200














func _o7ddbe2a1(_0: String, _1: String, _2: String, _3: int) -> Mob:
	var _4: Array = Node.get_orphan_node_ids()
	var _5: Mob = (load(_0) as PackedScene).instantiate() as Mob

	add_child_autofree(_5)



	for _6 in Node.get_orphan_node_ids():
		var _7: Node = instance_from_id(_6) as Node

		if not _4.has(_6) and _7 is Sprite2D and _7.get_parent() == null:
			autofree(_7)

	_5._o97410544({
		"instance": _2, 
		"key": _1, 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": MOVEMENT_SPEED, 
		"variety_index": _3
	})

	_5.spawn()

	return _5




func _od62bfa1d(_8: Array) -> EntityController:
	var _9: EntityController = autofree(EntityController.new())

	for _10 in _8:
		_9.track_entity(_10.instance, _10)

	return _9





func _o6bce35e8(_11: Array) -> IncomingPacket:
	var _12: OutgoingPacket = OutgoingPacket.new(Packets.Update)

	_12.write_short(_11.size())

	for _13 in _11:
		_12.write_string(_13[0])
		_12.write_byte(1)
		_12.write_byte(_o68a6ca14)
		_12.write_byte(_13[1])

	return IncomingPacket.new(_12.buffer)





func read_update(_14: EntityController, _15: IncomingPacket) -> void :
	var _16: int = _15.read_short()

	for _17 in range(_16):
		_14._o2869cf70(_15.read_string(), _15)




func _o4774803c(_18: Mob) -> StringName:
	return _18.animation.animation.current_animation




func _ob3119922() -> void :
	var _19: Mob = _o7ddbe2a1(_o0b2c96d0, SPIRIT_KEY, SPIRIT_INSTANCE, 1)
	var _20: EntityController = _od62bfa1d([_19])
	var _21: IncomingPacket = _o6bce35e8([[SPIRIT_INSTANCE, 3]])

	read_update(_20, _21)

	assert_eq(Modules.UpdateFlag.Variety, _o68a6ca14, "appended after ElementStatus, as on the server")
	assert_eq(_19.variety_index, 3, "the byte is the variety index")
	assert_eq(_21.remaining(), 0, "every byte of the packet is read")



func _ob7c9a898() -> void :
	var _22: Mob = _o7ddbe2a1(_o0b2c96d0, SPIRIT_KEY, SPIRIT_INSTANCE, 1)
	var _23: EntityController = _od62bfa1d([_22])
	var _24: IncomingPacket = _o6bce35e8([[_o6496500d, 2], [SPIRIT_INSTANCE, 3]])

	read_update(_23, _24)

	assert_eq(_24.remaining(), 0, "every byte of the packet is read")
	assert_eq(_22.variety_index, 3, "the entry after it reads its own flag")
	assert_true(_23.update_flag_queue.has(_o6496500d), "the flag waits for its mob")


func _o7edbd094() -> void :
	var _25: EntityController = _od62bfa1d([])

	read_update(_25, _o6bce35e8([[SPIRIT_INSTANCE, 2]]))

	var _26: Mob = _o7ddbe2a1(_o0b2c96d0, SPIRIT_KEY, SPIRIT_INSTANCE, 1)

	_25.track_entity(SPIRIT_INSTANCE, _26)
	_25._o34bffe5b(_26)

	assert_eq(_26.variety_index, 2, "the queued index lands on the spawned mob")
	assert_eq(_o4774803c(_26), &"idle_2", "drawn in the new phase")
	assert_false(_25.update_flag_queue.has(SPIRIT_INSTANCE), "and the queue lets it go")




func _oba6babff() -> void :
	var _27: Mob = _o7ddbe2a1(_o0b2c96d0, SPIRIT_KEY, SPIRIT_INSTANCE, 1)
	var _28: EntityController = _od62bfa1d([_27])

	_27.animation.play("walk")

	assert_eq(_o4774803c(_27), &"walk", "whole, it walks the plain clip")

	read_update(_28, _o6bce35e8([[SPIRIT_INSTANCE, 2]]))

	assert_eq(_o4774803c(_27), &"walk_2", "cracked mid-stride")

	read_update(_28, _o6bce35e8([[SPIRIT_INSTANCE, 3]]))

	assert_eq(_o4774803c(_27), &"walk_3", "and again at the next phase")

	_27.animation.play("idle")

	assert_eq(_o4774803c(_27), &"idle_3", "standing keeps the phase")



func _oa6b9ee8d() -> void :
	var _29: Mob = _o7ddbe2a1(_oa07efba3, COW_KEY, COW_INSTANCE, 3)
	var _30: EntityController = _od62bfa1d([_29])

	_29.set_orientation(Orientation.Points.Up)
	_29.animation.play("walk")

	var _31: StringName = _o4774803c(_29)
	var _32: float = _29.animation.animation.speed_scale

	assert_eq(_29.key, "cow3", "spawned on its third sheet")
	assert_eq(_31, &"walk_up", "walking away from the camera")
	assert_ne(_32, 1.0, "at its own pace")

	read_update(_30, _o6bce35e8([[COW_INSTANCE, 5]]))

	assert_eq(_29.key, "cow5", "the new sheet")
	assert_same(_29.animation.base_sprite.texture, Resources._o992c0b9f("cow5"), "drawn from it")
	assert_eq(_o4774803c(_29), _31, "still walking the way it was")
	assert_eq(_29.animation.animation.speed_scale, _32, "at the same pace")

	read_update(_30, _o6bce35e8([[COW_INSTANCE, 2]]))

	assert_eq(_29.key, "cow2", "the index replaces the last one rather than adding to it")
	assert_eq(_29._o8303b595, COW_KEY, "the spawn key stays as it spawned")


func _o8cb2d058() -> void :
	var _33: Mob = _o7ddbe2a1(_o0b2c96d0, SPIRIT_KEY, SPIRIT_INSTANCE, 1)
	var _34: EntityController = _od62bfa1d([_33])

	_33.death()
	read_update(_34, _o6bce35e8([[SPIRIT_INSTANCE, 2]]))

	assert_eq(_33.variety_index, 1, "the index it died with")
	assert_eq(_o4774803c(_33), &"death", "the death clip plays on")
