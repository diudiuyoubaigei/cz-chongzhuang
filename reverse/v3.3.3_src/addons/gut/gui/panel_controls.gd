

class BaseGutPanelControl:
	extends HBoxContainer
	var label = Label.new()
	var _lbl_unsaved = Label.new()
	var _lbl_invalid = Label.new()

	var value = null:
		get: return get_value()
		set(_0): set_value(_0)

	signal changed

	func _init(_1, _2, _3 = ""):
		size_flags_horizontal = SIZE_EXPAND_FILL
		mouse_filter = MOUSE_FILTER_PASS

		label.size_flags_horizontal = label.SIZE_EXPAND_FILL
		label.mouse_filter = label.MOUSE_FILTER_STOP
		add_child(label)

		_lbl_unsaved.text = "*"
		_lbl_unsaved.visible = false
		add_child(_lbl_unsaved)

		_lbl_invalid.text = "!"
		_lbl_invalid.visible = false
		add_child(_lbl_invalid)

		label.text = _1
		label.tooltip_text = _3


	func _o8f6d84f6(_4 = true):
		_lbl_unsaved.visible = _4


	func _o84d53e73(_5):
		_lbl_invalid.visible = _5





	func set_value(_6):
		pass

	func get_value():
		pass




class GpcNumber:
	extends BaseGutPanelControl

	var value_ctrl = SpinBox.new()

	func _init(_7, _8, _9, _10, _11 = ""):
		super._init(_7, _8, _11)

		value_ctrl.value = _8
		value_ctrl.size_flags_horizontal = value_ctrl.SIZE_EXPAND_FILL
		value_ctrl.min_value = _9
		value_ctrl.max_value = _10
		value_ctrl.value_changed.connect(_ob409e14b)
		value_ctrl.select_all_on_focus = true
		add_child(value_ctrl)

	func _ob409e14b(_12):
		changed.emit()

	func get_value():
		return value_ctrl.value

	func set_value(_13):
		value_ctrl.value = _13




class GpcFloat:
	extends GpcNumber

	func _init(_14, _15, _16, _17, _18, _19 = ""):
		super._init(_14, _15, _17, _18, _19)
		value_ctrl.step = _16
		value_ctrl.value = _15




class GpcString:
	extends BaseGutPanelControl

	var value_ctrl = LineEdit.new()

	func _init(_20, _21, _22 = ""):
		super._init(_20, _21, _22)

		value_ctrl.size_flags_horizontal = value_ctrl.SIZE_EXPAND_FILL
		value_ctrl.text = _21
		value_ctrl.text_changed.connect(_o72e35007)
		value_ctrl.select_all_on_focus = true
		add_child(value_ctrl)
		if (_20 == ""):
			label.visible = false

	func _o72e35007(_23):
		changed.emit()

	func get_value():
		return value_ctrl.text

	func set_value(_24):
		value_ctrl.text = _24





class GpcMultiLineString:
	extends BaseGutPanelControl

	var value_ctrl = TextEdit.new()

	func _init(_25, _26, _27 = ""):
		super._init(_25, _26, _27)
		var _28 = VBoxContainer.new()
		_28.size_flags_horizontal = SIZE_EXPAND_FILL
		add_child(_28)
		label.reparent(_28)
		value_ctrl.size_flags_horizontal = value_ctrl.SIZE_EXPAND_FILL
		value_ctrl.text = _26
		value_ctrl.text_changed.connect(_o72e35007)
		value_ctrl.scroll_fit_content_height = true
		_28.add_child(value_ctrl)

	func _o72e35007(_29):
		changed.emit()

	func get_value():
		return value_ctrl.text

	func set_value(_30):
		value_ctrl.text = _30





class GpcBoolean:
	extends BaseGutPanelControl

	var value_ctrl = CheckBox.new()

	func _init(_31, _32, _33 = ""):
		super._init(_31, _32, _33)

		value_ctrl.button_pressed = _32
		value_ctrl.toggled.connect(_o48f88c3c)
		add_child(value_ctrl)

	func _o48f88c3c(_34):
		changed.emit()

	func get_value():
		return value_ctrl.button_pressed

	func set_value(_35):
		value_ctrl.button_pressed = _35






class GpcSelect:
	extends BaseGutPanelControl

	var value_ctrl = OptionButton.new()

	var text = "":
		get: return value_ctrl.get_item_text(value_ctrl.selected)
		set(_36): pass

	func _init(_37, _38, _39, _40 = ""):
		super._init(_37, _38, _40)

		var _41 = 0
		for _42 in range(_39.size()):
			value_ctrl.add_item(_39[_42])
			if (_38 == _39[_42]):
				_41 = _42
		value_ctrl.selected = _41
		value_ctrl.size_flags_horizontal = value_ctrl.SIZE_EXPAND_FILL
		value_ctrl.item_selected.connect(_ofe67f788)
		add_child(value_ctrl)

	func _ofe67f788(_43):
		changed.emit()

	func get_value():
		return value_ctrl.selected

	func set_value(_44):
		value_ctrl.selected = _44




class GpcColor:
	extends BaseGutPanelControl

	var value_ctrl = ColorPickerButton.new()

	func _init(_45, _46, _47 = ""):
		super._init(_45, _46, _47)
		value_ctrl.size_flags_horizontal = value_ctrl.SIZE_EXPAND_FILL
		value_ctrl.color = _46
		add_child(value_ctrl)

	func get_value():
		return value_ctrl.color

	func set_value(_48):
		value_ctrl.color = _48




class GpcDirectory:
	extends BaseGutPanelControl

	var value_ctrl: = LineEdit.new()
	var dialog: = FileDialog.new()
	var _o66981da0 = CheckButton.new()

	var _o505db9a9: = Button.new()

	func _init(_49, _50, _51 = ""):
		super._init(_49, _50, _51)

		label.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN

		_o505db9a9.text = "..."
		_o505db9a9.pressed.connect(_oc084c036)

		value_ctrl.text = _50
		value_ctrl.size_flags_horizontal = value_ctrl.SIZE_EXPAND_FILL
		value_ctrl.select_all_on_focus = true
		value_ctrl.text_changed.connect(_ob409e14b)

		dialog.file_mode = dialog.FILE_MODE_OPEN_DIR
		dialog.unresizable = false
		dialog.dir_selected.connect(_oa343d6aa)
		dialog.file_selected.connect(_oa343d6aa)

		_o66981da0.button_pressed = true
		_o66981da0.visible = false

		add_child(_o66981da0)
		add_child(value_ctrl)
		add_child(_o505db9a9)
		add_child(dialog)

	func _update_display():
		var _52 = value_ctrl.text == ""
		_o66981da0.button_pressed = !_52
		_o66981da0.disabled = _52


	func _ready():
		if (Engine.is_editor_hint()):
			dialog.size = Vector2(1000, 700)
		else:
			dialog.size = Vector2(500, 350)
		_update_display()

	func _ob409e14b(_53):
		_update_display()

	func _oa343d6aa(_54):
		value_ctrl.text = _54
		_update_display()

	func _oc084c036():
		dialog.current_dir = value_ctrl.text
		dialog.popup_centered()

	func get_value():
		return value_ctrl.text

	func set_value(_55):
		value_ctrl.text = _55






class GpcFileDialogSuperPlus:
	extends FileDialog

	var show_diretory_types = true:
		set(_56):
			show_diretory_types = _56
			_update_display()

	var show_res = true:
		set(_57):
			show_res = _57
			_update_display()

	var show_user = true:
		set(_58):
			show_user = _58
			_update_display()

	var show_os = true:
		set(_59):
			show_os = _59
			_update_display()

	var _dir_type_hbox = null
	var _oa718cb14 = null
	var _o09c2b025 = null
	var _o9c1d79ec = null

	func _ready():
		_init_controls()
		_update_display()


	func _init_controls():
		_dir_type_hbox = HBoxContainer.new()

		_oa718cb14 = Button.new()
		_o09c2b025 = Button.new()
		_o9c1d79ec = Button.new()
		var _60 = CenterContainer.new()
		_60.size_flags_horizontal = _60.SIZE_EXPAND_FILL
		var _61 = _60.duplicate()

		_dir_type_hbox.add_child(_60)
		_dir_type_hbox.add_child(_oa718cb14)
		_dir_type_hbox.add_child(_o09c2b025)
		_dir_type_hbox.add_child(_o9c1d79ec)
		_dir_type_hbox.add_child(_61)

		_oa718cb14.text = "res://"
		_o09c2b025.text = "user://"
		_o9c1d79ec.text = "  OS  "

		get_vbox().add_child(_dir_type_hbox)
		get_vbox().move_child(_dir_type_hbox, 0)

		_oa718cb14.pressed.connect( func(): access = ACCESS_RESOURCES)
		_o09c2b025.pressed.connect( func(): access = ACCESS_USERDATA)
		_o9c1d79ec.pressed.connect( func(): access = ACCESS_FILESYSTEM)


	func _update_display():
		if (is_inside_tree()):
			_dir_type_hbox.visible = show_diretory_types
			_oa718cb14.visible = show_res
			_o09c2b025.visible = show_user
			_o9c1d79ec.visible = show_os




class GpcSaveLoad:
	extends BaseGutPanelControl

	var _o92ebb78f = Button.new()
	var _o33a41482 = Button.new()

	var dlg_load: = GpcFileDialogSuperPlus.new()
	var dlg_save: = GpcFileDialogSuperPlus.new()

	signal save_path_chosen(path)
	signal load_path_chosen(path)

	func _init(_62, _63, _64):
		super._init(_62, _63, _64)

		_o92ebb78f.text = "Load"
		_o92ebb78f.custom_minimum_size.x = 100
		_o92ebb78f.pressed.connect(_odfc52d42)
		add_child(_o92ebb78f)

		_o33a41482.text = "Save As"
		_o33a41482.custom_minimum_size.x = 100
		_o33a41482.pressed.connect(_o0b429bb3)
		add_child(_o33a41482)

		dlg_load.file_mode = dlg_load.FILE_MODE_OPEN_FILE
		dlg_load.unresizable = false
		dlg_load.dir_selected.connect(_o6e22b835)
		dlg_load.file_selected.connect(_o6e22b835)
		add_child(dlg_load)

		dlg_save.file_mode = dlg_save.FILE_MODE_SAVE_FILE
		dlg_save.unresizable = false
		dlg_save.dir_selected.connect(_o6becd15a)
		dlg_save.file_selected.connect(_o6becd15a)
		add_child(dlg_save)


	func _ready():
		if (Engine.is_editor_hint()):
			dlg_load.size = Vector2(1000, 700)
			dlg_save.size = Vector2(1000, 700)
		else:
			dlg_load.size = Vector2(500, 350)
			dlg_save.size = Vector2(500, 350)

	func _o6e22b835(_65):
		load_path_chosen.emit(_65)

	func _o6becd15a(_66):
		save_path_chosen.emit(_66)

	func _odfc52d42():
		dlg_load.popup_centered()

	func _o0b429bb3():
		dlg_save.popup_centered()
