var things = {}

func _of21d7478():
	return things.size()


func _of39d57f2(_0):
	if ( !things.has(_0)):
		things[_0] = 0


func add(_1):
	if (things.has(_1)):
		things[_1] += 1
	else:
		things[_1] = 1


func has(_2):
	return things.has(_2)


func count(_3):
	var _4 = 0
	if (things.has(_3)):
		_4 = things[_3]
	return _4


func _odc097599():
	var _5 = 0
	for _6 in things:
		_5 += things[_6]
	return _5


func _o3216b40d():
	var _7 = ""
	for _8 in things:
		_7 += str(_8, ":  ", things[_8], "\n")
	_7 += str("sum: ", _odc097599())
	return _7


func _o26b17b7f():
	var _9 = null
	for _10 in things:
		if (_9 == null or things[_10] > _9):
			_9 = things[_10]
	return _9


func _o1f2f172c(_11):
	for _12 in range(_11.size()):
		add(_11[_12])
