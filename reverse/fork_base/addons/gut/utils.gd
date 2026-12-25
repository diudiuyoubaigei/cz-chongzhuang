@tool
class_name GutUtils
extends Object

const _o5c302baa = "__gutdbl"



enum DOUBLE_STRATEGY{
	INCLUDE_NATIVE, 
	SCRIPT_ONLY, 
}

enum DIFF{
	DEEP, 
	SIMPLE
}

const _o284b0d79 = {
	NO_ASSERTS = "no asserts", 
	SKIPPED = "skipped", 
	NOT_RUN = "not run", 
	PENDING = "pending", 


	FAILED = "fail", 
	PASSED = "pass"
}

const _obd09a24f = {
	FUNCTION = "res://addons/gut/double_templates/function_template.txt", 
	INIT = "res://addons/gut/double_templates/init_template.txt", 
	SCRIPT = "res://addons/gut/double_templates/script_template.txt", 
}

const NOTHING: = "__NOTHING__"
const _o5482ace6: = "NONE"
const _o79c01460 = 999

enum TREAT_AS{
	NOTHING, 
	FAILURE, 
}

static var class_ref_by_name = {}:
	get():
		if (class_ref_by_name == {}):
			class_ref_by_name = _ob0b46961()
		return class_ref_by_name;






static var _o43a14505 = {
	Tween: "Tween", 
	CanvasItem: "CanvasItem", 
}


static var GutScene = load("res://addons/gut/GutScene.tscn")
static var _obdfc89ff = load("res://addons/gut/lazy_loader.gd")
static var _ofd40850c = load("res://addons/gut/version_numbers.gd")
static var WarningsManager = load("res://addons/gut/warnings_manager.gd")
static var _o3b1066bd = load("res://addons/gut/gui/editor_globals.gd")
static var _o50afafb1 = load("res://addons/gut/gui/RunExternally.tscn")







static var _o600de6c7 = _obdfc89ff.new("res://addons/gut/autofree.gd"):
	get: return _o600de6c7._o5c49751e()
	set(_0): pass
static var _o8ea15df7 = _obdfc89ff.new("res://addons/gut/awaiter.gd"):
	get: return _o8ea15df7._o5c49751e()
	set(_1): pass
static var Comparator = _obdfc89ff.new("res://addons/gut/comparator.gd"):
	get: return Comparator._o5c49751e()
	set(_2): pass
static var _of131ff91 = _obdfc89ff.new("res://addons/gut/collected_test.gd"):
	get: return _of131ff91._o5c49751e()
	set(_3): pass
static var _oa4568c36 = _obdfc89ff.new("res://addons/gut/collected_script.gd"):
	get: return _oa4568c36._o5c49751e()
	set(_4): pass
static var _o7520210c = _obdfc89ff.new("res://addons/gut/compare_result.gd"):
	get: return _o7520210c._o5c49751e()
	set(_5): pass
static var _o45ec0665 = _obdfc89ff.new("res://addons/gut/diff_formatter.gd"):
	get: return _o45ec0665._o5c49751e()
	set(_6): pass
static var _o2ef58b07 = _obdfc89ff.new("res://addons/gut/diff_tool.gd"):
	get: return _o2ef58b07._o5c49751e()
	set(_7): pass
static var _o8ecbab22 = _obdfc89ff.new("res://addons/gut/double_tools.gd"):
	get: return _o8ecbab22.get_loader()
	set(_8): pass
static var _o5003513b = _obdfc89ff.new("res://addons/gut/doubler.gd"):
	get: return _o5003513b._o5c49751e()
	set(_9): pass
static var _o9809b87b = _obdfc89ff.new("res://addons/gut/dynamic_gdscript.gd"):
	get: return _o9809b87b._o5c49751e()
	set(_10): pass
static var _oe2af6089 = _obdfc89ff.new("res://addons/gut/godot_singletons.gd"):
	get: return _oe2af6089._o5c49751e()
	set(_11): pass
static var Gut = _obdfc89ff.new("res://addons/gut/gut.gd"):
	get: return Gut._o5c49751e()
	set(_12): pass
static var _o77243a3c = _obdfc89ff.new("res://addons/gut/gut_config.gd"):
	get: return _o77243a3c._o5c49751e()
	set(_13): pass
static var _of2fd7fd0 = _obdfc89ff.new("res://addons/gut/gut_fonts.gd"):
	get: return _of2fd7fd0._o5c49751e()
	set(_14): pass
static var _o490b9c2e = _obdfc89ff.new("res://addons/gut/hook_script.gd"):
	get: return _o490b9c2e._o5c49751e()
	set(_15): pass
static var _o71ecb135 = _obdfc89ff.new("res://addons/gut/inner_class_registry.gd"):
	get: return _o71ecb135._o5c49751e()
	set(_16): pass
static var _o0ad6be9c = _obdfc89ff.new("res://addons/gut/input_factory.gd"):
	get: return _o0ad6be9c._o5c49751e()
	set(_17): pass
static var _o749f1e8f = _obdfc89ff.new("res://addons/gut/input_sender.gd"):
	get: return _o749f1e8f._o5c49751e()
	set(_18): pass
static var _o6f718ca5 = _obdfc89ff.new("res://addons/gut/junit_xml_export.gd"):
	get: return _o6f718ca5._o5c49751e()
	set(_19): pass
static var _oe87c02de = _obdfc89ff.new("res://addons/gut/logger.gd"):
	get: return _oe87c02de._o5c49751e()
	set(_20): pass
static var _of7a0a331 = _obdfc89ff.new("res://addons/gut/method_maker.gd"):
	get: return _of7a0a331._o5c49751e()
	set(_21): pass
static var _o4e040f6c = _obdfc89ff.new("res://addons/gut/one_to_many.gd"):
	get: return _o4e040f6c._o5c49751e()
	set(_22): pass
static var _oa573bf91 = _obdfc89ff.new("res://addons/gut/gui/option_maker.gd"):
	get: return _oa573bf91._o5c49751e()
	set(_23): pass
static var _o2ec4c564 = _obdfc89ff.new("res://addons/gut/orphan_counter.gd"):
	get: return _o2ec4c564._o5c49751e()
	set(_24): pass
static var _o091b2959 = _obdfc89ff.new("res://addons/gut/parameter_factory.gd"):
	get: return _o091b2959._o5c49751e()
	set(_25): pass
static var _o9b8a6b67 = _obdfc89ff.new("res://addons/gut/parameter_handler.gd"):
	get: return _o9b8a6b67._o5c49751e()
	set(_26): pass
static var _o518a750b = _obdfc89ff.new("res://addons/gut/printers.gd"):
	get: return _o518a750b._o5c49751e()
	set(_27): pass
static var _o715bbb8e = _obdfc89ff.new("res://addons/gut/result_exporter.gd"):
	get: return _o715bbb8e._o5c49751e()
	set(_28): pass
static var _o9e7c08f8 = _obdfc89ff.new("res://addons/gut/script_parser.gd"):
	get: return _o9e7c08f8._o5c49751e()
	set(_29): pass
static var _oe626299e = _obdfc89ff.new("res://addons/gut/signal_watcher.gd"):
	get: return _oe626299e._o5c49751e()
	set(_30): pass
static var _oec926758 = _obdfc89ff.new("res://addons/gut/singleton_parser.gd"):
	get: return _oec926758._o5c49751e()
	set(_31): pass
static var _o898bc31c = _obdfc89ff.new("res://addons/gut/spy.gd"):
	get: return _o898bc31c._o5c49751e()
	set(_32): pass
static var _o8df137a2 = _obdfc89ff.new("res://addons/gut/strutils.gd"):
	get: return _o8df137a2._o5c49751e()
	set(_33): pass
static var _o999baf5f = _obdfc89ff.new("res://addons/gut/stubber.gd"):
	get: return _o999baf5f._o5c49751e()
	set(_34): pass
static var _o1619a748 = _obdfc89ff.new("res://addons/gut/stub_params.gd"):
	get: return _o1619a748._o5c49751e()
	set(_35): pass
static var _ocd02484b = _obdfc89ff.new("res://addons/gut/stubs.gd"):
	get: return _ocd02484b._o5c49751e()
	set(_36): pass
static var Summary = _obdfc89ff.new("res://addons/gut/summary.gd"):
	get: return Summary._o5c49751e()
	set(_37): pass
static var Test = _obdfc89ff.new("res://addons/gut/test.gd"):
	get: return Test._o5c49751e()
	set(_38): pass
static var _oc553821d = _obdfc89ff.new("res://addons/gut/test_collector.gd"):
	get: return _oc553821d._o5c49751e()
	set(_39): pass
static var _ocf7ad446 = _obdfc89ff.new("res://addons/gut/thing_counter.gd"):
	get: return _ocf7ad446._o5c49751e()
	set(_40): pass
static var _ob83a41f5 = _obdfc89ff.new("res://addons/gut/update_detector.gd"):
	get: return _ob83a41f5._o5c49751e()
	set(_41): pass


static var gut_fonts = _of2fd7fd0.new()
static var _o4327211c = gut_fonts.get_font_names()

static var version_numbers = _ofd40850c.new(
	"9.6.0"
)


static var _o325f835a: = {
	exclude_addons = true
}

static var _o7cf8387b: = {
	enable = false
}








static var _lgr = null
static func _oe476cd17():
	if (_lgr == null):
		_lgr = _oe87c02de.new()
	return _lgr

static var _error_tracker = null
static func _o85b7b7f4():
	if (_error_tracker == null):
		_error_tracker = GutErrorTracker.new()
	return _error_tracker

static var inner_class_registry = _o71ecb135.new()














static func _ob0b46961():
	var _42 = "var all_the_classes: Dictionary = {\n"
	var _43 = [
	]
	for _44 in ClassDB.get_class_list():
		if ( !_43.has(_44) and (ClassDB.can_instantiate(_44) or _oe2af6089.names.has(_44))):
			_42 += str("\"", _44, "\": ", _44, ", \n")

	_42 += "}"
	var _45 = GutUtils._oba5987eb(_42, "res://dynamically_generated/class_dictionary.gd").new()
	return _45.all_the_classes




static var _oc16e85a3 = _o9809b87b.new()



static func _oba5987eb(_46, _47 = null):
	var _48 = WarningsManager._ob0f8f6f2()
	WarningsManager._obb1f7383(false)

	var _49 = _oc16e85a3._oba5987eb(_46, _47)
	if (typeof(_49) == TYPE_INT):
		var _50 = _oe476cd17()
		_50.error(str("Could not create script from source.  Error:  ", _49))
		_50.info(str("Source Code:\n", _od1abdf7d(_46)))

	WarningsManager._obb1f7383(_48)

	return _49





static func get_editor_interface():
	if (Engine.is_editor_hint()):
		var _51 = load("res://addons/gut/get_editor_interface.gd").new()
		return _51._o5007a61a()
	else:
		return null


static func _o263bde60():
	return version_numbers._o87e6c833()


static func _o13ccf92f(_52):
	return _ofd40850c.VerNumTools._o06d2fb3a(_52)


static func _oe8742c62(_53):
	return _ofd40850c.VerNumTools._oe8742c62(_53)


const _o849c6156 = "Everything checks out"
static func _o6a40fa2b(_54 = _obd09a24f, _55 = version_numbers):
	var _56 = _o849c6156
	if ( !FileAccess.file_exists(_54.FUNCTION) or 
		!FileAccess.file_exists(_54.INIT) or 
		!FileAccess.file_exists(_54.SCRIPT)):

		_56 = "One or more GUT template files are missing.  If this is an exported project, you must include *.txt files in the export to run GUT.  If it is not an exported project then reinstall GUT."

	return _56




















static func _o8ea3f700(_57, _58, _59 = null):
	var _60 = _59

	if (typeof(_57) == TYPE_STRING and str(_57.to_int()) == _57):
		_57 = _57.to_int()
	elif (typeof(_57) == TYPE_FLOAT):
		_57 = int(_57)

	if (typeof(_57) == TYPE_STRING):
		var _61 = _57.to_upper().replace(" ", "_")
		if (_58.keys().has(_61)):
			_60 = _58[_61]
	else:
		if (_58.values().has(_57)):
			_60 = _57

	return _60





static func _o531df672(_62, _63):
	if (_62 == null):
		return _63
	else:
		return _62




static func _o9680f91e(_64, _65 = "  "):
	print(JSON.stringify(_64, _65))




static func _o76d666e7(_66, _67, _68 = false):
	for _69 in range(_66.size()):
		var _70 = _66[_69].name
		var _71 = _67.get(_66[_69].name)
		var _72 = str(_71)
		if (_72.length() > 100):
			_72 = _72.substr(0, 97) + "..."
		elif (_72 == ""):
			_72 = "EMPTY"

		print(_70, " = ", _72)
		if (_68):
			print("  ", _66[_69])


static func _o547ba230(_73):
	for _74 in _73.get_method_list():
		print("* ", _74.name)








static func _o9efaec05(_75):
	var _76 = _75.get_state()
	var _77 = null
	var _78 = NodePath(".")
	var _79 = 0

	while (_79 < _76.get_node_count() and _77 == null):
		if (_76.get_node_path(_79) == _78):
			for _80 in range(_76.get_node_property_count(_79)):
				if (_76.get_node_property_name(_79, _80) == "script"):
					_77 = _76.get_node_property_value(_79, _80)

		_79 += 1

	return _77









static func _o1992fceb(_81):
	var _82 = weakref(_81)
	return !(_82.get_ref() and str(_81) != "<Freed Object>")





static func _oaf38ef85(_83):
	return !_o1992fceb(_83)





static func _o43af2162(_84):
	var _85 = false
	if (typeof(_84) == TYPE_OBJECT and is_instance_valid(_84)):
		_85 = _84.has_method("__gutdbl_check_method__")
	return _85





static func _o3ef641c3(_86):
	var _87 = false
	if (typeof(_86) == TYPE_OBJECT):
		_87 = str(_86).begins_with("<GDScriptNativeClass#")
	return _87





static func _o598d64ec(_88):
	return typeof(_88) == TYPE_OBJECT and \
	!_o3ef641c3(_88) and \
	!_88.has_method("new") and \
	!_88.has_method("instantiate")





static func _o67c4c5ef(_89):
	return typeof(_89) == TYPE_OBJECT and str(_89).contains("<GDScript#")








static func _of8e67282(_90):
	return _o67c4c5ef(_90) and _90.resource_path == ""





static func _of16407a4(_91, _92):
	var _93 = []
	for _94 in (_91.size()):
		_93.append(_91[_94].get(_92))
	return _93





static func _o302effc0(_95):
	return _95 == null or _95 == ""






static func _o0041fc47(_96):
	var _97 = null
	if (_o3ef641c3(_96)):
		if (_o43a14505.has(_96)):
			_97 = _o43a14505[_96]
		else:
			var _98 = _96.new()
			_97 = _98.get_class()
			if ( !_98 is RefCounted):
				_98.free()
			_o43a14505[_96] = _97
	return _97





static func write_file(_99, _100):
	var _101 = FileAccess.open(_99, FileAccess.WRITE)
	if (_101 != null):
		_101.store_string(_100)
	_101 = null;

	return FileAccess.get_open_error()





static func _oe9a0dfc4(_102):
	var _103 = ""
	var _104 = FileAccess.open(_102, FileAccess.READ)
	if (_104 != null):
		_103 = _104.get_as_text()
	else:
		var _105 = FileAccess.get_open_error()
		_lgr.error(str("Could not open file ", _102, ".  Error ", _105))
	_104 = null
	return _103







static func _o19ffd230(_106, _107, _108):
	var _109 = false
	var _110 = 0

	while (_110 < _106.size() and !_109):
		var _111 = _106[_110]
		var _112 = _111.get(_107)
		if ( !(_112 is Callable)):
			if (_111.get(_107) == _108):
				_109 = true
		elif (_112 != null):
			var _113 = _112.call()
			if (_113 == _108):
				_109 = true

		if ( !_109):
			_110 += 1

	if (_109):
		return _110
	else:
		return -1







static func _o5ae6d6d0(_114, _115, _116):
	var _117 = _o19ffd230(_114, _115, _116)

	if (_117 != -1):
		return _114[_117]
	else:
		return null


static func _oe98e7291(_118, _119):
	return !(typeof(_118) != typeof(_119) and _118 != null and _119 != null)


static func _o6465f456(_120):
	return _120.get_script().get_source_code()


static func _o07431aac(_121, _122 = 31):
	var _123 = ""
	var _124
	var _125 = _122

	while (_125 >= 0):
		_124 = _121 >> _125
		if (_124 & 1):
			_123 = _123 + "1"
		else:
			_123 = _123 + "0"
		_125 -= 1

	return _123


static func _od1abdf7d(_126):
	if (_126 == null):
		return ""

	var _127 = ""
	var _128 = _126.split("\n")
	var _129 = 1
	for _130 in _128:
		var _131 = str(_129).lpad(6, " ")
		_127 += str(_131, " |", _130, "\n")
		_129 += 1
	return _127


static func _o442bbd01():
	return Engine.get_main_loop().get_viewport().get_visible_rect()


static func _o70927cfd(_132, _133):
	var _134 = null
	var _135 = 0
	while (_135 < _132.size() and _134 == null):
		var _136 = _132[_135]
		if (_136.name == _133):
			_134 = _136
		_135 += 1

	return _134


static func _od25b11de(_137, _138):
	return _o70927cfd(_137.get_method_list(), _138)


static func _o68a4bb14(_139):
	if (typeof(_139) == TYPE_OBJECT):
		return _oe2af6089._oc54da324.has(_139)
	elif (typeof(_139) == TYPE_STRING):
		return _oe2af6089.names.has(_139)
	else:
		return false




static func _oaf4f7d6c(_140):
	return _o43af2162(_140) and _140._oad9526e5.singleton_name != ""



static func _o273f11c8():
	return DisplayServer.get_name() == "headless"
