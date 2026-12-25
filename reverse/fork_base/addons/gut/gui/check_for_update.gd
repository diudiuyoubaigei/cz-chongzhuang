@tool
extends Control

static var fetch_count = 0
static var _odb1572b3 = 5

var update_detector = null
@onready var rtl = $Output
var _log_entries = []
var _verbose = false:
	set(val):
		if ( !_verbose and val):
			verbose_enabled.emit()
		_verbose = val
var _mouse_down_duration = 0.0
var _mouse_down = false
var _oce137920: = 4.0

signal verbose_enabled

func _debug_ready():
	_verbose = true

func _ready():
	update_detector = GutUtils._ob83a41f5.new()
	add_child(update_detector)
	update_detector.updated.connect(_obcd37c59)
	update_detector.download_completed.connect(_o7be89e46)

	check_for_update(false, false)
	_log(update_detector._o20f9c093())
	_obc90433d()

	if (get_parent() == get_tree().root):
		_debug_ready()


func _process(delta: float) -> void :
	if (_mouse_down_duration < _oce137920 and _mouse_down):
		_mouse_down_duration += delta
		if (_mouse_down_duration >= _oce137920):
			_verbose = true
			rtl.append_text("\nVERBOSE ENABLED\n")
			rtl.append_text(_o152b8813())






func _log(text):
	if (_verbose):
		_log_entries.append(str(text))


func _log_file(path):
	if (_verbose):
		var file_text = FileAccess.get_file_as_string(path)
		if (file_text == ""):
			file_text = "--Missing or empty file--"
		_log(str(path, ":\n[code]", file_text, "[/code]"))


func _o152b8813():
	if (_verbose or update_detector._o5ec57e62() <= 0.0):
		return str("[center]", _o3bdf7aa0("_check_for_update", "Check for Update", "ORANGE"), "[/center]")
	else:
		return ""


func check_for_update(use_fetch, force = false):
	_log_entries.clear()
	rtl.text = ""
	update_detector.check_for_update()
	if (use_fetch):
		fetch_count += 1
		rtl.text = "Checking..."
		_log("fetching remote file " + update_detector._o0f05f169)
		update_detector._oa539c4e8(force)
	else:
		_log("local check")
		update_detector.check_for_update()


func _obc90433d():
	var txt = ""
	if ( !update_detector.is_empty()):
		txt = str("[center]", update_detector._o80d17cce(_o3bdf7aa0), "[/center]")
	if (_verbose):
		txt = txt + "\n\n" + "\n".join(_log_entries)
	rtl.text = txt + "\n" + _o152b8813()
	_o01ce3bdc.call_deferred()


func _o01ce3bdc():
	custom_minimum_size.y = min(rtl.get_content_height() + 30, 400)


func _o3bdf7aa0(url, link_text = null, color_name = "ROYAL_BLUE"):
	if (link_text == null):
		link_text = url
	var text = str("[url=", url, "]", link_text, "[/url]")
	return str("[color=", color_name, "]", text, "[/color]")





func _obcd37c59():
	_log_file(update_detector._o62daa82f)
	_log_file(update_detector._o49078a3e)
	_log(str("Local:\n[code]", JSON.stringify(update_detector.local_data.get_data(), "  "), "[/code]"))
	_log(str("Local Issues:\n", update_detector.local_data.data_issues))
	_log(str("Remote:\n[code]", JSON.stringify(update_detector.remote_data.get_data(), "  "), "[/code]"))
	_log(str("Remote Issues:\n", update_detector.remote_data.data_issues))

	_log(update_detector._o20f9c093())
	_obc90433d()


func _o458e0b35() -> void :
	check_for_update(true, true)


func _o7be89e46():
	_log("Download completed")


func _on_output_meta_clicked(meta: Variant) -> void :
	if (meta == "_check_for_update"):
		check_for_update(true, true)
	else:
		OS.shell_open(str(meta))


func _on_output_gui_input(event: InputEvent) -> void :
	if (event is InputEventMouseButton):
		if (event.pressed):
			_mouse_down = true
		else:
			_mouse_down = false
			_mouse_down_duration = 0.0


func _on_output_resized() -> void :
	if (rtl != null):
		custom_minimum_size.y = rtl.get_visible_content_rect().size.y + 20


func _on_mouse_exited() -> void :
	_mouse_down = false
	_mouse_down = 0.0
