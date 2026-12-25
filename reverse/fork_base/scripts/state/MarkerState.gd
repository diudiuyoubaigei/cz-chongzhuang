class_name MarkerState

extends GameState
















var markers: Dictionary = {}


var handles: Dictionary = {}


var interval_ms: int = 0


var session: int = -1


var is_open: bool = false


var _o7433fb1d: bool = false


var _o34ad8a5a: Dictionary = {}


var pulse_focus: String = ""


var next_expiry_ms: int = _o21d75ab5


var revision: int = 0



var _o5229867c: Callable = Callable()






const _ocfe126f0: int = -1


const _o21d75ab5: int = 0



const _o28c3b599: Array[String] = [
	"category", "scope", "icon", "label", "x", "y", "progress", "flags", "entity", "expires_at", "count", "bag", "locks"
]








func apply(info: Dictionary) -> void :
	apply_at(info, Time.get_ticks_msec())



func apply_at(info: Dictionary, now_ms: int) -> void :

	match int(info.get("opcode", -1)):
		Opcodes.Marker.Snapshot:
			apply_snapshot(info, now_ms)

		Opcodes.Marker.Delta:
			apply_delta(info, now_ms)


func apply_snapshot(info: Dictionary, now_ms: int) -> void :

	if not is_open:
		return

	_o921621ee()

	session = int(info.get("session", -1))
	interval_ms = int(info.get("interval_ms", 0))
	_o7433fb1d = false

	for row in info.get("rows", []):
		add_synced(row, now_ms)

	_o87cc5de6()
	emit_changed()


func apply_delta(info: Dictionary, now_ms: int) -> void :

	if not is_open or _o7433fb1d or int(info.get("session", -1)) != session:
		return

	var restyled: bool = false

	for row in info.get("rows", []):
		var handle: int = int(row.get("handle", _ocfe126f0))


		match int(row.get("change", -1)):
			Enums.MarkerChange.Add:
				add_synced(row, now_ms)
				restyled = true


			Enums.MarkerChange.Move:
				move_synced(handle, Vector2(int(row.x), int(row.y)), now_ms)

			Enums.MarkerChange.Update:
				restyled = _o7a7127d7(handle, row) or restyled

			Enums.MarkerChange.Remove:
				restyled = _o117173a1(handle) or restyled


	if restyled:
		emit_changed()


func add_synced(source: Dictionary, now_ms: int) -> void :
	var handle: int = int(source.get("handle", _ocfe126f0))
	var key: String = str(source.get("key", ""))


	if handles.has(handle):
		markers.erase(handles[handle])


	if markers.has(key) and int(markers[key].handle) != _ocfe126f0:
		handles.erase(int(markers[key].handle))

	markers[key] = _odea14159(source, handle, now_ms)
	handles[handle] = key


func move_synced(handle: int, tile: Vector2, now_ms: int) -> void :

	if not handles.has(handle):
		return

	var row: Dictionary = markers[handles[handle]]
	var glides: bool = int(row.flags) & Enums.MarkerFlag.Moving != 0


	if glides and (row["to"] as Vector2).distance_to(tile) <= MarkerConstants._o7a1021d0:
		row["from"] = _obc5668aa(row, now_ms)
	else:
		row["from"] = tile

	row["to"] = tile
	row.x = int(tile.x)
	row.y = int(tile.y)
	row.moved_at = now_ms




func _o7a7127d7(handle: int, source: Dictionary) -> bool:

	if not handles.has(handle):
		return false

	var row: Dictionary = markers[handles[handle]]

	row.icon = str(source.get("icon", ""))
	row.label = str(source.get("label", ""))
	row.progress = int(source.get("progress", MarkerConstants._ob5b77931))
	row.flags = int(source.get("flags", 0))
	row.revision = _o8c5fa671()

	return true




func _o117173a1(handle: int) -> bool:

	if not handles.has(handle):
		return false

	markers.erase(handles[handle])
	handles.erase(handle)

	return true




func _o21be16e8() -> void :
	is_open = true
	_o7433fb1d = true

	var dropped: bool = _o921621ee()
	var expired: bool = _o8d6e881d(Time.get_ticks_msec())


	if dropped or expired:
		emit_changed()


func _o2ae77730() -> void :
	is_open = false
	_o7433fb1d = false


	if _o921621ee():
		emit_changed()




func _o921621ee() -> bool:

	if handles.is_empty():
		return false

	for handle in handles:
		markers.erase(handles[handle])

	handles.clear()

	return true





func _o8002f4ef(key: String, row: Dictionary) -> void :

	if not _o372db233(key, row, Time.get_ticks_msec()):
		return

	refresh_expiry()
	emit_changed()


func _o0b0f9906(key: String) -> void :

	if not markers.has(key) or int(markers[key].handle) != _ocfe126f0:
		return

	markers.erase(key)

	refresh_expiry()
	emit_changed()



func _o576601d6(prefix: String, rows: Dictionary) -> void :
	var now_ms: int = Time.get_ticks_msec()
	var changed_any: bool = false

	for key in rows:
		changed_any = _o372db233(key, rows[key], now_ms) or changed_any

	for key in markers.keys():

		if not key.begins_with(prefix) or int(markers[key].handle) != _ocfe126f0 or rows.has(key):
			continue

		markers.erase(key)

		changed_any = true


	if changed_any:
		refresh_expiry()
		emit_changed()




func _o372db233(key: String, source: Dictionary, now_ms: int) -> bool:
	var keyed: Dictionary = source.duplicate()

	keyed["key"] = key

	var row: Dictionary = _odea14159(keyed, _ocfe126f0, now_ms)
	var held: Dictionary = markers.get(key, {})


	if not held.is_empty() and _o500b4c9e(held, row):
		return false

	markers[key] = row

	return true


func _oe82d837c(now_ms: int) -> void :

	if _o8d6e881d(now_ms):
		emit_changed()




func _o8d6e881d(now_ms: int) -> bool:

	if next_expiry_ms == _o21d75ab5 or now_ms < next_expiry_ms:
		return false

	for key in markers.keys():
		var expires_at: int = int(markers[key].get("expires_at", _o21d75ab5))


		if expires_at != _o21d75ab5 and now_ms >= expires_at:
			markers.erase(key)

	refresh_expiry()

	return true


func refresh_expiry() -> void :
	next_expiry_ms = _o21d75ab5

	for key in markers:
		var expires_at: int = int(markers[key].get("expires_at", _o21d75ab5))


		if expires_at == _o21d75ab5:
			continue


		if next_expiry_ms == _o21d75ab5 or expires_at < next_expiry_ms:
			next_expiry_ms = expires_at




func has_marker(key: String) -> bool:
	return markers.has(key)


func _od7bd5d05(key: String) -> Dictionary:
	return markers.get(key, {})



func _ofc3aa3bf(key: String, now_ms: int) -> Vector2:
	var row: Dictionary = markers.get(key, {})


	if row.is_empty():
		return Vector2.ZERO

	var live: Variant = _o65d8e0c0(str(row.entity))


	if live is Vector2:
		row.drawn = live
		row.live = true

		return live


	if row.live:
		row.live = false
		row["from"] = row.drawn
		row.moved_at = now_ms

	var position: Vector2 = interpolate(row, now_ms)

	row.drawn = position

	return position


func _obc5668aa(row: Dictionary, now_ms: int) -> Vector2:

	if row.live:
		return row.drawn

	return interpolate(row, now_ms)


func interpolate(row: Dictionary, now_ms: int) -> Vector2:
	var start: Vector2 = row["from"]
	var end: Vector2 = row["to"]


	if start == end or interval_ms <= 0:
		return end


	var t: float = clampf(float(now_ms - int(row.moved_at)) / float(interval_ms), 0.0, 1.0)

	return start.lerp(end, t)


func _o65d8e0c0(instance: String) -> Variant:

	if instance.is_empty() or not _o5229867c.is_valid():
		return null

	return _o5229867c.call(instance)




func _od674e8f0() -> String:
	var key: String = pulse_focus

	pulse_focus = ""


	if key.is_empty() or not markers.has(key):
		return ""

	_o34ad8a5a[key] = true

	return key


func _o87cc5de6() -> void :
	for key in markers:

		if int(markers[key].flags) & Enums.MarkerFlag.Pulse != 0 and not _o34ad8a5a.has(key):
			pulse_focus = key

			return





func _odea14159(source: Dictionary, handle: int, now_ms: int) -> Dictionary:
	var row: Dictionary = source.duplicate()
	var tile: Vector2 = Vector2(int(source.get("x", 0)), int(source.get("y", 0)))


	row.erase("change")

	row["key"] = str(source.get("key", ""))
	row["category"] = int(source.get("category", 0))
	row["scope"] = int(source.get("scope", 0))
	row["icon"] = str(source.get("icon", ""))
	row["label"] = str(source.get("label", ""))
	row["x"] = int(tile.x)
	row["y"] = int(tile.y)
	row["progress"] = int(source.get("progress", MarkerConstants._ob5b77931))
	row["flags"] = int(source.get("flags", 0))
	row["entity"] = str(source.get("entity", ""))
	row["handle"] = handle
	row["from"] = tile
	row["to"] = tile
	row["moved_at"] = now_ms
	row["drawn"] = tile
	row["live"] = false
	row["revision"] = _o8c5fa671()

	return row


func _o500b4c9e(held: Dictionary, row: Dictionary) -> bool:
	for field in _o28c3b599:

		if held.get(field) != row.get(field):
			return false

	return true


func _o8c5fa671() -> int:
	revision += 1

	return revision



func clear() -> void :
	markers.clear()
	handles.clear()
	_o34ad8a5a.clear()

	interval_ms = 0
	session = -1
	is_open = false
	_o7433fb1d = false
	pulse_focus = ""
	next_expiry_ms = _o21d75ab5

	emit_changed()
