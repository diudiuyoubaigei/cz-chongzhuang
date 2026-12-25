extends GutTest










const _oe79bd071: String = "1-Flavius"
const ITEM_KEY: String = "orange"


const _oa71916d6: int = 12050
const _oa8191869: int = 6475
const LANDING: Vector2 = Vector2(120.5, 64.75)


const _o23a5894b: Vector2 = Vector2(-40.0, -14.0)
const _of3a42c21: Vector2 = Vector2.ZERO


const _o4fb33497: float = 8.0










func _o3241dd11(x: int, y: int, shatter: bool = false) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Vehicle, Opcodes.Vehicle.Overboard)

	outgoing.write_string(_oe79bd071)
	outgoing.write_string(ITEM_KEY)
	outgoing.write_int(x)
	outgoing.write_int(y)
	outgoing.write_boolean(shatter)

	return IncomingPacket.new(outgoing.buffer)




func _o7dbebe2e() -> void :
	assert_eq(Opcodes.Vehicle.Nearby, 24, "nearby keeps its place")
	assert_eq(Opcodes.Vehicle.Overboard, 25, "and overboard comes straight after it")


func _oed19eede() -> void :
	var packet: IncomingPacket = _o3241dd11(_oa71916d6, _oa8191869)
	var info: Dictionary = VehicleHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Vehicle.Overboard, "read as a throw overboard")
	assert_eq(info.instance, _oe79bd071, "the thrower first")
	assert_eq(info.key, ITEM_KEY, "then the item")
	assert_almost_eq(info.x, LANDING.x, 0.001, "the landing in tiles on x")
	assert_almost_eq(info.y, LANDING.y, 0.001, "and on y")
	assert_false(info.shatter, "a tradeable item sinks")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _o24d50ab8() -> void :
	var packet: IncomingPacket = _o3241dd11(_oa71916d6, _oa8191869, true)
	var info: Dictionary = VehicleHandler.read(packet)

	assert_true(info.shatter, "an untradeable item shatters")
	assert_almost_eq(info.y, LANDING.y, 0.001, "the landing before it reads the same")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _oef7b69af() -> void :
	var state: VehicleState = VehicleState.new()

	watch_signals(state)

	state.apply(VehicleHandler.read(_o3241dd11(_oa71916d6, _oa8191869)))

	assert_signal_not_emitted(state, "changed", "nothing to repaint")
	assert_true(state.hulls.is_empty(), "no hull made up for it")





func _o4b51ebca() -> void :
	var tile: float = MapParser.tile_size
	var landing: Vector2 = OverboardItem._o7be8e1d8(Vector2(3.5, 2.5))

	assert_eq(landing, Vector2(3.5 * tile, 2.5 * tile), "scaled by the tile, nothing added")
	assert_eq(MapParser._o459270e2(Vector2i(landing)), Vector2i(3, 2), "inside the tile it names")


func _o7063c73f() -> void :
	var info: Dictionary = VehicleHandler.read(_o3241dd11(_oa71916d6, _oa8191869))
	var landing: Vector2 = OverboardItem._o7be8e1d8(Vector2(info.x, info.y))

	assert_almost_eq(landing.x, LANDING.x * MapParser.tile_size, 0.01, "on x")
	assert_almost_eq(landing.y, LANDING.y * MapParser.tile_size, 0.01, "and on y")




func _o68ed5f8d() -> void :
	assert_eq(OverboardItem._od5152404(_o23a5894b, _of3a42c21, 0.0), _o23a5894b, "in the hand at the start")
	assert_eq(OverboardItem._od5152404(_o23a5894b, _of3a42c21, 1.0), _of3a42c21, "on the water at the end")


func _odb1c3c49() -> void :
	var top: Vector2 = OverboardItem._od5152404(_o23a5894b, _of3a42c21, 0.5)

	assert_almost_eq(top.x, -20.0, 0.001, "halfway across")
	assert_almost_eq(top.y, -7.0 - OverboardItem._oa0043418, 0.001, "at the top of the arc")



func _o86e87821() -> void :
	var quarter: Vector2 = OverboardItem._od5152404(_o23a5894b, _of3a42c21, 0.25)

	assert_almost_eq(quarter.x, -30.0, 0.001, "a quarter of the way across")
	assert_almost_eq(quarter.y, -10.5 - OverboardItem._oa0043418 * 0.75, 0.001, "three quarters of the way up")




func _o6d0ab78c() -> void :
	var two_tiles: float = OverboardItem._od6805be7 + 2.0 * OverboardItem._o9cfcd29d

	assert_almost_eq(OverboardItem._oddd6155f(0.0), OverboardItem._od6805be7, 0.001, "the floor")
	assert_almost_eq(OverboardItem._oddd6155f(2.0), two_tiles, 0.001, "a little longer two tiles out")
	assert_almost_eq(OverboardItem._oddd6155f(40.0), OverboardItem._o04942c09, 0.001, "never past the ceiling")


func _o979893fc() -> void :
	var shorter: float = OverboardItem._oddd6155f(1.0)
	var longer: float = OverboardItem._oddd6155f(3.0)

	assert_between(shorter, 0.45, 0.7, "one tile out")
	assert_between(longer, 0.45, 0.7, "three tiles out")
	assert_gt(longer, shorter, "the further throw takes longer")




func _ob9b45d6f() -> void :
	assert_eq(OverboardItem._o3273118c(_o4fb33497, 0.0), _o4fb33497, "on the bottom edge")


func _o399b91d7() -> void :
	assert_eq(OverboardItem._o3273118c(_o4fb33497, 1.0), - _o4fb33497 - 1.0, "one row past the top")


func _o5bef9fcb() -> void :
	var plunged: float = OverboardItem._o3273118c(_o4fb33497, OverboardItem._o4cdd6865)

	assert_almost_eq(OverboardItem._o3273118c(_o4fb33497, 0.5), -0.5, 0.001, "halfway up")
	assert_lt(plunged, _o4fb33497, "the splash takes the bottom rows at once")




func _o3e31f209() -> void :
	var burst: Vector2 = OverboardItem._o8a75679a(_o23a5894b, _of3a42c21)

	assert_almost_eq(burst.x, -40.0 / 3.0, 0.001, "two thirds of the way across")
	assert_almost_eq(burst.y, -14.0 / 3.0 - OverboardItem._oa0043418 * 8.0 / 9.0, 0.001, "lifted by the arc")


func _o037b0c22() -> void :
	var burst: Vector2 = OverboardItem._o8a75679a(_o23a5894b, _of3a42c21)
	var top: Vector2 = OverboardItem._od5152404(_o23a5894b, _of3a42c21, 0.5)

	assert_gt(burst.x, top.x, "past the top of the arc")
	assert_lt(burst.y, _of3a42c21.y, "still in the air")


func _o802b81cc() -> void :
	var flight: float = OverboardItem._oddd6155f(2.0)

	assert_almost_eq(OverboardItem._o4f0b1385(2.0), flight * 2.0 / 3.0, 0.001, "two thirds of the flight")
	assert_lt(OverboardItem._o4f0b1385(2.0), flight, "before the water")


func _o2ca2a590() -> void :
	assert_gt(OverboardItem._o4f0b1385(0.0), OverboardItem._o84cbb8dc, "the fade starts after it leaves the hand")
