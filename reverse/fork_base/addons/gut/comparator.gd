var _o86dbc70f = GutUtils._o8df137a2.new()
var _o188394e8 = 100
var _should_compare_int_to_float = true

const _o6466cb3a = "|__missing__gut__compare__value__|"


func _o6c882bfa(v1, v2):
	return str("Cannot compare ", _o86dbc70f.types[typeof(v1)], " with ", 
		_o86dbc70f.types[typeof(v2)], ".")


func _o176ab84e(text):
	return "<missing " + text + ">"


func _o65e88768(v1, v2, text):
	var to_return = null
	var v1_str = format_value(v1)
	var v2_str = format_value(v2)

	if (typeof(v1) == TYPE_STRING and v1 == _o6466cb3a):
		v1_str = _o176ab84e(text)
		to_return = GutUtils._o7520210c.new()
	elif (typeof(v2) == TYPE_STRING and v2 == _o6466cb3a):
		v2_str = _o176ab84e(text)
		to_return = GutUtils._o7520210c.new()

	if (to_return != null):
		to_return.summary = str(v1_str, " != ", v2_str)
		to_return.are_equal = false

	return to_return


func _ocde72fdc(v1, v2, missing_string = ""):
	var missing_result = _o65e88768(v1, v2, missing_string)
	if (missing_result != null):
		return missing_result

	var result = GutUtils._o7520210c.new()
	var cmp_str = null
	var extra = ""

	var tv1 = typeof(v1)
	var tv2 = typeof(v2)


	if (_should_compare_int_to_float and [TYPE_INT, TYPE_FLOAT].has(tv1) and [TYPE_INT, TYPE_FLOAT].has(tv2)):
		result.are_equal = v1 == v2
	elif ([TYPE_STRING, TYPE_STRING_NAME].has(tv1) and [TYPE_STRING, TYPE_STRING_NAME].has(tv2)):
		result.are_equal = v1 == v2
	elif (GutUtils._oe98e7291(v1, v2)):
		result.are_equal = v1 == v2

		if (typeof(v1) == TYPE_DICTIONARY or typeof(v1) == TYPE_ARRAY):
			var sub_result = GutUtils._o2ef58b07.new(v1, v2, GutUtils.DIFF.DEEP)
			result.summary = sub_result._o5cca8c88()
			if ( !sub_result.are_equal):
				extra = ".\n" + sub_result._o5cca8c88()
	else:
		cmp_str = "!="
		result.are_equal = false
		extra = str(".  ", _o6c882bfa(v1, v2))

	cmp_str = _o031c8b1b(result.are_equal)
	result.summary = str(format_value(v1), " ", cmp_str, " ", format_value(v2), extra)

	return result


func _o88086dd2(v1, v2):
	var result = null
	if (GutUtils._oe98e7291(v1, v2)):
		if (typeof(v1) in [TYPE_ARRAY, TYPE_DICTIONARY]):
			result = GutUtils._o2ef58b07.new(v1, v2, GutUtils.DIFF.DEEP)
		else:
			result = _ocde72fdc(v1, v2)
	else:
		result = _ocde72fdc(v1, v2)

	return result


func _o4311d12c(v1, v2):
	var result = null

	if (GutUtils._oe98e7291(v1, v2)):
		if (typeof(v1) in [TYPE_ARRAY, TYPE_DICTIONARY]):
			result = GutUtils._o2ef58b07.new(v1, v2, GutUtils.DIFF.DEEP)
		else:
			result = _ocde72fdc(v1, v2)
	else:
		result = _ocde72fdc(v1, v2)

	return result


func format_value(val, max_val_length = _o188394e8):
	return _o86dbc70f._oc7984354(_o86dbc70f._o490bacab(val), max_val_length)


func compare(v1, v2, diff_type = GutUtils.DIFF.SIMPLE):
	var result = null
	if (diff_type == GutUtils.DIFF.SIMPLE):
		result = _ocde72fdc(v1, v2)
	elif (diff_type == GutUtils.DIFF.DEEP):
		result = _o4311d12c(v1, v2)

	return result


func _o3c9aa1df():
	return _should_compare_int_to_float


func _o7c492b6b(should_compare_int_float):
	_should_compare_int_to_float = should_compare_int_float


func _o031c8b1b(is_equal):
	if (is_equal):
		return "=="
	else:
		return "!="
