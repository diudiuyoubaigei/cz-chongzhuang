class_name StoreState

extends GameState


















var key: String = ""


var currency: String = "gold"


var restricted: bool = false


var is_global: bool = false


var _o330ba77a: bool = false


var items: Array = []




var global_points: int = 0


var global_level: int = 0


var next_level_points: int = 0
var prev_level_points: int = 0


var contributors: Array = []






var _oebc796e7: Dictionary = {}




var selected_index: int = -1


var selected_count: int = 0
var _ofacfef86: int = 0






signal level_changed(store_key: String, level: int)















func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Store.Open:
			apply_open(_0)
		Opcodes.Store.Global:
			apply_global_packet(_0)
			return
		Opcodes.Store.Buy, Opcodes.Store.Update:
			if "items" in _0:
				merge_items(_0.items)
			apply_global(_0)
		Opcodes.Store.Select:
			apply_select(_0)
		Opcodes.Store.Undo:
			clear_selection()
		_:
			return

	emit_changed()


func apply_open(_1: Dictionary) -> void :
	key = _1.key
	restricted = _1.restricted
	currency = _1.currency
	is_global = _1.global
	_o330ba77a = _1.get("virtual", false)
	items = _1.items

	clear_selection()
	apply_global(_1)


	if is_global and "global_level" in _1:
		set_store_level(key, _1.global_level)




func merge_items(_2: Array) -> void :
	for _3 in _2:
		var _4: int = -1

		for _5 in range(items.size()):
			if items[_5].key == _3.key:
				_4 = _5
				break

		if _4 != -1:
			if _3.count > 0 or _3.original:
				items[_4] = _3
			else:
				items.remove_at(_4)
		elif _3.count > 0:
			items.append(_3)


func apply_global(_6: Dictionary) -> void :
	if not is_global:
		return

	global_points = _6.get("global_points", global_points)
	global_level = _6.get("global_level", global_level)
	next_level_points = _6.get("next_level_points", next_level_points)
	prev_level_points = _6.get("prev_level_points", prev_level_points)
	contributors = _6.get("contributors", contributors)






func apply_global_packet(_7: Dictionary) -> void :
	var _8: String = str(_7.get("key", ""))


	if _8.is_empty():
		return


	if "global_level" in _7:
		set_store_level(_8, _7.global_level)


	if _8 == key:
		apply_global(_7)





func set_store_level(_9: String, _10: int) -> void :

	if _oebc796e7.get(_9, -1) == _10:
		return

	_oebc796e7[_9] = _10

	level_changed.emit(_9, _10)




func _oc54556d5(_11: String) -> int:
	return int(_oebc796e7.get(_11, 0))


func apply_select(_12: Dictionary) -> void :
	selected_index = _12.index
	selected_count = _12.count
	_ofacfef86 = _12.get("total_cost", 0)


func clear_selection() -> void :
	selected_index = -1
	selected_count = 0
	_ofacfef86 = 0



func clear() -> void :
	key = ""
	currency = "gold"
	restricted = false
	is_global = false
	_o330ba77a = false
	items = []
	global_points = 0
	global_level = 0
	next_level_points = 0
	prev_level_points = 0
	contributors = []
	_oebc796e7 = {}

	clear_selection()

	emit_changed()
