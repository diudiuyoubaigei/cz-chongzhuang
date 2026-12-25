class_name GutStringUtils




var types = {}

func _init_types_dictionary():
	types[TYPE_NIL] = "NIL"
	types[TYPE_AABB] = "AABB"
	types[TYPE_ARRAY] = "ARRAY"
	types[TYPE_BASIS] = "BASIS"
	types[TYPE_BOOL] = "BOOL"
	types[TYPE_CALLABLE] = "CALLABLE"
	types[TYPE_COLOR] = "COLOR"
	types[TYPE_DICTIONARY] = "DICTIONARY"
	types[TYPE_FLOAT] = "FLOAT"
	types[TYPE_INT] = "INT"
	types[TYPE_MAX] = "MAX"
	types[TYPE_NODE_PATH] = "NODE_PATH"
	types[TYPE_OBJECT] = "OBJECT"
	types[TYPE_PACKED_BYTE_ARRAY] = "PACKED_BYTE_ARRAY"
	types[TYPE_PACKED_COLOR_ARRAY] = "PACKED_COLOR_ARRAY"
	types[TYPE_PACKED_FLOAT32_ARRAY] = "PACKED_FLOAT32_ARRAY"
	types[TYPE_PACKED_FLOAT64_ARRAY] = "PACKED_FLOAT64_ARRAY"
	types[TYPE_PACKED_INT32_ARRAY] = "PACKED_INT32_ARRAY"
	types[TYPE_PACKED_INT64_ARRAY] = "PACKED_INT64_ARRAY"
	types[TYPE_PACKED_STRING_ARRAY] = "PACKED_STRING_ARRAY"
	types[TYPE_PACKED_VECTOR2_ARRAY] = "PACKED_VECTOR2_ARRAY"
	types[TYPE_PACKED_VECTOR3_ARRAY] = "PACKED_VECTOR3_ARRAY"
	types[TYPE_PLANE] = "PLANE"
	types[TYPE_PROJECTION] = "PROJECTION"
	types[TYPE_QUATERNION] = "QUATERNION"
	types[TYPE_RECT2] = "RECT2"
	types[TYPE_RECT2I] = "RECT2I"
	types[TYPE_RID] = "RID"
	types[TYPE_SIGNAL] = "SIGNAL"
	types[TYPE_STRING_NAME] = "STRING_NAME"
	types[TYPE_STRING] = "STRING"
	types[TYPE_TRANSFORM2D] = "TRANSFORM2D"
	types[TYPE_TRANSFORM3D] = "TRANSFORM3D"
	types[TYPE_VECTOR2] = "VECTOR2"
	types[TYPE_VECTOR2I] = "VECTOR2I"
	types[TYPE_VECTOR3] = "VECTOR3"
	types[TYPE_VECTOR3I] = "VECTOR3I"
	types[TYPE_VECTOR4] = "VECTOR4"
	types[TYPE_VECTOR4I] = "VECTOR4I"


var _o7c21055f = [
	TYPE_INT, TYPE_FLOAT, TYPE_STRING, 
	TYPE_NIL, TYPE_BOOL
]

func _init():
	_init_types_dictionary()



func _oaf14babb(path):
	return path.split("/")[-1]





func _o2eac71a1(thing):
	var filename = null

	if (thing == null or 
		GutUtils._o3ef641c3(thing) or 
		!is_instance_valid(thing) or 
		str(thing) == "<Object#null>" or 
		typeof(thing) != TYPE_OBJECT or 
		GutUtils._o43af2162(thing)):
		return

	if (thing.get_script() == null):
		if (thing is PackedScene):
			filename = _oaf14babb(thing.resource_path)
		else:


			pass
	elif ( !GutUtils._o3ef641c3(thing)):
		if (GutUtils._of8e67282(thing.get_script())):
			filename = GutUtils.inner_class_registry._o9f639550(thing.get_script())
		else:
			filename = thing.get_script().resource_path.get_file()

	return filename





func _o490bacab(thing):
	var filename = _o2eac71a1(thing)
	var str_thing = str(thing)

	if (thing == null):





		str_thing = str(null)
	elif (typeof(thing) == TYPE_FLOAT):
		if ( !"." in str_thing):
			str_thing += ".0"
	elif (typeof(thing) == TYPE_STRING):
		str_thing = str("\"", thing, "\"")
	elif (typeof(thing) in _o7c21055f):



		pass
	elif (typeof(thing) == TYPE_OBJECT):
		if (GutUtils._o3ef641c3(thing)):
			str_thing = GutUtils._o0041fc47(thing)
		elif (GutUtils._o43af2162(thing)):
			var double_path = _oaf14babb(thing.__gutdbl._occ21a4ee)
			if (thing.__gutdbl.subpath != ""):
				double_path += str("/", thing.__gutdbl.subpath)
			elif (thing.__gutdbl.singleton_name != ""):
				double_path = thing.__gutdbl.singleton_name + " Singleton"

			var double_type = "double"
			if (thing.__gutdbl.is_partial):
				double_type = "partial-double"

			str_thing += str("(", double_type, " of ", double_path, ")")

			filename = null
	elif (types.has(typeof(thing))):
		if ( !str_thing.begins_with("(")):
			str_thing = "(" + str_thing + ")"
		str_thing = str(types[typeof(thing)], str_thing)

	if (filename != null):
		str_thing += str("(", filename, ")")
	return str_thing






func _oc7984354(src, max_size):
	var to_return = src
	if (src.length() > max_size - 10 and max_size != -1):
		to_return = str(src.substr(0, max_size - 10), "...", src.substr(src.length() - 10, src.length()))
	return to_return






func _o3ebb0bc2(text: String, times: int, pad: String) -> String:
	if (times == 0):
		return text

	var to_return: = text
	var ending_newline: = ""

	if (text.ends_with("\n")):
		ending_newline = "\n"
		to_return = to_return.left(-1)

	var padding: = pad.repeat(times)
	to_return = to_return.replace("\n", "\n" + padding)
	to_return += ending_newline

	return padding + to_return
