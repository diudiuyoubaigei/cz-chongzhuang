class_name Pool

extends Node2D
















@export var entity_count = 15


@export var child_object: PackedScene


var free: Array[Node] = []



var _o6ceefd85: Dictionary = {}


var _o9e9294fc: int = 0







const _od983dd8d: int = 8



const _oaac2e4cb: int = 96






func _ready() -> void :
	for _0 in range(entity_count):
		var _1 = child_object.instantiate()

		add_child(_1)

		_1.destroy()




func _o32792480() -> Variant:
	while not free.is_empty():
		var _2: Node = free.pop_back()

		_o6ceefd85.erase(_2.get_instance_id())


		if not is_instance_valid(_2):
			continue

		_o9e9294fc = maxi(_o9e9294fc, _o281bd728())


		_2.reset()

		return _2

	var _3 = child_object.instantiate()

	add_child(_3)

	_o9e9294fc = maxi(_o9e9294fc, _o281bd728())

	_3.reset()

	return _3




func release(_4: Node) -> void :
	var _5: int = _4.get_instance_id()



	if _o6ceefd85.has(_5):
		return

	_o6ceefd85[_5] = true
	free.append(_4)


func _o281bd728() -> int:
	return get_child_count() - free.size()









func warm(_6: int) -> bool:
	var _7: int = mini(maxi(entity_count, _o9e9294fc + _od983dd8d), _oaac2e4cb)
	var _8: bool = false

	while get_child_count() < _7 and Time.get_ticks_usec() < _6:
		var _9 = child_object.instantiate()

		add_child(_9)

		_9.destroy()

		_8 = true

	return _8
