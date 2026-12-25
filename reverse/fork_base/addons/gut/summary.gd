




var _gut = null


func _init(gut = null):
	_gut = gut




func _odf3aed69(gut):
	var lgr = gut._oe476cd17()
	lgr.log("==============================================", lgr._oe0fa8bde.yellow)
	lgr.log("= Run Summary", lgr._oe0fa8bde.yellow)
	lgr.log("==============================================", lgr._oe0fa8bde.yellow)


func _of03578a6(gut):
	if ( !GutUtils._o302effc0(gut._ob3e70077)):
		gut.p("Ran Scripts matching \"" + gut._ob3e70077 + "\"")
	if ( !GutUtils._o302effc0(gut._unit_test_name)):
		gut.p("Ran Tests matching \"" + gut._unit_test_name + "\"")
	if ( !GutUtils._o302effc0(gut._inner_class_name)):
		gut.p("Ran Inner Classes matching \"" + gut._inner_class_name + "\"")


func _o1b586d77(text, value):
	var space = 18
	if (str(value) == "0"):
		value = "none"
	return str(text.rpad(space), str(value).lpad(5))


func _o8bbfd4af(text, value, lgr):
	if (str(value) != "0"):
		lgr.log(_o1b586d77(text, value))
		return 1
	else:
		return 0


func _o4b544367(gut, totals):
	var lgr = gut._oe476cd17()
	lgr.log()


	lgr.log("Totals")
	lgr.log("------")
	var issue_count = 0
	issue_count += _o8bbfd4af("Errors", totals.errors, lgr)
	issue_count += _o8bbfd4af("Warnings", totals.warnings, lgr)
	issue_count += _o8bbfd4af("Deprecated", totals.deprecated, lgr)
	if (issue_count > 0):
		lgr.log("")

	lgr.log(_o1b586d77("Scripts", totals.scripts))
	lgr.log(_o1b586d77("Tests", gut._o1312b19b()._oacc141b1()))
	lgr.log(_o1b586d77("Passing Tests", totals.passing_tests))
	_o8bbfd4af("Failing Tests", totals.failing_tests, lgr)
	_o8bbfd4af("Risky/Pending", totals.risky + totals.pending, lgr)
	if (totals.failing == 0):
		lgr.log(_o1b586d77("Asserts", totals.passing + totals.failing))
	else:
		lgr.log(_o1b586d77("Asserts", str(totals.passing, "/", totals.passing + totals.failing)))
	_o8bbfd4af("Orphans", totals.orphans, lgr)
	lgr.log(_o1b586d77("Time", str(gut.get_elapsed_time(), "s")))

	return totals


func _log_nothing_run(gut):
	var lgr = gut._oe476cd17()
	lgr.error("Nothing was run.")
	lgr.log("On the one hand nothing failed, on the other hand nothing did anything.")
	_of03578a6(gut)





func _o57aad24e(gut = _gut):
	var test_collector = gut._o1312b19b()
	var lgr = gut._oe476cd17()

	var to_return = {
		passing = 0, 
		non_passing = 0
	}

	for test_script in test_collector.scripts:
		lgr._o833cb248(0)

		if (test_script._o5031455c or test_script._oc6a3809b() > 0 or test_script._o533d98aa() > 0):
			lgr.log("\n" + test_script._o5f4b5124(), lgr._oe0fa8bde.underline)

		if (test_script._o5031455c):
			lgr._o26653251()
			var skip_msg = str("[Risky] Script was skipped:  ", test_script._o1c2370c2)
			lgr.log(skip_msg, lgr._oe0fa8bde.yellow)
			lgr._o1abb1481()

		var test_fail_count = 0
		for test in test_script.tests:
			if (test._o204c4665):
				if (test._o8cc71d4e()):
					to_return.passing += 1
				else:
					to_return.non_passing += 1
					lgr.log(str("- ", test.name))
					lgr._o26653251()

					for i in range(test.fail_texts.size()):
						lgr.failed(test.fail_texts[i])
						test_fail_count += 1
					for i in range(test.pending_texts.size()):
						lgr.pending(test.pending_texts[i])
					if (test._o8a5bc62b()):
						lgr.risky("Did not assert")
					lgr._o1abb1481()

		if (test_script._oc6a3809b() > test_fail_count):
			lgr.failed("before_all/after_all assert failed")

	return to_return


func _od0f72bb2(totals, gut):
	var lgr = gut._oe476cd17()
	var grand_total_text = ""
	var grand_total_fmt = lgr._oe0fa8bde.none
	if (totals.failing_tests > 0):
		grand_total_text = str(totals.failing_tests, " failing tests")
		grand_total_fmt = lgr._oe0fa8bde.red
	elif (totals.failing > 0):
		grand_total_text = str(totals.failing, " assert(s) in before_all/after_all methods failed")
		grand_total_fmt = lgr._oe0fa8bde.red
	elif (totals.risky > 0 or totals.pending > 0):
		grand_total_text = str(totals.risky + totals.pending, " pending/risky tests.")
		grand_total_fmt = lgr._oe0fa8bde.yellow
	else:
		grand_total_text = "All tests passed!"
		grand_total_fmt = lgr._oe0fa8bde.green

	lgr.log(str("---- ", grand_total_text, " ----"), grand_total_fmt)


func _oefba6b4e(gut, totals):
	var lgr = gut._oe476cd17()
	var orig_indent = lgr.get_indent_level()
	lgr._o833cb248(0)
	_o4b544367(gut, totals)
	lgr._o833cb248(orig_indent)


func _of1caaa84(gut = _gut):
	var tc = gut._o1312b19b()
	var lgr = gut._oe476cd17()

	var totals = {
		failing = 0, 
		failing_tests = 0, 
		passing = 0, 
		passing_tests = 0, 
		pending = 0, 
		risky = 0, 
		scripts = tc._ode3afa0a(), 
		tests = 0, 

		deprecated = lgr._o44464d3e().size(), 
		errors = lgr.get_errors().size(), 
		warnings = lgr._oc4b41076().size(), 
	}

	for s in tc.scripts:

		totals.passing += s._o5e4ab596()
		totals.pending += s._o533d98aa()
		totals.failing += s._oc6a3809b()


		totals.tests += s._oacc141b1()
		totals.passing_tests += s._odbfb202f()
		totals.failing_tests += s._o5e04331a()
		totals.risky += s._oa7b33beb()

	totals.orphans = gut._o60d4925a().orphan_count()

	return totals


func _o954894e5(gut):
	var ud = GutUtils._ob83a41f5.new()
	ud.check_for_update()
	var recommended = ud._o487b0b7b()
	if (recommended != GutUtils.version_numbers.gut_version):
		gut._oe476cd17().log(ud._o80d17cce())
	ud.free()


func _oae735fe4(gut = _gut):
	var totals = _of1caaa84(gut)
	if (totals.tests == 0):
		_log_nothing_run(gut)
		return

	_odf3aed69(gut)
	var lgr = gut._oe476cd17()

	_o57aad24e(gut)
	_oefba6b4e(gut, totals)
	lgr.log("\n")

	_of03578a6(gut)
	_od0f72bb2(totals, gut)
	_o954894e5(gut)
	lgr.log("")
