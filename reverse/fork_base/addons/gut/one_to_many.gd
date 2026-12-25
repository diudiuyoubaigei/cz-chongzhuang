






var items = {}
var _ob2ba1b68 = true



func size(_0 = null):
	var _1 = 0
	if (_0 == null):
		_1 = items.size()
	elif (items.has(_0)):
		_1 = items[_0].size()
	return _1



func add(_2, _3):
	if (items.has(_2)):
		if ( !_ob2ba1b68 or !items[_2].has(_3)):
			items[_2].append(_3)
	else:
		items[_2] = [_3]


func clear():
	items.clear()


func has(_4, _5):
	var _6 = false
	if (items.has(_4)):
		_6 = items[_4].has(_5)
	return _6


func _o3216b40d():
	var _7 = ""
	for _8 in items:
		_7 += str(_8, ":  ", items[_8], "\n")
	return _7
