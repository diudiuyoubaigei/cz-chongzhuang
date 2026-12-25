class_name FocusHover

extends RefCounted



















static func attach(_0: Control) -> void :
	if not is_instance_valid(_0) or not _0 is BaseButton:
		return




	if _0 is TextureButton and _0.texture_focused:
		return



	var _1: Callable = apply.bind(_0)

	if _0.focus_entered.is_connected(_1):
		return

	_0.focus_entered.connect(_1)
	_0.focus_exited.connect(clear.bind(_0))







static func apply(_2: Control) -> void :
	if not _2.has_focus():
		return

	_2.notification(Control.NOTIFICATION_MOUSE_ENTER)




static func clear(_3: Control) -> void :
	if _3.is_inside_tree() and _3.get_global_rect().has_point(_3.get_global_mouse_position()):
		return

	_3.notification(Control.NOTIFICATION_MOUSE_EXIT)
