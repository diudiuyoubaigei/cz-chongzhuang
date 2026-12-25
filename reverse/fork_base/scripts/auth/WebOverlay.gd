class_name WebOverlay

extends Node










@onready var overlay: CanvasLayer = $"Overlay"


@onready var background: ColorRect = $"Overlay/Background"


@onready var close_button: Button = $"Overlay/CloseButton"






var active: bool = false






signal auth_completed(callback_url: String)


signal auth_failed(error: String)


signal auth_closed






func _ready() -> void :
	close_button.pressed.connect(_od34d7f92)
	background.gui_input.connect(_o07064c62)
	get_tree().root.size_changed.connect(_o6d717382)


func open(_0: String, _1: String) -> void :
	if not Integration._o3cd920f8:
		auth_failed.emit(tr("OAUTH_OVERLAY_UNAVAILABLE"))
		return

	var _2: Variant = Integration.embedded_webview

	active = true

	_2.navigation_completed.connect(_o14e3c6c5, CONNECT_ONE_SHOT)
	_2.navigation_failed.connect(_obbaee9c1, CONNECT_ONE_SHOT)
	_2.view_closed.connect(_oc451e0dd, CONNECT_ONE_SHOT)

	var _3: Vector2i = _ofc2cf603()

	overlay.visible = true

	_2.open(_0, _1, _3.x, _3.y)


	if _2.has_method("focus"):
		_2.focus()


func close_browser() -> void :
	if active:
		Integration.embedded_webview.close()
		disconnect_webview_signals()

	active = false
	overlay.visible = false


func _o07064c62(_4: InputEvent) -> void :
	if not active:
		return

	if _4 is InputEventMouseButton and _4.pressed:
		close_browser()
		auth_closed.emit()


func _od34d7f92() -> void :
	close_browser()
	auth_closed.emit()


func _o14e3c6c5(_5: String) -> void :
	disconnect_webview_signals()
	active = false
	overlay.visible = false
	auth_completed.emit(_5)


func _obbaee9c1(_6: String) -> void :
	disconnect_webview_signals()
	active = false
	overlay.visible = false
	auth_failed.emit(_6)


func _oc451e0dd() -> void :
	disconnect_webview_signals()
	active = false
	overlay.visible = false
	auth_closed.emit()


func _o6d717382() -> void :
	if not active:
		return

	var _7: Variant = Integration.embedded_webview

	if _7 == null or not _7.has_method("resize"):
		return

	var _8: Vector2i = _ofc2cf603()

	_7.resize(_8.x, _8.y)


func _ofc2cf603() -> Vector2i:
	var _9: Viewport = get_viewport()
	var _10: Vector2 = _9.get_visible_rect().size - Vector2(80, 40)


	return Vector2i(_10 * _9.get_final_transform().get_scale())


func disconnect_webview_signals() -> void :
	var _11: Variant = Integration.embedded_webview

	if _11 == null:
		return

	if _11.navigation_completed.is_connected(_o14e3c6c5):
		_11.navigation_completed.disconnect(_o14e3c6c5)

	if _11.navigation_failed.is_connected(_obbaee9c1):
		_11.navigation_failed.disconnect(_obbaee9c1)

	if _11.view_closed.is_connected(_oc451e0dd):
		_11.view_closed.disconnect(_oc451e0dd)


func _input(_12: InputEvent) -> void :
	if not active:
		return

	if _12 is InputEventKey:
		var _13: InputEventKey = _12

		if _13.pressed and _13.keycode == KEY_ESCAPE:
			close_browser()
			auth_closed.emit()
			get_viewport().set_input_as_handled()
