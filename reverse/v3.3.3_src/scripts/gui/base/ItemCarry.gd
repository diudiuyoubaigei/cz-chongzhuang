class_name ItemCarry

extends RefCounted


















static var active: bool = false


static var container_type: int = Modules.ContainerType.Inventory


static var index: int = NONE





static var origin: Node = null






static var slot: Node = null





static var key: String = ""






const NONE: int = -1






static func lift(_0: int, _1: int, _2: Node = null, _3: String = "", _4: Node = null) -> void :
	active = true
	container_type = _0
	index = _1
	origin = _2
	key = _3
	slot = _4




static func source() -> Variant:
	if key.is_empty():
		return index

	return key


static func is_active() -> bool:
	return active


static func clear() -> void :
	active = false
	index = NONE
	origin = null
	key = ""
	slot = null




static func cancel() -> void :
	if not active:
		return

	var _5: Node = get_origin()

	if _5:
		_5._o6bb46475()
	else:
		clear()


static func get_origin() -> Node:
	return origin if is_instance_valid(origin) else null
