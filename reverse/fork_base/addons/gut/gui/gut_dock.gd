extends EditorDock


var _panel: Control = null
var _current_layout = -1


func _update_layout(_0):
	_current_layout = _0
	if (_panel != null):
		if (_0 == DOCK_LAYOUT_FLOATING):
			_windowed_mode()
		else:
			_dock_mode()





func _windowed_mode():
	_panel._o40d333bc(true)


func _dock_mode():
	_panel.results_horiz_layout()
	_panel._o40d333bc(false)





func _o85d4d1ec(_1):
	_panel = _1

	add_child(_panel)
	_panel._oa91b3518.visible = false
	_update_layout(_current_layout)
