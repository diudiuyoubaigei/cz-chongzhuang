var _o621127e3 = false
var _o7d87f8df = false
var _oc6ff3d25 = false
var _method_meta: Dictionary = {}


var _lgr = GutUtils._oe476cd17()
var logger = _lgr:
	get: return _lgr
	set(val): _lgr = val


var _odc3e58d4 = null
var stub_target = null
var parameters = null
var stub_method = null
var _o50ad5852 = false
var _o5a77c16f = null
var locked = false






var _obb724ade = false

var _o5f45a711 = -1:
	get():
		_lgr.deprecated("parameter count deprecated")
		return -1






var parameter_defaults = []

const _o8899bbec = "|_1_this_is_not_set_1_|"

func _init(target = null, method = null, _subpath = null):
	stub_target = target
	stub_method = method

	if (typeof(target) == TYPE_CALLABLE):
		stub_target = target.get_object()
		stub_method = target.get_method()
		parameters = target.get_bound_arguments()
		if (parameters.size() == 0):
			parameters = null
	elif (typeof(target) == TYPE_STRING):
		if (target.is_absolute_path()):
			stub_target = load(str(target))
		else:
			_lgr.warn(str(target, " is not a valid path"))

	if (stub_target is PackedScene):
		stub_target = GutUtils._o9efaec05(stub_target)




	if (typeof(method) == TYPE_DICTIONARY):
		_method_meta = method
		_oacbc81fd(method)
		_obb724ade = true
	elif (stub_target != null and stub_method != null and typeof(stub_target) != TYPE_STRING):
		if ( !GutUtils._o3ef641c3(stub_target)):
			var method_list = stub_target.get_method_list()
			if (method_list != null):
				var meta = GutUtils._o70927cfd(method_list, stub_method)
				if (meta != null):
					_method_meta = meta


func _oacbc81fd(meta):
	stub_method = meta.name
	var values = meta.default_args.duplicate()
	while (values.size() < meta.args.size()):
		values.push_front(null)

	_o18053cc2(values)


func _o3237d7c1():
	if (_method_meta == {} and typeof(stub_target) == TYPE_OBJECT):
		var found_meta = GutUtils._od25b11de(stub_target, stub_method)
		if (found_meta != null):
			_method_meta = found_meta
	return _method_meta


func _oe8f6c76a():
	if (locked):
		push_error("Cannot change stub as it has been locked.")
		return true
	else:
		return false





func to_return(val):
	if (_oe8f6c76a()):
		return
	_odc3e58d4 = val
	_o50ad5852 = false
	_o621127e3 = true

	return self


func _ob8f8dd37():
	to_return(null)
	return self


func _o401f5a20():
	if (_oe8f6c76a()):
		return

	_o50ad5852 = true
	_oc6ff3d25 = true
	return self


func _o63dc32f9():
	return _o401f5a20()


func to_call(callable: Callable):
	if (_oe8f6c76a()):
		return

	_o5a77c16f = callable
	_oc6ff3d25 = true
	return self


func _o9a3d96ef(p1 = _o8899bbec, p2 = _o8899bbec, p3 = _o8899bbec, p4 = _o8899bbec, p5 = _o8899bbec, p6 = _o8899bbec, p7 = _o8899bbec, p8 = _o8899bbec, p9 = _o8899bbec, p10 = _o8899bbec):
	parameters = [p1, p2, p3, p4, p5, p6, p7, p8, p9, p10]
	var idx = 0
	while (idx < parameters.size()):
		if (str(parameters[idx]) == _o8899bbec):
			parameters.remove_at(idx)
		else:
			idx += 1
	return self


func _o127b7f07(_x):
	_lgr.deprecated("Stubbing param_count is no longer required or supported.")
	return self


func _o18053cc2(values):
	if (_oe8f6c76a()):
		return

	var meta = _o3237d7c1()
	if (meta != {} and meta.flags & METHOD_FLAG_VARARG):
		_lgr.error("Cannot stub defaults for methods with varargs:  " + meta.name)
	else:
		parameter_defaults = values
		_o7d87f8df = true
	return self


func _o6e13bb50():
	return _o74660662() and !_o78977896() and !_of16a6ed0()


func _o78977896():
	return _o621127e3


func _o74660662():
	return _o7d87f8df


func _of16a6ed0():
	return _oc6ff3d25


func _o3216b40d():
	var base_string = str(stub_target, ".", stub_method)

	if (parameter_defaults.size() > 0):
		if (_obb724ade):
			base_string += " SCRIPT DEFAULTS"
		else:
			base_string += " STUB DEFAULTS"
		base_string += str(" ", parameter_defaults)

	if (_o50ad5852):
		base_string += " to call SUPER"

	if (_o5a77c16f != null):
		base_string += str(" to call ", _o5a77c16f)

	if (parameters != null):
		base_string += str(" with params (", parameters, ") returns ", _odc3e58d4)
	else:
		base_string += str(" returns ", _odc3e58d4)

	return base_string
