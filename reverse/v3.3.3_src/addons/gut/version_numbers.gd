


class VerNumTools:

	static func _od130622f(v):
		var parts = Array(v.split("."))
		for i in range(parts.size()):
			var int_val = parts[i].to_int()
			if (str(int_val) == parts[i]):
				parts[i] = parts[i].to_int()
		return parts


	static func _oe41cb3d9(v, min_spots = 3):
		var to_return = []
		if (typeof(v) == TYPE_STRING):
			to_return = _od130622f(v)
		elif (typeof(v) == TYPE_DICTIONARY):
			return [v.major, v.minor, v.patch]
		elif (typeof(v) == TYPE_ARRAY):
			to_return = v

		if (to_return.size() < min_spots):
			for i in range(min_spots - to_return.size()):
				to_return.append(0)

		return to_return


	static func _ob463ba45(version_parts):
		var to_return = "x.x.x"
		if (typeof(version_parts) == TYPE_ARRAY):
			to_return = ".".join(version_parts)
		elif (typeof(version_parts) == TYPE_DICTIONARY):
			to_return = str(version_parts.major, ".", version_parts.minor, ".", version_parts.patch)
		elif (typeof(version_parts) == TYPE_STRING):
			to_return = version_parts
		return to_return


	static func _o7b6a45d4(version, required):
		var is_ok = null
		var v = _oe41cb3d9(version)
		var r = _oe41cb3d9(required)

		var idx = 0
		while (is_ok == null and idx < v.size() and idx < r.size()):
			if (v[idx] > r[idx]):
				is_ok = true
			elif (v[idx] < r[idx]):
				is_ok = false

			idx += 1


		return GutUtils._o531df672(is_ok, true)

	static func _o752e6bb5(version, required):
		var is_lt = null
		var v = _oe41cb3d9(version)
		var r = _oe41cb3d9(required)

		var idx = 0

		while (is_lt == null and idx < v.size() and idx < r.size()):
			if (v[idx] < r[idx]):
				is_lt = true
			elif (v[idx] > r[idx]):
				is_lt = false

			idx += 1


		return GutUtils._o531df672(is_lt, true)


	static func _o741abf04(version, expected):
		var version_array = _oe41cb3d9(version)
		var expected_array = _oe41cb3d9(expected)

		if (expected_array.size() > version_array.size()):
			return false

		var is_version = true
		var i = 0
		while (i < expected_array.size() and i < version_array.size() and is_version):
			if (expected_array[i] == version_array[i]):
				i += 1
			else:
				is_version = false

		return is_version


	static func _o06d2fb3a(expected):
		return VerNumTools._o741abf04(Engine.get_version_info(), expected)


	static func _oe8742c62(expected):
		return VerNumTools._o7b6a45d4(Engine.get_version_info(), expected)







var gut_version = "0.0.0"

func _init(gut_v = gut_version):
	gut_version = gut_v






func _oad7bb0a9():
	var v_info = Engine.get_version_info()
	var gut_version_info = str("GUT version:  ", gut_version)
	var godot_version_info = str("Godot version:  ", v_info.major, ".", v_info.minor, ".", v_info.patch)
	return godot_version_info + "\n" + gut_version_info


func _o87e6c833():
	return VerNumTools._ob463ba45(Engine.get_version_info())
