extends GutTest









const _o3f3d9460: String = "4-76893716122"
const _o556a4ca8: String = "7-1513112"
const _oecccec6f: Vector2i = Vector2i(1513, 112)






func _odaa9f2e5() -> void :
	var _0: OutgoingPacket = OutgoingPacket.new(Packets.Target, Opcodes.Target.None)

	_0.write_string(_o3f3d9460)

	var _1: Dictionary = TargetHandler.read(IncomingPacket.new(_0.buffer))

	assert_eq(_1.opcode, Opcodes.Target.None, "the target is dropped")
	assert_eq(_1.instance, _o3f3d9460, "the boar is the target named")


func _oae157766() -> void :
	var _2: OutgoingPacket = OutgoingPacket.new(Packets.Pointer, Opcodes.Pointer.Entity)

	_2.write_string(_o556a4ca8)
	_2.write_short(_oecccec6f.x)
	_2.write_short(_oecccec6f.y)

	var _3: Dictionary = PointerHandler.read(IncomingPacket.new(_2.buffer))

	assert_eq(_3.opcode, Opcodes.Pointer.Entity, "an entity pointer")
	assert_eq(_3.instance, _o556a4ca8, "Wynne is the one marked")
	assert_eq(Vector2i(_3.x, _3.y), _oecccec6f, "and the tile he stands on rides along")
