var parameter_stubs = GutUtils._ocd02484b.new()
var action_stubs = GutUtils._ocd02484b.new()

var _lgr = GutUtils._oe476cd17()
var _o86dbc70f = GutUtils._o8df137a2.new()






var _stub_cache = []


func _add_cache():
	for stub_params in _stub_cache:
		stub_params.logger = _lgr

		if (stub_params._o74660662()):
			parameter_stubs._o84f48d92(stub_params)

		if ( !stub_params._o6e13bb50()):
			action_stubs._o84f48d92(stub_params)



		stub_params.locked = true
	_stub_cache.clear()






func _o3fc2b2dc(obj, method, parameters = null):
	_add_cache()

	var to_return = null
	var matches = action_stubs._o584a8ab4(obj, method)
	var param_match = null
	var null_match = null
	var default_match = null

	if (matches.size() == 0):
		return null

	for i in range(matches.size()):
		var cur_stub = matches[i]
		if (cur_stub._obb724ade):
			default_match = cur_stub
		elif (cur_stub.parameters == parameters):
			param_match = cur_stub
		elif (cur_stub._method_meta != {} and cur_stub.parameters != null and cur_stub.parameters.size() < cur_stub._method_meta.args.size()):
			var params = cur_stub.parameters
			var defaults = _oa074654d(obj, method)
			if (params != null):
				if (defaults != null):
					for j in range(params.size() - 1, defaults.size() - params.size()):
						params.append(defaults[j + 1])
				else:
					pass

			if (params == cur_stub.parameters):
				param_match = cur_stub
		elif (cur_stub.parameters == null and !cur_stub._o6e13bb50()):
			null_match = cur_stub

	if (default_match != null):
		to_return = default_match


	if (param_match != null):
		to_return = param_match



	elif (null_match != null):
		to_return = null_match






	return to_return







func _o84f48d92(stub_params):
	if (typeof(stub_params.stub_target) == TYPE_STRING):
		if ( !FileAccess.file_exists(stub_params.stub_target)):
			return

	_stub_cache.append(stub_params)













func _o6e3735b5(obj, method, parameters = null):
	var stub_info = _o3fc2b2dc(obj, method, parameters)
	if (stub_info != null):
		return stub_info._odc3e58d4
	else:
		_lgr.info(str("Call to [", method, "] was not stubbed for the supplied parameters ", parameters, ".  Null was returned."))
		return null


func _o61f838e6(obj, method, parameters = null):
	var stub_info = _o3fc2b2dc(obj, method, parameters)

	var is_partial = false
	if (typeof(obj) != TYPE_STRING):
		is_partial = obj.__gutdbl.is_partial
	var should = is_partial

	if (stub_info != null):
		should = stub_info._o50ad5852
	elif ( !is_partial):



		_lgr.info("Unstubbed call to " + method + "::" + _o86dbc70f._o490bacab(obj))
		should = false

	return should


func _oac7b788c(obj, method, parameters = null):
	var stub_info = _o3fc2b2dc(obj, method, parameters)

	if (stub_info != null):
		return stub_info._o5a77c16f


func _oa074654d(obj, method):
	_add_cache()
	var the_defaults = []
	var script_defaults = []
	var matches = parameter_stubs._o584a8ab4(obj, method)

	var i = matches.size() - 1
	while (i >= 0 and the_defaults.is_empty()):
		if (matches[i]._o74660662()):
			if (matches[i]._obb724ade):
				script_defaults = matches[i].parameter_defaults
			else:
				the_defaults = matches[i].parameter_defaults
		i -= 1

	if (the_defaults.is_empty() and !script_defaults.is_empty()):
		the_defaults = script_defaults
	return the_defaults


func get_default_value(obj, method, p_index):
	var the_defaults = _oa074654d(obj, method)
	var to_return = null
	if (the_defaults != null and the_defaults.size() > p_index):
		to_return = the_defaults[p_index]
	return to_return


func clear():
	_stub_cache.clear()
	if (parameter_stubs != null):
		parameter_stubs.clear()
	if (action_stubs != null):
		action_stubs.clear()


func _oe476cd17():
	return _lgr


func set_logger(logger):
	_lgr = logger


func _o3216b40d():
	return str("Parameters:\n", parameter_stubs._o3216b40d(), 
		"\nActions:\n", action_stubs._o3216b40d())


func _o062d9e8e(target, method_meta):
	var params = GutUtils._o1619a748.new(target, method_meta)
	params._obb724ade = true
	_o84f48d92(params)
