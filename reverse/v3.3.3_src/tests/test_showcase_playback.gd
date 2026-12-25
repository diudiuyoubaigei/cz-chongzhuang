extends GutTest










const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _o7d1bf206: int = 2000000
const _od0696d93: int = 200


const _od28a5f1b: int = 10000


const APPEARANCE: Array = [0, 0, 0, 0, 0, 0, 0, 0, 0]


const _o67831618: float = 0.001








func parse(body: PackedByteArray) -> Dictionary:
	return ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, body))


func player(pet: String) -> PackedByteArray:
	return _o9f00d4d3._ob90f4513(APPEARANCE, [], pet)




func samples(entries: Array = []) -> Array:
	var built: Array = [[], [], [], [], []]

	for pair in entries:
		built[pair[0]].append(pair[1])

	return built


func _o95a7b459(tiles: float) -> int:
	return roundi(tiles * 100.0)



func _o37866e13(world: int, last_sample: int) -> int:
	return _od28a5f1b + world - last_sample + int(ShowcaseClock._o6ac8c03f)


func _oeeebcca7() -> ShowcasePlayback:
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var entries: Array = []

	for index in 5:
		entries.append([index, _o9f00d4d3.entry(1, 0, _o95a7b459(10.5 + index), _o95a7b459(20.5), true, 3)])

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, [_o9f00d4d3.spawn(2, 1, player("dogpet"))], samples(entries))), _od28a5f1b)

	return playback




func _oe9acd18c() -> void :
	var playback: ShowcasePlayback = _oeeebcca7()
	var last: int = _o7d1bf206 + 4 * _od0696d93

	playback.update(_o37866e13(_o7d1bf206 + 2 * _od0696d93, last) - 1, 0.0)

	assert_false(playback.shown.has(1), "not before sample 2")

	playback.update(_o37866e13(_o7d1bf206 + 2 * _od0696d93, last), 0.0)

	assert_true(playback.shown.has(1), "on sample 2")
	assert_eq(playback.shown[1].look.pet, "dogpet")
	assert_eq(playback.shown[1].revision, 0)


func _o4cc9b541() -> void :
	var playback: ShowcasePlayback = _oeeebcca7()
	var events: Array = [_o9f00d4d3.look(0, 1, player("catpet")), _o9f00d4d3.despawn(3, 1, true)]

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206 + 1000, _od0696d93, events, samples())), _od28a5f1b + 1000)
	playback.update(_o37866e13(_o7d1bf206 + 1000, _o7d1bf206 + 800), 0.0)

	assert_eq(playback.shown[1].look.pet, "catpet")
	assert_eq(playback.shown[1].revision, 1, "a new revision for the view to reapply")

	playback.update(_o37866e13(_o7d1bf206 + 1600, _o7d1bf206 + 800), 0.0)

	assert_false(playback.shown.has(1), "gone on sample 3")
	assert_eq_deep(playback._o17fb53ef(), [{"handle": 1, "fade": true}])
	assert_eq(playback._o17fb53ef().size(), 0, "handed over once")




func _o56de3447() -> void :
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var entries: Array = [[0, _o9f00d4d3.entry(1, 0, _o95a7b459(10.0), _o95a7b459(5.0), true, 3)], [1, _o9f00d4d3.entry(1, 5, _o95a7b459(11.0), _o95a7b459(5.0), true, 3)]]

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, [_o9f00d4d3.spawn(0, 1, player("birdpet"))], samples(entries))), _od28a5f1b)


	playback.update(_o37866e13(_o7d1bf206 + 125, _o7d1bf206 + 800), 0.0)

	var pose: Dictionary = playback.get_pose(1, _o37866e13(_o7d1bf206 + 125, _o7d1bf206 + 800))

	assert_almost_eq(pose.position.x, 10.5, _o67831618, "halfway between the two real times")
	assert_true(pose.moving, "walking between two different positions")
	assert_eq(pose.orientation, 3, "facing right")



func _oaafaeb8a() -> void :
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var entries: Array = [
		[0, _o9f00d4d3.entry(1, 0, _o95a7b459(10.0), _o95a7b459(5.0), false, 3)], 
		[3, _o9f00d4d3.entry(1, 0, _o95a7b459(11.0), _o95a7b459(5.0), true, 3)], 
		[4, _o9f00d4d3.entry(1, 0, _o95a7b459(12.0), _o95a7b459(5.0), true, 3)]
	]


	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, [_o9f00d4d3.spawn(0, 1, player("birdpet"))], samples(entries))), _od28a5f1b)

	var set_off: int = _o7d1bf206 + 3 * _od0696d93 - _od0696d93

	assert_eq(ShowcasePlayback._o2068bb2d(playback.tracks[1], 1), float(set_off), "set off one leg before the first walking entry")

	playback.update(_o37866e13(set_off - 300, _o7d1bf206 + 800), 0.0)

	var waiting: Dictionary = playback.get_pose(1, _o37866e13(set_off - 300, _o7d1bf206 + 800))

	assert_almost_eq(waiting.position.x, 10.0, _o67831618, "still on its spot before it set off")
	assert_false(waiting.moving, "idle while it waits")

	playback.update(_o37866e13(set_off + _od0696d93 / 2, _o7d1bf206 + 800), 0.0)

	assert_almost_eq(playback.get_pose(1, _o37866e13(set_off + _od0696d93 / 2, _o7d1bf206 + 800)).position.x, 10.5, _o67831618, "halfway at its walking pace")


func _o0a6e48e5() -> void :
	var track: Array = [
		{"time": 0.0, "position": Vector2(10, 5), "moving": false, "orientation": 3}, 
		{"time": 5000.0, "position": Vector2(11, 5), "moving": true, "orientation": 3}
	]

	assert_eq(ShowcasePlayback._o2068bb2d(track, 1), 5000.0 - ShowcaseCrowd.WALK_SPEED)


func _oac22c553() -> void :
	var playback: ShowcasePlayback = _oeeebcca7()
	var now: int = _o37866e13(_o7d1bf206 + 800 + int(ShowcasePlayback._o92b913c4) + 1, _o7d1bf206 + 800)

	playback.update(now, 0.0)

	var pose: Dictionary = playback.get_pose(1, now)

	assert_almost_eq(pose.position.x, 14.5, _o67831618, "at the last entry")
	assert_false(pose.moving, "idle")




func _o66173c4c() -> void :
	var playback: ShowcasePlayback = _oeeebcca7()

	assert_true(playback._o15a18d35(_od28a5f1b), "live with a chunk in hand")

	var held: int = _od28a5f1b + ShowcasePlayback._o52097020 + 1

	playback.update(_o37866e13(_o7d1bf206 + 500, _o7d1bf206 + 800), 0.0)

	assert_true(playback.get_pose(1, _od28a5f1b).moving, "walking while chunks arrive")
	assert_false(playback.get_pose(1, held).moving, "held idle past 2 s of silence")
	assert_true(playback._o15a18d35(held), "still live while held")
	assert_true(playback._o15a18d35(_od28a5f1b + ShowcasePlayback._o58896941), "live up to 5 s")
	assert_false(playback._o15a18d35(_od28a5f1b + ShowcasePlayback._o58896941 + 1), "the empty town after 5 s")


func _oc8560bf9() -> void :
	var playback: ShowcasePlayback = ShowcasePlayback.new()

	playback._o64c5e30a(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, [], [[]])), _od28a5f1b)

	assert_false(playback._o15a18d35(_od28a5f1b))

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206 + 200, _od0696d93, [], samples())), _od28a5f1b + 200)

	assert_true(playback._o15a18d35(_od28a5f1b + 200))





func _oce86609f() -> void :
	var playback: ShowcasePlayback = _oeeebcca7()

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206 + 1000, _od0696d93, [_o9f00d4d3.spawn(0, 2, player("ratpet"))], samples())), _od28a5f1b + 1000)
	playback.update(_o37866e13(_o7d1bf206 + 1000, _o7d1bf206 + 800), 0.0)
	playback._o17fb53ef()

	assert_eq(playback.shown.keys().size(), 2, "two in the town")

	var snapshot_time: int = _o7d1bf206 + 60000
	var events: Array = [_o9f00d4d3.spawn(0, 2, player("ratpet")), _o9f00d4d3.spawn(0, 3, player("fishpet")), _o9f00d4d3.camera(0, Vector2i(1, 1), Vector2i(1, 1), 0)]
	var body: PackedByteArray = _o9f00d4d3._od0b2d633(snapshot_time, _od0696d93, events, [[_o9f00d4d3.entry(3, 0, _o95a7b459(7.5), _o95a7b459(8.5), false, 1)]])

	playback._o64c5e30a(parse(body), _od28a5f1b + 30000)

	assert_false(playback.shown.has(1), "left out, so gone")
	assert_eq(playback.shown[2].revision, 0, "the same look keeps its revision")
	assert_true(playback.shown.has(3), "shown at once, not at a sample moment")
	assert_eq_deep(playback._o17fb53ef(), [{"handle": 1, "fade": false}])
	assert_true(playback.pending.is_empty(), "the old timeline is dropped")
	assert_almost_eq(playback.clock._o3d6ca2fe(_od28a5f1b + 30000), snapshot_time - ShowcaseClock._o6ac8c03f, _o67831618, "the clock restarts from the snapshot")
	assert_eq(playback.get_pose(3, _od28a5f1b + 30000).position, Vector2(7.5, 8.5), "its sample seeds the tracks")
	assert_eq(playback._o1fe6440b.size(), 1, "its camera leg is queued")
	assert_eq(playback._o1fe6440b[0].time, float(snapshot_time), "starting at the snapshot")




func _o6407d160() -> void :
	var playback: ShowcasePlayback = _oeeebcca7()

	playback.update(_o37866e13(_o7d1bf206 + 400, _o7d1bf206 + 800), 0.0)
	playback._o082f991b({"state": Enums.ShowcaseSourceState.Changed, "reason": Enums.ShowcaseEndReason.None, "world": "Two"})

	assert_true(playback.shown.is_empty())
	assert_eq_deep(playback._o17fb53ef(), [{"handle": 1, "fade": true}])
	assert_false(playback.clock.started, "the clock is reset")
	assert_false(playback.ended)
	assert_false(playback._o15a18d35(_od28a5f1b))

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206 * 2, _od0696d93, [], samples())), _od28a5f1b + 3000)

	assert_true(playback._o15a18d35(_od28a5f1b + 3000), "live again on the new source")



func _o54e1c771() -> void :
	for reason in [Enums.ShowcaseEndReason.Full, Enums.ShowcaseEndReason.Offline, Enums.ShowcaseEndReason.Disabled, Enums.ShowcaseEndReason.Outdated]:
		var playback: ShowcasePlayback = _oeeebcca7()
		var source: Dictionary = {"state": Enums.ShowcaseSourceState.Ended, "reason": reason, "world": ""}
		var final: bool = reason == Enums.ShowcaseEndReason.Full or reason == Enums.ShowcaseEndReason.Outdated

		playback._o082f991b(source)

		assert_true(playback.ended, "ended for reason %d" % reason)
		assert_false(playback._o15a18d35(_od28a5f1b), "the empty town for reason %d" % reason)
		assert_eq(ShowcaseView._ofcae59dd(source), final, "whether the link halts for reason %d" % reason)

	assert_false(ShowcaseView._ofcae59dd({"state": Enums.ShowcaseSourceState.Changed, "reason": Enums.ShowcaseEndReason.Full}), "a change is never final")




func _o8805d82f() -> void :
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var events: Array = [_o9f00d4d3.camera(1, Vector2i(100, 200), Vector2i(110, 200), 5000), _o9f00d4d3._o2ce04a98(0, 0.1)]

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, events, samples())), _od28a5f1b)

	assert_null(playback.get_camera(), "no leg before its moment")

	playback.update(_o37866e13(_o7d1bf206 + 200 + 2500, _o7d1bf206 + 800), 0.0)

	assert_eq(playback.get_camera(), Vector2(105, 200), "halfway at half its duration")
	assert_almost_eq(playback.sky, 0.1, _o67831618, "the sky applied on sample 0")
	assert_eq(playback._o9ea6c205, 1)
	assert_eq(Utils._o7a69e673(playback.sky), Modules.DiurnalCycles.Night, "mapped the way the game maps it")

	playback.update(_o37866e13(_o7d1bf206 + 200 + 6000, _o7d1bf206 + 800), 0.0)

	assert_almost_eq((playback.get_camera() as Vector2).distance_to(Vector2(112, 200)), 0.0, _o67831618, "late for the next leg, straight on at the same pace")

	playback.update(_o37866e13(_o7d1bf206 + 200 + 9000, _o7d1bf206 + 800), 0.0)

	assert_null(playback.get_camera(), "too late: the local route takes over")



func _o4e63754e() -> void :
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var events: Array = [_o9f00d4d3.camera(0, Vector2i(100, 200), Vector2i(110, 200), 10000), _o9f00d4d3.camera(0, Vector2i(110, 200), Vector2i(110, 230), 30000)]

	playback._o64c5e30a(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, events, samples())), _od28a5f1b)

	assert_eq(playback._o1fe6440b[1].time, float(_o7d1bf206 + 10000), "the next leg starts where the running one ends")

	playback._o413cde4b(parse(_o9f00d4d3._od0b2d633(_o7d1bf206 + 1000, _od0696d93, [_o9f00d4d3.camera(3, Vector2i(110, 230), Vector2i(90, 230), 15000)], samples())), _od28a5f1b + 1000)

	assert_eq(playback._o1fe6440b.size(), 3, "queued on arrival, ahead of its moment")
	assert_eq(playback._o1fe6440b[2].time, float(_o7d1bf206 + 40000), "chained onto the leg before it")

	playback._o0b54c371 = _o7d1bf206 + 20000

	var camera: Vector2 = playback.get_camera()

	assert_almost_eq(camera.x, 110.0, _o67831618, "on the second leg")
	assert_between(camera.y, 205.0, 215.0, "about a third of the way down it")
	assert_eq(playback._o1fe6440b.size(), 2, "the first leg is behind it")



func _oa0b0ea14() -> void :
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var events: Array = [_o9f00d4d3.camera(0, Vector2i(100, 200), Vector2i(130, 200), 40000), _o9f00d4d3.camera(0, Vector2i(130, 200), Vector2i(130, 230), 40000)]

	playback._o64c5e30a(parse(_o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, events, samples())), _od28a5f1b)

	var step: float = 100.0
	var expected: float = 30.0 / 40000.0 * step
	var previous: Vector2 = Vector2(100, 200)

	playback._o0b54c371 = _o7d1bf206

	for index in range(1, 700):
		playback._o0b54c371 = _o7d1bf206 + index * step

		var position: Vector2 = playback.get_camera()
		var length: float = position.distance_to(previous)

		assert_true(length <= expected * (1.0 + _o67831618) and length >= expected * (1.0 - ShowcasePath._o6dfbed3d), "step %d keeps the pace: %.4f of %.4f" % [index, length, expected])

		previous = position

	playback._o0b54c371 = _o7d1bf206 + 40000

	assert_between((playback.get_camera() as Vector2).distance_to(Vector2(130, 200)), 0.01, ShowcasePath._o4d388e55, "inside the turn, not on the stop")
