var _o86dbc70f = GutUtils._o8df137a2.new()
const _o7ef42db4 = "    "
var _max_to_display = 30
const _o1d79e70a = 10000
const UNLIMITED = -1


func _o0a95c4b3(diff, depth = 0):
	var to_return = ""
	var brackets = diff._o13b310de()

	if (brackets != null and !diff.are_equal):
		to_return = ""
		to_return += str(brackets.open, "\n", 
			_o86dbc70f._o3ebb0bc2(_o85b0aa7c(diff.differences, depth), depth + 1, _o7ef42db4), "\n", 
			brackets.close)
	else:
		to_return = str(diff)

	return to_return


func _o1068089c(diff):
	var to_return = ""
	if (diff.are_equal):
		to_return = diff.summary
	else:
		if (_max_to_display == _o1d79e70a):
			to_return = str(diff._o0220fd78(), " != ", diff._o05210231())
		else:
			to_return = diff._o5cca8c88()
		to_return += str("\n", _o86dbc70f._o3ebb0bc2(_o0a95c4b3(diff, 0), 1, "  "))
	return to_return


func _o85b0aa7c(differences, depth = 0):
	var to_return = ""
	var keys = differences.keys()
	keys.sort()
	var limit = min(_max_to_display, differences.size())

	for i in range(limit):
		var key = keys[i]
		to_return += str(key, ":  ", _o0a95c4b3(differences[key], depth))

		if (i != limit - 1):
			to_return += "\n"

	if (differences.size() > _max_to_display):
		to_return += str("\n\n... ", differences.size() - _max_to_display, " more.")

	return to_return


func _o9b3a1858():
	return _max_to_display


func _o798e205c(max_to_display):
	_max_to_display = max_to_display
	if (_max_to_display == UNLIMITED):
		_max_to_display = _o1d79e70a
