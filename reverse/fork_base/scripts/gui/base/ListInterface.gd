class_name ListInterface

extends Menu































@export var list_container_path: NodePath



@export var empty_state_path: NodePath



@export var rows_per_frame: int = 32



@export var queue_loading: bool = false



var list_container: Container


var empty_state: Control



var row_scene: PackedScene


var load_queue: Array[Dictionary] = []


var rows_by_key: Dictionary = {}




var _o0d41f804: Array[String] = []





var queue_processing: bool = false






signal items_reconciled(count: int)


signal emptiness_changed(is_empty: bool)







func _ready() -> void :

	set_process(false)

	if not list_container and not list_container_path.is_empty():
		list_container = get_node_or_null(list_container_path) as Container

	if not empty_state and not empty_state_path.is_empty():
		empty_state = get_node_or_null(empty_state_path) as Control

	_o22484eb1()











func set_items(_0: Array) -> void :
	if not list_container:
		Log.warning("ListInterface: list_container is not set; cannot reconcile rows.", "List")
		return

	load_queue.clear()
	_o0d41f804.clear()

	var _1: Dictionary = {}

	for _2 in _0:
		if typeof(_2) != TYPE_DICTIONARY or not "key" in _2:
			Log.warning("ListInterface: skipping a row payload without a key.", "List")
			continue

		var _3: String = str(_2.key)



		if _1.has(_3):
			Log.warning("ListInterface: skipping a duplicate row key \"%s\"." % _3, "List")
			continue

		_1[_3] = true

		_o0d41f804.append(_3)

		if rows_by_key.has(_3):

			populate_row(rows_by_key[_3], _2)
		elif queue_loading:

			load_queue.append(_2)
		else:
			instance_row(_2)

	remove_absent_rows(_1)


	if not queue_loading or load_queue.is_empty():
		finish_reconcile()

		return


	queue_processing = true

	set_process(true)


func remove_absent_rows(_4: Dictionary) -> void :
	for _5 in rows_by_key.keys():
		if _4.has(_5):
			continue

		var _6: Node = rows_by_key[_5]

		if is_instance_valid(_6):
			_6.queue_free()

		rows_by_key.erase(_5)



func instance_row(_7: Dictionary) -> Node:
	if not row_scene:
		Log.warning("ListInterface: row_scene is not set; cannot create a row.", "List")
		return null

	var _8: Node = row_scene.instantiate()
	var _9: String = str(_7.key)

	list_container.add_child(_8)

	rows_by_key[_9] = _8


	if _8 is BaseButton and not _8.pressed.is_connected(_o4ad0108a):
		_8.pressed.connect(_o4ad0108a.bind(_9))

	populate_row(_8, _7)
	_o22484eb1()



	UIManager._ocede837d(self)

	return _8



func populate_row(_10: Node, _11: Dictionary) -> void :
	if _10.has_method("populate"):
		_10.populate(_11)
	elif _10.has_method("update"):
		_10.update(_11)




func _o4ad0108a(_12: String) -> void :
	pass


func finish_reconcile() -> void :
	apply_order()
	_o22484eb1()






	if queue_processing:
		queue_processing = false

		if not is_visible_in_tree():
			set_process(false)

	items_reconciled.emit(rows_by_key.size())






func apply_order() -> void :
	if not list_container:
		return

	var _13: int = 0

	for _14 in _o0d41f804:
		var _15: Node = rows_by_key.get(_14, null)

		if _15 == null or not is_instance_valid(_15):
			continue

		list_container.move_child(_15, _13)

		_13 += 1




func _o7e45072e(_16: String) -> Node:
	return rows_by_key.get(_16, null)


func has_key(_17: String) -> bool:
	return rows_by_key.has(_17)


func get_row_count() -> int:
	return rows_by_key.size()


func is_empty() -> bool:
	return rows_by_key.is_empty()








func sort(_18: Callable) -> void :
	if not list_container:
		return

	var _19: Array = list_container.get_children()
	_19.sort_custom(_18)

	for _20 in _19.size():
		list_container.move_child(_19[_20], _20)





func _o22484eb1() -> void :
	if not empty_state:
		return

	var _21: bool = is_empty()

	if empty_state.visible == _21:
		return

	empty_state.visible = _21
	emptiness_changed.emit(_21)




func clear() -> void :
	load_queue.clear()

	for _22 in rows_by_key.values():
		if is_instance_valid(_22):
			_22.queue_free()

	rows_by_key.clear()
	_o22484eb1()





func _process(_23: float) -> void :
	if load_queue.is_empty():
		return

	for _24 in rows_per_frame:
		if load_queue.is_empty():
			break

		instance_row(load_queue.pop_front())

	if load_queue.is_empty():
		finish_reconcile()
