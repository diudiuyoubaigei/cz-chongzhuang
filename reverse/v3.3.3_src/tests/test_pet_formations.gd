extends GutTest




















var saved_instance: String = ""
var saved_fade_duration: float = 0.0
var saved_pet_definitions: Dictionary = {}


var saved_packer: RefCounted = null






const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"
const _ofe7f9e0c: String = "res://scenes/entities/pet.tscn"
const _ofcd39658: String = "res://scenes/entities/player.tscn"


const OWN_INSTANCE: String = "1-own"
const PET_INSTANCE: String = "7-pet"
const TILE: float = 16.0


const _o9f483d1a: Array[String] = ["orbit", "v_flight", "conga", "honor_guard", "frolic", "pinwheel"]


const _o67831618: float = 0.01



const _o86f26b2b: int = 5
const _o3ef6f912: int = 220
const _o0fd70c40: int = 120


const _o7682c88a: int = 45
const _o252b7ce5: int = 15


const _o2e4afeea: int = 6
const _o1e96a471: int = 9
const _o30fa7ee1: int = 12



const _o821f3e83: float = 0.75
const _od875c408: int = 20



const _o7aaca333: float = 0.5
const _oe97bd176: float = 0.25
const _o2cd19676: Array[String] = ["a laggy link", "turns and zig-zags", "stop and start", "turning in place"]


const _oe8fb3241: int = 30



const _o3f79cd78: Array[Vector2i] = [
	Vector2i(40, 40), Vector2i(52, 40), Vector2i(52, 48), Vector2i(44, 48), Vector2i(44, 56), Vector2i(56, 56), 
	Vector2i(56, 44), Vector2i(64, 44), Vector2i(58, 44), Vector2i(64, 44), Vector2i(64, 46), Vector2i(66, 46), 
	Vector2i(66, 48), Vector2i(68, 48), Vector2i(68, 50), Vector2i(70, 50)
]
const _o1bbf310d: Array[Vector2i] = [Vector2i(40, 40), Vector2i(60, 40)]
const _o0616c017: int = 14
const _o67e0268e: Array[Vector2i] = [
	Vector2i(50, 46), Vector2i(58, 46), Vector2i(58, 50), Vector2i(52, 50), Vector2i(52, 47), Vector2i(56, 47), 
	Vector2i(54, 47), Vector2i(54, 49), Vector2i(55, 49), Vector2i(55, 48), Vector2i(57, 48)
]




const _oefeb33f0: Array[Vector2i] = [Vector2i(40, 40), Vector2i(60, 40), Vector2i(40, 40), Vector2i(40, 50)]
const _o6a703786: Array[Vector2i] = [Vector2i(40, 40), Vector2i(52, 40), Vector2i(52, 46), Vector2i(52, 40), Vector2i(40, 40)]
const _oce4a92cf: Array[Vector2i] = [Vector2i(40, 40), Vector2i(46, 40)]
const _o269f6016: Array[Vector2i] = [Vector2i(58, 40), Vector2i(64, 40)]
const _o47327f2f: int = 10
const _o1ebabd81: Array[Vector2i] = [Vector2i(48, 45), Vector2i(64, 45), Vector2i(64, 42), Vector2i(64, 45), Vector2i(48, 45)]
const _od9238271: Array[Vector2i] = [
	Vector2i(40, 40), Vector2i(48, 40), Vector2i(48, 46), Vector2i(44, 46), Vector2i(44, 50), Vector2i(52, 50)
]


const _o74cc1832: Dictionary = {
	0: {"id": 0, "key": "rat", "name": "Pip", "summon_index": 0, "formation_spot": 2}, 
	1: {"id": 1, "key": "cat", "name": "Mo", "summon_index": 1, "formation_spot": 0}, 
	2: {"id": 2, "key": "doggo", "name": "", "summon_index": 2, "formation_spot": 1}
}


const _o0691d734: Dictionary = {
	3: {"id": 3, "key": "raccoon", "name": "", "summon_index": 0, "formation_spot": 0}, 
	7: {"id": 7, "key": "raccoon", "name": "", "summon_index": 1, "formation_spot": 1}
}


const PIP: Dictionary = {
	"id": 0, "key": "rat", "name": "Pip", "level": 14, "experience": 261000, "level_start": 253500, "level_next": 294000, 
	"satiety": 52000, "satiety_max": 100000, "well_fed_until": 0, "summon_index": 0, "perks_active": true, 
	"slots_open": 3, "slots_max": 6, "perks": ["", "", "", "", "", ""], "pack_size": 0, "pack_used": 0
}








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

	saved_pet_definitions = Utils.pet_definitions
	Utils.pet_definitions = {"pets": saved_pet_definitions.get("pets", {}), "perks": saved_pet_definitions.get("perks", {})}


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration
	Utils.pet_definitions = saved_pet_definitions


func _o7594f807() -> void :
	saved_instance = Modules.INSTANCE
	Modules.INSTANCE = OWN_INSTANCE

	saved_packer = Network.packer
	Network.packer = EchoPacker.new()

	Network.send_queue.clear()


func _o8d502f94() -> void :
	Modules.INSTANCE = saved_instance
	StateHub.pets = {}
	StateHub._o76d6ef83 = PetFormation.TRAIL
	StateHub._od650a7c6.clear()
	StateHub._ob54e031b = false
	Network.send_queue.clear()
	Network.packer = saved_packer
	Pet.formation_tracks.clear()


	await wait_process_frames(1)







func make_frame(slot: int, count: int) -> PetFormation.Frame:
	var frame: PetFormation.Frame = PetFormation.Frame.new()

	frame.slot = slot
	frame.count = count
	frame.time = 1764331200.25
	frame.origin = Vector2(400, 300)
	frame.heading = Vector2.RIGHT
	frame.spin = 0.7
	frame._ofc6b6da1 = PetFormation.get_seed(PET_INSTANCE)
	frame.tile = TILE

	for step in range(1, 20):
		frame.path.append(frame.origin - Vector2(step * TILE * 0.5, 0))

	return frame




func _oa2d2261a(key: String) -> Dictionary:
	return PetFormation._o5099e668[key]




func _oec086a8b(known: Array) -> void :
	for id in Node.get_orphan_node_ids():
		var stray: Node = instance_from_id(id) as Node

		if not known.has(id) and stray != null and stray.get_parent() == null and not stray.is_queued_for_deletion():
			autofree(stray)





func _ofbabe0f2(formation: String, at: Vector2) -> EntityController:
	var known: Array = Node.get_orphan_node_ids()
	var controller: EntityController = EntityController.new()
	var owner_player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var pet: Pet = (load(_ofe7f9e0c) as PackedScene).instantiate() as Pet

	owner_player.instance = OWN_INSTANCE
	owner_player.position = at
	controller.add_child(owner_player)
	controller.entities[OWN_INSTANCE] = owner_player

	add_child_autofree(controller)
	_o622a814b(controller, PET_INSTANCE, 0, formation)

	_oec086a8b(known)

	return controller







func _o622a814b(controller: EntityController, instance: String, slot: int, formation: String) -> Pet:
	var pet: Pet = (load(_ofe7f9e0c) as PackedScene).instantiate() as Pet

	pet.instance = instance
	pet.key = "rat"
	pet.owner_instance = OWN_INSTANCE
	pet.position = controller.find(OWN_INSTANCE).position + Vector2(0, -2 * TILE)
	controller.add_child(pet)
	controller.entities[instance] = pet

	pet.set_sprite("pets", "rat", "")
	pet._oc6866f4a(slot, formation)

	return pet


func _o1d5b0441() -> Array[IncomingPacket]:
	var sent: Array[IncomingPacket] = []

	for sealed in Network.send_queue:
		sent.append(IncomingPacket.new(sealed))

	return sent


func _o59d8411a() -> Profile:
	var host: Control = Control.new()

	host.size = Vector2(800, 450)
	add_child_autofree(host)

	var profile: Profile = (load(_o11c8df74) as PackedScene).instantiate() as Profile

	host.add_child(profile)

	StateHub.pets = {0: PIP.duplicate(true)}
	StateHub._o1b5342b0 = 2

	profile.show()
	profile._o6724214b(PetHandler._o45c397c3)


	Network.send_queue.clear()

	return profile




func _oadc20175() -> void :
	for key in _o9f483d1a:
		var definition: Dictionary = _oa2d2261a(key)

		for slot in 5:
			var first: Vector2 = PetFormation.get_offset(definition, make_frame(slot, 5))
			var second: Vector2 = PetFormation.get_offset(definition, make_frame(slot, 5))

			assert_eq(first, second, "%s slot %d gives one answer" % [key, slot])
			assert_true(first.is_finite(), "%s slot %d is a real offset" % [key, slot])


func _of39f2235() -> void :
	assert_false(PetFormation._oc0eda819(_oa2d2261a("trail")), "Trail is the server's")
	assert_false(PetFormation._oc0eda819({"pattern": "spiral"}), "an unknown pattern is the server's")

	for key in _o9f483d1a:
		assert_true(PetFormation._oc0eda819(_oa2d2261a(key)), "%s is drawn" % key)


func _oc8ba6335() -> void :
	assert_eq(PetFormation.get_seed(PET_INSTANCE), PetFormation.get_seed(PET_INSTANCE), "one instance, one seed")
	assert_ne(PetFormation.get_seed("7-pet"), PetFormation.get_seed("8-pet"), "two pets, two seeds")

	var frame: PetFormation.Frame = make_frame(1, 3)
	var mine: Vector2 = PetFormation.frolic(frame, _oa2d2261a("frolic"))

	frame._ofc6b6da1 = PetFormation.get_seed("8-pet")

	assert_ne(PetFormation.frolic(frame, _oa2d2261a("frolic")), mine, "another pet frolics its own way")


func _o14dab6b6() -> void :
	var definition: Dictionary = _oa2d2261a("orbit")
	var radius: float = float(definition.radius) * TILE

	for count in [2, 3, 5]:
		var offsets: Array[Vector2] = []

		for slot in count:
			offsets.append(PetFormation.orbit(make_frame(slot, count), definition))

		for slot in count:
			var next: Vector2 = offsets[(slot + 1) % count]
			var gap: float = absf(wrapf(next.angle() - offsets[slot].angle(), 0.0, TAU))

			assert_almost_eq(offsets[slot].length(), radius, _o67831618, "slot %d of %d on the ring" % [slot, count])
			assert_almost_eq(gap, TAU / count, 0.0001, "slot %d of %d a share of the turn from the next" % [slot, count])


func _o1718adf6() -> void :
	var definition: Dictionary = _oa2d2261a("conga")
	var spacing: float = float(definition.spacing) * TILE
	var frame: PetFormation.Frame = make_frame(0, 5)


	for slot in 5:
		frame.slot = slot

		var point: Vector2 = frame.origin + PetFormation.conga(frame, definition)

		assert_almost_eq(point.distance_to(frame.origin), spacing * (slot + 1), _o67831618, "slot %d along the straight" % slot)
		assert_almost_eq(point.y, frame.origin.y, _o67831618, "and on the path")


	frame.path = PackedVector2Array([frame.origin - Vector2(TILE, 0), frame.origin + Vector2( - TILE, 10 * TILE)])

	var previous: Vector2 = frame.origin
	var walked: float = 0.0

	for slot in 5:
		frame.slot = slot

		var point: Vector2 = frame.origin + PetFormation.conga(frame, definition)

		walked += previous.distance_to(point)
		previous = point



		assert_true(walked <= spacing * (slot + 1) + _o67831618, "slot %d is no further than its share of the path" % slot)

	assert_almost_eq(previous.x, frame.origin.x - TILE, _o67831618, "the last pet is on the leg below the corner")
	assert_almost_eq(previous.y, frame.origin.y + 5 * spacing - TILE, _o67831618, "at the path distance from the owner")


func _o30fbbf0d() -> void :
	var definition: Dictionary = _oa2d2261a("honor_guard")
	var frame: PetFormation.Frame = make_frame(0, 4)
	var left: Vector2 = PetFormation.honor_guard(frame, definition)

	frame.slot = 1

	var right: Vector2 = PetFormation.honor_guard(frame, definition)

	assert_almost_eq(left.x, 0.0, _o67831618, "the first pair stands level with the owner")
	assert_almost_eq(left.y, - right.y, _o67831618, "one each side")


	frame._of36bf8db = func(point: Vector2) -> bool: return absf(point.y - frame.origin.y) < TILE / 2.0

	for slot in 4:
		frame.slot = slot

		var folded: Vector2 = PetFormation.honor_guard(frame, definition)

		assert_almost_eq(folded.y, 0.0, _o67831618, "slot %d in the one file" % slot)
		assert_lt(folded.x, 0.0, "behind the owner")


func _o2fa64ea9() -> void :
	var frame: PetFormation.Frame = make_frame(2, 3)

	frame.velocity = Vector2.RIGHT * TILE * 4.0

	assert_eq(PetFormation.frolic(frame, _oa2d2261a("frolic")), PetFormation._obf06989b(frame), "Frolic catches up")
	assert_eq(PetFormation.pinwheel(frame, _oa2d2261a("pinwheel")), PetFormation._obf06989b(frame), "Pinwheel trails")
	assert_lt(PetFormation._obf06989b(frame).x, 0.0, "behind the owner")


func _ob7d10328() -> void :
	var definition: Dictionary = _oa2d2261a("orbit")
	var time: float = 1764331200.0
	var spin: float = PetFormation._o520b5cd4(time, definition) + 1.0

	for step in 600:
		time += 0.05
		spin = PetFormation._o6ec9f899(spin, time, 0.05, false, definition)

	assert_almost_eq(wrapf(spin - PetFormation._o520b5cd4(time, definition), - PI, PI), 0.0, 0.001, "back in step")


func _o00801e76() -> void :
	var saved: int = Modules._oa0f5cfbb

	Modules._oa0f5cfbb = Time.get_ticks_msec() - 1764331200000

	assert_almost_eq(PetFormation._ob81396da(), 1764331200.0, 1.0, "the server's epoch seconds")

	Modules._oa0f5cfbb = saved





func _o2f6c443f() -> void :
	var origin: Vector2 = Vector2(8, 8)
	var wall: Callable = func(point: Vector2) -> bool: return point.x < 2.0 * TILE

	assert_eq(PetFormation._o7d3d3381(origin, Vector2(TILE, 0), wall), Vector2(TILE, 0), "a walkable spot is kept")

	var pulled: Vector2 = PetFormation._o7d3d3381(origin, Vector2(4.0 * TILE, 0), wall)

	assert_lt(origin.x + pulled.x, 2.0 * TILE, "pulled out of the wall")
	assert_gt(pulled.x, TILE / 2.0, "only as far as it has to be")
	assert_almost_eq(pulled.y, 0.0, _o67831618, "along the line to the owner")
	assert_eq(PetFormation._o7d3d3381(origin, Vector2(4.0 * TILE, 0), func(_point: Vector2) -> bool: return false), Vector2.ZERO, 
		"nothing walkable, the owner's spot")


	var fence: Callable = func(point: Vector2) -> bool: return point.x < 2.0 * TILE or point.x >= 3.0 * TILE

	assert_lt(origin.x + PetFormation._o7d3d3381(origin, Vector2(4.0 * TILE, 0), fence).x, 2.0 * TILE, "never beyond the wall")





func _o6990cadf() -> void :
	var delta: float = 1.0 / 60.0
	var fastest: float = 1000.0 / 220.0 * TILE * PetFormation._o5093721b * delta
	var far: Vector2 = PetFormation.follow(Vector2.ZERO, Vector2(6.0 * TILE, 0), delta, 220, TILE)
	var near: Vector2 = PetFormation.follow(Vector2.ZERO, Vector2(1.0, 0), delta, 220, TILE)

	assert_almost_eq(far.length(), fastest, _o67831618, "far off, the step is capped")
	assert_almost_eq(near.x, 1.0 - exp( - PetFormation._od442b8f6 * delta), _o67831618, "beside its spot, it eases")


	var hurried: Vector2 = PetFormation.follow(Vector2.ZERO, Vector2(6.0 * TILE, 0), delta, 110, TILE)

	assert_almost_eq(hurried.length(), fastest * 2.0, _o67831618, "the cap follows the owner's speed")



func _obf8db26c() -> void :
	var delta: float = 1.0 / 60.0
	var owner_step: Vector2 = Vector2(1.2, 0)
	var glide: Vector2 = owner_step + Vector2(0, 0.5)
	var jump: Vector2 = owner_step + Vector2(0, TILE)

	assert_eq(PetFormation.carry(glide, owner_step, delta, 220, TILE), glide, "a gliding spot carries the pet")
	assert_eq(PetFormation.carry(jump, owner_step, delta, 220, TILE), owner_step, "a jump leaves the pet to walk it")


	var paced: Vector2 = PetFormation._oc9f57913(Vector2.ZERO, jump, owner_step, delta, 220, TILE)

	assert_almost_eq(paced.length(), owner_step.length() + PetFormation._o3844b0f9(220, TILE) * delta, _o67831618, "its owner's pace and a jog")




func _o07713c1b() -> void :
	var layer: EntityController = _ofbabe0f2("orbit", Vector2(320, 320))
	var pet: Pet = layer.find(PET_INSTANCE) as Pet
	var pet_owner: Player = layer.find(OWN_INSTANCE) as Player

	assert_true(pet._ob3e6841d(pet_owner), "orbit is drawn")

	for step in 120:
		pet.draw_formation(pet_owner, 1.0 / 60.0)

	var radius: float = float(_oa2d2261a("orbit").radius) * MapParser.tile_size

	assert_almost_eq(pet.position.distance_to(pet_owner.position), radius, 2.0, "on the ring round its owner")
	assert_eq(pet.grid_position, MapParser._o459270e2(Vector2i(pet.position)), "standing on the tile drawn")

	pet._oc6866f4a(0, "trail")

	assert_false(pet._ob3e6841d(pet_owner), "Trail is the server's to draw")


func _ob5b891e9() -> void :
	var layer: EntityController = _ofbabe0f2("conga", Vector2(320, 320))
	var pet: Pet = layer.find(PET_INSTANCE) as Pet

	assert_eq(pet._o6c08aaaa().get_count(), 1, "one pet out")

	pet.leave_formation_track()

	assert_false(Pet.formation_tracks.has(OWN_INSTANCE), "the last pet takes the track with it")





func _oda615bce() -> void :
	var layer: EntityController = _ofbabe0f2("orbit", Vector2(320, 320))
	var pet: Pet = layer.find(PET_INSTANCE) as Pet
	var pet_owner: Player = layer.find(OWN_INSTANCE) as Player

	assert_false(pet._odcfc6ae2(Vector2i(20, 20)), "not drawn yet, the server places it")

	pet.draw_formation(pet_owner, 1.0 / 60.0)

	assert_true(pet._odcfc6ae2(Vector2i(20, 20)), "drawn, the snap is dropped")

	pet.end_formation()

	assert_false(pet._odcfc6ae2(Vector2i(20, 20)), "let go, the server places it again")



func _o371c91e0() -> void :
	var layer: EntityController = _ofbabe0f2("orbit", Vector2(320, 320))
	var pet: Pet = layer.find(PET_INSTANCE) as Pet
	var pet_owner: Player = layer.find(OWN_INSTANCE) as Player

	pet.draw_formation(pet_owner, 1.0 / 60.0)
	pet_owner.position += Vector2(40.0 * TILE, 0)

	assert_eq(pet._oe4abb84f(), pet_owner.global_position, "drawn, culled where its owner is")

	pet.end_formation()

	assert_eq(pet._oe4abb84f(), pet.global_position, "let go, culled where it stands")



func _ob55511cc(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("tight corners", formation)



func _o7a250cc2(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("a laggy link", formation)


func _o9ded5595(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("turns and zig-zags", formation)


func _o34ecf1c6(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("stop and start", formation)


func _o2ba22a12(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("turning in place", formation)


func _od7649b29(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("along a wall", formation)


func _of247ccd3(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("a dead end", formation)


func _o128153f2(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("a doorway", formation)


func _o86a5a4fd(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	run_scenario("a one-tile corridor", formation)



func _o488568e0(formation: String = _oa873a54a(_o9f483d1a)) -> void :
	var tile: float = float(MapParser.tile_size)
	var delta: float = 1.0 / 60.0
	var map: CorridorMap = _o67f3c4e5()
	var route: Array[Vector2] = _o04e0a7dd(_o1bbf310d.slice(0, 1), 2, 0)
	var layer: EntityController = _ofbabe0f2(formation, route[0])
	var pet_owner: Player = layer.find(OWN_INSTANCE) as Player
	var pet: Pet = layer.find(PET_INSTANCE) as Pet
	var jog: float = PetFormation._o3844b0f9(pet_owner.speed_per_tile, tile)

	map._o3c6145bd(_o1bbf310d, _o0616c017)
	pet._o6271739c(Modules.MovementMode.Hybrid, map)

	for start in [Vector2(5.0 * tile, 0), Vector2(0, -3.0 * tile)]:
		pet.end_formation()
		pet.position = route[0] + start

		var frames: int = 0
		var gap: float = INF

		for frame in route.size():
			var before: Vector2 = pet.position

			pet._o6c08aaaa().stamp = -1
			pet.draw_formation(pet_owner, delta)

			var now: float = pet.position.distance_to(pet.formation_spot)


			assert_lt(pet.position.distance_to(before), jog * delta + 0.5, "no faster than a jog")
			assert_lt(now, gap + _o67831618, "never further off")

			gap = now
			frames = frame


			if gap < _o67831618 * tile:
				break

		gut.p("%s, catch-up from %s: on its spot after %.2f s" % [formation, start / tile, frames * delta])
		assert_lt(frames * delta, start.length() / jog + 1.0, "there within the walk's time")




func _o67f3c4e5() -> CorridorMap:
	var map: CorridorMap = CorridorMap.new()

	autofree(map)

	return map





func run_scenario(scenario: String, formation: String) -> void :
	var setting: Array = _o190c419b(scenario, formation.hash())
	var measures: Dictionary = _o2906fcca(formation, setting[0], setting[1])
	var widest_gap: float = _o7aaca333


	if not scenario in _o2cd19676:
		widest_gap = 2.0 * measures.reach + 0.5

	_o5ee78a4f(measures, widest_gap, formation + ", " + scenario)






func _o190c419b(scenario: String, seed_value: int) -> Array:
	var map: CorridorMap = _o67f3c4e5()

	match scenario:
		"tight corners":
			map._o3c6145bd(_o3f79cd78, 2)

			return [map, _o04e0a7dd(_o3f79cd78, 2, 0)]

		"a laggy link":
			map._o3c6145bd(_o1bbf310d, _o0616c017)

			return [map, _ofea49b03(_o04e0a7dd(_o67e0268e, 1, 0), seed_value)]

		"turns and zig-zags":
			map._o3c6145bd(_o1bbf310d, _o0616c017)

			return [map, _o04e0a7dd(_o67e0268e, 1, 0)]

		"stop and start":
			map._o3c6145bd(_o1bbf310d, _o0616c017)

			return [map, _o04e0a7dd(_o67e0268e, 1, _oe8fb3241)]

		"turning in place":
			map._o3c6145bd(_o1bbf310d, _o0616c017)

			return [map, _o19961b2d(_o04e0a7dd(_o1bbf310d.slice(0, 1), _o0616c017, 0))]

		"along a wall":
			map._o3c6145bd(_o1bbf310d, _o0616c017)

			return [map, _o04e0a7dd(_oefeb33f0, 2, 0)]

		"a dead end":
			map._o3c6145bd(_o6a703786, 2)

			return [map, _o04e0a7dd(_o6a703786, 2, 0)]

		"a doorway":
			map._o3c6145bd(_oce4a92cf, _o47327f2f)
			map._o3c6145bd(_o269f6016, _o47327f2f)
			map._o3c6145bd(_o1ebabd81, 1)

			return [map, _o04e0a7dd(_o1ebabd81, 1, 0)]


	map._o3c6145bd(_od9238271, 1)

	return [map, _o04e0a7dd(_od9238271, 1, 0)]




func _o19961b2d(route: Array[Vector2]) -> Array[Vector2]:
	var nudges: Array[Vector2] = [Vector2.RIGHT, Vector2.LEFT, Vector2.DOWN, Vector2.UP]
	var tapped: Array[Vector2] = route.duplicate()

	for frame in _o0fd70c40 * 2:
		tapped.append(route[0] + nudges[floori(frame / 10.0) % nudges.size()] * float(frame % 10 < 5))

	return tapped










func _o2906fcca(formation: String, map: CorridorMap, route: Array[Vector2]) -> Dictionary:
	var tile: float = float(MapParser.tile_size)
	var delta: float = 1.0 / 60.0
	var layer: EntityController = _ofbabe0f2(formation, route[0])
	var pet_owner: Player = layer.find(OWN_INSTANCE) as Player
	var pets: Array[Pet] = [layer.find(PET_INSTANCE) as Pet]
	var known: Array = Node.get_orphan_node_ids()
	var measures: Dictionary = {"step": 0.0, "gap": 0.0, "mean_gap": 0.0, "swap": 0, "reach": 0.0}
	var measured: int = 0
	var astray: Dictionary = {}

	for slot in range(1, _o86f26b2b):
		pets.append(_o622a814b(layer, PET_INSTANCE + str(slot), slot, formation))

	_oec086a8b(known)

	for pet in pets:
		pet._o6271739c(Modules.MovementMode.Hybrid, map)

	for index in route.size():
		var owner_step: float = route[index].distance_to(route[maxi(index - 1, 0)])
		var before: Array[Vector2] = []

		pet_owner.position = route[index]

		for pet in pets:
			before.append(pet.position)


		if index % _o7682c88a == 0:
			var slot_tile: Vector2i = MapParser._o459270e2(Vector2i(route[maxi(index - _o252b7ce5, 0)])) - Vector2i(2, 0)


			if not pets[2]._odcfc6ae2(slot_tile):
				pets[2]._o5d1bae37(slot_tile)


		pets[0]._o6c08aaaa().stamp = -1

		for pet in pets:
			pet.draw_formation(pet_owner, delta)


		if index < _o0fd70c40:
			continue

		for pet_index in pets.size():
			var gap: float = pets[pet_index].position.distance_to(pets[pet_index].formation_spot) / tile

			measures.step = maxf(measures.step, pets[pet_index].position.distance_to(before[pet_index]) - owner_step)
			measures.gap = maxf(measures.gap, gap)
			measures.reach = maxf(measures.reach, pets[pet_index].formation_spot.distance_to(pet_owner.position) / tile)
			measures.mean_gap += gap
			measured += 1

		var strays: Array[Pet] = _ob2aa14bc(pets, tile)


		for pet in pets:
			astray[pet] = int(astray.get(pet, 0)) + 1 if pet in strays else 0
			measures.swap = maxi(measures.swap, astray[pet])

	measures.mean_gap /= maxi(measured, 1)


	Pet.formation_tracks.clear()

	return measures





func _ob2aa14bc(pets: Array[Pet], tile: float) -> Array[Pet]:
	var strays: Array[Pet] = []

	for pet in pets:
		var own: float = pet.position.distance_to(pet.formation_spot)

		for other in pets:

			if other == pet or other.formation_spot.distance_to(pet.formation_spot) < _o821f3e83 * tile:
				continue


			if pet.position.distance_to(other.formation_spot) < own:
				strays.append(pet)

				break

	return strays







func _o5ee78a4f(measures: Dictionary, widest_gap: float, label: String) -> void :
	var tile: float = float(MapParser.tile_size)
	var fastest: float = PetFormation._o3844b0f9(_o3ef6f912, tile) / 60.0

	gut.p("%s: step %.2f px, gap %.2f (bound %.2f), mean gap %.3f tiles, longest stray %d frames" % [
		label, measures.step, measures.gap, widest_gap, measures.mean_gap, measures.swap
	])

	assert_lt(measures.step, fastest + _o67831618, label + ": no pet goes faster than its owner's pace and a jog")
	assert_lt(measures.swap, _od875c408, label + ": every pet keeps its own spot")
	assert_lt(measures.gap, widest_gap, label + ": no pet falls far off its spot")
	assert_lt(measures.mean_gap, _oe97bd176, label + ": the formation holds on the whole")







func _o04e0a7dd(corners: Array[Vector2i], width: int, pause: int) -> Array[Vector2]:
	var tile: float = float(MapParser.tile_size)
	var stride: float = 1000.0 / _o3ef6f912 * tile / 60.0
	var middle: Vector2 = Vector2.ONE * width / 2.0
	var at: Vector2 = (Vector2(corners[0]) + middle) * tile
	var route: Array[Vector2] = []

	for frame in _o0fd70c40:
		route.append(at)

	for corner in corners.slice(1):
		var goal: Vector2 = (Vector2(corner) + middle) * tile

		while at.distance_to(goal) > stride:
			at = at.move_toward(goal, stride)
			route.append(at)

		at = goal

		for frame in pause + 1:
			route.append(at)

	for frame in _o0fd70c40:
		route.append(at)

	return route







func _ofea49b03(route: Array[Vector2], seed_value: int) -> Array[Vector2]:
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	var arrivals: Dictionary = {}
	var seen: Array[Vector2] = []
	var newest: int = 0

	random.seed = seed_value

	for sent in range(0, route.size(), _o2e4afeea):
		arrivals[sent] = sent + _o1e96a471 + random.randi_range(0, _o30fa7ee1)

	for frame in route.size():
		for sent in arrivals:

			if arrivals[sent] <= frame and sent > newest:
				newest = sent

		seen.append(route[newest])

	return seen




func _od108bce7() -> void :
	var body: PackedByteArray = _o9f00d4d3.join([
		_o9f00d4d3.u8(Packets.Pet), _o9f00d4d3.u8(Opcodes.Pet.State), _o9f00d4d3.u8(2), _o9f00d4d3.text("conga"), _o9f00d4d3.u8(2), _o9f00d4d3.text("conga"), 
		_o9f00d4d3.text("orbit"), _o9f00d4d3.u8(1), _o9f00d4d3.u8(0)
	])
	var packet: IncomingPacket = IncomingPacket.new(body)

	PetHandler.handle(PetHandler.read(packet))

	assert_eq(packet.remaining(), 0, "nothing is left unread")
	assert_eq(StateHub._o76d6ef83, "conga", "the formation worn")
	assert_eq(StateHub._od650a7c6, ["conga", "orbit"] as Array[String], "the formations owned")
	assert_true(StateHub._ob54e031b, "Random, after the formations owned")

	StateHub.reset()

	assert_eq(StateHub._o76d6ef83, PetFormation.TRAIL, "a reset wears Trail")
	assert_true(StateHub._od650a7c6.is_empty(), "and owns nothing more")
	assert_false(StateHub._ob54e031b, "and Random is off")


func _o41844673() -> void :
	var layer: EntityController = _ofbabe0f2("trail", Vector2(320, 320))
	var pet: Pet = layer.find(PET_INSTANCE) as Pet



	pet._oc6866f4a(3, "v_flight")

	assert_eq(pet.formation, "v_flight", "the formation")
	assert_eq(pet.formation_slot, 3, "the slot")
	assert_eq(pet._o6c08aaaa().get_count(), 4, "a fourth slot counts four out")

	pet._oc6866f4a(0, "")

	assert_eq(pet.formation, PetFormation.TRAIL, "an empty formation is Trail")





func _od1adb24b() -> void :
	StateHub._o76d6ef83 = "orbit"
	StateHub._od650a7c6.assign(["orbit"])

	var profile: Profile = _o59d8411a()
	var page: ProfilePets = profile.pets_page
	var popup: PetFormationPopup = page.formation_popup

	page._o3bb83833()

	assert_true(popup.visible, "the picker opens")
	assert_true(popup in profile.popups, "and the card dims behind it")
	assert_eq(popup.list.get_child_count(), PetFormation._o5099e668.size(), "every formation is listed")

	var rows: Dictionary = {}

	for row in popup.list.get_children():
		rows[(row as PetFormationRow).key] = row

	assert_false(rows.trail.lock_icon.visible, "Trail is everyone's")
	assert_false(rows.orbit.lock_icon.visible, "Orbit is owned")
	assert_eq(rows.orbit.status_label.text, tr("PETS_FORMATION_WORN"), "and worn")
	assert_true(rows.orbit.button_pressed, "and chosen as the picker opens")
	assert_true(rows.conga.lock_icon.visible, "Conga is locked")
	assert_eq(rows.conga.status_label.text, tr("PETS_FORMATION_PRICE") % 135, "with its price")

	assert_false(popup.buttons.accept_button.visible, "Use waits while the worn one is chosen")

	rows.conga.pressed.emit()

	assert_true(popup.buttons.accept_button.visible, "a locked formation offers its button")
	assert_eq(popup.buttons.accept_button.text, "PETS_FORMATION_UNLOCK", "as Unlock")
	assert_eq(popup.detail_status.text, tr("PETS_FORMATION_PRICE") % 135, "the plate names the price alone")
	assert_eq(popup.preview.definition, PetFormation._o5099e668.conga, "the preview walks it anyway")
	assert_eq(popup.preview.walkers.size(), 1, "with the pet you have out")

	rows.trail.pressed.emit()

	assert_true(popup.buttons.accept_button.visible, "an owned one can be used")
	assert_eq(popup.buttons.accept_button.text, "PETS_FORMATION_WEAR", "as Use")

	popup.buttons.accept_button.pressed.emit()

	var sent: Array[IncomingPacket] = _o1d5b0441()

	assert_eq(sent.size(), 1, "one packet")
	assert_eq(sent[0].id, Packets.Pet, "on the pet packet")
	assert_eq(sent[0].read_byte(), Opcodes.Pet.Formation, "Formation")
	assert_eq(sent[0].read_string(), "trail", "the key")
	assert_false(popup.visible, "and the picker closes")



func _o8e962e10() -> void :
	StateHub._od650a7c6.clear()

	var profile: Profile = _o59d8411a()
	var page: ProfilePets = profile.pets_page
	var popup: PetFormationPopup = page.formation_popup

	page._o3bb83833()
	popup._o4ad0108a("conga")
	popup.buttons.accept_button.pressed.emit()

	assert_true(profile.notification_popup.visible, "Unlock asks first")
	assert_string_contains(profile.notification_popup.message_label.text, 
		PetFormationPopup._o05298d50("conga", PetFormation._o5099e668.conga), "naming the formation")
	assert_string_contains(profile.notification_popup.message_label.text, "135", "and its price")
	assert_true(_o1d5b0441().is_empty(), "nothing is sent before the answer")

	profile.notification_popup.buttons.accept_button.pressed.emit()

	var sent: Array[IncomingPacket] = _o1d5b0441()

	assert_eq(sent.size(), 1, "one packet")
	assert_eq(sent[0].id, Packets.Pet, "on the pet packet")
	assert_eq(sent[0].read_byte(), Opcodes.Pet.UnlockFormation, "UnlockFormation")
	assert_eq(sent[0].read_string(), "conga", "the key")
	assert_true(popup.visible, "the picker stays open")

	StateHub._od650a7c6.assign(["conga"])
	page._ob58560d7()

	assert_eq(popup.selected, "conga", "on the same formation")
	assert_eq(popup.buttons.accept_button.text, "PETS_FORMATION_WEAR", "now offering Use")


func _o73aa9cdc() -> void :
	assert_eq(Opcodes.Pet.UnlockFormation, Opcodes.Pet.Arrange + 1, "UnlockFormation follows Arrange")





func _o99541f67(profile: Profile, den: Dictionary = _o74cc1832) -> PetFormationPopup:
	StateHub.pets = den.duplicate(true)
	profile.pets_page._o3bb83833()

	return profile.pets_page.formation_popup




func get_strip(popup: PetFormationPopup) -> Array[PetArrangeSlot]:
	var strip: Array[PetArrangeSlot] = []

	for slot in popup.arrange_slots.get_children():
		strip.append(slot as PetArrangeSlot)

	return strip


func _o8fd8b994() -> Array:
	var sent: Array[IncomingPacket] = _o1d5b0441()

	assert_eq(sent.size(), 1, "one packet")


	if sent.is_empty():
		return []

	assert_eq(sent[0].read_byte(), Opcodes.Pet.Arrange, "Arrange")

	return [sent[0].read_boolean(), sent[0].read_unsigned_short(), sent[0].read_unsigned_short()]


func _o7ce28492() -> void :
	assert_eq(Opcodes.Pet.Arrange, 21, "Arrange follows Interact")


func _o3793b5b9() -> void :
	var entry: PackedByteArray = _o9f00d4d3.join([
		_o9f00d4d3._o5746915a(0), _o9f00d4d3.text("rat"), _o9f00d4d3.text(""), _o9f00d4d3.u8(1), _o9f00d4d3._oa5acfff2(0), _o9f00d4d3._oa5acfff2(0), _o9f00d4d3._oa5acfff2(0), _o9f00d4d3._oa5acfff2(0), _o9f00d4d3._oa5acfff2(0), 
		_o9f00d4d3._o35a593dd(0), _o9f00d4d3.u8(0), _o9f00d4d3.u8(1), _o9f00d4d3.u8(1), _o9f00d4d3.u8(6), _o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text(""), 
		_o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.u8(0), _o9f00d4d3.u8(0), _o9f00d4d3.u8(1), _o9f00d4d3.u8(0), _o9f00d4d3.u8(3)
	])
	var packet: IncomingPacket = IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Pet), _o9f00d4d3.u8(Opcodes.Pet.Update), entry]))
	var info: Dictionary = PetHandler.read(packet)

	assert_eq(info.pet.summon_index, 0, "the lead")
	assert_eq(info.pet.formation_spot, 3, "walks in spot 4")
	assert_eq(packet.remaining(), 0, "nothing is left unread")



func _o2ac85ad0() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a())
	var strip: Array[PetArrangeSlot] = get_strip(popup)

	assert_eq(strip.map( func(slot: PetArrangeSlot) -> String: return slot.key), ["cat", "doggo", "rat"], "spot order")
	assert_eq(strip.map( func(slot: PetArrangeSlot) -> String: return slot.number_label.text), ["1", "2", "3"], "numbered")
	assert_eq(strip.map( func(slot: PetArrangeSlot) -> bool: return slot._o02e95044.visible), [false, false, true], "the lead crowned")
	assert_eq(strip[2].tooltip.text, tr("PETS_ARRANGE_SPOT") % [3, "Pip"], "the tooltip names the pet and its spot")
	assert_eq(popup.preview.pet_keys, ["cat", "doggo", "rat"] as Array[String], "the preview walks them in spot order")
	assert_eq(popup._o838c9fd4.text, tr("PETS_ARRANGE_HELP"), "and the line says how to swap")

	popup.close()


func _oa73893a1() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a())
	var strip: Array[PetArrangeSlot] = get_strip(popup)

	strip[0].pressed.emit()

	assert_eq(popup.picked, 1, "the first click lifts")
	assert_eq(strip[0].texture_normal, strip[0].texture_pressed, "onto the pressed bed")
	assert_eq(strip[0].number_label.modulate, PetFormationRow._occb5d959, "with its number gold")
	assert_eq(popup.preview._o5d41fff6, 1, "here and in the preview")
	assert_eq(popup._o838c9fd4.text, tr("PETS_ARRANGE_PICKED") % "Mo", "the line asks where it goes")

	strip[0].pressed.emit()

	assert_eq(popup.picked, PetHandler._o45c397c3, "the same pet again puts it back")
	assert_true(_o1d5b0441().is_empty(), "and sends nothing")

	strip[0].pressed.emit()
	strip[2].pressed.emit()

	assert_eq(_o8fd8b994(), [false, 1, 0], "the two pets go to the server by den id")
	assert_eq(popup.picked, PetHandler._o45c397c3, "and the pick is let go")
	assert_eq(get_strip(popup)[0].key, "cat", "nothing moves before the answer")

	popup.close()


func _o8e6ff129() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a())
	var strip: Array[PetArrangeSlot] = get_strip(popup)

	assert_true(strip[1]._can_drop_data(Vector2.ZERO, {"pet_arrange_slot": strip[0]}), "a slot takes another's pet")

	strip[1]._drop_data(Vector2.ZERO, {"pet_arrange_slot": strip[0]})

	assert_eq(_o8fd8b994(), [false, 1, 2], "the swap is sent")

	popup.close()


func _o89418da8() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a(), _o0691d734)
	var strip: Array[PetArrangeSlot] = get_strip(popup)

	assert_eq(strip.map( func(slot: PetArrangeSlot) -> int: return slot._o5a2a3c79), [3, 7], "a slot each")
	assert_eq(popup.preview.walkers.size(), 2, "and a walker each")

	strip[1].pressed.emit()

	assert_eq(popup.picked, 7, "the second raccoon lifts alone")
	assert_eq(strip.map( func(slot: PetArrangeSlot) -> bool: return slot.texture_normal == slot.texture_pressed), [false, true], 
		"and only its slot shows it")

	strip[0].pressed.emit()

	assert_eq(_o8fd8b994(), [false, 7, 3], "the swap names both raccoons")

	popup.close()


func _obb485cfc() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a())

	popup._o500af14a.button_pressed = true

	assert_eq(_o8fd8b994(), [true, PetHandler._o45c397c3, PetHandler._o45c397c3], "Random on")
	assert_true(get_strip(popup).all( func(slot: PetArrangeSlot) -> bool: return slot.disabled), "the strip is still")
	assert_eq(popup._o838c9fd4.text, tr("PETS_ARRANGE_RANDOM_HELP"), "and says why")

	Network.send_queue.clear()
	popup._od7af33e6(1)

	assert_eq(popup.picked, PetHandler._o45c397c3, "a click lifts nothing")
	assert_true(_o1d5b0441().is_empty(), "and sends nothing")

	popup._o500af14a.button_pressed = false

	assert_eq(_o8fd8b994(), [false, PetHandler._o45c397c3, PetHandler._o45c397c3], "Random off keeps the order")
	assert_false(get_strip(popup)[0].disabled, "and the strip wakes")

	popup.close()



func _ocf6dc8e9() -> void :
	var profile: Profile = _o59d8411a()
	var popup: PetFormationPopup = _o99541f67(profile)

	get_strip(popup)[0].pressed.emit()
	StateHub.pets[0].formation_spot = 0
	StateHub.pets[1].formation_spot = 2
	profile.pets_page._ob6b686c4()

	assert_eq(popup.picked, 1, "a pet still out stays lifted")
	assert_eq(get_strip(popup).map( func(slot: PetArrangeSlot) -> String: return slot.key), ["rat", "doggo", "cat"], "the new order")

	StateHub.pets.erase(1)
	profile.pets_page._ob6b686c4()

	assert_eq(popup.picked, PetHandler._o45c397c3, "a pet that went in is let go")

	get_strip(popup)[0].pressed.emit()

	assert_true(profile._o18ba81da(), "Back is spent")
	assert_eq(popup.picked, PetHandler._o45c397c3, "on the lifted pet")
	assert_true(popup.visible, "and the picker stays")

	popup.close()


func _o3b4b2f8f() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a())
	var preview: PetFormationPreview = popup.preview
	var before: Dictionary = {}

	preview.step(0.5)

	for walker in preview.walkers:
		before[walker.id] = walker.position

	preview.set_order([0, 2, 1] as Array[int])

	assert_eq(preview.walkers.map( func(walker: Dictionary) -> String: return walker.key), ["rat", "doggo", "cat"], "the new order")
	assert_eq(preview.pet_keys, ["rat", "doggo", "cat"] as Array[String], "which the species follow")
	assert_eq(preview.track.members[0], 0, "the rat walks spot 1 now")

	for walker in preview.walkers:
		assert_eq(walker.position, before[walker.id], walker.key + " has not moved yet")

	popup.close()


func _of43b52f2() -> void :
	var popup: PetFormationPopup = _o99541f67(_o59d8411a())
	var preview: PetFormationPreview = popup.preview

	assert_gte(preview.zoom, 1.0, "at least one")
	assert_eq(preview.zoom, floorf(preview.zoom), "a whole step")
	assert_true(preview.zoom == 1.0 or preview.fits(preview.zoom), "the loop and its numbers fit")
	assert_eq(preview.walkers.size(), 3, "a number over each of the three")

	popup.close()


func _o932fce76() -> void :
	var profile: Profile = _o59d8411a()
	var page: ProfilePets = profile.pets_page

	StateHub.pets = {}
	page._o3bb83833()

	assert_eq(page.formation_popup.preview.walkers.size(), PetFormationPreview._o5aab3085.size(), "the stand-ins")

	page.formation_popup.close()






class CorridorMap extends Node:

	var open: Dictionary = {}





	func _o3c6145bd(corners: Array[Vector2i], width: int) -> void :
		for index in range(1, corners.size()):
			var from: Vector2i = corners[index - 1].min(corners[index])
			var to: Vector2i = corners[index - 1].max(corners[index])

			for x in range(from.x, to.x + width):
				for y in range(from.y, to.y + width):
					open[Vector2i(x, y)] = true




	func is_colliding(grid: Vector2i) -> bool:
		return not open.has(grid)


class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
