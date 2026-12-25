extends GutTest













const HULL_INSTANCE: String = "boat-7"
const HULL_X: float = 120.5
const HULL_Y: float = 64.5
const DECK_WIDTH: int = 5
const DECK_HEIGHT: int = 2
const MOVEMENT_SPEED: int = 200


const _o2739f197: Vector2 = Vector2(-1.25, 0.75)


const _o6b083c04: float = 100.0



const _o37bc3871: Dictionary = {
	"hull": "oak_stain", 
	"trim": "", 
	"sail": "#2e86ab", 
	"accent": "crimson", 
	"sail_pattern": 2, 
	"hull_pattern": 2
}






func _ofe452643(packet_id: int, opcode: int, data: Dictionary) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(packet_id, opcode)
	outgoing.write_data(data)

	return IncomingPacket.new(outgoing.buffer)


func _od28c2254(key: String = "small_boat") -> Boat:
	var boat: Boat = (load("res://scenes/entities/boats/%s.tscn" % key) as PackedScene).instantiate() as Boat

	add_child_autofree(boat)

	boat._o97410544({
		"type": Modules.EntityType.Boat, 
		"instance": HULL_INSTANCE, 
		"key": key, 
		"name": key, 
		"x": HULL_X, 
		"y": HULL_Y, 
		"width": 1, 
		"height": 1, 
		"heading": 0.0, 
		"movement_speed": MOVEMENT_SPEED, 
		"deck_width": DECK_WIDTH, 
		"deck_height": DECK_HEIGHT, 
		"driver": "", 
		"riders": []
	})

	return boat



func _o29c444c5() -> void :
	assert_eq(Opcodes.Vehicle.Deploy, 0)
	assert_eq(Opcodes.Vehicle.DeckMove, 5)
	assert_eq(Opcodes.Vehicle.State, 8)
	assert_eq(Opcodes.Vehicle.Riders, 9)
	assert_eq(Opcodes.Vehicle.Correction, 12)
	assert_eq(Opcodes.Vehicle.Catalogue, 13)
	assert_eq(Opcodes.Vehicle.Owned, 16)
	assert_eq(Opcodes.Vehicle.Recover, 17)

func _o1e9fd20e() -> void :
	assert_eq(Modules.BoatState.Stowed, 0)
	assert_eq(Modules.BoatState.Deployed, 1)
	assert_eq(Modules.BoatState.Adrift, 2)
	assert_eq(Modules.BoatState.Destroyed, 3)



func _o739c88f9() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.State, {
		"instance_string": HULL_INSTANCE, 
		"x_int": int(round(HULL_X * _o6b083c04)), 
		"y_int": int(round(HULL_Y * _o6b083c04)), 
		"heading_unsigned_byte": 128, 
		"driver_string": "player-3", 
		"sequence_int": 41, 
		"time_long": 123456
	})

	var info: Dictionary = VehicleHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Vehicle.State)
	assert_eq(info.instance, HULL_INSTANCE)
	assert_almost_eq(info.x, HULL_X, 0.001)
	assert_almost_eq(info.y, HULL_Y, 0.001)

	assert_almost_eq(info.heading, PI, 0.05)
	assert_eq(info.driver, "player-3")
	assert_eq(info.sequence, 41)
	assert_eq(info.time, 123456)

func _o262817fb() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.State, {
		"instance_string": HULL_INSTANCE, 
		"x_int": int(round(HULL_X * _o6b083c04)), 
		"y_int": int(round(HULL_Y * _o6b083c04)), 
		"heading_unsigned_byte": 0, 
		"driver_string": "", 
		"sequence_int": 1
	})


	assert_eq(VehicleHandler.read(packet).time, -1)

func _o56c0c18a() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.Correction, {
		"instance_string": HULL_INSTANCE, 
		"x_int": int(round(HULL_X * _o6b083c04)), 
		"y_int": int(round(HULL_Y * _o6b083c04)), 
		"sequence_int": 7, 
		"error_int": 250
	})

	var info: Dictionary = VehicleHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Vehicle.Correction)
	assert_almost_eq(info.error, 2.5, 0.001)
	assert_eq(info.sequence, 7)

func _o8878bb93() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.Riders, {
		"instance_string": HULL_INSTANCE, 
		"count_byte": 1, 
		"rider_string": "player-3", 
		"offsetX_short": int(round(_o2739f197.x * _o6b083c04)), 
		"offsetY_short": int(round(_o2739f197.y * _o6b083c04)), 
		"orientation_byte": 2, 
		"time_long": 777
	})

	var info: Dictionary = VehicleHandler.read(packet)

	assert_eq(info.riders.size(), 1)
	assert_eq(info.riders[0].instance, "player-3")


	assert_almost_eq(info.riders[0].offset.x, _o2739f197.x, 0.001)
	assert_almost_eq(info.riders[0].offset.y, _o2739f197.y, 0.001)
	assert_eq(info.riders[0].orientation, 2)


	assert_eq(info.time, 777)

func _o1bd7bc6b() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.Seat, {
		"instance_string": HULL_INSTANCE, 
		"sequence_int": 12, 
		"offsetX_short": int(round(_o2739f197.x * _o6b083c04)), 
		"offsetY_short": int(round(_o2739f197.y * _o6b083c04))
	})

	var info: Dictionary = VehicleHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Vehicle.Seat)
	assert_eq(info.instance, HULL_INSTANCE)
	assert_eq(info.sequence, 12)
	assert_almost_eq(info.offset.x, _o2739f197.x, 0.001)
	assert_almost_eq(info.offset.y, _o2739f197.y, 0.001)

func _o5d12af3d() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.Owned, {
		"instance_string": HULL_INSTANCE, 
		"moored_boolean": true
	})

	var info: Dictionary = VehicleHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Vehicle.Owned)
	assert_eq(info.instance, HULL_INSTANCE)
	assert_true(info.moored)



func _ofd9f9b81() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, Opcodes.Vehicle.Catalogue, {
		"count_byte": 1, 
		"key_string": "small_boat", 
		"owned_boolean": true, 
		"state_byte": Modules.BoatState.Adrift, 
		"selected_boolean": true, 
		"recoveryFee_int": 75000, 
		"speedLevel_byte": 1, 
		"turnLevel_byte": 2, 
		"holdLevel_byte": 3, 
		"crewLevel_byte": 4, 
		"stackLevel_byte": 5, 
		"hull_string": "oak_stain", 
		"trim_string": "", 
		"sail_string": "#2e86ab", 
		"accent_string": "crimson", 
		"sailPattern_byte": Modules.SailPattern.Band, 
		"hullPattern_byte": Modules.HullPattern.Double, 
		"speed_short": MOVEMENT_SPEED, 
		"turn_short": 175, 
		"crew_byte": 3, 
		"hold_byte": 10, 
		"stack_short": -1, 
		"speedCost_int": 1000, 
		"turnCost_int": 2000, 
		"holdCost_int": 3000, 
		"crewCost_int": 4000, 
		"stackCost_int": 0, 
		"speedMax_byte": 6, 
		"turnMax_byte": 7, 
		"holdMax_byte": 8, 
		"crewMax_byte": 9, 
		"stackMax_byte": 10
	})

	var info: Dictionary = VehicleHandler.read(packet)
	var tier: Dictionary = info.tiers[0]

	assert_eq(tier.key, "small_boat")
	assert_true(tier.owned)
	assert_eq(tier.state, Modules.BoatState.Adrift)
	assert_true(tier.selected)
	assert_eq(tier.recovery_fee, 75000)


	assert_eq([tier.speed_level, tier.turn_level, tier.hold_level, tier.crew_level, tier.stack_level], [1, 2, 3, 4, 5])
	assert_eq(tier.livery, _o37bc3871, "the livery arrives whole, in part order, then the two patterns")
	assert_eq(tier.speed, MOVEMENT_SPEED)
	assert_almost_eq(tier.turn, 1.75, 0.001)
	assert_eq(tier.crew, 3)
	assert_eq(tier.hold, 10)
	assert_eq(tier.stack, -1, "a tier deferring to the item stack stays minus one")
	assert_eq([tier.speed_cost, tier.turn_cost, tier.hold_cost, tier.crew_cost, tier.stack_cost], [1000, 2000, 3000, 4000, 0])
	assert_eq([tier.speed_max, tier.turn_max, tier.hold_max, tier.crew_max, tier.stack_max], [6, 7, 8, 9, 10])
	assert_eq(packet.remaining(), 0, "the catalogue reader should consume the whole payload")


	var definition: Dictionary = Utils._o320bc0f7("small_boat")

	assert_false(definition.is_empty(), "the hull definitions should be loaded")
	assert_eq(tier.get("price"), definition.get("price"), "the price comes from the definition")



func _o99a416cc() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Vehicle, -1, {
		"type_byte": Modules.EntityType.Boat, 
		"instance_string": HULL_INSTANCE, 
		"key_string": "small_boat", 
		"x_int": int(round(HULL_X * _o6b083c04)), 
		"y_int": int(round(HULL_Y * _o6b083c04)), 
		"width_byte": 1, 
		"height_byte": 1, 
		"heading_unsigned_byte": 0, 
		"piloted_boolean": true, 
		"speed_short": MOVEMENT_SPEED, 
		"turnRate_short": 175, 
		"deckWidth_byte": DECK_WIDTH, 
		"deckHeight_byte": DECK_HEIGHT, 
		"hull_string": "oak_stain", 
		"trim_string": "", 
		"sail_string": "#2e86ab", 
		"accent_string": "crimson", 
		"sailPattern_byte": Modules.SailPattern.Band, 
		"hullPattern_byte": Modules.HullPattern.Double, 
		"driver_string": "", 
		"count_byte": 1, 
		"rider_string": "player-3", 
		"offsetX_short": int(round(_o2739f197.x * _o6b083c04)), 
		"offsetY_short": int(round(_o2739f197.y * _o6b083c04)), 
		"orientation_byte": 2
	})

	var info: Dictionary = packet._oe4437a31()

	assert_eq(info.instance, HULL_INSTANCE)
	assert_almost_eq(info.heading, 0.0, 0.001)
	assert_true(info.piloted)
	assert_eq(info.movement_speed, MOVEMENT_SPEED)
	assert_almost_eq(info.turn_rate, 1.75, 0.001)
	assert_eq(info.deck_width, DECK_WIDTH)
	assert_eq(info.deck_height, DECK_HEIGHT)
	assert_eq(info.livery, _o37bc3871, "the spawn carries the same livery the catalogue does")
	assert_eq(info.driver, "")
	assert_eq(info.riders.size(), 1)
	assert_eq(info.riders[0].instance, "player-3")
	assert_almost_eq(info.riders[0].offset.x, _o2739f197.x, 0.001)
	assert_almost_eq(info.riders[0].offset.y, _o2739f197.y, 0.001)
	assert_eq(info.riders[0].orientation, 2)
	assert_eq(packet.remaining(), 0, "the spawn reader should consume the whole payload")



func _o013e22b8() -> void :
	var state: VehicleState = VehicleState.new()

	state.apply({"opcode": Opcodes.Vehicle.State, "instance": HULL_INSTANCE, "x": HULL_X, "y": HULL_Y, "heading": PI, "driver": "player-3", "sequence": 4})

	assert_true(state.hulls.has(HULL_INSTANCE))
	assert_eq(state.hulls[HULL_INSTANCE].driver, "player-3")

	state.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": HULL_INSTANCE})

	assert_true(state._oc2444c2a())
	assert_true(state._o77d30a25("player-3"))
	assert_false(state._o77d30a25("player-9"))

	state.apply({"opcode": Opcodes.Vehicle.Ashore})

	assert_false(state._oc2444c2a())

func _o231e1f0b() -> void :
	var state: VehicleState = VehicleState.new()

	state.apply({"opcode": Opcodes.Vehicle.State, "instance": HULL_INSTANCE, "x": HULL_X, "y": HULL_Y, "heading": 0.0, "driver": "", "sequence": 1})
	state.apply({"opcode": Opcodes.Vehicle.Riders, "instance": HULL_INSTANCE, "riders": [{"instance": "player-3", "offset": Vector2.ZERO}]})
	state.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": HULL_INSTANCE})

	state._o4c47dd50(HULL_INSTANCE)

	assert_false(state.hulls.has(HULL_INSTANCE))
	assert_eq(state._o02cb9b7c(HULL_INSTANCE).size(), 0)
	assert_false(state._oc2444c2a())

func _oc5203939() -> void :
	var state: VehicleState = VehicleState.new()


	assert_false(state._of5aa1897())

	state.apply({"opcode": Opcodes.Vehicle.Owned, "instance": HULL_INSTANCE, "moored": false})


	assert_false(state._of5aa1897())

	state.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": HULL_INSTANCE})

	assert_true(state._of5aa1897())

	state.apply({"opcode": Opcodes.Vehicle.Owned, "instance": HULL_INSTANCE, "moored": true})


	assert_false(state._of5aa1897())

	state.apply({"opcode": Opcodes.Vehicle.Owned, "instance": HULL_INSTANCE, "moored": false})
	state.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": "boat-9"})


	assert_false(state._of5aa1897())

	state.clear()

	assert_false(state._of5aa1897())

func _ob2bce98e() -> void :
	var state: VehicleState = VehicleState.new()

	assert_eq(state._o0e277177(), 1)
	assert_eq(state._o0e277177(), 2)

	state.clear()

	assert_eq(state._o0e277177(), 1)



func _ob515dc1a() -> void :
	var boat: Boat = _od28c2254()


	assert_eq(boat.hull.z_index, 0)
	assert_eq(boat.mast.z_index, 1)


	assert_eq(boat._o170dcd01.get_child_count(), boat.direction_rows)
	assert_eq(boat._o0194ae57.get_child_count(), boat.direction_rows)


	for container in [boat._o170dcd01, boat._o0194ae57]:
		assert_eq(container.collision_layer, 0)
		assert_eq(container.collision_mask, 0)




	for drawn in range(boat.direction_rows):
		for flipped in [false, true]:
			var outline: PackedVector2Array = boat._o3a4093af(boat._o170dcd01, drawn, flipped)

			assert_true(Geometry2D.is_point_in_polygon(Vector2.ZERO, outline), 
				"deck %d%s must contain the anchor" % [drawn, " mirrored" if flipped else ""])



func _o7463abbe() -> void :
	var boat: Boat = _od28c2254()
	var seat: Vector2 = boat.position + boat._o151cd096(_o2739f197 * MapParser.tile_size)

	var offset: Vector2 = boat._o7d75c6d9(seat)

	assert_almost_eq(offset.x, _o2739f197.x, 0.001)
	assert_almost_eq(offset.y, _o2739f197.y, 0.001)

func _o588dfbfc() -> void :
	var boat: Boat = _od28c2254()


	assert_eq(boat._oe3c8bdff(boat.position), boat.position)


	var overboard: Vector2 = boat.position + Vector2(400.0, 300.0)
	var held: Vector2 = boat._oe3c8bdff(overboard)

	assert_ne(held, overboard)


	var outline: PackedVector2Array = boat._o3a4093af(boat._o170dcd01, boat.orientation, boat.mirrored)
	var local: Vector2 = held - boat.position
	var nearest: float = INF

	for i in range(outline.size()):
		nearest = minf(nearest, local.distance_to(
			Geometry2D.get_closest_point_to_segment(local, outline[i], outline[(i + 1) % outline.size()])))

	assert_lt(nearest, 0.01)

func _o1a8ce973() -> void :
	var boat: Boat = _od28c2254()


	boat.set_heading(0.0)

	var east: PackedVector2Array = boat._ofb5c0e24()
	var east_span: Rect2 = Rect2(east[0], Vector2.ZERO)

	for point in east:
		east_span = east_span.expand(point)

	boat.set_heading( - PI / 2.0)

	var north: PackedVector2Array = boat._ofb5c0e24()
	var north_span: Rect2 = Rect2(north[0], Vector2.ZERO)

	for point in north:
		north_span = north_span.expand(point)

	assert_gt(east_span.size.x, north_span.size.x)
	assert_gt(north_span.size.y, east_span.size.y)

func _o6a652bc8() -> void :
	var boat: Boat = _od28c2254()

	boat.set_heading(0.0)


	var candidate: PackedVector2Array = boat._ofb5c0e24( - PI / 2.0)

	assert_eq(boat.orientation, 2)
	assert_ne(candidate.size(), 0)
	assert_ne(candidate, boat._ofb5c0e24())

func _oead61251() -> void :
	var boat: Boat = _od28c2254()
	var samples: PackedVector2Array = boat._ofb5c0e24()

	assert_gt(samples.size(), 3)


	for i in range(samples.size()):
		var gap: float = samples[i].distance_to(samples[(i + 1) % samples.size()])

		assert_lt(gap, MapParser.tile_size / 2.0 + 0.001)

func _ob5d83cb3() -> void :
	var boat: Boat = _od28c2254()

	assert_almost_eq(boat._o394f0f6f(), 5.0, 0.001)









func _o02e77344(boat: Boat, throttle: float, seconds: float, step: float = 1.0 / 60.0) -> void :
	for i in range(int(seconds / step)):
		boat._o7300d228(throttle, step)

func _o439bdd67() -> void :
	var boat: Boat = _od28c2254()
	var top: float = boat._o394f0f6f() * MapParser.tile_size


	_o02e77344(boat, 1.0, 1.0 / 60.0)

	assert_lt(boat.velocity.length(), top * 0.2)


	_o02e77344(boat, 1.0, 1.0)

	assert_gt(boat.velocity.length(), top * 0.8)
	assert_lte(boat.velocity.length(), top + 0.001)

func _ob6e63225() -> void :
	var boat: Boat = _od28c2254()



	for i in range(6):
		boat._o7300d228(-1.0, 1.0 / 60.0)

	assert_lt(boat.velocity.x, 0.0)


	var early: float = boat.velocity.length()

	_o02e77344(boat, -1.0, 0.5)

	assert_gt(boat.velocity.length(), early)

func _oa6e12f84() -> void :
	var boat: Boat = _od28c2254()

	_o02e77344(boat, 1.0, 2.0)
	_o02e77344(boat, 0.0, 6.0)


	assert_eq(boat.velocity, Vector2.ZERO)

func _oeac6e7e2() -> void :
	var boat: Boat = _od28c2254()

	_o02e77344(boat, 1.0, 2.0)

	var making_way: float = boat.velocity.length()

	assert_gt(making_way, 0.0)


	_o02e77344(boat, 0.0, 0.25)

	assert_lt(boat.velocity.length(), making_way)
	assert_gt(boat.velocity.length(), 0.0)


	_o02e77344(boat, 0.0, 6.0)

	assert_eq(boat.velocity, Vector2.ZERO)

func _o70f07d7c() -> void :
	var boat: Boat = _od28c2254()

	_o02e77344(boat, 1.0, 4.0)

	var ahead: float = boat.velocity.length()

	boat.velocity = Vector2.ZERO

	_o02e77344(boat, -1.0, 4.0)

	assert_lt(boat.velocity.length(), ahead)

func _o54e89fe0() -> void :
	var boat: Boat = _od28c2254()
	var top: float = boat._o394f0f6f() * MapParser.tile_size

	_o02e77344(boat, 1.0, 4.0)


	for i in range(30):
		boat.set_heading(boat.heading + 0.04)
		boat._o7300d228(1.0, 1.0 / 60.0)

		assert_lte(boat.velocity.length(), top + 0.001)

func _o083da489() -> void :
	var boat: Boat = _od28c2254()

	_o02e77344(boat, 1.0, 4.0)


	for i in range(120):
		boat.set_heading(boat.heading + 1.2 / 60.0)
		boat._o7300d228(1.0, 1.0 / 60.0)



	var slip: float = absf(wrapf(boat.velocity.angle() - boat.heading, - PI, PI))

	assert_lt(slip, deg_to_rad(22.5))



func _o0887b178() -> void :
	var boat: Boat = _od28c2254()
	var start: Vector2 = boat.position


	boat.sync_buffer = [
		{"time": 10.0, "position": start, "heading": 0.0}, 
		{"time": 10.1, "position": start + Vector2(16, 0), "heading": PI / 2.0}
	] as Array[Dictionary]

	var pose: Dictionary = boat._o64f7a856(10.05)

	assert_almost_eq(pose.position.x, start.x + 8.0, 0.001)
	assert_almost_eq(pose.position.y, start.y, 0.001)


	assert_almost_eq(pose.heading, PI / 4.0, 0.001)

func _o96a6b665() -> void :
	var boat: Boat = _od28c2254()
	var target: Vector2 = boat.position + Vector2(16, 16)

	boat.sync_buffer = [
		{"time": 10.0, "position": boat.position, "heading": 0.0}, 
		{"time": 10.1, "position": target, "heading": 0.0}
	] as Array[Dictionary]

	assert_eq(boat._o64f7a856(15.0).position, target)


	assert_eq(boat.sync_buffer.size(), 1)
	assert_eq(boat.sync_buffer[0].position, target)

func _o695962a1() -> void :
	var boat: Boat = _od28c2254()
	var start: Vector2 = boat.position

	boat.sync_buffer = [
		{"time": 10.0, "position": start, "heading": 0.0}, 
		{"time": 10.1, "position": start + Vector2(16, 0), "heading": 0.0}
	] as Array[Dictionary]


	assert_eq(boat._o64f7a856(9.0).position, start)

func _o3e0921b8() -> void :
	var boat: Boat = _od28c2254()
	var far: Vector2 = boat.position + Vector2(boat._o9cccd1d8 + 1.0, 0.0) * MapParser.tile_size

	boat._ocb611a90(far, 0.0)

	assert_eq(boat.position, far)
	assert_eq(boat.sync_buffer.size(), 0)
	assert_lt(boat.sync_cursor, 0.0)

func _obed3a4d9() -> void :
	var boat: Boat = _od28c2254()
	var start: Vector2 = boat.position
	var near: Vector2 = start + Vector2(16, 0)

	boat._ocb611a90(near, 0.0)


	assert_eq(boat.position, start)
	assert_eq(boat.sync_buffer.size(), 2)
	assert_eq(boat.sync_buffer[0].position, start)
	assert_almost_eq(boat.sync_buffer[1].time - boat.sync_buffer[0].time, boat._o0d9336dd, 0.001)

func _o513e90bc() -> void :
	var boat: Boat = _od28c2254()
	var saved_offset: int = Modules._oa0f5cfbb


	Modules._oa0f5cfbb = 0

	boat._ocb611a90(boat.position + Vector2(16, 0), 0.0, 10000)
	boat._ocb611a90(boat.position + Vector2(32, 0), 0.0, 10100)
	boat._ocb611a90(boat.position + Vector2(8, 0), 0.0, 10050)

	Modules._oa0f5cfbb = saved_offset


	assert_eq(boat.sync_buffer.size(), 3)
	assert_eq(boat.sync_buffer[-1].position, boat.position + Vector2(32, 0))

func _o81464f56() -> void :
	var boat: Boat = _od28c2254()
	var start: Vector2 = boat.position
	var saved_offset: int = Modules._oa0f5cfbb
	var saved_rtt: int = Network.rtt
	var saved_jitter: int = Network.jitter

	Modules._oa0f5cfbb = 0
	Network.rtt = 0
	Network.jitter = 0



	var stride: float = MapParser.tile_size / 4.0
	var report_ms: int = int(boat._o0d9336dd * 1000.0)
	var delivered: int = 0
	var newest_x: float = start.x
	var last_x: float = start.x
	var now_ms: int = 10000
	var frame_ms: int = 16


	var arrival_ms: Array[int] = []

	for index in range(10):
		arrival_ms.append(10000 + index * report_ms + (150 if index == 3 else 0))

	for _frame in range(120):
		while delivered < arrival_ms.size() and arrival_ms[delivered] <= now_ms:
			var stamp: int = 10000 + delivered * report_ms

			boat._ocb611a90(start + Vector2(stride * (delivered + 1), 0.0), 0.0, stamp)
			newest_x = start.x + stride * (delivered + 1)
			delivered += 1

		var rendered: Vector2 = boat._o64f7a856(boat._oedc86ddd(frame_ms / 1000.0, now_ms / 1000.0)).position


		assert_gte(rendered.x, last_x - 0.001, "the hull stepped back at %d ms" % now_ms)
		assert_lte(rendered.x, newest_x + 0.001, "the hull ran ahead of its reports at %d ms" % now_ms)

		last_x = rendered.x
		now_ms += frame_ms

	Modules._oa0f5cfbb = saved_offset
	Network.rtt = saved_rtt
	Network.jitter = saved_jitter


	assert_gt(last_x, start.x + stride * 6)
	assert_eq(delivered, arrival_ms.size())

func _o1d768c2f() -> void :
	var boat: Boat = _od28c2254()
	var saved_rtt: int = Network.rtt
	var saved_jitter: int = Network.jitter

	Network.rtt = 0
	Network.jitter = 0


	assert_almost_eq(boat._of0c58630(), boat._obb4e024e, 0.0001)

	Network.rtt = 300
	Network.jitter = 40



	assert_almost_eq(boat._of0c58630(), 0.31 + boat._oe1545ee7, 0.0001)

	Network.rtt = 2000

	assert_almost_eq(boat._of0c58630(), boat._o6d39ffcc, 0.0001)

	Network.rtt = saved_rtt
	Network.jitter = saved_jitter

func _ob847c71f() -> void :
	var boat: Boat = _od28c2254()


	boat._ofe0f309c([{"instance": "player-3", "offset": Vector2(1.0, 0.0)}])

	assert_eq(boat._obbb1791f["player-3"].offset, Vector2(16, 0))
	assert_eq(boat._obbb1791f["player-3"].samples.size(), 1)


	boat._ofe0f309c([{"instance": "player-3", "offset": Vector2(-1.0, 0.5)}])

	assert_eq(boat._obbb1791f["player-3"].samples.size(), 2)
	assert_eq(boat._obbb1791f["player-3"].samples[-1].offset, Vector2(-16, 8))


	boat._ofe0f309c([])

	assert_false(boat._obbb1791f.has("player-3"))

func _oc626dfdc() -> void :
	var boat: Boat = _od28c2254()
	var offset: Vector2 = Vector2(16, 0)


	assert_eq(boat._o151cd096(offset), offset)



	boat.set_heading(PI / 2.0)

	var rotated: Vector2 = boat._o151cd096(offset)

	assert_almost_eq(rotated.x, 0.0, 0.001)
	assert_almost_eq(rotated.y, 16.0 * Boat._o0975b1e7, 0.001)


	var recovered: Vector2 = boat._o7d75c6d9(boat.position + rotated)

	assert_almost_eq(recovered.x, 1.0, 0.001)
	assert_almost_eq(recovered.y, 0.0, 0.001)

func _of69d59b6() -> void :
	var boat: Boat = _od28c2254()


	assert_eq(boat._o151cd096(Vector2(16, 0), 0.0), Vector2(16, 0))
	assert_almost_eq(boat._o151cd096(Vector2(0, 16), 0.0).y, 16.0 * Boat._o0975b1e7, 0.001)


	var beam: Vector2 = boat._o151cd096(Vector2(0, 16), - PI / 2.0)

	assert_almost_eq(beam.x, 16.0, 0.001)
	assert_almost_eq(beam.y, 0.0, 0.001)

func _o0e5eec8a() -> void :
	var boat: Boat = _od28c2254()



	var first: PackedVector2Array = boat._o7e8a8fdf(Vector2.ZERO, PI / 4.0)
	var normal: Vector2 = (first[1] - first[0]).orthogonal().normalized()
	var span: Vector2 = Boat._o0e532851(first, normal)
	var clear: PackedVector2Array = []
	var touching: PackedVector2Array = []

	for corner in first:
		clear.append(corner + normal * (span.y - span.x + 1.0))
		touching.append(corner + normal * ((span.y - span.x) * 0.5))

	assert_false(Boat._o3d8362ec(first, clear), "clear along the normal")
	assert_true(Boat._o3d8362ec(first, touching), "half way along the normal")

func _o82621a34() -> void :
	var boat: Boat = _od28c2254("ferry")
	var east: Vector2 = boat.hull.position


	boat.set_heading(PI / 2.0)

	assert_eq(boat.hull.position - east, boat.deck_centres[2] - boat.deck_centres[4], "turned south")


	boat.set_heading(PI)

	assert_eq(boat.hull.position, Vector2( - east.x, east.y), "turned west")


	assert_eq(boat._o170dcd01.position, boat.hull.position)





func _o8c7d20ad(boat: Boat) -> int:
	return floori(float(boat.hull.frame) / boat.frames_per_direction)

func _o995f68c3() -> void :
	var boat: Boat = _od28c2254()


	boat.set_heading(0.0)

	assert_eq(_o8c7d20ad(boat), 2)
	assert_false(boat.hull.flip_h)

	boat.set_heading( - PI / 2.0)

	assert_eq(_o8c7d20ad(boat), 0)

	boat.set_heading(PI / 2.0)

	assert_eq(_o8c7d20ad(boat), 4)


	boat.set_heading(PI)

	assert_eq(_o8c7d20ad(boat), 2)
	assert_true(boat.hull.flip_h)


	boat.set_heading( - PI * 3.0 / 4.0)

	assert_eq(_o8c7d20ad(boat), 1)
	assert_true(boat.hull.flip_h)


	assert_eq(boat.mast.frame, boat.hull.frame)
	assert_true(boat.mast.flip_h)

func _o584c76be() -> void :
	var boat: Boat = _od28c2254()


	var expected: Array = [2, 3, 4, 3, 2, 1, 0, 1]



	for step in range(-16, 17):
		var bearing: float = step * PI / 4.0

		boat.set_heading(bearing)

		assert_eq(boat.orientation, expected[posmod(step, 8)], 
			"bearing %.2f should draw frame %d" % [bearing, expected[posmod(step, 8)]])


	boat.set_heading(PI * 9.0)

	assert_lte(absf(boat.heading), PI + 0.001)

func _o8eaaeea0() -> void :
	var boat: Boat = _od28c2254()
	var now: float = Time.get_ticks_msec() / 1000.0
	var samples: Array = [
		{"time": now - 0.05, "offset": Vector2.ZERO}, 
		{"time": now + 0.05, "offset": Vector2(16, 0)}
	]


	assert_almost_eq(boat._o30a630e8(samples, now).x, 8.0, 0.001)

func _o70c9ca92() -> void :
	var boat: Boat = _od28c2254()
	var now: float = Time.get_ticks_msec() / 1000.0
	var samples: Array = [{"time": now - 5.0, "offset": Vector2(16, 8)}]

	assert_eq(boat._o30a630e8(samples, now), Vector2(16, 8))


	assert_eq(samples.size(), 1)




func _o869a23c9() -> MovementController:
	var body: CharacterBody2D = CharacterBody2D.new()
	var controller: MovementController = MovementController.new()

	add_child_autofree(body)
	controller.initialize(body, null, true)

	return controller

func _o1c6d1450() -> void :
	var controller: MovementController = _o869a23c9()

	controller.sent_deck_history = [{"sequence": 5, "offset": Vector2(1.0, 0.5)}]

	assert_eq(controller._o66a4770b(5, Vector2(1.0, 0.5)), Vector2.ZERO)
	assert_eq(controller.sent_deck_history.size(), 0)
	assert_eq(controller._ob21cedcb, 5)

func _oe78c9ffd() -> void :
	var controller: MovementController = _o869a23c9()


	controller.sent_deck_history = [
		{"sequence": 1, "offset": Vector2(0.0, 0.0)}, 
		{"sequence": 2, "offset": Vector2(-0.3, 0.0)}, 
		{"sequence": 3, "offset": Vector2(-0.6, 0.0)}
	]


	assert_eq(controller._o66a4770b(1, Vector2(0.0, 0.0)), Vector2.ZERO)
	assert_eq(controller._o66a4770b(2, Vector2(-0.3, 0.0)), Vector2.ZERO)
	assert_eq(controller._o66a4770b(3, Vector2(-0.6, 0.0)), Vector2.ZERO)
	assert_eq(controller.sent_deck_history.size(), 0)

func _o8ee12c8c() -> void :
	var controller: MovementController = _o869a23c9()

	controller.sent_deck_history = [
		{"sequence": 7, "offset": Vector2(2.0, 0.0)}, 
		{"sequence": 8, "offset": Vector2(3.0, 0.0)}
	]


	var error: Vector2 = controller._o66a4770b(8, Vector2(2.45, 0.0))

	assert_almost_eq(error.x, -0.55, 0.001)
	assert_almost_eq(error.y, 0.0, 0.001)
	assert_eq(controller.sent_deck_history.size(), 0)

func _o92a6bf0a() -> void :
	var controller: MovementController = _o869a23c9()

	controller.sent_deck_history = [{"sequence": 9, "offset": Vector2.ZERO}]
	controller._ob21cedcb = 10

	assert_eq(controller._o66a4770b(9, Vector2(1.0, 1.0)), Vector2.ZERO)


	assert_eq(controller.sent_deck_history.size(), 1)

func _oaee83a8c() -> void :
	var controller: MovementController = _o869a23c9()

	controller.sent_deck_history = [
		{"sequence": 3, "offset": Vector2.ZERO}, 
		{"sequence": 5, "offset": Vector2(0.2, 0.0)}
	]


	assert_eq(controller._o66a4770b(4, Vector2(0.1, 0.0)), Vector2.ZERO)
	assert_eq(controller.sent_deck_history.size(), 1)
	assert_eq(controller.sent_deck_history[0].sequence, 5)

func _ocaeee9d2() -> void :
	var controller: MovementController = _o869a23c9()

	controller.sent_deck_history = [{"sequence": 1, "offset": Vector2(1.004, 0.0)}]

	assert_eq(controller._o66a4770b(1, Vector2(1.0, 0.0)), Vector2.ZERO)

func _o4a0f2f2e() -> void :
	var controller: MovementController = _o869a23c9()

	controller.main_player = false
	controller._of58a443f(true)

	assert_false(controller.enqueue_snapshot(Vector2(400, 400), 1.0, 1, Vector2.ZERO, true, 0))
	assert_eq(controller.movement_queue.size(), 0)
	assert_eq(controller.entity.position, Vector2.ZERO)




func _o3c53cb62(boat: Boat, opaque: bool) -> void :
	var image: Image = Image.create(64, 64, false, Image.FORMAT_RGBA8)

	image.fill(Color(1, 1, 1, 1) if opaque else Color(0, 0, 0, 0))

	boat.mast.texture = ImageTexture.create_from_image(image)
	boat.mast.hframes = 1
	boat.mast.vframes = 1
	boat.mast.frame = 0

func _oebd99da0() -> void :
	var boat: Boat = _od28c2254()
	var rider: Node2D = autofree(Node2D.new())

	add_child(rider)
	_o3c53cb62(boat, true)


	rider.global_position = boat.mast.global_position + Vector2(0, -4)

	assert_true(boat._oe922da78(rider), "behind painted sail")


	rider.global_position = boat.mast.global_position + Vector2(0, 20)

	assert_false(boat._oe922da78(rider), "in front of the mast")

func _o76fd1918() -> void :
	var boat: Boat = _od28c2254()
	var rider: Node2D = autofree(Node2D.new())

	add_child(rider)
	_o3c53cb62(boat, false)

	rider.global_position = boat.mast.global_position + Vector2(0, -4)

	assert_false(boat._oe922da78(rider))
