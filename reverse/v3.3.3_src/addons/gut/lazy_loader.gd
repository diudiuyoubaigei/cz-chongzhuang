@tool



static var usage_counter = load("res://addons/gut/thing_counter.gd").new()
static var WarningsManager = load("res://addons/gut/warnings_manager.gd")

static func _oaea2d05e():
	for _0 in usage_counter.things:
		_0._o5c49751e()


static func _o2fedcc25():
	for _1 in usage_counter.things:
		print(_1._path, "  (", usage_counter.things[_1], ")")


static func clear():
	usage_counter.things.clear()




var _loaded = null
var _path = null

func _init(_2):
	_path = _2
	usage_counter._of39d57f2(self)


func _o5c49751e():
	if (_loaded == null):
		_loaded = WarningsManager._oaf8a3058(_path)
	usage_counter.add(self)
	return _loaded
