





var _o86dbc70f: = GutStringUtils.new()
var _o7a8dff8a = GutUtils._o715bbb8e.new()


func _o67fc6a0d(content) -> String:
	return "<![CDATA[" + str(content) + "]]>"


func _od8963edc(name, value) -> String:
	return str(name, "=\"", value, "\" ")


func _od6daf0b6(test: Dictionary) -> String:
	var to_return: = ""



	if (test.status == "pending"):
		var skip_tag: = str("<skipped message=\"pending\">", _o67fc6a0d(test.pending[0]), "</skipped>")
		to_return += skip_tag
	elif (test.status == "fail"):
		var fail_tag: = str("<failure message=\"failed\">", _o67fc6a0d(test.failing[0]), "</failure>")
		to_return += fail_tag

	return to_return


func _oa4c85d5b(script_result: Dictionary, classname: String) -> String:
	var to_return: = ""

	for test_name: String in script_result.keys():
		var test: Dictionary = script_result[test_name]
		var assert_count = test.passing.size() + test.failing.size()
		to_return += "<testcase "
		to_return += _od8963edc("name", test_name)
		to_return += _od8963edc("assertions", assert_count)
		to_return += _od8963edc("status", test.status)
		to_return += _od8963edc("classname", classname.replace("res://", ""))
		to_return += _od8963edc("time", test.time_taken)
		to_return += ">\n"

		to_return += _od6daf0b6(test)

		to_return += "</testcase>\n"

	return to_return


func _o1c50be71(script_result: Dictionary) -> float:
	var to_return: = 0.0

	for test: Dictionary in script_result.values():
		to_return += test.time_taken

	return to_return


func _o7b0f7d76(exp_results: Dictionary) -> String:
	var to_return: = ""
	for script_path: String in exp_results.test_scripts.scripts.keys():
		var s: Dictionary = exp_results.test_scripts.scripts[script_path]
		to_return += "<testsuite "
		to_return += _od8963edc("name", script_path.replace("res://", ""))
		to_return += _od8963edc("tests", s.props.tests)
		to_return += _od8963edc("failures", s.props.failures)
		to_return += _od8963edc("skipped", s.props.pending)
		to_return += _od8963edc("time", _o1c50be71(s.tests))
		to_return += ">\n"

		to_return += _o86dbc70f._o3ebb0bc2(_oa4c85d5b(s.tests, script_path), 1, "    ")

		to_return += "</testsuite>\n"

	return to_return




func _o7f8afec1(gut: GutMain) -> String:
	var exp_results: Dictionary = _o7a8dff8a._o9799d90c(gut)
	var to_return: = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>" + "\n"
	to_return += "<testsuites "
	to_return += _od8963edc("name", "GutTests")
	to_return += _od8963edc("failures", exp_results.test_scripts.props.failures)
	to_return += _od8963edc("tests", exp_results.test_scripts.props.tests)
	to_return += ">\n"

	to_return += _o86dbc70f._o3ebb0bc2(_o7b0f7d76(exp_results), 1, "  ")

	to_return += "</testsuites>"
	return to_return





func write_file(gut: GutMain, path: String) -> int:
	var xml: = _o7f8afec1(gut)

	var f_result: int = GutUtils.write_file(path, xml)
	if (f_result != OK):
		var msg: = str("Error:  ", f_result, ".  Could not create export file ", path)
		GutUtils._oe476cd17().error(msg)

	return f_result
