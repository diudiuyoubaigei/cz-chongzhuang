extends RefCounted













static func u8(value: int) -> PackedByteArray:
	return PackedByteArray([value & 255])


static func _o5746915a(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 8) & 255, value & 255])


static func _oc74dfd6f(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 16) & 255, (value >> 8) & 255, value & 255])


static func _oa5acfff2(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 24) & 255, (value >> 16) & 255, (value >> 8) & 255, value & 255])


static func _o35a593dd(value: int) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray()

	for shift in range(56, -8, -8):
		bytes.append((value >> shift) & 255)

	return bytes


static func _o34d732c2(value: float) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray()

	bytes.resize(8)
	bytes.encode_double(0, value)
	bytes.reverse()

	return bytes


static func text(value: String) -> PackedByteArray:

	if value.is_empty():
		return _o5746915a(-1)

	var utf8: PackedByteArray = value.to_utf8_buffer()

	return _o5746915a(utf8.size()) + utf8


static func join(parts: Array) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray()

	for part in parts:
		bytes.append_array(part)

	return bytes







static func _ob90f4513(appearance: Array, gear: Array, pet: String, mounted: bool = false) -> PackedByteArray:
	var parts: Array = [u8(Enums.ShowcaseLookKind.Player)]

	for value in appearance:
		parts.append(_o5746915a(value))

	parts.append(u8(gear.size()))

	for pair in gear:
		parts.append(u8(pair[0]))
		parts.append(text(pair[1]))

	parts.append(text(pet))
	parts.append(u8(1 if mounted else 0))

	return join(parts)


static func _o6772d459(key: String) -> PackedByteArray:
	return join([u8(Enums.ShowcaseLookKind.Npc), text(key)])


static func _o39e2e900(key: String, state: int, variety: int = 0) -> PackedByteArray:
	return join([u8(Enums.ShowcaseLookKind.Resource), text(key), u8(state), u8(variety)])


static func _o915f244f(key: String, owner: int, formation: String, slot: int) -> PackedByteArray:
	return join([u8(Enums.ShowcaseLookKind.Pet), text(key), _o5746915a(owner), text(formation), u8(slot)])


static func sky(progress: float) -> PackedByteArray:
	return _o34d732c2(progress)




static func header(kind: int, sample: int, handle: int) -> PackedByteArray:
	return join([u8(kind), u8(sample), _o5746915a(handle)])


static func payload(bytes: PackedByteArray) -> PackedByteArray:
	return _o5746915a(bytes.size()) + bytes


static func spawn(sample: int, handle: int, look: PackedByteArray) -> PackedByteArray:
	return header(Enums.ShowcaseEventKind.Spawn, sample, handle) + payload(look)


static func look(sample: int, handle: int, look_bytes: PackedByteArray) -> PackedByteArray:
	return header(Enums.ShowcaseEventKind.Look, sample, handle) + payload(look_bytes)


static func despawn(sample: int, handle: int, fade: bool) -> PackedByteArray:
	return header(Enums.ShowcaseEventKind.Despawn, sample, handle) + u8(1 if fade else 0)


static func camera(sample: int, from: Vector2i, to: Vector2i, duration: int) -> PackedByteArray:
	return join([header(Enums.ShowcaseEventKind.Camera, sample, ShowcaseParser._o66b7a588), _o5746915a(from.x), _o5746915a(from.y), _o5746915a(to.x), _o5746915a(to.y), _oa5acfff2(duration)])


static func _o2ce04a98(sample: int, progress: float) -> PackedByteArray:
	return header(Enums.ShowcaseEventKind.Sky, sample, ShowcaseParser._o66b7a588) + payload(sky(progress))




static func entry(handle: int, steps: int, x: int, y: int, moving: bool, orientation: int) -> PackedByteArray:
	return join([_o5746915a(handle), u8(steps), _oc74dfd6f(x), _oc74dfd6f(y), u8((1 if moving else 0) | (orientation << 1))])






static func _od0b2d633(start: int, interval: int, events: Array, samples: Array) -> PackedByteArray:
	var parts: Array = [_o35a593dd(start), _o5746915a(interval), u8(samples.size()), _o5746915a(events.size())]

	parts.append_array(events)

	for sample in samples:
		parts.append(u8(sample.size()))
		parts.append_array(sample)

	return join(parts)


static func packet(opcode: int, body: PackedByteArray) -> IncomingPacket:
	var incoming: IncomingPacket = IncomingPacket.new(join([u8(Packets.Showcase), u8(opcode), body]))

	incoming.read_byte()

	return incoming
