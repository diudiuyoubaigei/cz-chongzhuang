extends GutTest












const _ofcd39658: String = "res://scenes/entities/player.tscn"
const _o89ca83f6: String = "Player Animation"


const SLED: String = "sled"
const _o2c54732b: String = "horse"






func make_player() -> Player:
	var _0: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var _1: PlayerAnimation = _0.get_node(_o89ca83f6) as PlayerAnimation

	for _2 in [_1.shadow_sprite, _1.base_sprite, _1.mask_sprite]:
		autofree(_2)

	add_child_autofree(_0)

	for _3 in _1.equipments.values():
		autofree(_3)

	for _4 in _1.shadow_caster.layers:
		autofree(_4)

	return _0






func _o0014b74f(_5: int, _6: String, _7: Array = []) -> IncomingPacket:
	var _8: OutgoingPacket = OutgoingPacket.new(Packets.Equipment, Opcodes.Equipment.Equip)

	_8.write_byte(_5)
	_8.write_string(_6)
	_8.write_int(1)
	_8.write_byte(-1)
	_8.write_byte(0)
	_8.write_short(0)

	for _9 in _7:
		_8.write_byte(_9)

	return IncomingPacket.new(_8.buffer)


func _o71fa2f21() -> void :
	assert_true(EquipmentHandler.read(_o0014b74f(Modules.Equipment.Mount, _o2c54732b, [1])).get("mounted", false), "ridden")
	assert_false(EquipmentHandler.read(_o0014b74f(Modules.Equipment.Mount, _o2c54732b, [0])).get("mounted", true), "not ridden")


func _oa26a4cb6() -> void :
	var _10: Dictionary = EquipmentHandler.read(_o0014b74f(Modules.Equipment.Mount, _o2c54732b))

	assert_eq(_10.key, _o2c54732b)
	assert_false("mounted" in _10, "nothing is read past the end")


func _of836342f() -> void :
	assert_false("mounted" in EquipmentHandler.read(_o0014b74f(Modules.Equipment.Weapon, "ironsword", [1])))


func _o986aad6b() -> void :
	var _11: PlayerAnimation = make_player().animation
	var _12: Equipment = _11.equipments[Modules.Equipment.Mount]

	_11.equip(Modules.Equipment.Mount, {"key": SLED, "count": 1})
	_11._o752eeb3b(true)

	assert_true(_12._o911ab359(), "up on the sled")

	_11.equip(Modules.Equipment.Mount, EquipmentHandler.read(_o0014b74f(Modules.Equipment.Mount, _o2c54732b, [1])))

	assert_eq(_12.key, _o2c54732b)
	assert_true(_12._o911ab359(), "still riding after the swap")
	assert_true(_11.mount_back.visible, "the horse is drawn")
	assert_eq(_11.mount_back.texture, Utils._oe7274a75(Modules.Equipment.Mount, _o2c54732b + "_back"), "as the horse")


func _oaf846b51() -> void :
	var _13: PlayerAnimation = make_player().animation
	var _14: Equipment = _13.equipments[Modules.Equipment.Mount]

	_13.equip(Modules.Equipment.Mount, EquipmentHandler.read(_o0014b74f(Modules.Equipment.Mount, _o2c54732b, [0])))

	assert_false(_14._o911ab359(), "on foot")
	assert_false(_13.mount_back.visible, "no mount is drawn")
