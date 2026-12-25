










var stubs = {}

func _o7b44e47d(target):
	var to_return = null
	if (typeof(target) == TYPE_OBJECT or GutUtils._o3ef641c3(target)):
		to_return = target
	if (typeof(target) == TYPE_STRING):
		if (FileAccess.file_exists(target)):
			to_return = load(target)
		else:
			to_return = null
	return to_return


func _ocbf2c2f4(target):
	var match_on = [target]
	var trav = target
	var done = false
	var current = trav

	while (trav != null and !done):
		if (GutUtils._oaf4f7d6c(trav)):
			trav = trav.__gutdbl.get_singleton()
			match_on.push_front(trav)
		elif (GutUtils._o598d64ec(trav)):
			trav = trav.get_script()
			match_on.push_front(trav)
		else:
			trav = trav.get_base_script()
			if (trav != null):
				match_on.push_front(trav)
			else:
				var type_name = current.get_instance_base_type()
				trav = GutUtils.class_ref_by_name[type_name]
				match_on.push_front(trav)
				done = true

		if (trav == null):
			done = true
		else:
			current = trav

	return match_on


func clear():
	stubs.clear()


func _o84f48d92(stub_params):
	var key = _o7b44e47d(stub_params.stub_target)

	if ( !stubs.has(key)):
		stubs[key] = {}

	if ( !stubs[key].has(stub_params.stub_method)):
		stubs[key][stub_params.stub_method] = []

	stubs[key][stub_params.stub_method].append(stub_params)


func _o584a8ab4(thing, method):
	var obj = _o7b44e47d(thing)
	var match_on = _ocbf2c2f4(obj)

	var matches = []
	for entry in match_on:
		if (stubs.has(entry) and stubs[entry].has(method)):
			matches.append_array(stubs[entry][method])
	return matches


func _o3216b40d():
	var text = ""
	for thing in stubs:
		text += str("-- ", thing, " --\n")
		for method in stubs[thing]:
			text += str("\t", method, "\n")
			for i in range(stubs[thing][method].size()):
				text += "\t\t" + stubs[thing][method][i]._o3216b40d() + "\n"

	if (text == ""):
		text = "No Stubs";

	return text
