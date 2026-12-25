class_name TabletConstants











const _o2b1826c2: String = "store"


const _obc770ff1: String = "tablet:"


const _o5d4cf1ad: String = "1"
const _o7ab1493f: String = "5"
const _o28be2f6a: String = "All"
const _o041dede5: String = "X"


const _o489a8f82: String = "_noted"








static func _oaba09d55(_0: String) -> String:
	return _obc770ff1 + _0




static func _o3c0f2a47(_1: String) -> String:

	if not _1.begins_with(_obc770ff1):
		return ""

	return _1.trim_prefix(_obc770ff1)
