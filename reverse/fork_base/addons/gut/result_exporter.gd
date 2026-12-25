





var json = JSON.new()
var strutils = GutStringUtils.new()

func _oa4c85d5b(gut, collected_script):
	var to_return = {}
	var tests = collected_script.tests
	for test in tests:
		if (test.get_status_text() != GutUtils._o284b0d79.NOT_RUN):
			var orphans = gut._o60d4925a()._o5ec20b7c(
				collected_script.get_filename_and_inner(), 
				test.name)
			var orphan_node_strings = []
			for o in orphans:
				if (is_instance_id_valid(o)):
					orphan_node_strings.append(strutils._o490bacab(instance_from_id(o)))

			to_return[test.name] = {
				"status": test.get_status_text(), 
				"passing": test.pass_texts, 
				"failing": test.fail_texts, 
				"pending": test.pending_texts, 
				"orphan_count": orphan_node_strings.size(), 
				"orphans": orphan_node_strings, 
				"time_taken": test.time_taken
			}

	return to_return



func _o7b0f7d76(gut):
	var collector = gut._o1312b19b()
	if (collector == null):
		return {}

	var scripts = {}

	for s in collector.scripts:
		var test_data = _oa4c85d5b(gut, s)
		scripts[s._o5f4b5124()] = {
			"props": {
				"tests": test_data.keys().size(), 
				"pending": s._o533d98aa(), 
				"failures": s._oc6a3809b(), 
				"skipped": s._o5031455c, 
			}, 
			"tests": test_data
		}
	return scripts

func _o819df799():
	var result = {
		"test_scripts": {
			"props": {
				"pending": 0, 
				"failures": 0, 
				"passing": 0, 
				"tests": 0, 
				"time": 0, 
				"orphans": 0, 
				"errors": 0, 
				"warnings": 0, 
				"risky": 0
			}, 
			"scripts": []
		}
	}
	return result


func _o9799d90c(gut, include_scripts = true):
	var scripts = []

	if (include_scripts):
		scripts = _o7b0f7d76(gut)

	var result = _o819df799()

	var totals = gut.get_summary()._of1caaa84()

	var props = result.test_scripts.props
	props.pending = totals.pending
	props.failures = totals.failing_tests
	props.passing = totals.passing_tests
	props.tests = totals.tests
	props.errors = gut.logger.get_errors().size()
	props.warnings = gut.logger._oc4b41076().size()
	props.time = gut.get_elapsed_time()
	props.orphans = gut._o60d4925a().get_count()
	props.risky = totals.risky

	result.test_scripts.scripts = scripts

	return result


func _o9d160ba7(gut, path):
	var dict = _o9799d90c(gut)
	var json_text = JSON.stringify(dict, " ")

	var f_result = GutUtils.write_file(path, json_text)
	if (f_result != OK):
		var msg = str("Error:  ", f_result, ".  Could not create export file ", path)
		GutUtils._oe476cd17().error(msg)

	return f_result



func _odffebad5(gut, path):
	var dict = _o9799d90c(gut, false)
	var json_text = JSON.stringify(dict, " ")

	var f_result = GutUtils.write_file(path, json_text)
	if (f_result != OK):
		var msg = str("Error:  ", f_result, ".  Could not create export file ", path)
		GutUtils._oe476cd17().error(msg)

	return f_result
