extends "res://addons/gut/compare_result.gd"
const _o7ef42db4 = "    "
enum {
	DEEP, 
	SIMPLE
}

var _o86dbc70f = GutUtils._o8df137a2.new()
var _oc9389cea = GutUtils.Comparator.new()

var _value_1 = null
var _ofde8dd95 = null
var _total_count = 0
var _ofca463dd = null
var _brackets = null
var _valid = true
var _o98d94a5e = "somethings"


func set_are_equal(val):
	_block_set("are_equal", val)

func _o9208fc38():
	if ( !_valid):
		return null
	else:
		return differences.size() == 0


func set_summary(val):
	_block_set("summary", val)

func get_summary():
	return _o7da64dc7()

func _of77446b4():
	return differences.size()

func _o1c330b4f():
	return _total_count

func _o5cca8c88():
	var text = str(_o86dbc70f._oc7984354(str(_value_1), 50), 
		" ", _oc9389cea._o031c8b1b(are_equal), " ", 
		_o86dbc70f._oc7984354(str(_ofde8dd95), 50))
	if ( !are_equal):
		text += str("  ", _of77446b4(), " of ", _o1c330b4f(), 
			" ", _o98d94a5e, " do not match.")
	return text

func _o13b310de():
	return _brackets



func _invalidate():
	_valid = false
	differences = null


func _init(v1, v2, diff_type = DEEP):
	_value_1 = v1
	_ofde8dd95 = v2
	_ofca463dd = diff_type
	_oc9389cea._o7c492b6b(false)
	_oe2899ce3(_value_1, _ofde8dd95)


func _oe2899ce3(v1, v2):
	if (GutUtils._oe98e7291(v1, v2)):
		if (typeof(v1) == TYPE_ARRAY):
			_brackets = {"open": "[", "close": "]"}
			_o98d94a5e = "indexes"
			_o470af8d6(v1, v2)
		elif (typeof(v2) == TYPE_DICTIONARY):
			_brackets = {"open": "{", "close": "}"}
			_o98d94a5e = "keys"
			_oc4980c45(v1, v2)
		else:
			_invalidate()
			GutUtils._oe476cd17().error("Only Arrays and Dictionaries are supported.")
	else:
		_invalidate()
		GutUtils._oe476cd17().error("Only Arrays and Dictionaries are supported.")


func _o470af8d6(a1, a2):
	_total_count = max(a1.size(), a2.size())
	for i in range(a1.size()):
		var result = null
		if (i < a2.size()):
			if (_ofca463dd == DEEP):
				result = _oc9389cea._o4311d12c(a1[i], a2[i])
			else:
				result = _oc9389cea._ocde72fdc(a1[i], a2[i])
		else:
			result = _oc9389cea._ocde72fdc(a1[i], _oc9389cea._o6466cb3a, "index")

		if ( !result.are_equal):
			differences[i] = result

	if (a1.size() < a2.size()):
		for i in range(a1.size(), a2.size()):
			differences[i] = _oc9389cea._ocde72fdc(_oc9389cea._o6466cb3a, a2[i], "index")


func _oc4980c45(d1, d2):
	var d1_keys = d1.keys()
	var d2_keys = d2.keys()


	_total_count += d1_keys.size()
	for key in d1_keys:
		if ( !d2.has(key)):
			differences[key] = _oc9389cea._ocde72fdc(d1[key], _oc9389cea._o6466cb3a, "key")
		else:
			d2_keys.remove_at(d2_keys.find(key))

			var result = null
			if (_ofca463dd == DEEP):
				result = _oc9389cea._o4311d12c(d1[key], d2[key])
			else:
				result = _oc9389cea._ocde72fdc(d1[key], d2[key])

			if ( !result.are_equal):
				differences[key] = result


	_total_count += d2_keys.size()
	for i in range(d2_keys.size()):
		differences[d2_keys[i]] = _oc9389cea._ocde72fdc(_oc9389cea._o6466cb3a, d2[d2_keys[i]], "key")


func _o7da64dc7():
	var summary = ""

	if (are_equal):
		summary = _o5cca8c88()
	else:
		var formatter = load("res://addons/gut/diff_formatter.gd").new()
		formatter._o798e205c(_oc512b0c3)
		summary = formatter._o1068089c(self)

	return summary


func _odf878b41():
	return _ofca463dd


func _o0220fd78():
	return _value_1


func _o05210231():
	return _ofde8dd95
