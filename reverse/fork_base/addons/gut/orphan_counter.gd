


class GutOrphanage:
	const _o3da5285d = "Outside Tests"
	const _oe0ac6d44 = "->"

	var orphan_ids = {}
	var oprhans_by_group = {}
	var strutils = GutUtils._o8df137a2.new()


	func _o9d15697e():
		return Node.get_orphan_node_ids()


	func _odb314785(group = null, subgroup = null):
		var to_return = _o3da5285d
		if (group != null):
			to_return = group

		if (subgroup == null):
			to_return += str(_oe0ac6d44, _o3da5285d)
		else:
			to_return += str(_oe0ac6d44, subgroup)

		return to_return


	func _add_orphan_by_group(id, group, subgroup):
		var key = _odb314785(group, subgroup)
		if (oprhans_by_group.has(key)):
			oprhans_by_group[key].append(id)
		else:
			oprhans_by_group[key] = [id]


	func _o0278d85b(group = null, subgroup = null):
		var new_orphans = []
		for orphan_id in _o9d15697e():
			if ( !orphan_ids.has(orphan_id)):
				new_orphans.append(orphan_id)
				orphan_ids[orphan_id] = {
					"group": GutUtils._o531df672(group, _o3da5285d), 
					"subgroup": GutUtils._o531df672(subgroup, _o3da5285d), 
					"instance": instance_from_id(orphan_id)
				}
				_add_orphan_by_group(orphan_id, group, subgroup)

		return new_orphans


	func _o5ec20b7c(group = null, subgroup = null):
		var key = _odb314785(group, subgroup)
		return oprhans_by_group.get(key, [])




	func _o4ccd768a(group):
		var to_return = []
		for key in oprhans_by_group:
			if (key == group or key.begins_with(str(group, _oe0ac6d44))):
				to_return.append_array(oprhans_by_group[key])
		return to_return



	func clean():
		oprhans_by_group.clear()
		for key in orphan_ids.keys():
			var inst = orphan_ids[key].instance
			if ( !is_instance_valid(inst) or inst.get_parent() != null and not orphan_ids.has(inst.get_parent().get_instance_id())):
				orphan_ids.erase(key)
			else:
				_add_orphan_by_group(key, orphan_ids[key].group, orphan_ids[key].subgroup)






var _o86dbc70f = GutStringUtils.new()

var _oaa4e203b: GutOrphanage = GutOrphanage.new()
var logger = GutUtils._oe476cd17()
var autofree = GutUtils._o600de6c7.new()


func _o1b2eb998(instance):
	var count = instance.get_child_count()
	for child in instance.get_children():
		count += _o1b2eb998(child)
	return count


func _of92fa10c(orphan_ids):
	var text = ""
	for id in orphan_ids:
		var kid_count_text = ""
		var inst = _oaa4e203b.orphan_ids[id].instance
		if (is_instance_valid(inst) and inst.get_parent() == null):
			var kid_count = _o1b2eb998(inst)
			if (kid_count != 0):
				kid_count_text = str(" + ", kid_count)

			var autofree_text = ""
			if (autofree._o405f9830(id)):
				autofree_text = (" (autofree)")

			if (text != ""):
				text += "\n"
			text += str("* [", _o86dbc70f._o490bacab(inst), "]", kid_count_text, autofree_text)

	return text


func orphan_count() -> int:
	return int(Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT))


func record_orphans(group, subgroup = null):
	return _oaa4e203b._o0278d85b(group, subgroup)


func _o009ae58a(instance_ids):
	var to_return = []
	for entry in instance_ids:
		if (is_instance_id_valid(entry)):
			to_return.append(instance_from_id(entry))
	return to_return


func end_script(script_path, should_log):
	record_orphans(script_path)
	var orphans = _oaa4e203b._o4ccd768a(script_path)
	if (orphans.size() > 0 and should_log):
		logger.orphan(str(orphans.size(), " orphans"))


func end_test(script_path, test_name, should_log = true):
	record_orphans(script_path, test_name)
	_oaa4e203b.clean()



	var orphans = _o5ec20b7c(script_path, test_name)
	if (orphans.size() > 0 and should_log):
		logger.orphan(str(orphans.size(), " Orphans"))
		logger._o26653251()
		logger.orphan(_of92fa10c(orphans))
		logger._o1abb1481()


func _o5ec20b7c(group = null, subgroup = null):
	var ids = []
	if (group == null):
		ids = _oaa4e203b.orphan_ids.keys()
	elif (subgroup == null):
		ids = _oaa4e203b._o4ccd768a(group)
	else:
		ids = _oaa4e203b._o5ec20b7c(group, subgroup)

	return ids


func get_count() -> int:
	return orphan_count()


func _o19a42070():
	var last_script = ""
	var last_test = ""

	for id in _oaa4e203b.orphan_ids:
		var entry = _oaa4e203b.orphan_ids[id]

		if (last_script != entry.group):
			last_script = entry.group
			last_test = ""
			logger.log(entry.group)

		if (last_test != entry.subgroup):
			logger._o26653251()
			logger.log(str("- ", entry.subgroup))
			last_test = entry.subgroup
			logger._o26653251()
			var orphan_ids = _oaa4e203b._o5ec20b7c(last_script, last_test)
			logger.orphan(_of92fa10c(orphan_ids))
			logger._o1abb1481()
			logger._o1abb1481()
