extends GutTest










const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _o7d1bf206: int = 1764000000123
const _od0696d93: int = 200


const APPEARANCE: Array = [1, 2, 3, 4, 5, 6, 7, 8, 9]


const GEAR: Array = [[0, "wolfhelmet"], [4, "firesword"]]









func _obcc0594d() -> PackedByteArray:
	var events: Array = [
		_o9f00d4d3._o2ce04a98(0, 0.5), 
		_o9f00d4d3.spawn(0, 1, _o9f00d4d3._ob90f4513(APPEARANCE, GEAR, "carnivorousflower")), 
		_o9f00d4d3.spawn(1, 2, _o9f00d4d3._o6772d459("villagegirl")), 
		_o9f00d4d3.camera(1, Vector2i(100, 200), Vector2i(110, 195), 5000), 
		_o9f00d4d3.look(2, 1, _o9f00d4d3._ob90f4513(APPEARANCE, [], "")), 
		_o9f00d4d3.despawn(2, 2, true), 
		_o9f00d4d3.spawn(0, 3, _o9f00d4d3._o39e2e900("oak", Modules.ResourceState.Default, 2)), 
		_o9f00d4d3.look(2, 3, _o9f00d4d3._o39e2e900("oak", Modules.ResourceState.Depleted))
	]

	var samples: Array = [
		[_o9f00d4d3.entry(1, 3, 10050, 20025, true, 3), _o9f00d4d3.entry(2, 0, 0, 16777215, false, 1)], 
		[], 
		[_o9f00d4d3.entry(1, 255, 10149, 20025, false, 2)]
	]

	return _o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, events, samples)




func _o877d9991() -> void :
	var packet: IncomingPacket = _o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())
	var chunk: Dictionary = ShowcaseParser._o83784717(packet)

	assert_eq(chunk.start_time, _o7d1bf206, "the long start time")
	assert_eq(chunk.interval, _od0696d93, "the interval")
	assert_eq(chunk.events.size(), 8, "eight events")
	assert_eq(chunk.samples.size(), 3, "three samples")
	assert_eq(packet.remaining(), 0, "every byte of the body is read")


func _oc9b1dde3() -> void :
	var sky: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events[0]

	assert_eq(sky.kind, Enums.ShowcaseEventKind.Sky)
	assert_eq(sky.handle, ShowcaseParser._o66b7a588, "no entity")
	assert_almost_eq(sky.progress, 0.5, 1e-07, "the double")


func _o244f62cc() -> void :
	var spawn: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events[1]

	assert_eq(spawn.kind, Enums.ShowcaseEventKind.Spawn)
	assert_eq(spawn.sample, 0)
	assert_eq(spawn.handle, 1)
	assert_eq(spawn.look.kind, Enums.ShowcaseLookKind.Player)
	assert_false(spawn.look.has("name"), "no name on the wire")
	assert_eq(spawn.look.appearance.skin_type, 1, "first short is the skin type")
	assert_eq(spawn.look.appearance.eyes_type, 3, "the third is the eyes, in the character list order")
	assert_eq(spawn.look.appearance.hair_type, 5)
	assert_eq(spawn.look.appearance.legs_type, 7)
	assert_eq(spawn.look.appearance.chest_colour, 9, "the ninth is the chest colour")
	assert_eq_deep(spawn.look.equipment, [{"slot": 0, "key": "wolfhelmet"}, {"slot": 4, "key": "firesword"}])
	assert_eq(spawn.look.pet, "carnivorousflower")


func _o41f92f4c() -> void :
	var spawn: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events[2]

	assert_eq(spawn.handle, 2)
	assert_eq(spawn.sample, 1)
	assert_eq_deep(spawn.look, {"kind": Enums.ShowcaseLookKind.Npc, "key": "villagegirl"})


func _o0bd8d792() -> void :
	var events: Array = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events

	assert_eq(events[6].kind, Enums.ShowcaseEventKind.Spawn)
	assert_eq(events[6].handle, 3)
	assert_eq_deep(events[6].look, {"kind": Enums.ShowcaseLookKind.Resource, "key": "oak", "state": Modules.ResourceState.Default, "variety": 2})
	assert_eq(events[7].kind, Enums.ShowcaseEventKind.Look)
	assert_eq(events[7].look.state, Modules.ResourceState.Depleted, "cut down")


func _ob187cb98() -> void :
	assert_eq_deep(ShowcaseParser._oe0122711(_o9f00d4d3._o915f244f("carnivorousflower", 513, "orbit", 2)), 
		{"kind": Enums.ShowcaseLookKind.Pet, "key": "carnivorousflower", "owner": 513, "formation": "orbit", "slot": 2})

	var cut: PackedByteArray = _o9f00d4d3._o915f244f("carnivorousflower", 513, "orbit", 2)

	assert_true(ShowcaseParser._oe0122711(cut.slice(0, cut.size() - 1)).is_empty(), "a pet look cut short is refused")


func _o5ca0dd18() -> void :
	var ridden: PackedByteArray = _o9f00d4d3._ob90f4513([0, 0, 0, 0, 0, 0, 0, 0, 0], [], "", true)

	assert_true(ShowcaseParser._oe0122711(ridden).mounted, "riding")
	assert_false(ShowcaseParser._oe0122711(ridden.slice(0, ridden.size() - 1)).mounted, "no flag reads as on foot")


func _o80b6113e() -> void :
	var camera: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events[3]

	assert_eq(camera.kind, Enums.ShowcaseEventKind.Camera)
	assert_eq(camera.from, Vector2i(100, 200))
	assert_eq(camera.to, Vector2i(110, 195))
	assert_eq(camera.duration, 5000)


func _oaf1bef51() -> void :
	var look: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events[4]

	assert_eq(look.kind, Enums.ShowcaseEventKind.Look)
	assert_eq(look.sample, 2)
	assert_eq_deep(look.look.equipment, [])
	assert_eq(look.look.pet, "", "the -1 length is no pet")


func _o81329340() -> void :
	var despawn: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).events[5]

	assert_eq(despawn.kind, Enums.ShowcaseEventKind.Despawn)
	assert_eq(despawn.handle, 2)
	assert_true(despawn.fade)


func _o0c9932f2() -> void :
	var samples: Array = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _obcc0594d())).samples
	var walker: Dictionary = samples[0][0]
	var standing: Dictionary = samples[0][1]

	assert_eq(walker.handle, 1)
	assert_eq(walker.offset, 30, "three steps of 10 ms")
	assert_almost_eq(walker.position.x, 100.5, 0.0001, "hundredths of a tile")
	assert_almost_eq(walker.position.y, 200.25, 0.0001)
	assert_true(walker.moving, "the moving bit")
	assert_eq(walker.orientation, 3, "RIGHT above the moving bit")

	assert_false(standing.moving)
	assert_eq(standing.orientation, 1, "DOWN")
	assert_almost_eq(standing.position.y, 16777215 / 100.0, 0.0001, "all 24 bits are unsigned")

	assert_eq(samples[1].size(), 0, "an empty sample")
	assert_eq(samples[2][0].offset, 2550, "the largest offset")




func _o9e1a1c82() -> void :
	var events: Array = [
		_o9f00d4d3.spawn(0, 7, _o9f00d4d3._o6772d459("sorcerer")), 
		_o9f00d4d3.camera(0, Vector2i(5, 6), Vector2i(5, 6), 0), 
		_o9f00d4d3._o2ce04a98(0, 0.95)
	]

	var body: PackedByteArray = _o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, events, [[_o9f00d4d3.entry(7, 0, 550, 650, false, 1)]])
	var packet: IncomingPacket = _o9f00d4d3.packet(Opcodes.Showcase.Snapshot, body)
	var snapshot: Dictionary = ShowcaseParser._o83784717(packet)

	assert_eq(snapshot.samples.size(), 1, "one sample")
	assert_eq(snapshot.events[1].duration, 0, "a finished leg")
	assert_eq(snapshot.samples[0][0].handle, 7)
	assert_eq(packet.remaining(), 0)


func _obe17c761() -> void :
	var snapshot: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Snapshot, _o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, [], [[]])))

	assert_eq(snapshot.events.size(), 0)
	assert_eq(snapshot.samples.size(), 1)
	assert_eq(snapshot.samples[0].size(), 0)




func _o3e501b76() -> void :
	var body: PackedByteArray = _obcc0594d()

	for length in body.size():
		var chunk: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, body.slice(0, length)))

		assert_true(chunk.is_empty(), "cut at %d of %d bytes" % [length, body.size()])


func _od4ed03d2() -> void :
	var events: Array = [_o9f00d4d3.header(Enums.ShowcaseEventKind.size(), 0, 1)]

	assert_true(ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, _o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, events, [[]]))).is_empty())


func _o5696cb4c() -> void :
	var look: PackedByteArray = _o9f00d4d3._o6772d459("sorcerer") + PackedByteArray([1, 2, 3])
	var body: PackedByteArray = _o9f00d4d3._od0b2d633(_o7d1bf206, _od0696d93, [_o9f00d4d3.spawn(0, 3, look)], [[_o9f00d4d3.entry(3, 0, 100, 100, false, 0)]])
	var chunk: Dictionary = ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, body))

	assert_eq(chunk.events[0].look.key, "sorcerer")
	assert_eq(chunk.samples[0][0].handle, 3, "the sample after it reads in place")




func _o134621ea() -> void :
	var body: PackedByteArray = _o9f00d4d3.join([_o9f00d4d3.u8(Enums.ShowcaseSourceState.Ended), _o9f00d4d3.u8(Enums.ShowcaseEndReason.Full), _o9f00d4d3.text("Kaetram 1")])
	var source: Dictionary = ShowcaseParser._o7e5e6f0f(_o9f00d4d3.packet(Opcodes.Showcase.Source, body))

	assert_eq_deep(source, {"state": Enums.ShowcaseSourceState.Ended, "reason": Enums.ShowcaseEndReason.Full, "world": "Kaetram 1"})


func _of5130d41() -> void :
	assert_true(ShowcaseParser._o7e5e6f0f(_o9f00d4d3.packet(Opcodes.Showcase.Source, _o9f00d4d3.u8(0))).is_empty())




func _o5e5bc75d() -> void :
	assert_eq(Packets.Showcase, 109, "appended after Repair")
	assert_eq(Opcodes.Showcase.Subscribe, 0)
	assert_eq(Opcodes.Showcase.Snapshot, 2)
	assert_eq(Opcodes.Showcase.Chunk, 3)
	assert_eq(Opcodes.Showcase.Source, 4)
	assert_eq(ShowcaseParser.FORMAT_VERSION, 1)
