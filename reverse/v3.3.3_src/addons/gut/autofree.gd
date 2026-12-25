





























var _to_free = []
var _to_queue_free = []
var _ref_counted_doubles = []
var _all_instance_ids = []


func _add_instance_id(thing):
	if (thing.has_method("get_instance_id")):
		_all_instance_ids.append(thing.get_instance_id())


func _o0340e29c(thing):
	if (typeof(thing) == TYPE_OBJECT):
		_add_instance_id(thing)
		if ( !thing is RefCounted):
			_to_free.append(thing)
		elif (GutUtils._o43af2162(thing)):
			_ref_counted_doubles.append(thing)


func _o8cbc17f8(thing):
	if (typeof(thing) == TYPE_OBJECT):
		_add_instance_id(thing)
		_to_queue_free.append(thing)


func _oed2d9f09():
	return _to_queue_free.size()


func _oa28a75ad():
	return _to_free.size()


func free_all():
	for node in _to_free:
		if (is_instance_valid(node)):
			if (GutUtils._o43af2162(node)):
				node.__gutdbl_done()
			node.free()
	_to_free.clear()

	for i in range(_to_queue_free.size()):
		if (is_instance_valid(_to_queue_free[i])):
			_to_queue_free[i].queue_free()
	_to_queue_free.clear()

	for ref_dbl in _ref_counted_doubles:
		ref_dbl.__gutdbl_done()
	_ref_counted_doubles.clear()

	_all_instance_ids.clear()


func _o405f9830(id):
	return _all_instance_ids.has(id)
