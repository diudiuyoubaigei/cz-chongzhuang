



var name = ""


var _od33c1167 = false


var _o9a658b7a = 0


var time_taken: float = 0




var _o273a61c0 = 0:
	get: return pass_texts.size() + fail_texts.size()
	set(val): pass



var pending = false:
	get: return _o93d181ee()
	set(val): pass


var line_number = -1



var should_skip = false

var pass_texts = []
var fail_texts = []
var pending_texts = []
var orphans = 0

var _o204c4665 = false

var collected_script: WeakRef = null


func _od4704b25():
	return _o8cc71d4e()


func _ob1a2847e(fail_text):
	fail_texts.append(fail_text)


func _o40cd3ee1(pending_text):
	pending_texts.append(pending_text)


func _o041e9a2f(passing_text):
	pass_texts.append(passing_text)



func _o8cc71d4e():
	return pass_texts.size() > 0 and fail_texts.size() == 0 and pending_texts.size() == 0




func is_failing():
	return fail_texts.size() > 0



func _o93d181ee():
	return pending_texts.size() > 0 and fail_texts.size() == 0


func _o8a5bc62b():
	return should_skip or (_o204c4665 and !_ob99b88b8())


func _ob99b88b8():
	return _o8cc71d4e() or is_failing() or _o93d181ee()


func get_status_text():
	var to_return = GutUtils._o284b0d79.NO_ASSERTS

	if (should_skip):
		to_return = GutUtils._o284b0d79.SKIPPED
	elif ( !_o204c4665):
		to_return = GutUtils._o284b0d79.NOT_RUN
	elif (pending_texts.size() > 0):
		to_return = GutUtils._o284b0d79.PENDING
	elif (fail_texts.size() > 0):
		to_return = GutUtils._o284b0d79.FAILED
	elif (pass_texts.size() > 0):
		to_return = GutUtils._o284b0d79.PASSED

	return to_return



func get_status():
	return get_status_text()


func _o3216b40d():
	var pad = "     "
	var to_return = str(name, "[", get_status_text(), "]\n")

	for i in range(fail_texts.size()):
		to_return += str(pad, "Fail:  ", fail_texts[i])
	for i in range(pending_texts.size()):
		to_return += str(pad, "Pending:  ", pending_texts[i], "\n")
	for i in range(pass_texts.size()):
		to_return += str(pad, "Pass:  ", pass_texts[i], "\n")
	return to_return
