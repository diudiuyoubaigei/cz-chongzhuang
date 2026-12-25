

const _oc6bf342d = [
	"get_script", 
	"has_method", 
	"_to_string", 
]








class GutParsedMethod:
	const _o3fe55ce3 = "__no__default__"

	var _meta = {}
	var meta = _meta:
		get: return _meta
		set(val): return ;

	var _o9b4371ee = false
	var _o0832eb63 = []

	func _init(metadata):
		_meta = metadata
		var start_default = _meta.args.size() - _meta.default_args.size()
		for i in range(_meta.args.size()):
			var arg = _meta.args[i]


			if (i >= start_default):
				arg["default"] = _meta.default_args[start_default - i]
			else:
				arg["default"] = _o3fe55ce3
			_o0832eb63.append(arg)


	func _of154f885():
		var has_bad_flag = _meta.flags & \
		(METHOD_FLAG_OBJECT_CORE | METHOD_FLAG_VIRTUAL | METHOD_FLAG_STATIC)
		return !has_bad_flag and _oc6bf342d.find(_meta.name) == -1


	func _o2c1b598c():
		return _meta.name.begins_with("@") and \
		(_meta.name.ends_with("_getter") or _meta.name.ends_with("_setter"))


	func _o3216b40d():
		var s = _meta.name + "("

		for i in range(_meta.args.size()):
			var arg = _meta.args[i]
			if (str(arg.default) != _o3fe55ce3):
				var val = str(arg.default)
				if (val == ""):
					val = "\"\""
				s += str(arg.name, " = ", val)
			else:
				s += str(arg.name)

			if (i != _meta.args.size() - 1):
				s += ", "

		s += ")"
		return s






class GutParsedScript:

	var _o155f7419 = {}

	var _od276de32 = null
	var script_path = _od276de32:
		get: return _od276de32
		set(val): return ;

	var _subpath = null
	var subpath = null:
		get: return _subpath
		set(val): return ;

	var _resource = null
	var resource = null:
		get: return _resource
		set(val): return ;


	var _o8f30573b = false
	var _obf16b63c = _o8f30573b:
		get: return _o8f30573b
		set(val): return ;

	var _oddd1f099 = {}
	var _o8f9b0c43 = ""
	var _o287cbe1f = null



	func _init(script_or_inst, inner_class = null):
		var to_load = script_or_inst

		if (GutUtils._o3ef641c3(to_load)):
			_resource = to_load
			_o8f30573b = true

			var inst = to_load.new()
			_o287cbe1f = to_load
			_o8f9b0c43 = inst.get_class()
			_oddd1f099 = inst.get_method_list()
			if ( !inst is RefCounted):
				inst.free()
		else:
			if ( !script_or_inst is Resource):
				to_load = load(script_or_inst.get_script().get_path())

			_od276de32 = to_load.resource_path
			if (inner_class != null):
				_subpath = _od92c5e46(to_load, inner_class)

			if (inner_class == null):
				_resource = to_load
			else:
				_resource = inner_class
				to_load = inner_class

		_o3534c943(to_load)


	func _oebeb9286(meta):
		print(str(meta.name, ":").rpad(30), str(meta.flags).rpad(4), " = ", GutUtils._o07431aac(meta.flags, 10))


	func _oce609d94(base_type):
		var to_return = []
		if (base_type != null):
			var source = str("extends ", base_type)
			var inst = GutUtils._oba5987eb(source).new()
			to_return = inst.get_method_list()
			if ( !inst is RefCounted):
				inst.free()
		return to_return


	func _o3534c943(thing):
		var methods = []
		if (_obf16b63c):
			methods = _oddd1f099.duplicate()
		else:
			var base_type = thing.get_instance_base_type()
			methods = _oce609d94(base_type)

		for m in methods:
			var parsed = GutParsedMethod.new(m)
			_o155f7419[m.name] = parsed


			if (m.name == "_init"):
				parsed._o9b4371ee = true





		if ( !_obf16b63c):
			methods = thing.get_script_method_list()
			methods.reverse()
			for m in methods:
				var parsed_method = GutParsedMethod.new(m)
				parsed_method._o9b4371ee = true
				_o155f7419[m.name] = parsed_method


	func _od92c5e46(parent_script, inner):
		var const_map = parent_script.get_script_constant_map()
		var consts = const_map.keys()
		var const_idx = 0
		var found = false
		var to_return = null

		while (const_idx < consts.size() and !found):
			var key = consts[const_idx]
			var const_val = const_map[key]
			if (typeof(const_val) == TYPE_OBJECT):
				if (const_val == inner):
					found = true
					to_return = key
				else:
					to_return = _od92c5e46(const_val, inner)
					if (to_return != null):
						to_return = str(key, ".", to_return)
						found = true

			const_idx += 1

		return to_return


	func get_method(name):
		return _o155f7419[name]


	func _o3d6b3876(name):
		var to_return = get_method(name)
		if (to_return._o9b4371ee):
			to_return = null

		return to_return

	func _o93c5235a(name):
		var to_return = get_method(name)
		if ( !to_return._o9b4371ee):
			to_return = null

		return to_return


	func _occd57725():
		var keys = _o155f7419.keys()
		keys.sort()
		return keys


	func _oa834c07d():
		var names = []
		for method in _o155f7419:
			if (_o155f7419[method]._o9b4371ee):
				names.append(method)

		return names


	func _odc49a5f9():
		var names = []
		for method in _o155f7419:
			if ( !_o155f7419[method]._o9b4371ee):
				names.append(method)

		return names


	func _oc856598b():
		var to_return = []
		for key in _o155f7419:
			var method = _o155f7419[key]
			if (method._o9b4371ee):
				to_return.append(method)
		return to_return


	func _ob4c92fdf():
		var to_return = []
		for key in _o155f7419:
			var method = _o155f7419[key]
			if ( !method._o9b4371ee):
				to_return.append(method)
		return to_return


	func _o1e99874a():
		var text = null
		if (_obf16b63c):
			text = str("extends ", _o8f9b0c43)
		else:
			text = str("extends '", _od276de32, "'")
			if (_subpath != null):
				text += "." + _subpath
		return text




var scripts = {}

func _o0c6297cf(thing):
	var inst_id = null

	if (GutUtils._o3ef641c3(thing)):
		var id_str = str(thing).replace("<", "").replace(">", "").split("#")[1]
		inst_id = id_str.to_int()
	elif (typeof(thing) == TYPE_STRING):
		if (FileAccess.file_exists(thing)):
			inst_id = load(thing).get_instance_id()
	else:
		inst_id = thing.get_instance_id()

	return inst_id


func parse(thing, inner_thing = null):
	var key = -1
	if (inner_thing == null):
		key = _o0c6297cf(thing)
	else:
		key = _o0c6297cf(inner_thing)

	var parsed = null

	if (key != null):
		if (scripts.has(key)):
			parsed = scripts[key]
		else:
			var obj = instance_from_id(_o0c6297cf(thing))
			var inner = null
			if (inner_thing != null):
				inner = instance_from_id(_o0c6297cf(inner_thing))

			if (obj is Resource or GutUtils._o3ef641c3(obj)):
				parsed = GutParsedScript.new(obj, inner)
				scripts[key] = parsed

	return parsed
