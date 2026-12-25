extends GutTest












var saved_host: String = ""
var _o319d49c9: int = 0






const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _o6afb4ed0: String = "res://scenes/showcase/showcase.tscn"


const _o2be4c9ad: int = 15527


const _oa05c4f88: float = 30.0








func make_view() -> ShowcaseView:
	var view: ShowcaseView = (load(_o6afb4ed0) as PackedScene).instantiate() as ShowcaseView

	add_child_autofree(view)

	await wait_until( func() -> bool: return view.stage == ShowcaseView.Stage.LIVE or view.stage == ShowcaseView.Stage.NONE, _oa05c4f88)

	return view


func _o11f227b7(time: int) -> PackedByteArray:
	var events: Array = [
		_o9f00d4d3.spawn(0, 1, _o9f00d4d3._ob90f4513([0, 0, 0, 0, 0, 0, 0, 0, 0], [[Modules.Equipment.Weapon, "firesword"]], "")), 
		_o9f00d4d3.camera(0, Vector2i(300, 400), Vector2i(300, 400), 0), 
		_o9f00d4d3._o2ce04a98(0, 0.95)
	]

	return _o9f00d4d3._od0b2d633(time, 200, events, [[_o9f00d4d3.entry(1, 0, 30050, 40050, false, 1)]])


func _oaa3515ca(crowd: ShowcaseCrowd, kind: String) -> String:
	for index in crowd.fixtures.size():

		if crowd.fixtures[index].kind == kind:
			return ShowcaseCrowd._of9f48598 + str(index)

	return ""




func _o7594f807() -> void :
	saved_host = Modules.Network.SHOWCASE_HOST
	_o319d49c9 = Modules.Network.SHOWCASE_PORT

	Modules.Network.SHOWCASE_HOST = "127.0.0.1"
	Modules.Network.SHOWCASE_PORT = _o2be4c9ad


func _o8d502f94() -> void :
	Modules.Network.SHOWCASE_HOST = saved_host
	Modules.Network.SHOWCASE_PORT = _o319d49c9




func _o6b955b78() -> void :
	var view: ShowcaseView = await make_view()

	assert_eq(view.stage, ShowcaseView.Stage.LIVE, "the town is shown")
	assert_not_null(view.entities, "the entity layer is up")
	assert_eq(view.entities._oe8335dae.free.size(), 1, "the first player was paid for behind the picture")


	await wait_seconds(2.5)

	assert_true(view.link.state in [ShowcaseLink.State.WAITING, ShowcaseLink.State.CONNECTING, ShowcaseLink.State.CONNECTED], "still trying, quietly")
	assert_false(view.link.received)
	assert_false(view.playback._o15a18d35(Time.get_ticks_msec()), "not live")
	assert_true(view.crowd.spawned.is_empty(), "nobody in town")
	assert_false(view.camera.following, "the local route leads")
	assert_eq(view._oee01abd8.color, Modules._o1fcdefa2[Modules.DiurnalCycles.Day].darkened(view._oabfe8371), "dimmed daytime light")





func _o181e6185() -> void :
	var view: ShowcaseView = await make_view()
	var start: int = 50000000

	view._ofcbbea09(Opcodes.Showcase.Snapshot, _o9f00d4d3.packet(Opcodes.Showcase.Snapshot, _o11f227b7(start)))
	view._ofcbbea09(Opcodes.Showcase.Chunk, _o9f00d4d3.packet(Opcodes.Showcase.Chunk, _o9f00d4d3._od0b2d633(start + 200, 200, [], [[], [], [], [], []])))

	await wait_frames(5)

	var visitor: Player = view.entities.find("showcase-1") as Player

	assert_not_null(visitor, "the visitor is in town")
	assert_eq(visitor.animation.equipments[Modules.Equipment.Weapon].key, "firesword")
	assert_true(view.camera.following, "the director leads")
	assert_eq(view.camera.live_target, Vector2(300, 400) * MapParser.tile_size + Vector2(MapParser._o529613d4))
	assert_eq(view._o715a392d, view.playback._o9ea6c205, "the live sky is shown")

	var source: PackedByteArray = _o9f00d4d3.join([_o9f00d4d3.u8(Enums.ShowcaseSourceState.Ended), _o9f00d4d3.u8(Enums.ShowcaseEndReason.Full), _o9f00d4d3.text("")])

	view._ofcbbea09(Opcodes.Showcase.Source, _o9f00d4d3.packet(Opcodes.Showcase.Source, source))

	await wait_frames(2)

	assert_eq(view.link.state, ShowcaseLink.State.HALTED, "FULL stops the retries")
	assert_true(view.crowd.spawned.is_empty(), "everyone sent away")
	assert_false(view.camera.following, "the local route leads again")
	assert_eq(view._o715a392d, -1, "back to daytime")



func _oc1a797e3() -> void :
	var view: ShowcaseView = await make_view()
	var picture: TextureRect = TextureRect.new()
	var start: int = 70000000

	add_child_autofree(picture)
	view.picture = picture
	picture.self_modulate.a = 0.0

	view._ofcbbea09(Opcodes.Showcase.Snapshot, _o9f00d4d3.packet(Opcodes.Showcase.Snapshot, _o11f227b7(start)))
	view._ofcbbea09(Opcodes.Showcase.Chunk, _o9f00d4d3.packet(Opcodes.Showcase.Chunk, _o9f00d4d3._od0b2d633(start + 200, 200, [], [[], [], [], [], []])))

	await wait_frames(3)

	assert_true(view.covering, "the picture comes back first")
	assert_false(view.camera.following, "the local route still leads behind it")

	await wait_seconds(ShowcaseView._o41afe4eb + 0.2)

	assert_false(view.covering)
	assert_true(view.camera.following, "cut onto the director")
	assert_eq(view.camera.position, ShowcaseCamera._o0dc1cc0d(view.camera.live_target, view.camera.bounds, view.camera.view_size), "on it at once, as near as the box allows")
	assert_lt(picture.self_modulate.a, 1.0, "the picture fading out again")



func _of9438698() -> void :
	var view: ShowcaseView = await make_view()
	var now: int = Time.get_ticks_msec()
	var start: int = 80000000

	view._o2f555721 = now + ShowcaseView._of4d5615f

	assert_true(view._of9c0e02f(now), "nothing yet, still within the wait")
	assert_false(view._of9c0e02f(view._o2f555721), "the wait ran out")

	view._ofcbbea09(Opcodes.Showcase.Snapshot, _o9f00d4d3.packet(Opcodes.Showcase.Snapshot, _o11f227b7(start)))
	view._ofcbbea09(Opcodes.Showcase.Chunk, _o9f00d4d3.packet(Opcodes.Showcase.Chunk, _o9f00d4d3._od0b2d633(start + 200, 200, [], [[], [], [], [], []])))

	await wait_frames(3)

	assert_false(view._of9c0e02f(Time.get_ticks_msec()), "the director leads")

	var source: PackedByteArray = _o9f00d4d3.join([_o9f00d4d3.u8(Enums.ShowcaseSourceState.Ended), _o9f00d4d3.u8(Enums.ShowcaseEndReason.Offline), _o9f00d4d3.text("")])

	view._ofcbbea09(Opcodes.Showcase.Source, _o9f00d4d3.packet(Opcodes.Showcase.Source, source))

	assert_false(view._of9c0e02f(Time.get_ticks_msec()), "ended")


func _o4f1b6a00() -> void :
	var view: ShowcaseView = await make_view()
	var start: int = 90000000

	view._ofcbbea09(Opcodes.Showcase.Snapshot, _o9f00d4d3.packet(Opcodes.Showcase.Snapshot, _o11f227b7(start)))
	view._ofcbbea09(Opcodes.Showcase.Chunk, _o9f00d4d3.packet(Opcodes.Showcase.Chunk, _o9f00d4d3._od0b2d633(start + 200, 200, [], [[], [], [], [], []])))

	await wait_frames(3)

	view.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)

	await wait_frames(3)

	assert_true(view.link.watching, "still watching")
	assert_not_null(view.entities.find("showcase-1"), "the visitor stays")



func _o1ad3b258() -> void :
	var view: ShowcaseView = await make_view()
	var start: int = 60000000
	var tree: String = _oaa3515ca(view.crowd, ShowcasePack._o788ea8c0)
	var npc: String = _oaa3515ca(view.crowd, ShowcasePack._oaa3200a3)


	await wait_until( func() -> bool: return view.crowd._oec1065e4, _oa05c4f88)

	var standing: Node2D = view.entities.find(tree)

	assert_true(view.crowd.fixtures_shown, "standing while not live")
	assert_not_null(standing, "the tree stands")
	assert_not_null(view.entities.find(npc), "the NPC stands")

	view._ofcbbea09(Opcodes.Showcase.Snapshot, _o9f00d4d3.packet(Opcodes.Showcase.Snapshot, _o11f227b7(start)))
	view._ofcbbea09(Opcodes.Showcase.Chunk, _o9f00d4d3.packet(Opcodes.Showcase.Chunk, _o9f00d4d3._od0b2d633(start + 200, 200, [], [[], [], [], [], []])))

	await wait_frames(5)

	assert_false(view.crowd.fixtures_shown, "live")
	assert_eq(view.entities.find(tree), standing, "the tree stays")
	assert_null(view.entities.find(npc), "the NPC gave way")
	assert_not_null(view.entities.find("showcase-1"), "to the stream")

	var source: PackedByteArray = _o9f00d4d3.join([_o9f00d4d3.u8(Enums.ShowcaseSourceState.Ended), _o9f00d4d3.u8(Enums.ShowcaseEndReason.Offline), _o9f00d4d3.text("")])

	view._ofcbbea09(Opcodes.Showcase.Source, _o9f00d4d3.packet(Opcodes.Showcase.Source, source))

	await wait_frames(2)

	assert_true(view.crowd.fixtures_shown, "not live again")
	assert_eq(view.entities.find(tree), standing, "the same tree throughout")
	assert_not_null(view.entities.find(npc), "the NPC is back")
