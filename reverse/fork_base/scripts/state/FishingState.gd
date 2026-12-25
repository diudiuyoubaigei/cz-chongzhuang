class_name FishingState

extends GameState













var phase: int = _o3494c5e0


var window: int = 0


var run: bool = false


var progress: int = 0


var tension: int = 0




var in_warning_zone: bool = false


var last_catch: Dictionary = {}



var catch_serial: int = 0


var last_outcome: int = -1



var _ofdaf066b: int = 0


var casters: Dictionary = {}




var _o6816a44e: bool = false


var water: String = ""











var waters: Array = []




var _obe3aa194: String = ""








var hotspots: Array[Dictionary] = []






var owed: Array = []



var last_season: String = ""


var posts_at: int = 0


var posted: bool = false






const _o3494c5e0: int = 0


const _oa942541d: int = 1


const _o0e1135df: int = 2


const _o308855c8: int = 3












const _o7f279bed: int = 55
const _of2a8b3a7: int = 40






const _oca86b82a: float = 3.0


const _o3e219599: String = "misc:HOTSPOT_MAP_MARKER"


const _o37731527: int = 0


const _o96045e77: int = 1


const _oe680db91: int = 2


const _offb201a2: int = 3

















func apply(info: Dictionary) -> void :
	match info.opcode:
		Opcodes.Fishing.Bite:
			phase = _o0e1135df
			window = info.window
		Opcodes.Fishing.Fight:
			phase = _o308855c8
			run = info.run
			progress = info.progress
			tension = info.tension

			_o9b6848f3()
		Opcodes.Fishing.Result:
			apply_result(info)
		Opcodes.Fishing.Float:
			apply_float(info)
		Opcodes.Fishing.Hotspot:
			apply_hotspot(info)
		Opcodes.Fishing.Records:
			owed = info.owed
			last_season = info.last_season
			posts_at = info.posts_at
			posted = info.posted
		Opcodes.Fishing.Waters:
			waters = info.waters
			_obe3aa194 = info.fallback
		_:
			return

	emit_changed()


func apply_result(info: Dictionary) -> void :
	last_catch = info if info.caught else {}


	if info.caught:
		catch_serial += 1

	else:
		last_outcome = info.outcome
		_ofdaf066b += 1

	clear_cast()



func apply_hotspot(info: Dictionary) -> void :
	var now: float = Time.get_ticks_msec() / 1000.0
	var held: Dictionary = {}



	for hotspot in hotspots:
		held[hotspot.id] = hotspot.ends_at

	water = info.water
	hotspots = []

	for hotspot in info.hotspots:
		hotspots.append({
			"id": hotspot.id, 
			"archetype": hotspot.archetype, 
			"position": Vector2(hotspot.x, hotspot.y), 
			"radius": hotspot.radius, 
			"ends_at": held.get(hotspot.id, now + hotspot.remaining)
		})

	_o9f85f279()




func _o9f85f279() -> void :
	var markers: Dictionary = {}

	for hotspot in hotspots:
		markers[MarkerConstants._obd8886f2(hotspot.id)] = {
			"category": Enums.MarkerCategory.FishingHotspot, 
			"scope": Enums.MarkerScope.World, 
			"icon": MarkerConstants._oe62d309f, 
			"label": "%s\n%s" % [tr(_o3e219599), _o9519ea90(hotspot.archetype)], 
			"x": int(hotspot.position.x), 
			"y": int(hotspot.position.y), 
			"progress": MarkerConstants._ob5b77931, 
			"flags": 0, 
			"entity": "", 

			"expires_at": int((hotspot.ends_at + _oca86b82a) * 1000.0)
		}


	StateHub.markers._o576601d6(MarkerConstants._o51078556, markers)




func _o93669945(hotspot: Dictionary) -> int:
	return maxi(int(ceil(hotspot.ends_at - Time.get_ticks_msec() / 1000.0)), 0)








func _o9519ea90(archetype: String) -> String:
	var key: String = "misc:HOTSPOT_" + archetype.to_upper()
	var label: String = tr(key)

	return archetype.capitalize() if label == key else label







func _ob3dcd3db(point: Vector2) -> bool:
	var nearest: Dictionary = _odc20fdb7(point)


	if nearest.is_empty():
		return false


	return _odf73a8fd(nearest, point) <= FishingConstants._o0656bcc5









func _odc20fdb7(point: Vector2) -> Dictionary:
	var nearest: Dictionary = {}
	var nearest_gap: float = INF

	for hotspot in hotspots:

		if not _o87412551(hotspot):
			continue

		var gap: float = _odf73a8fd(hotspot, point)


		if gap >= nearest_gap:
			continue

		nearest = hotspot
		nearest_gap = gap

	return nearest





static func _odf73a8fd(hotspot: Dictionary, point: Vector2) -> float:
	return point.distance_to(hotspot.position) - hotspot.radius




static func _o87412551(hotspot: Dictionary) -> bool:
	return Time.get_ticks_msec() / 1000.0 < hotspot.ends_at + _oca86b82a













func _o879f040e(tile: Vector2i) -> String:
	if waters.is_empty():
		return ""

	for area in waters:

		if _o8d49ec2d(area, tile):
			return area.type

	return _obe3aa194








static func _o8d49ec2d(area: Dictionary, tile: Vector2i) -> bool:
	var polygon: Array[Vector2i] = area.polygon


	if polygon.size() <= 2:
		return (area.bounds as Rect2i).has_point(tile)

	var inside: bool = false
	var j: int = polygon.size() - 1

	for i in range(polygon.size()):
		var a: Vector2i = polygon[i]
		var b: Vector2i = polygon[j]


		if (a.y > tile.y) != (b.y > tile.y) and tile.x < float(b.x - a.x) * (tile.y - a.y) / float(b.y - a.y) + a.x:
			inside = not inside

		j = i

	return inside




func drop_caster(instance: String) -> void :
	casters.erase(instance)



	if instance == Modules.INSTANCE:
		clear_cast()


func apply_float(info: Dictionary) -> void :

	if info.state == FishingConstants._oa8f71cf2:
		drop_caster(info.caster)

		return

	casters[info.caster] = {
		"position": Vector2(info.x, info.y), 
		"state": info.state
	}



	if info.caster == Modules.INSTANCE and phase == _o3494c5e0:
		phase = _oa942541d






func _o72c034a1(state: bool) -> void :
	if _o6816a44e == state:
		return

	_o6816a44e = state

	emit_changed()

	GameplayEvents.wild_water_changed.emit(state)






func claim() -> void :
	Network.send(Packets.Fishing, Opcodes.Fishing.Claim)


func _o7a2cd968() -> bool:
	return not owed.is_empty()





func _o3cc9f87f() -> int:
	var total: int = 0

	for payout in owed:
		total += payout.tokens

	return total






func _o84594344(season: String, board: String) -> Dictionary:
	for payout in owed:

		if payout.season == season and payout.board == board:
			return payout

	return {}







func _of94cecdd(drawn: bool, now: int) -> int:

	if not drawn or last_season.is_empty():
		return _o37731527


	if posted:
		return _offb201a2


	if now < posts_at:
		return _o96045e77

	return _oe680db91








static func _o840656f4(rank: int, account_type: int) -> int:
	var tokens: int = _o0e96b123(rank)


	if Utils._o45465ffb(account_type):
		return roundi(tokens * FishingConstants._od5ecf335)

	return tokens





static func _o0e96b123(rank: int) -> int:

	if rank < 1:
		return 0


	if rank <= FishingConstants._oab73c918:
		return FishingConstants._oc3606548


	if rank <= FishingConstants._o0bc40eb3:
		return FishingConstants._o375ca5d7


	if rank <= FishingConstants._oddd5e470:
		return FishingConstants._o75491c90

	return FishingConstants._o3f96e7b5


func _of1e79e38() -> bool:
	return phase != _o3494c5e0


func _o9c6df411() -> bool:
	return tension >= FishingConstants._o77f5a838





func _o9b6848f3() -> void :

	if tension >= _o7f279bed:
		in_warning_zone = true

	elif tension <= _of2a8b3a7:
		in_warning_zone = false


func clear_cast() -> void :
	phase = _o3494c5e0
	window = 0
	run = false
	progress = 0
	tension = 0
	in_warning_zone = false



func clear() -> void :
	clear_cast()

	last_catch.clear()
	casters.clear()
	owed.clear()

	last_season = ""
	posts_at = 0
	posted = false

	catch_serial = 0
	last_outcome = -1
	_ofdaf066b = 0
	_o6816a44e = false
	water = ""
	waters = []
	_obe3aa194 = ""
	hotspots = []

	_o9f85f279()
	emit_changed()
