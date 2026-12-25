extends GutTest










var live_tile: Variant = null






const _o75d419fa: int = 7
const _o52a5f3a0: int = 6


const INTERVAL_MS: int = 1000


const _o0d2c2423: int = 10000


const MEMBER_KEY: String = "party:char-1"
const MEMBER_HANDLE: int = 3
const MEMBER_ENTITY: String = "1-bob"
const MEMBER_TILE: Vector2 = Vector2(10, 10)


const EVENT_KEY: String = "event:5-spirit"
const EVENT_HANDLE: int = 200


const _o0afc34cd: String = "fishing:hotspot:1"


const _o3e3d1b9f: int = 41
const _oad7d7ed6: Vector2i = Vector2i(120, 340)
const _o70481d98: int = 42
const _o64692531: Vector2i = Vector2i(500, 80)








func _o7594f807() -> void :
	live_tile = null


func _o65d8e0c0(_instance: String) -> Variant:
	return live_tile


func _o0306ebf3(tile: Vector2 = MEMBER_TILE, handle: int = MEMBER_HANDLE, key: String = MEMBER_KEY) -> Dictionary:
	return {
		"handle": handle, 
		"key": key, 
		"category": Enums.MarkerCategory.PartyMember, 
		"scope": Enums.MarkerScope.Party, 
		"icon": "item:ironhelmet", 
		"label": "Bob", 
		"x": int(tile.x), 
		"y": int(tile.y), 
		"progress": MarkerConstants._ob5b77931, 
		"flags": Enums.MarkerFlag.Moving, 
		"entity": MEMBER_ENTITY
	}


func _oaa65c905() -> Dictionary:
	return {
		"handle": EVENT_HANDLE, 
		"key": EVENT_KEY, 
		"category": Enums.MarkerCategory.WorldEvent, 
		"scope": Enums.MarkerScope.World, 
		"icon": "mob:spirit_of_celebration", 
		"label": "Spirit of Celebration", 
		"x": 300, 
		"y": 450, 
		"progress": 80, 
		"flags": Enums.MarkerFlag.Moving | Enums.MarkerFlag.Trackable | Enums.MarkerFlag.Pulse, 
		"entity": "5-spirit"
	}


func _oc976c6ea() -> Dictionary:
	return {
		"category": Enums.MarkerCategory.FishingHotspot, 
		"scope": Enums.MarkerScope.World, 
		"icon": MarkerConstants._oe62d309f, 
		"label": "Fishing hotspot", 
		"x": 50, 
		"y": 60, 
		"progress": MarkerConstants._ob5b77931, 
		"flags": 0, 
		"entity": ""
	}


func _o7f0af5b2(windows: Array) -> Dictionary:
	return {"opcode": Opcodes.Fishing.Hotspot, "water": "ocean", "hotspots": windows}


func _o3b5f3a1e(id: int, tile: Vector2i) -> Dictionary:
	return {"id": id, "x": tile.x, "y": tile.y, "radius": 4.0, "remaining": 60, "archetype": "abyssrift"}


func snapshot(rows: Array, session: int = _o75d419fa) -> Dictionary:
	return {"opcode": Opcodes.Marker.Snapshot, "session": session, "interval_ms": INTERVAL_MS, "rows": rows}


func delta(rows: Array, session: int = _o75d419fa) -> Dictionary:
	return {"opcode": Opcodes.Marker.Delta, "session": session, "rows": rows}


func move(handle: int, tile: Vector2) -> Dictionary:
	return {"change": Enums.MarkerChange.Move, "handle": handle, "x": int(tile.x), "y": int(tile.y)}


func _o72684bdc() -> MarkerState:
	var state: MarkerState = MarkerState.new()

	state._o5229867c = _o65d8e0c0
	state._o21be16e8()
	state.apply_at(snapshot([_o0306ebf3()]), _o0d2c2423)

	return state




func _oc642cd0b() -> void :
	var state: MarkerState = MarkerState.new()

	state.apply_at(snapshot([_o0306ebf3()]), _o0d2c2423)

	assert_false(state.has_marker(MEMBER_KEY), "a snapshot for a shut map is dropped")



func _oe4165d61() -> void :
	var state: MarkerState = _o72684bdc()
	var added: Dictionary = _oaa65c905()

	added["change"] = Enums.MarkerChange.Add

	state._o21be16e8()
	watch_signals(state)

	assert_true(state._o7433fb1d, "reopening the map waits for its snapshot")

	state.apply_at(delta([added]), _o0d2c2423 + 100)

	assert_false(state.has_marker(EVENT_KEY), "a delta from before the snapshot is dropped")
	assert_signal_emit_count(state, "changed", 0, "a dropped delta announces nothing")

	state.apply_at(snapshot([_oaa65c905()], _o75d419fa + 1), _o0d2c2423 + 200)

	assert_false(state._o7433fb1d, "the snapshot lowers the flag")
	assert_eq(state.session, _o75d419fa + 1, "the snapshot starts its session")
	assert_eq(state.interval_ms, INTERVAL_MS, "the cadence comes off the wire")
	assert_true(state.has_marker(EVENT_KEY), "the snapshot lands its rows")
	assert_eq(state.handles[EVENT_HANDLE], EVENT_KEY, "the handle names the row")
	assert_signal_emit_count(state, "changed", 1, "a snapshot announces once")


func _oee2940ce() -> void :
	var state: MarkerState = _o72684bdc()

	state.apply_at(delta([{"change": Enums.MarkerChange.Remove, "handle": MEMBER_HANDLE}], _o52a5f3a0), _o0d2c2423)

	assert_true(state.has_marker(MEMBER_KEY), "a delta from an older session removes nothing")

	state.apply_at(delta([{"change": Enums.MarkerChange.Remove, "handle": MEMBER_HANDLE}]), _o0d2c2423)

	assert_false(state.has_marker(MEMBER_KEY), "the same removal under the live session lands")


func _o522a5167() -> void :
	var state: MarkerState = _o72684bdc()

	state.apply_at(snapshot([_oaa65c905()], _o75d419fa + 1), _o0d2c2423)

	assert_false(state.has_marker(MEMBER_KEY), "the old row is gone")
	assert_true(state.has_marker(EVENT_KEY), "the new row is held")
	assert_false(state.handles.has(MEMBER_HANDLE), "the old handle names nothing")


func _o5bf8deb8() -> void :
	var state: MarkerState = _o72684bdc()

	state._o8002f4ef(_o0afc34cd, _oc976c6ea())
	state._o2ae77730()

	assert_false(state.has_marker(MEMBER_KEY), "a shut map drops the server rows")
	assert_true(state.has_marker(_o0afc34cd), "the local feed survives the session ending")

	var added: Dictionary = _oaa65c905()

	added["change"] = Enums.MarkerChange.Add

	state.apply_at(delta([added]), _o0d2c2423)

	assert_false(state.has_marker(EVENT_KEY), "a delta after the close adds nothing")


func _odf538811() -> void :
	var state: MarkerState = _o72684bdc()

	state._o8002f4ef(_o0afc34cd, _oc976c6ea())
	state._o21be16e8()

	assert_true(state._o7433fb1d, "the reopened map waits for its own snapshot")
	assert_false(state.has_marker(MEMBER_KEY), "the last session's rows are gone")
	assert_true(state.has_marker(_o0afc34cd), "the local feed is still on the map")




func _o48dab62f() -> void :
	var state: MarkerState = _o72684bdc()

	watch_signals(state)

	state.apply_at(delta([move(MEMBER_HANDLE, Vector2(11, 10))]), _o0d2c2423 + 100)

	assert_signal_emit_count(state, "changed", 0, "a move announces nothing")

	var added: Dictionary = _oaa65c905()

	added["change"] = Enums.MarkerChange.Add

	state.apply_at(delta([added]), _o0d2c2423 + 200)

	assert_signal_emit_count(state, "changed", 1, "an add announces")

	state.apply_at(delta([{
		"change": Enums.MarkerChange.Update, 
		"handle": EVENT_HANDLE, 
		"icon": "", 
		"label": "Spirit of Celebration", 
		"progress": 40, 
		"flags": Enums.MarkerFlag.Moving
	}]), _o0d2c2423 + 300)

	assert_signal_emit_count(state, "changed", 2, "an update announces")
	assert_eq(state._od7bd5d05(EVENT_KEY).progress, 40, "the update restyles the row")

	state.apply_at(delta([{"change": Enums.MarkerChange.Remove, "handle": EVENT_HANDLE}]), _o0d2c2423 + 400)

	assert_signal_emit_count(state, "changed", 3, "a removal announces")
	assert_false(state.has_marker(EVENT_KEY), "the removal takes the row off")


func _o82f9f350() -> void :
	var state: MarkerState = _o72684bdc()
	var before: Dictionary = state._od7bd5d05(MEMBER_KEY).duplicate()

	watch_signals(state)

	state.apply_at(delta([
		{"change": Enums.MarkerChange.Remove, "handle": 99}, 
		move(99, Vector2(40, 40)), 
		{"change": Enums.MarkerChange.Update, "handle": 99, "icon": "", "label": "x", "progress": 1, "flags": 0}
	]), _o0d2c2423 + 100)

	assert_signal_emit_count(state, "changed", 0, "nothing changed, so nothing announced")
	assert_eq(state.markers.size(), 1, "no row appeared")
	assert_eq(state._od7bd5d05(MEMBER_KEY)["to"], before["to"], "the held row did not move")


func _o2fe3a61a() -> void :
	var state: MarkerState = _o72684bdc()
	var reused: Dictionary = _o0306ebf3(Vector2(20, 20), MEMBER_HANDLE, "party:char-2")

	reused["change"] = Enums.MarkerChange.Add

	state.apply_at(delta([{"change": Enums.MarkerChange.Remove, "handle": MEMBER_HANDLE}, reused]), _o0d2c2423 + 100)

	assert_false(state.has_marker(MEMBER_KEY), "the freed row is gone")
	assert_eq(state.handles[MEMBER_HANDLE], "party:char-2", "the handle now names the new row")





func _oce01c809() -> void :
	var state: MarkerState = _o72684bdc()

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423), MEMBER_TILE, "placed where it is on first sight")

	state.apply_at(delta([move(MEMBER_HANDLE, Vector2(14, 10))]), _o0d2c2423 + 1000)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1000), MEMBER_TILE, "the glide starts where it was")
	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1500), Vector2(12, 10), "halfway through the interval")
	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 2000), Vector2(14, 10), "at the tile after one interval")
	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 3500), Vector2(14, 10), "a late move holds, never guessing on")


func _o27b4917f() -> void :
	var state: MarkerState = _o72684bdc()

	state.apply_at(delta([move(MEMBER_HANDLE, Vector2(14, 10))]), _o0d2c2423)
	state.apply_at(delta([move(MEMBER_HANDLE, Vector2(18, 10))]), _o0d2c2423 + 500)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 500), Vector2(12, 10), "it carries on from mid-glide")
	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1000), Vector2(15, 10), "halfway to the new tile")


func _of681cb41() -> void :
	var state: MarkerState = _o72684bdc()
	var far: Vector2 = MEMBER_TILE + Vector2(MarkerConstants._o7a1021d0 + 1, 0)

	state.apply_at(delta([move(MEMBER_HANDLE, far)]), _o0d2c2423 + 1000)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1000), far, "a teleport lands at once")


func _of23800d3() -> void :
	var state: MarkerState = MarkerState.new()
	var row: Dictionary = _o0306ebf3()

	row["flags"] = 0
	row["entity"] = ""

	state._o21be16e8()
	state.apply_at(snapshot([row]), _o0d2c2423)
	state.apply_at(delta([move(MEMBER_HANDLE, Vector2(14, 10))]), _o0d2c2423 + 1000)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1000), Vector2(14, 10), "no glide without MOVING")





func _o314d0a8b() -> void :
	var state: MarkerState = _o72684bdc()

	live_tile = Vector2(11.5, 10)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 200), Vector2(11.5, 10), "the loaded entity is drawn live")

	state.apply_at(delta([move(MEMBER_HANDLE, Vector2(13, 10))]), _o0d2c2423 + 400)

	live_tile = Vector2(12, 10)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 600), Vector2(12, 10), "still live after a move")

	live_tile = null

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 700), Vector2(12, 10), "it unloads where it was last drawn")
	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1200), Vector2(12.5, 10), "then glides on to its tile")
	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423 + 1700), Vector2(13, 10), "and holds on it")


func _oda46ff59() -> void :
	var state: MarkerState = MarkerState.new()

	live_tile = Vector2(99, 99)

	state._o21be16e8()
	state.apply_at(snapshot([_o0306ebf3()]), _o0d2c2423)

	assert_eq(state._ofc3aa3bf(MEMBER_KEY, _o0d2c2423), MEMBER_TILE, "nothing to ask, so the synced tile")




func _obfabde31() -> void :
	var state: MarkerState = MarkerState.new()

	watch_signals(state)

	state._o8002f4ef(_o0afc34cd, _oc976c6ea())
	state._o8002f4ef(_o0afc34cd, _oc976c6ea())

	assert_signal_emit_count(state, "changed", 1, "the repeat of an unchanged row announces nothing")

	state._o21be16e8()
	state.apply_at(snapshot([_o0306ebf3()]), _o0d2c2423)
	state._o2ae77730()

	assert_true(state.has_marker(_o0afc34cd), "the local row outlives the session")
	assert_eq(state._od7bd5d05(_o0afc34cd).handle, MarkerState._ocfe126f0, "and carries no handle")

	state._o0b0f9906(_o0afc34cd)

	assert_false(state.has_marker(_o0afc34cd), "its feed takes it off")


func _o994fd74a() -> void :
	var state: MarkerState = MarkerState.new()
	var quest: Dictionary = _oc976c6ea()

	quest["category"] = Enums.MarkerCategory.Quest

	state._o8002f4ef(_o0afc34cd, _oc976c6ea())
	state._o576601d6(MarkerConstants._oe2d0cb05, {"quest:a": quest, "quest:b": quest})
	state._o576601d6(MarkerConstants._oe2d0cb05, {"quest:b": quest})

	assert_false(state.has_marker("quest:a"), "a quest no longer in the set is gone")
	assert_true(state.has_marker("quest:b"), "a quest still in it stays")
	assert_true(state.has_marker(_o0afc34cd), "another feed's row is untouched")


func _o2db39fb3() -> void :
	var state: MarkerState = MarkerState.new()
	var row: Dictionary = _oc976c6ea()
	var now_ms: int = Time.get_ticks_msec()

	row["expires_at"] = now_ms + 500

	state._o8002f4ef(_o0afc34cd, row)
	state._oe82d837c(now_ms)

	assert_true(state.has_marker(_o0afc34cd), "kept before its deadline")

	state._oe82d837c(now_ms + 500)

	assert_false(state.has_marker(_o0afc34cd), "gone once it passes")



func _o935c5af3() -> void :
	var fishing: FishingState = FishingState.new()
	var key: String = MarkerConstants._obd8886f2(_o3e3d1b9f)
	var other_key: String = MarkerConstants._obd8886f2(_o70481d98)

	fishing.apply(_o7f0af5b2([_o3b5f3a1e(_o3e3d1b9f, _oad7d7ed6), _o3b5f3a1e(_o70481d98, _o64692531)]))

	var row: Dictionary = StateHub.markers._od7bd5d05(key)

	assert_eq(row.get("category"), Enums.MarkerCategory.FishingHotspot, "the window is on the map")
	assert_eq(Vector2i(row.get("x", 0), row.get("y", 0)), _oad7d7ed6, "at its centre")
	assert_true(StateHub.markers.has_marker(other_key), "a second window takes a marker of its own")

	fishing.apply(_o7f0af5b2([_o3b5f3a1e(_o70481d98, _o64692531)]))

	assert_false(StateHub.markers.has_marker(key), "a window left out of the push is taken off")
	assert_true(StateHub.markers.has_marker(other_key), "the window still open keeps its marker")

	fishing.apply(_o7f0af5b2([]))

	assert_false(StateHub.markers.has_marker(other_key), "an empty push takes the last one off")


func _o7490ceba() -> void :
	assert_eq(MarkerConstants._obd8886f2(7), "fishing:hotspot:7", "the id follows the feed prefix")


func _of7a7f27b() -> void :
	assert_eq(Quests.get_quest_marker_key("minerquest", 0), "quest:minerquest", "the first NPC is the quest")
	assert_eq(Quests.get_quest_marker_key("minerquest", 2), "quest:minerquest:2", "others add their index")




func _oeccb106d() -> void :
	var state: MarkerState = MarkerState.new()

	state._o21be16e8()
	state.apply_at(snapshot([_o0306ebf3(), _oaa65c905()]), _o0d2c2423)

	assert_eq(state._od674e8f0(), EVENT_KEY, "the new world event is handed over")
	assert_eq(state._od674e8f0(), "", "and only once")

	state._o2ae77730()
	state._o21be16e8()
	state.apply_at(snapshot([_oaa65c905()], _o75d419fa + 1), _o0d2c2423 + 5000)

	assert_eq(state._od674e8f0(), "", "a reopened map does not pull the view back to it")


func _o438f8745() -> void :
	var state: MarkerState = _o72684bdc()

	state._o8002f4ef(_o0afc34cd, _oc976c6ea())
	state.clear()

	assert_true(state.markers.is_empty(), "every row is gone, the local ones too")
	assert_true(state.handles.is_empty(), "every handle is gone")
	assert_false(state.is_open, "no session is open")
	assert_eq(state.session, -1, "no session byte is held")
