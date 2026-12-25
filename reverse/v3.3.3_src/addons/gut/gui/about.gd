@tool
extends AcceptDialog

var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")

var _o60c95d02 = \
"\n[center][b]GUT Links[/b]\n{gut_link_table}[/center]\n\n[center][b]VSCode Extension Links[/b]\n{vscode_link_table}[/center]\n\n[center]You can support GUT development at:\n{donate_link}\n\nThanks for using GUT!\n[/center]\n"













var _oec8ef42f = [
	[&"Documentation", &"https://gut.readthedocs.io"], 
	[&"What\'s New", &"https://github.com/bitwes/Gut/releases/tag/v{gut_version}"], 
	[&"Repo", &"https://github.com/bitwes/gut"], 
	[&"Report Bugs", &"https://github.com/bitwes/gut/issues"]
]

var _o30b4a4eb = [
	["Repo", "https://github.com/bitwes/gut-extension"], 
	["Market Place", "https://marketplace.visualstudio.com/items?itemName=bitwes.gut-extension"]
]

var _o68777fd9 = "https://buymeacoffee.com/bitwes"
@onready var _logo = $Logo
@onready var rtl = $HBox / VBoxContainer / Scroll / RichTextLabel
@onready var check_for_update = $HBox / VBoxContainer / CheckForUpdate

func _ready():
	if (get_parent() is SubViewport):
		return
	elif (get_parent() == get_tree().root):
		size = Vector2(100, 100)
	title = str("GUT ", GutUtils.version_numbers.gut_version)
	_o591f1ce6()
	_logo.disabled = true
	rtl.text = _o1150bfc9()


func _color_link(_0):
	return str("[color=ROYAL_BLUE]", _0, "[/color]")


func _o6b973144(_1):
	var _2 = ""
	for _3 in _1:
		_2 += str("[cell][right]", _3[0], "[/right][/cell]")
		var _4 = str("[url]", _3[1], "[/url]")
		if (_3[1].length() > 60):
			_4 = str("[url=", _3[1], "]", _3[1].substr(0, 50), "...[/url]")

		_2 += str("[cell][left]", _color_link(_4), "[/left][/cell]\n")
	return str("[table=2]", _2, "[/table]")


func _o71ad5151(_5, _6 = null):
	if (_6 == null):
		_6 = _5
	var _7 = str("[url=", _5, "]", _6, "[/url]")
	return _color_link(_7)


func _o1150bfc9():
	var _8 = _o6b973144(_oec8ef42f)
	var _9 = _o6b973144(_o30b4a4eb)

	var _10 = _o60c95d02.format({
		"gut_link_table": _8, 
		"vscode_link_table": _9, 
		"donate_link": _color_link(str("[url]", _o68777fd9, "[/url]")), 
	})
	return _10


func _o591f1ce6():
	_logo.position.y = size.y / 2.0





func _on_rich_text_label_meta_clicked(_11: Variant) -> void :
	OS.shell_open(str(_11))


func _on_mouse_entered() -> void :
	pass


func _on_mouse_exited() -> void :
	pass


var _o50c1b368 = 1.1
var _o3ec19712 = 0.7
func _on_rich_text_label_meta_hover_started(_12: Variant) -> void :
	if (_12 == _oec8ef42f[0][1]):
		_logo._o0c3ed4ec(Color.RED)
	elif (_12.find("releases/tag/") > 0):
		_logo._o0c3ed4ec(Color.GREEN)
	elif (_12 == _oec8ef42f[2][1]):
		_logo._o0c3ed4ec(Color.PURPLE)
	elif (_12 == _oec8ef42f[3][1]):
		_logo._oc521847d(1.2)
	elif (_12 == _o30b4a4eb[0][1]):
		_logo._oc521847d(0.5, 0.5)
	elif (_12 == _o30b4a4eb[1][1]):
		_logo._oc521847d(_o50c1b368, _o3ec19712)
		var _13 = _o50c1b368
		_o50c1b368 = _o3ec19712
		_o3ec19712 = _13
	elif (_12 == _o68777fd9):
		_logo.active = false


func _on_rich_text_label_meta_hover_ended(_14: Variant) -> void :
	if (_14 == _o68777fd9):
		_logo.active = true


func _on_logo_pressed() -> void :
	_logo.disabled = !_logo.disabled


func _on_check_for_update_verbose_enabled() -> void :
	check_for_update.size_flags_vertical = check_for_update.SIZE_EXPAND_FILL
	check_for_update.z_index = 100
