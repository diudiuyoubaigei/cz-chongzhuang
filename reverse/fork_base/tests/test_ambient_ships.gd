extends GutTest









var game: GameBase
var stages: QuestStageData
var state: PlayerState
var controller: AmbientController






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const HOME: Vector2i = Vector2i(400, 400)
const BERTH: Vector2i = Vector2i(402, 400)


const _o80eb54f2: Dictionary = {"boat": "gullhaven_ferry", "ms": 375, "trigger": "camera:gullhaven_departure", "travel_x": -30, "travel_ms": 200}


const _oa19ad3dd: Dictionary = {"boat": "gullhaven_supply_ship", "ms": 375, "trigger": "camera:gullhaven_arrival", "travel_x": 24, "travel_ms": 200, "arrive": true}


const _oca5a76b8: Dictionary = {"boat": "gullhaven_ferry", "ms": 375, "trigger": "camera:gullhaven_arrival", "course": "20,10;10,10;10,0", "travel_ms": 60000, "arrive": true}


const _o9c024441: Dictionary = {"boat": "gullhaven_ferry", "ms": 375, "trigger": "camera:gullhaven_arrival", "course": "0,10;10,10", "travel_ms": 1000, "arrive": true}


const _oeb14ab34: int = 2






func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()




func build(ships: Array) -> void :
	var emitters: Array = []

	for entry in ships:
		emitters.append((entry as Dictionary).merged({"kind": "ship", "x": BERTH.x, "y": BERTH.y}))

	game = Fakes._ofd77f1e3(self, HOME)
	stages = Fakes._od32b99a6(-1)
	state = PlayerState.new()
	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary({"emitters": emitters}), stages, state)
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)

	controller.step(AmbientController._o1b2defa3)




func _od8d32ce5(index: int) -> Dictionary:
	return controller._od49a539d._od49a539d[index]




func _o4f4b682c(index: int) -> AmbientShip:
	var node: Variant = _od8d32ce5(index).node

	return node as AmbientShip if is_instance_valid(node) else null


func _oeccabce6() -> Vector2:
	return AmbientStrips.get_anchor({"tile": BERTH})



func _obad762ac() -> void :
	build([_oa19ad3dd])

	var ship: AmbientShip = _o4f4b682c(0)

	assert_not_null(ship, "drawn near the player")
	assert_eq(ship.position, _oeccabce6(), "at its berth")
	assert_eq(ship._o781cf218(), Vector2(192, 144), "a frame is the ship")
	assert_eq(ship.hull.get_rect(), Rect2(0, -144, 192, 144), "standing up from the berth")
	assert_eq(ship.mast.get_rect(), ship.hull.get_rect(), "the mast on the same grid")
	assert_eq(ship.hull.texture.resource_path.get_file(), "gullhaven_supply_ship_hull.png")
	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_supply_ship_mast.png")
	assert_lt(ship.hull.z_index, CharacterAnimation._o0d2ef0fd, "the hull under a character on deck")
	assert_gt(ship.mast.z_index, CharacterAnimation._o0d2ef0fd, "the mast over one")
	assert_eq(ship.hull.frame, BoatSheet.get_frame_index(_oeb14ab34, 0, BoatSheet._o8a02662a), "the east row")
	assert_eq(ship.mast.frame, ship.hull.frame)
	assert_false(ship.hull.flip_h, "facing east as it sails in")



func _o38f07dc5() -> void :
	build([_o80eb54f2, {"boat": "gullhaven_ferry"}])

	var ferry: AmbientShip = _o4f4b682c(0)
	var still: AmbientShip = _o4f4b682c(1)

	assert_eq(ferry.row, _oeb14ab34, "the east row")
	assert_true(ferry.hull.flip_h and ferry.mast.flip_h, "mirrored to face west")
	assert_eq(still.row, _oeb14ab34)
	assert_false(still.hull.flip_h, "due east")
	assert_eq(BoatSheet._o3a362304(AmbientShips._o6f953a83({"travel_y": -5}), BoatSheet._o86600ea1), Vector2i(0, 0), "north, the top row")


func _o9e5e0c7a() -> void :
	build([_oa19ad3dd])

	var ship: AmbientShip = _o4f4b682c(0)
	var first: int = ship.hull.frame

	ship.advance(0.2)

	assert_eq(ship.hull.frame, first, "still the first frame within its time")

	ship.advance(0.2)

	assert_eq(ship.hull.frame, first + 1, "then the next")
	assert_eq(ship.mast.frame, ship.hull.frame, "the mast with it")

	ship.advance(0.375 * 6)

	assert_eq(ship.hull.frame, first + 7, "along the whole row")

	ship.advance(0.375)

	assert_eq(ship.hull.frame, first, "and round again")



func _of10cb2e4() -> void :
	build([_o80eb54f2.merged({"travel_ms": 5000}, true)])

	var ship: AmbientShip = _o4f4b682c(0)
	var hull: Sprite2D = ship.hull
	var rect: Rect2 = hull.get_rect()
	var frame: int = hull.frame

	StateHub.camera_path_requested.emit("gullhaven_departure")

	ship.advance(AmbientShip._of2d53291 * BoatSheet._o8a02662a)

	assert_eq(ship.hull, hull, "the same nodes")
	assert_eq(hull.texture.resource_path.get_file(), "gullhaven_ferry_sailing_hull.png", "sails set")
	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_ferry_sailing_mast.png")
	assert_eq(hull.get_rect(), rect, "on the same frame")
	assert_eq(hull.frame, BoatSheet.get_frame_index(_oeb14ab34, ship.column, BoatSheet._o8a02662a), "at the bob's place in the row")
	assert_eq(frame, BoatSheet.get_frame_index(_oeb14ab34, 0, BoatSheet._o8a02662a), "which started at the row's first frame")
	assert_true(hull.flip_h, "still facing west")

	StateHub.camera_path_ended.emit("gullhaven_departure")

	assert_eq(hull.texture.resource_path.get_file(), "gullhaven_ferry_hull.png", "moored again at its berth")
	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_ferry_mast.png")



func _o2203aa99() -> void :
	build([_oa19ad3dd.merged({"travel_ms": 5000}, true)])

	var ship: AmbientShip = _o4f4b682c(0)
	var moored: float = ship._o18ade620().position.y

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	assert_eq(ship.columns.size(), BoatSheet._o8a02662a, "the sailing art never lifts, so the whole row plays")

	for step in 16:
		ship.advance(0.2)

		assert_eq(ship._o18ade620().position.y, moored, "on its waterline at %.1f s" % ((step + 1) * 0.2))

	StateHub.camera_path_ended.emit("gullhaven_arrival")

	assert_eq(ship.columns.size(), BoatSheet._o8a02662a, "the whole row at its berth")

	for step in BoatSheet._o8a02662a:
		ship.advance(0.375)

		assert_eq(ship._o18ade620().position.y, moored, "the moored bob never lifts it either")



func _od5969932() -> void :
	var ship: AmbientShip = AmbientShip.create("gullhaven_supply_ship", 0.0)

	ship._od47287ca(true, false)

	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_supply_ship_sailing_mast.png", "set at once, coming in from sea")

	ship._od47287ca(false)

	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_supply_ship_furl_mast.png", "the furl plays as it lands")
	assert_eq(ship.mast.frame, BoatSheet.get_frame_index(_oeb14ab34, 0, BoatSheet._o8a02662a), "from sails set")
	assert_eq(ship.hull.texture.resource_path.get_file(), "gullhaven_supply_ship_hull.png", "over the moored hull")

	var shown: Array[int] = [ship.mast.frame]
	var expected: Array[int] = []

	for step in BoatSheet._o8a02662a:
		ship.advance(AmbientShip._of2d53291)

		if ship._o58dd515c():
			shown.append(ship.mast.frame)


	for index in ship._o71681946():
		expected.append(BoatSheet.get_frame_index(_oeb14ab34, index, BoatSheet._o8a02662a))

	assert_eq(shown, expected, "a frame at a time toward furled")
	assert_false(ship._o58dd515c(), "then done")
	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_supply_ship_mast.png", "the moored pair again")
	assert_eq(ship.mast.frame, ship.hull.frame, "back on the bob")

	ship.free()



func _o6cd60b38() -> void :
	build([_o80eb54f2.merged({"travel_ms": 5000}, true)])

	var ship: AmbientShip = _o4f4b682c(0)

	StateHub.camera_path_requested.emit("gullhaven_departure")

	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_ferry_furl_mast.png", "the sails go out")
	assert_eq(ship._oacc3274b(), ship._o71681946(), "from furled")

	ship.advance(AmbientShip._of2d53291 * 3.0)

	var column: int = ship._oacc3274b()

	ship.face(ship.bearing)

	assert_eq(ship._oacc3274b(), column, "a turn keeps the furl where it was")

	ship.advance(AmbientShip._of2d53291 * BoatSheet._o8a02662a)

	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_ferry_sailing_mast.png", "then set")


func _odd60252e() -> void :
	var ship: AmbientShip = AmbientShip.create("gullhaven_ferry", 0.0)

	ship._od47287ca(true)
	ship.advance(AmbientShip._of2d53291 * 2.0)

	var column: int = ship._oacc3274b()

	ship._od47287ca(false)

	assert_eq(ship._oacc3274b(), column, "no jump back to sails set")

	ship.advance(AmbientShip._of2d53291 * BoatSheet._o8a02662a)

	assert_false(ship._o58dd515c(), "furled again")
	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_ferry_mast.png")

	ship.free()


func _o646336ac() -> void :
	build([_o80eb54f2.merged({"travel_ms": 5000}, true)])

	var ship: AmbientShip = _o4f4b682c(0)

	StateHub.camera_path_requested.emit("gullhaven_departure")
	StateHub.camera_path_ended.emit("gullhaven_departure")

	assert_false(ship._o58dd515c(), "no furl")
	assert_eq(ship.mast.texture.resource_path.get_file(), "gullhaven_ferry_mast.png", "moored")



func _of7c9a18f() -> void :
	build([_o9c024441])

	var ship: AmbientShip = _o4f4b682c(0)
	var record: Dictionary = _od8d32ce5(0)

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	var passenger: NPC = record.passenger as NPC

	assert_eq(passenger.position, AmbientShips._o8815eb5f.gullhaven_ferry[2], "on the east row's deck")

	controller._od49a539d._oa5e550fb(0.9, record)

	assert_eq(ship.row, 1, "on the north-west row")
	assert_eq(passenger.position, AmbientShips._o8815eb5f.gullhaven_ferry[1], "on that row's deck")

	StateHub.camera_path_ended.emit("gullhaven_arrival")


func _o37fd4a74() -> void :
	var ship: AmbientShip = AmbientShip.create("gullhaven_ferry", 0.0)

	ship._oa434296a = {BoatSheet._o39761fef: null, BoatSheet._od1e99f6d: null}
	ship._od47287ca(true)

	assert_eq(ship.hull.texture.resource_path.get_file(), "gullhaven_ferry_hull.png")

	ship.free()





func _ob56478f8(key: String, mirrored: bool) -> Rect2:
	var image: Image = Image.load_from_file(ProjectSettings.globalize_path("res://images/sprites/vehicles/boats/%s_hull.png" % key))
	var size: Vector2i = Vector2i(image.get_width() / BoatSheet._o8a02662a, image.get_height() / BoatSheet._o86600ea1)
	var used: Rect2 = Rect2(image.get_region(Rect2i(Vector2i(0, _oeb14ab34 * size.y), size)).get_used_rect())

	if mirrored:
		used.position.x = size.x - used.end.x

	return Rect2(used.position - Vector2(0, size.y), used.size)



func _o444ba099() -> void :
	build([_oa19ad3dd])

	var ship: AmbientShip = _o4f4b682c(0)

	assert_eq(ship.wake.get_parent(), ship.hull, "perched on the hull, as on a boat")
	assert_true(ship.wake.show_behind_parent, "drawn behind it")
	assert_eq(ship.wake.boat, ship, "measuring the ship")
	assert_false(ship.wake.is_processing(), "asleep at the berth")
	assert_false(ship.wake.visible, "and not drawn")




func _o8d74f8d7() -> void :
	build([_oa19ad3dd.merged({"travel_ms": 5000}, true), _o80eb54f2.merged({"travel_ms": 5000}, true)])

	StateHub.camera_path_requested.emit("gullhaven_arrival")
	StateHub.camera_path_requested.emit("gullhaven_departure")

	for index in [0, 1]:
		var ship: AmbientShip = _o4f4b682c(index)
		var west: bool = index == 1
		var bounds: Rect2 = _ob56478f8("gullhaven_ferry_sailing" if west else "gullhaven_supply_ship_sailing", west)
		var wake: BoatWake = ship.wake
		var course: Vector2 = Vector2.LEFT if west else Vector2.RIGHT
		var seat: Vector2 = course.orthogonal() * wake.wake_offset.x + course * wake.wake_offset.y
		var stern: float = bounds.end.x if west else bounds.position.x

		assert_eq(ship._o18ade620(), bounds, "measured off the sailing hull")
		var hull_scale: float = bounds.size.y / AmbientShip._o00a7ae68

		assert_almost_eq(wake.wake_scale, sqrt(hull_scale), 0.001, "the foam scaled by the root of the hull")
		assert_almost_eq(wake.half_beam, AmbientShip._o5de44aea * hull_scale, 0.001, "the beam by the hull")
		assert_almost_eq(wake.bow_reach, bounds.size.x - BoatWake._o1470e0c4, 0.001, "the bow wave at the stem")
		assert_almost_eq(seat.x - course.x * BoatWake._o1470e0c4, stern, 0.001, "the churn at the stern")
		assert_almost_eq(seat.y, bounds.end.y - wake.half_beam, 0.001, "on the keel line")



func _ofcdb7fc3() -> void :
	build([_o80eb54f2.merged({"travel_ms": 2000}, true)])

	var wake: BoatWake = _o4f4b682c(0).wake

	wake.game = game

	StateHub.camera_path_requested.emit("gullhaven_departure")

	assert_true(wake.visible and wake.is_processing(), "roused as it sets sail")

	await wait_seconds(1.2)

	assert_eq(wake._o641ef413, 0, "nothing stamped ashore")

	game.free()
	build([_o80eb54f2.merged({"travel_ms": 2000}, true)])

	wake = _o4f4b682c(0).wake
	wake.game = game


	(game.get("map") as Fakes.FakeMap)._oa63910ba(Rect2i(BERTH.x - 40, BERTH.y - 20, 50, 30))

	StateHub.camera_path_requested.emit("gullhaven_departure")

	await wait_seconds(1.2)

	assert_gt(wake._o641ef413, 0, "churn laid along the course")
	assert_lt(wake.course.x, 0.0, "measured off the ship sailing west")

	StateHub.camera_path_ended.emit("gullhaven_departure")

	await wait_seconds(BoatWake._o84e3c6a5 + 0.3)

	assert_false(wake.is_processing() or wake.visible, "asleep at the berth once faded")




func _o38956e57() -> void :
	build([_o80eb54f2.merged({"travel_ms": 2000}, true)])

	var wake: BoatWake = _o4f4b682c(0).wake

	wake.game = game

	(game.get("map") as Fakes.FakeMap)._oa63910ba(Rect2i(BERTH.x - 40, BERTH.y - 20, 50, 30))

	StateHub.camera_path_requested.emit("gullhaven_departure")

	await wait_seconds(1.2)

	var sailed: float = _oeccabce6().distance_to(_o4f4b682c(0).position)

	assert_gt(wake.wake_scale, 1.0, "a hull larger than the boat")
	assert_gt(wake._o641ef413, 2, "several puffs laid")
	assert_almost_eq(float(wake._o641ef413), floorf(sailed / (BoatWake._o3b348333 * wake.wake_scale)), 1.0, "spaced by the scale")

	assert_eq(wake.material.get_shader_parameter("churn_across"), BoatWake._o2faa23db, "the boat churn size for the grain")
	assert_eq(wake.material.get_shader_parameter("arm_across"), BoatWake._o1d5d35f4, "the boat crest size for the grain")


func _ofd2f56f9() -> void :
	build([_oa19ad3dd])

	controller._of78400c8 = Fakes._o0cb082c0(HOME + Vector2i(90, 0))
	controller.step(AmbientController._o1b2defa3)

	assert_null(_o4f4b682c(0), "let go far away")

	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.step(AmbientController._o1b2defa3)

	assert_not_null(_o4f4b682c(0), "drawn again on return")




func _oe21f677c() -> void :
	var worn: Array[Dictionary] = StateHub.equipment.slots.duplicate()

	StateHub.equipment.slots.assign([{"type": Modules.Equipment.Weapon, "key": "coppersword"}])

	build([_o80eb54f2])

	var player: Fakes.FakeWalker = game.get("player") as Fakes.FakeWalker
	var ship: AmbientShip = _o4f4b682c(0)

	state.appearance = {"skin_type": 0, "skin_colour": 0, "hair_type": 1, "hair_colour": 0, "eyes_type": 0, "eyes_colour": 0, "chest_type": 0, "chest_colour": 0, "legs_type": 0}
	player.place(BERTH + Vector2i(3, -1))

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	assert_null(_od8d32ce5(0).course, "not on the arrival")

	StateHub.camera_path_requested.emit("gullhaven_departure")

	var passenger: NPC = _od8d32ce5(0).passenger as NPC
	var rig: PlayerAnimation = passenger.animation as PlayerAnimation

	StateHub.equipment.slots.assign(worn)

	assert_eq(passenger.get_parent(), ship, "the berthed ship sails")
	assert_eq(passenger.position, player.position - _oeccabce6(), "the doll stands where the player stood")
	assert_eq(rig.hair_type, 1, "with their look")
	assert_eq((rig.equipments[Modules.Equipment.Weapon] as Equipment).key, "coppersword", "and their gear")
	assert_eq(rig.orientation, Orientation.Points.Right, "facing the island as the ferry sails west")
	assert_false(player.visible, "the real player is hidden")

	await wait_seconds(0.1)

	assert_lt(ship.position.x, _oeccabce6().x, "sailing west")

	await wait_seconds(0.3)

	assert_eq(_o4f4b682c(0), ship, "the same ship")
	assert_eq(ship.position, _oeccabce6(), "at its berth again")
	assert_false(is_instance_valid(passenger), "the doll gone")
	assert_true(player.visible, "and the player shows again")



func _o8d0fbb04() -> void :
	build([_oa19ad3dd])

	var player: Fakes.FakeWalker = game.get("player") as Fakes.FakeWalker
	var ship: AmbientShip = _o4f4b682c(0)

	player.place(BERTH + Vector2i(3, -1))

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	var passenger: NPC = _od8d32ce5(0).passenger as NPC

	assert_eq(ship.position, _oeccabce6() - Vector2(24, 0) * MapParser.tile_size, "it sets out from sea")
	assert_eq(ship.hull.texture.resource_path.get_file(), "gullhaven_supply_ship_sailing_hull.png", "under sail")
	assert_eq(passenger.position, player.position - _oeccabce6(), "the doll stands where the player stands on board")
	assert_eq((passenger.animation as PlayerAnimation).orientation, Orientation.Points.Right, "looking ahead as it sails east")
	assert_false(passenger.interaction_area.monitorable, "nothing walks up to the doll")
	assert_false(player.visible, "the real player is hidden")

	await wait_seconds(0.3)

	assert_eq(_o4f4b682c(0), ship, "the same ship")
	assert_eq(ship.position, _oeccabce6(), "at its berth")
	assert_eq(ship.hull.texture.resource_path.get_file(), "gullhaven_supply_ship_hull.png", "moored")
	assert_true(player.visible, "and the player stands on it")
	assert_eq(player.modulate.a, 1.0, "at full opacity")


func _o98db3774() -> void :
	build([_o80eb54f2.merged({"travel_ms": 5000}, true)])

	var player: Fakes.FakeWalker = game.get("player") as Fakes.FakeWalker

	StateHub.camera_path_requested.emit("gullhaven_departure")

	await wait_seconds(0.1)

	StateHub.camera_path_ended.emit("gullhaven_arrival")

	assert_not_null(_od8d32ce5(0).course, "another path ending leaves it sailing")

	StateHub.camera_path_ended.emit("gullhaven_departure")

	assert_null(_od8d32ce5(0).course, "landed")
	assert_eq(_o4f4b682c(0).position, _oeccabce6(), "at its berth")
	assert_true(player.visible, "the player shows again")



func _oa3846a32() -> void :
	build([_o80eb54f2.merged({"travel_ms": 5000}, true)])

	var player: Fakes.FakeWalker = game.get("player") as Fakes.FakeWalker

	StateHub.camera_path_requested.emit("gullhaven_departure")

	var passenger: NPC = _od8d32ce5(0).passenger as NPC

	assert_eq(passenger.position, AmbientShips._o8815eb5f.gullhaven_ferry[2], "on the deck")
	assert_true(player.visible, "the player is still where they stood")
	assert_eq(passenger.modulate.a, 0.0, "and the doll not yet drawn")

	await wait_seconds(AmbientShips._ob3962a33 * 0.5)

	assert_between(player.modulate.a, 0.01, 0.99, "the player fading out")
	assert_between(passenger.modulate.a, 0.01, 0.99, "as the doll fades in")

	await wait_seconds(AmbientShips._ob3962a33 * 0.5 + 0.1)

	assert_false(player.visible, "then the player is hidden")
	assert_eq(player.modulate.a, 1.0, "back at their own opacity for later")
	assert_eq(passenger.modulate.a, 1.0, "and the doll stands on deck")

	StateHub.camera_path_ended.emit("gullhaven_departure")

	assert_true(player.visible, "the ferry done, the player shows again")



func _o11f94df1() -> void :
	build([_oca5a76b8])

	var route: Dictionary = AmbientShips._o375e26e0(_od8d32ce5(0).entry)
	var tile: float = float(MapParser.tile_size)
	var corner: Vector2 = _oeccabce6() + Vector2(10, 10) * tile
	var bend: float = route.starts[1]
	var middle: Vector2 = AmbientShips._o3ed4dd65(route, bend + route.segments[1].length / 2.0)
	var before: Vector2 = AmbientShips._o3ed4dd65(route, bend - 1.0)
	var at: Vector2 = AmbientShips._o3ed4dd65(route, bend)
	var after: Vector2 = AmbientShips._o3ed4dd65(route, bend + 1.0)

	assert_eq(route.segments.size(), 3, "a leg from each waypoint to the next, the berth last")
	assert_eq(AmbientShips._o3ed4dd65(route, 0.0), _oeccabce6() + Vector2(20, 10) * tile, "it sets out from the first")
	assert_eq(AmbientShips._o3ed4dd65(route, route.length), _oeccabce6(), "and ends at its berth")
	assert_between(route.length, 28.0 * tile, 30.0 * tile, "the legs' length, the bends cutting a little off")
	assert_almost_eq(middle, _oeccabce6() + Vector2(10, 5) * tile, Vector2(0.5, 0.5), "straight on between the bends")
	assert_gt(at.distance_to(corner), 1.0, "the bend is rounded, not the corner")
	assert_lt(absf((at - before).angle_to(after - at)), 0.1, "the heading turns smoothly through it")
	assert_eq(AmbientShips._o8e04d44b(route, bend - 1.0), 0, "the first leg up to the bend's middle")
	assert_eq(AmbientShips._o8e04d44b(route, bend + 1.0), 1, "the next after it")
	assert_almost_eq(route.bearings[1], - PI / 2.0, 0.0001, "the middle leg runs north")



func _of4f0c464() -> void :
	build([_o9c024441])

	var ship: AmbientShip = _o4f4b682c(0)
	var record: Dictionary = _od8d32ce5(0)
	var start: Vector2 = _oeccabce6() + Vector2(0, 10) * MapParser.tile_size

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	var length: float = (record.route as Dictionary).length

	assert_eq(ship.position, start, "it sets out from its first waypoint")
	assert_false(ship.hull.flip_h, "facing east on the first leg")
	assert_almost_eq(ship._o4e719912, length / MapParser.tile_size, 0.001, "its way is the course over its time")

	await wait_seconds(0.2)

	assert_between(ship.position.x - start.x, 1.0, length * 0.15, "gathering way gently, behind an even pace")
	assert_eq(ship.position.y, start.y, "along the first leg")

	controller._od49a539d._oa5e550fb(0.9, record)

	assert_eq(record.leg, 1, "on the leg in")
	assert_true(ship.hull.flip_h and ship.mast.flip_h, "mirrored, sailing north-west")
	assert_eq(ship.row, AmbientShip._o91394165(PI * -0.75, ship._o06fabd7a).x, "in the row nearest that way with art")

	StateHub.camera_path_ended.emit("gullhaven_arrival")

	assert_eq(ship.position, _oeccabce6(), "at its berth")
	assert_null(record.route)
	assert_true(ship.hull.flip_h, "lying the way it came in")


func _o15d5eb36() -> void :
	var ferry: Dictionary = _o80eb54f2.merged({"tile": BERTH})

	assert_eq(AmbientShips.get_waypoints(ferry), [] as Array[Vector2])
	assert_eq(AmbientShips._o375e26e0(ferry).length, 0.0, "nothing to steer along")
	assert_eq(AmbientShips.get_heading(ferry), Vector2(-30, 0), "its way is its travel")
	assert_eq(AmbientShips._o6f953a83(_oa19ad3dd), 0.0, "the supply ship faces east")


func _obdaccbb1() -> void :
	var read: Array[Vector2] = AmbientShips.get_waypoints({"course": " 5,0 ; ;x,1;3,-2;7"})

	assert_eq(read, [Vector2(5, 0), Vector2(3, -2)] as Array[Vector2])



func _o0543c386() -> void :
	var east: Array[int] = [_oeb14ab34]
	var every: Array[int] = [0, 1, 2, 3, 4]
	var image: Image = Image.create(8 * 4, BoatSheet._o86600ea1 * 4, false, Image.FORMAT_RGBA8)

	image.set_pixel(5, 4 + 2, Color.WHITE)

	assert_eq(AmbientShip._o91394165(PI, east), Vector2i(_oeb14ab34, 1), "west: the east row mirrored")
	assert_eq(AmbientShip._o91394165( - PI * 0.6, east), Vector2i(_oeb14ab34, 1), "north by west: west")
	assert_eq(AmbientShip._o91394165( - PI * 0.4, east), Vector2i(_oeb14ab34, 0), "north by east: east")
	assert_eq(AmbientShip._o91394165( - PI / 2.0, east), Vector2i(_oeb14ab34, 0), "due north: east, the first of two as near")
	assert_eq(AmbientShip._o91394165( - PI * 0.75, east), Vector2i(_oeb14ab34, 1), "north-west: west")
	assert_eq(AmbientShip._o91394165( - PI * 0.75, every), Vector2i(1, 1), "with every row drawn, north-east mirrored")
	assert_eq(AmbientShip._o3f83899f(ImageTexture.create_from_image(image)), [1] as Array[int], "only the row with pixels")
	assert_eq(AmbientShip._o3f83899f(null), every, "every row when there is nothing to read")



func _o275fbdb3() -> void :
	CameraPathPlayer._o492dc419.clear()

	build([_o80eb54f2.merged({"travel_ms": 60000}, true), _o9c024441.merged({"travel_ms": 60000}, true)])

	var player: Fakes.FakeWalker = game.get("player") as Fakes.FakeWalker
	var path_player: CameraPathPlayer = CameraPathPlayer.new()
	var raw: Dictionary = Utils.parse_file(Fakes._ob4e76982)

	path_player.game = game
	path_player.paths = CameraPathPlayer._o6d266805(raw)
	path_player.fades = CameraPathPlayer._o933c522a(raw)
	path_player.character = "tester"
	path_player.set_process(false)

	game.add_child(path_player)
	game.set("camera_path", path_player)

	StateHub.camera_path_requested.emit("gullhaven_departure")

	assert_not_null(_od8d32ce5(0).course, "the ferry sails off")

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	assert_null(_od8d32ce5(1).course, "the arrival waits for the screen")
	assert_true(_od8d32ce5(1).waiting)

	path_player.finish()

	assert_eq(path_player._odaffe3b4, "gullhaven_arrival", "the camera handed over")

	await wait_frames(2)

	assert_null(_od8d32ce5(0).course, "the ferry landed")
	assert_not_null(_od8d32ce5(1).course, "the arrival sails")
	assert_eq(_od8d32ce5(1).rider, player, "carrying the player")
	assert_false(player.visible, "who stays hidden")

	path_player.finish()

	assert_null(_od8d32ce5(1).course, "landed with its path")
	assert_true(player.visible, "and the player shows")

	CameraPathPlayer._o492dc419.clear()
