class_name ShowcaseParser

extends RefCounted













const FORMAT_VERSION: int = 1


const _o66b7a588: int = 65535


const _oe40cff5f: int = 10


const _o2ffb39c0: float = 100.0


const _o82dddb0e: int = 9


const _o402ac221: Array[String] = [
	"skin_type", "skin_colour", "eyes_type", "eyes_colour", "hair_type", "hair_colour", "legs_type", "chest_type", "chest_colour"
]


const _o3915e62b: int = 1
const _o73b2fb07: int = 1
const _o8f942ec9: int = 3


const _oce838403: int = 13


const _o47722d92: int = 4


const _o217e51fe: int = 12


const _oabfdb152: int = 10


const _od1f14df2: int = 8


const _odec5a5c5: int = 2


const _o60750c5d: int = 2


const _oab37a3ec: int = 1


const _of181a3ab: int = 2










static func _o83784717(packet: IncomingPacket) -> Dictionary:

	if packet.remaining() < _oce838403:
		return refuse("chunk header")

	var chunk: Dictionary = {
		"start_time": packet.read_long(), 
		"interval": packet.read_unsigned_short(), 
		"events": [], 
		"samples": []
	}

	var sample_count: int = packet.read_unsigned_byte()
	var event_count: int = packet.read_unsigned_short()

	for index in event_count:
		var event: Dictionary = _o2ca2004e(packet)


		if event.is_empty():
			return {}

		chunk.events.append(event)

	for index in sample_count:

		if packet.remaining() < 1:
			return refuse("sample count")

		var entry_count: int = packet.read_unsigned_byte()


		if packet.remaining() < entry_count * _oabfdb152:
			return refuse("sample entries")

		var entries: Array[Dictionary] = []

		for entry_index in entry_count:
			entries.append(_o1378beba(packet))

		chunk.samples.append(entries)

	return chunk






static func _o2ca2004e(packet: IncomingPacket) -> Dictionary:

	if packet.remaining() < _o47722d92:
		return refuse("event header")

	var event: Dictionary = {
		"kind": packet.read_unsigned_byte(), 
		"sample": packet.read_unsigned_byte(), 
		"handle": packet.read_unsigned_short()
	}

	match event.kind:
		Enums.ShowcaseEventKind.Spawn, Enums.ShowcaseEventKind.Look:
			var payload: Variant = _o2214b0a3(packet)


			if payload == null:
				return refuse("look payload")

			event["look"] = _oe0122711(payload)
		Enums.ShowcaseEventKind.Despawn:

			if packet.remaining() < 1:
				return refuse("despawn body")

			event["fade"] = packet.read_boolean()
		Enums.ShowcaseEventKind.Camera:

			if packet.remaining() < _o217e51fe:
				return refuse("camera body")

			event["from"] = Vector2i(packet.read_short(), packet.read_short())
			event["to"] = Vector2i(packet.read_short(), packet.read_short())
			event["duration"] = packet.read_int()
		Enums.ShowcaseEventKind.Sky:
			var payload: Variant = _o2214b0a3(packet)


			if payload == null:
				return refuse("sky payload")

			event["progress"] = _o854eff03(payload)
		_:

			return refuse("event kind %d" % event.kind)

	return event






static func _o1378beba(packet: IncomingPacket) -> Dictionary:
	var handle: int = packet.read_unsigned_short()
	var offset: int = packet.read_unsigned_byte() * _oe40cff5f
	var x: int = _o07e66fa2(packet)
	var y: int = _o07e66fa2(packet)
	var flags: int = packet.read_unsigned_byte()

	return {
		"handle": handle, 
		"offset": offset, 
		"position": Vector2(x / _o2ffb39c0, y / _o2ffb39c0), 
		"moving": (flags & _o3915e62b) != 0, 
		"orientation": (flags >> _o73b2fb07) & _o8f942ec9
	}










static func _oe0122711(payload: PackedByteArray) -> Dictionary:
	var packet: IncomingPacket = IncomingPacket._odde04dd3(payload)


	if packet.remaining() < 1:
		return refuse("look kind")

	var kind: int = packet.read_unsigned_byte()

	match kind:
		Enums.ShowcaseLookKind.Player:
			return _odbe8e4f7(packet)
		Enums.ShowcaseLookKind.Npc:

			if not _o80f108bc(packet):
				return refuse("npc key")

			return {"kind": kind, "key": packet.read_string()}
		Enums.ShowcaseLookKind.Resource:
			return _o37fbce84(packet)
		Enums.ShowcaseLookKind.Pet:
			return _ofa0ace9b(packet)

	return refuse("look kind %d" % kind)





static func _odbe8e4f7(packet: IncomingPacket) -> Dictionary:

	if packet.remaining() < _o82dddb0e * 2 + 1:
		return refuse("player appearance")

	var look: Dictionary = {"kind": Enums.ShowcaseLookKind.Player, "appearance": {}, "equipment": []}

	for key in _o402ac221:
		look.appearance[key] = packet.read_short()

	var count: int = packet.read_unsigned_byte()

	for index in count:

		if packet.remaining() < 1:
			return refuse("gear slot")

		var slot: int = packet.read_unsigned_byte()


		if not _o80f108bc(packet):
			return refuse("gear key")

		look.equipment.append({"slot": slot, "key": packet.read_string()})


	if not _o80f108bc(packet):
		return refuse("pet key")

	look["pet"] = packet.read_string()


	look["mounted"] = packet.read_boolean() if packet.remaining() >= 1 else false

	return look





static func _o37fbce84(packet: IncomingPacket) -> Dictionary:

	if not _o80f108bc(packet):
		return refuse("resource key")

	var key: String = packet.read_string()


	if packet.remaining() < _odec5a5c5:
		return refuse("resource state")

	return {"kind": Enums.ShowcaseLookKind.Resource, "key": key, "state": packet.read_unsigned_byte(), "variety": packet.read_unsigned_byte()}






static func _ofa0ace9b(packet: IncomingPacket) -> Dictionary:

	if not _o80f108bc(packet):
		return refuse("pet key")

	var key: String = packet.read_string()


	if packet.remaining() < _o60750c5d:
		return refuse("pet owner")

	var owner: int = packet.read_unsigned_short()


	if not _o80f108bc(packet):
		return refuse("pet formation")

	var formation: String = packet.read_string()


	if packet.remaining() < _oab37a3ec:
		return refuse("pet slot")

	return {"kind": Enums.ShowcaseLookKind.Pet, "key": key, "owner": owner, "formation": formation, "slot": packet.read_unsigned_byte()}





static func _o854eff03(payload: PackedByteArray) -> float:
	var packet: IncomingPacket = IncomingPacket._odde04dd3(payload)


	if packet.remaining() < _od1f14df2:
		Log.warning("A showcase sky payload of %d bytes is too short." % payload.size(), "Showcase")
		return -1.0

	return packet.read_double()





static func _o7e5e6f0f(packet: IncomingPacket) -> Dictionary:

	if packet.remaining() < _of181a3ab:
		return refuse("source body")

	var source: Dictionary = {"state": packet.read_unsigned_byte(), "reason": packet.read_unsigned_byte()}


	if not _o80f108bc(packet):
		return refuse("source world")

	source["world"] = packet.read_string()

	return source





static func _o2214b0a3(packet: IncomingPacket) -> Variant:

	if packet.remaining() < 2:
		return null

	var length: int = packet.read_unsigned_short()


	if packet.remaining() < length:
		return null

	return packet.read_bytes(length)


static func _o07e66fa2(packet: IncomingPacket) -> int:
	return (packet.read_unsigned_byte() << 16) | packet.read_unsigned_short()



static func _o80f108bc(packet: IncomingPacket) -> bool:

	if packet.remaining() < 2:
		return false

	var length: int = (packet.buffer[packet.position] << 8) | packet.buffer[packet.position + 1]


	if length & 32768:
		return true

	return packet.remaining() >= 2 + length




static func refuse(part: String) -> Dictionary:
	Log.warning("Dropped a showcase body cut short or unknown at its %s." % part, "Showcase")

	return {}
