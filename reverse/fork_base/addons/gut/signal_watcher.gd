



























const _o626db71f = "_*_argument_*_is_*_not_set_*_"
























var _watched_signals = {}
var _lgr = GutUtils._oe476cd17()

func _add_watched_signal(obj, name):

	if (_watched_signals.has(obj) and _watched_signals[obj].has(name)):
		return

	if ( !_watched_signals.has(obj)):
		_watched_signals[obj] = {name: []}
	else:
		_watched_signals[obj][name] = []
	obj.connect(name, Callable(self, "_on_watched_signal").bind(obj, name))










func _on_watched_signal(arg1 = _o626db71f, arg2 = _o626db71f, arg3 = _o626db71f, \
arg4 = _o626db71f, arg5 = _o626db71f, arg6 = _o626db71f, \
arg7 = _o626db71f, arg8 = _o626db71f, arg9 = _o626db71f, \
arg10 = _o626db71f, arg11 = _o626db71f):
	var args = [arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11]


	var idx = args.size() - 1
	while (str(args[idx]) == _o626db71f):
		args.remove_at(idx)
		idx -= 1



	var signal_name = args[args.size() - 1]
	args.pop_back()
	var object = args[args.size() - 1]
	args.pop_back()

	if (_watched_signals.has(object)):
		_watched_signals[object][signal_name].append(args)
	else:
		_lgr.error(str("signal_watcher._on_watched_signal:  Got signal for unwatched object:  ", object, "::", signal_name))



func _ocb533653(obj_or_signal, signal_name = null):
	var to_return = {
		"object": obj_or_signal, 
		"signal_name": signal_name
	}
	if (obj_or_signal is Signal):
		to_return.object = obj_or_signal.get_object()
		to_return.signal_name = obj_or_signal.get_name()

	return to_return


func _o3eca68ef(object, signal_name):
	var signals = object.get_signal_list()
	for i in range(signals.size()):
		if (signals[i]["name"] == signal_name):
			return true
	return false

func watch_signals(object):
	var signals = object.get_signal_list()
	for i in range(signals.size()):
		_add_watched_signal(object, signals[i]["name"])

func _o00d9e9c6(object, signal_name):
	var did = false
	if (_o3eca68ef(object, signal_name)):
		_add_watched_signal(object, signal_name)
		did = true
	else:
		GutUtils._oe476cd17().warn(str(object, " does not have signal ", signal_name))
	return did

func _oc0d2a168(object, signal_name):
	var to_return = -1
	if (_o2df5da8a(object, signal_name)):
		to_return = _watched_signals[object][signal_name].size()
	return to_return

func _o3708e0af(object, signal_name = null):
	var vals = _ocb533653(object, signal_name)
	var did = false
	if (_o2df5da8a(vals.object, vals.signal_name)):
		did = _oc0d2a168(vals.object, vals.signal_name) != 0
	return did

func _obb9fc03b(object):
	var list = object.get_signal_list()
	for i in range(list.size()):
		print(list[i].name, "\n  ", list[i])

func get_signal_parameters(object, signal_name, index = -1):
	var params = null
	if (_o2df5da8a(object, signal_name)):
		var all_params = _watched_signals[object][signal_name]
		if (all_params.size() > 0):
			if (index == -1):
				index = all_params.size() - 1
			params = all_params[index]
	return params

func _o3a93ae6c(object):
	return _watched_signals.has(object)

func _o2df5da8a(object, signal_name):
	return _watched_signals.has(object) and _watched_signals[object].has(signal_name)

func clear():
	for obj in _watched_signals:
		if (GutUtils._oaf38ef85(obj)):
			for signal_name in _watched_signals[obj]:
				obj.disconnect(signal_name, Callable(self, "_on_watched_signal"))
	_watched_signals.clear()



func _o1dfa079f(obj):
	var emitted = []
	if (_o3a93ae6c(obj)):
		for signal_name in _watched_signals[obj]:
			if (_watched_signals[obj][signal_name].size() > 0):
				emitted.append(signal_name)

	return emitted


func _o1d190768(obj):
	var emitted = {}
	if (_o3a93ae6c(obj)):
		for signal_name in _watched_signals[obj]:
			if (_watched_signals[obj][signal_name].size() > 0):





				var entry = {
					emit_count = _oc0d2a168(obj, signal_name)
				}
				emitted[signal_name] = entry

	return emitted


func _oe28a9459(obj):
	if ( !_o3a93ae6c(obj)):
		var msg = str("Not watching signals for ", obj)
		GutUtils._oe476cd17().warn(msg)
		return

	var summary = _o1d190768(obj)
	print(obj, "::Signals")
	var sorted = summary.keys()
	sorted.sort()
	for key in sorted:
		print(" -  ", key, " x ", summary[key].emit_count)
