class_name EmojiHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"rank": _0.read_byte(), 
		"emojis": _0.read_string_array()
	}
