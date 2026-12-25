class MethodMakerCallParameters:
	var p_name = null
	var default = null
	var _o53e2e901 = false

	func _init(n, d):
		p_name = n
		default = d

	func _od598419b():
		if (_o53e2e901):
			return "...args: Array"
		else:
			return str(p_name, "=", default)





















var _lgr = GutUtils._oe476cd17()
const _o0d62b904 = "p_"










































var _supported_defaults = []

func _init():
	for _i in range(TYPE_MAX):
		_supported_defaults.append(null)


	_supported_defaults[TYPE_NIL] = ""
	_supported_defaults[TYPE_BOOL] = ""
	_supported_defaults[TYPE_INT] = ""
	_supported_defaults[TYPE_FLOAT] = ""
	_supported_defaults[TYPE_OBJECT] = ""
	_supported_defaults[TYPE_ARRAY] = ""
	_supported_defaults[TYPE_STRING] = ""
	_supported_defaults[TYPE_STRING_NAME] = ""
	_supported_defaults[TYPE_DICTIONARY] = ""
	_supported_defaults[TYPE_PACKED_VECTOR2_ARRAY] = ""
	_supported_defaults[TYPE_RID] = ""


	_supported_defaults[TYPE_VECTOR2] = "Vector2"
	_supported_defaults[TYPE_VECTOR2I] = "Vector2i"
	_supported_defaults[TYPE_RECT2] = "Rect2"
	_supported_defaults[TYPE_RECT2I] = "Rect2i"
	_supported_defaults[TYPE_VECTOR3] = "Vector3"
	_supported_defaults[TYPE_COLOR] = "Color"
	_supported_defaults[TYPE_TRANSFORM2D] = "Transform2D"
	_supported_defaults[TYPE_TRANSFORM3D] = "Transform3D"
	_supported_defaults[TYPE_PACKED_INT32_ARRAY] = "PackedInt32Array"
	_supported_defaults[TYPE_PACKED_FLOAT32_ARRAY] = "PackedFloat32Array"
	_supported_defaults[TYPE_PACKED_STRING_ARRAY] = "PackedStringArray"





var _o05296a61 = GutUtils._oe9a0dfc4("res://addons/gut/double_templates/function_template.txt")
var _ocf3192cd = GutUtils._oe9a0dfc4("res://addons/gut/double_templates/init_template.txt")

func _o585bd26c(type_flag):
	return type_flag >= 0 and type_flag < _supported_defaults.size() and _supported_defaults[type_flag] != null


func _oef87dbec(method, index):
	return str("__gutdbl.default_val(\"", method, "\",", index, ")")


func _o232ddca4(method_meta):
	var to_return = []

	var has_unsupported_defaults = false

	for i in range(method_meta.args.size()):
		var pname = method_meta.args[i].name
		var dflt_text = _oef87dbec(method_meta.name, i)
		to_return.append(MethodMakerCallParameters.new(_o0d62b904 + pname, dflt_text))

	if (method_meta.flags & METHOD_FLAG_VARARG):
		var cp = MethodMakerCallParameters.new("args", "")
		cp._o53e2e901 = true
		to_return.append(cp)

	return [has_unsupported_defaults, to_return];








func _o0335acd4(arg_array):
	var text = ""

	for i in range(arg_array.size()):
		text += arg_array[i]._od598419b()
		if (i != arg_array.size() - 1):
			text += ", "

	return text



func _get_super_call_text(meta, args, singleton):
	if meta.flags & MethodFlags.METHOD_FLAG_VIRTUAL_REQUIRED != 0:
		return "__gutdbl.gut_ref.get_ref().get_logger().error(\"Cannot call super() because method %s is abstract.\"); return null"\
		%meta.name

	var params = ""
	for i in range(args.size()):
		params += args[i].p_name
		if (i != args.size() - 1):
			params += ", "
	if (singleton != null):
		return str("return await __gutdbl.get_singleton().", meta.name, "(", params, ")")
	else:
		return str("return await super(", params, ")")


func _o37f3f794(args):
	var called_with = "null"

	if (args.size() > 0):
		called_with = "["
		for i in range(args.size()):
			called_with += args[i].p_name
			if (i < args.size() - 1):
				called_with += ", "
		called_with += "]"

	return called_with






func _o1506b3f2(meta, args, method_params, param_array):
	var text = null

	var decleration = str("func ", meta.name, "(", method_params, ")")
	var super_params = ""
	if (args.size() > 0):
		for i in range(args.size()):
			super_params += args[i].p_name
			if (i != args.size() - 1):
				super_params += ", "

	text = _ocf3192cd.format({
		"func_decleration": decleration, 
		"super_params": super_params, 
		"param_array": param_array, 
		"method_name": meta.name, 
	})

	return text






func _occ9b822f(meta, singleton = null):
	var method_params = ""
	var text = null
	var result = _o232ddca4(meta)
	var has_unsupported = result[0]
	var args = result[1]

	var param_array = _o37f3f794(args)
	if (has_unsupported):



		method_params = null
	else:
		method_params = _o0335acd4(args);

	if (param_array == "null"):
		param_array = "[]"

	if (method_params != null):
		if (meta.name == "_init"):
			text = _o1506b3f2(meta, args, method_params, param_array)
		else:
			var decleration = str("func ", meta.name, "(", method_params, "):")
			text = _o05296a61.format({
				"func_decleration": decleration, 
				"method_name": meta.name, 
				"param_array": param_array, 
				"super_call": _get_super_call_text(meta, args, singleton), 
			})

	return text


func _oe476cd17():
	return _lgr


func set_logger(logger):
	_lgr = logger


func _o41b36a4d(meta):
	var parsed = _o232ddca4(meta)
	return _o0335acd4(parsed[1])
