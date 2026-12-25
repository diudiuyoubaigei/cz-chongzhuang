class_name ShowcasePlayback

extends RefCounted


















var clock: ShowcaseClock = ShowcaseClock.new()



var shown: Dictionary = {}


var departures: Array[Dictionary] = []


var pending: Array[Dictionary] = []


var tracks: Dictionary = {}




var _o1fe6440b: Array[Dictionary] = []


var camera_before: Dictionary = {}


var sky: float = -1.0


var _o9ea6c205: int = 0


var streaming: bool = false


var ended: bool = false


var _o0b54c371: float = 0.0






const _o52097020: int = 2000


const _o58896941: int = 5000



const _oc9d61aac: float = 2000.0



const _o92b913c4: float = 400.0



const _o462090f0: float = 2000.0



const _ob758b426: float = ShowcaseClock._o229cbcb1 + 1000.0









func _o413cde4b(chunk: Dictionary, now: int) -> void :
	streaming = true
	ended = false

	for event in chunk.events:
		event["time"] = _o09f41957(chunk, event.sample)



		if event.kind == Enums.ShowcaseEventKind.Camera:
			queue_leg(event)
		else:
			pending.append(event)

	_o762ab68d(chunk)

	clock._o8578c224(_o09f41957(chunk, chunk.samples.size() - 1), now)







func _o64c5e30a(snapshot: Dictionary, now: int) -> void :
	var previous: Dictionary = shown

	_o691c36cb()

	shown = {}
	ended = false

	for event in snapshot.events:
		event["time"] = _o09f41957(snapshot, event.sample)
		apply_event(event)

	for handle in previous:

		if shown.has(handle):
			shown[handle].revision = previous[handle].revision + (0 if shown[handle].look == previous[handle].look else 1)
			continue

		departures.append({"handle": handle, "fade": false})

	_o762ab68d(snapshot)

	clock._o8578c224(_o09f41957(snapshot, snapshot.samples.size() - 1), now)





func _o082f991b(source: Dictionary) -> void :
	reset_stream()

	ended = source.state == Enums.ShowcaseSourceState.Ended



func reset_stream() -> void :
	depart_everyone(true)
	_o691c36cb()





func update(now: int, delta: float) -> void :

	if not clock.started:
		return

	clock.advance(delta)
	_o0b54c371 = clock._o3d6ca2fe(now)

	while not pending.is_empty() and pending[0].time <= _o0b54c371:
		apply_event(pending.pop_front())

	_o5e96bc8f()


func apply_event(event: Dictionary) -> void :
	match event.kind:
		Enums.ShowcaseEventKind.Spawn, Enums.ShowcaseEventKind.Look:

			if event.look.is_empty():
				return

			var revision: int = shown[event.handle].revision + 1 if shown.has(event.handle) else 0

			shown[event.handle] = {"look": event.look, "revision": revision}
		Enums.ShowcaseEventKind.Despawn:

			if not shown.has(event.handle):
				return

			shown.erase(event.handle)
			tracks.erase(event.handle)
			departures.append({"handle": event.handle, "fade": event.fade})
		Enums.ShowcaseEventKind.Camera:
			queue_leg(event)
		Enums.ShowcaseEventKind.Sky:

			if event.progress < 0.0:
				return

			sky = event.progress
			_o9ea6c205 += 1





func queue_leg(event: Dictionary) -> void :
	var last: Dictionary = _o1fe6440b.back() if not _o1fe6440b.is_empty() else camera_before
	var start: float = last.time + last.duration if not last.is_empty() else event.time

	_o1fe6440b.append({"from": Vector2(event.from), "to": Vector2(event.to), "duration": float(event.duration), "time": start})


func _o762ab68d(chunk: Dictionary) -> void :
	for index in chunk.samples.size():
		var sample_time: float = _o09f41957(chunk, index)

		for entry in chunk.samples[index]:
			var track: Array = tracks.get_or_add(entry.handle, [])
			var point: Dictionary = {
				"time": sample_time + entry.offset, 
				"position": entry.position, 
				"moving": entry.moving, 
				"orientation": entry.orientation
			}

			_oa17044ee(track, point)



static func _oa17044ee(track: Array, point: Dictionary) -> void :
	var index: int = track.size()

	while index > 0 and track[index - 1].time > point.time:
		index -= 1

	track.insert(index, point)


static func _o09f41957(chunk: Dictionary, sample: int) -> float:
	return float(chunk.start_time + maxi(sample, 0) * chunk.interval)


func _o5e96bc8f() -> void :
	var horizon: float = _o0b54c371 - _oc9d61aac

	for handle in tracks:
		var track: Array = tracks[handle]
		var drop: int = 0

		while drop < track.size() - 1 and track[drop + 1].time <= horizon:
			drop += 1


		if drop > 0:
			tracks[handle] = track.slice(drop)







func get_pose(handle: int, now: int) -> Dictionary:
	var track: Array = tracks.get(handle, [])


	if track.is_empty():
		return {}

	var moment: float = _o0b54c371
	var holding: bool = is_holding(now)
	var after: int = 0

	while after < track.size() and track[after].time <= moment:
		after += 1


	if after == 0:
		return {"position": track[0].position, "moving": false, "orientation": track[0].orientation}

	var from: Dictionary = track[after - 1]


	if after == track.size():
		var walking: bool = from.moving and moment - from.time < _o92b913c4

		return {"position": from.position, "moving": walking and not holding, "orientation": from.orientation}

	var to: Dictionary = track[after]
	var start: float = _o2068bb2d(track, after)


	if moment < start:
		return {"position": from.position, "moving": false, "orientation": from.orientation}

	var span: float = to.time - start
	var weight: float = (moment - start) / span if span > 0.0 else 1.0
	var moving: bool = (from.moving or to.moving) and not from.position.is_equal_approx(to.position)

	return {"position": from.position.lerp(to.position, weight), "moving": moving and not holding, "orientation": from.orientation}









static func _o2068bb2d(track: Array, after: int) -> float:
	var from: Dictionary = track[after - 1]
	var to: Dictionary = track[after]


	if from.moving:
		return from.time

	var pace: float = float(ShowcaseCrowd.WALK_SPEED)


	if after + 1 < track.size() and track[after + 1].moving:
		var next: Dictionary = track[after + 1]
		var distance: float = to.position.distance_to(next.position)


		if distance > 0.0 and next.time > to.time:
			pace = (next.time - to.time) / distance

	return maxf(from.time, to.time - from.position.distance_to(to.position) * pace)






func _ob57196e5(handle: int) -> Dictionary:
	var track: Array = tracks.get(handle, [])


	if track.is_empty():
		return {}

	var latest: Dictionary = track[0]

	for point in track:

		if point.time > _o0b54c371:
			break

		latest = point

	return {"position": latest.position, "moving": false, "orientation": latest.orientation}






func get_camera() -> Variant:

	while _o1fe6440b.size() > 1 and _o0b54c371 >= _o1fe6440b[0].time + _o1fe6440b[0].duration:
		camera_before = _o1fe6440b.pop_front()


	if _o1fe6440b.is_empty() or _o0b54c371 < _o1fe6440b[0].time - _ob758b426:
		return null

	var leg: Dictionary = _o1fe6440b[0]
	var into: float = _o0b54c371 - leg.time


	if into < 0.0:
		return leg.from + leg.from.direction_to(leg.to) * leg.from.distance_to(leg.to) * into / leg.duration if leg.duration > 0.0 else leg.from


	if into > leg.duration:
		var over: float = into - leg.duration
		var length: float = leg.from.distance_to(leg.to)


		if over > _o462090f0:
			return null

		return leg.to + leg.from.direction_to(leg.to) * length * over / leg.duration if leg.duration > 0.0 else leg.to


	if leg.duration <= 0.0:
		return leg.to

	var joined: bool = not camera_before.is_empty() and camera_before.to.is_equal_approx(leg.from)
	var before: Variant = camera_before.from if joined else null
	var after: Variant = _o1fe6440b[1].to if _o1fe6440b.size() > 1 and _o1fe6440b[1].from.is_equal_approx(leg.to) else null
	var segment: Dictionary = ShowcasePath._o9e1e553c(before, leg.from, leg.to, after, ShowcasePath._o4d388e55)

	return ShowcasePath._o24d17cb1(segment, into / leg.duration)




func is_holding(now: int) -> bool:
	return clock._o262f6916(now) > _o52097020





func _o15a18d35(now: int) -> bool:
	return streaming and not ended and clock._o262f6916(now) <= _o58896941




func depart_everyone(fade: bool) -> void :
	for handle in shown:
		departures.append({"handle": handle, "fade": fade})

	shown = {}



func _o691c36cb() -> void :
	pending.clear()
	tracks.clear()
	_o1fe6440b.clear()
	camera_before = {}
	sky = -1.0
	streaming = false
	clock.reset()


func _o17fb53ef() -> Array[Dictionary]:
	var taken: Array[Dictionary] = departures

	departures = []

	return taken
