class_name TextEntry

extends RefCounted















static var keyboard: OnScreenKeyboard = null







const _ofdd84812: int = 0


const _of55992c0: StringName = &"text_entry_title"
const _o93bdfe99: StringName = &"text_entry_password"






static func _o03ef962a(scene: OnScreenKeyboard) -> void :
	keyboard = scene










static func request(field: Control, title: String = "ENTER_TEXT", password: bool = false) -> void :
	if not is_instance_valid(field):
		return

	if not InputDeviceManager._ode4fd6e0():
		field.grab_focus()
		return


	field.set_meta(_of55992c0, title)
	field.set_meta(_o93bdfe99, password)









static func _o759175ee(field: Control, title: String = "ENTER_TEXT") -> void :

	if Platform._o8fc0f70e and not InputDeviceManager._ode4fd6e0():
		return

	request(field, title)




static func open(field: Control) -> void :
	if not is_instance_valid(field) or not InputDeviceManager._ode4fd6e0():
		return

	var title: String = field.get_meta(_of55992c0, "ENTER_TEXT")
	var password: bool = field.get_meta(_o93bdfe99, false)


	field.grab_focus()

	if _o557fae47(field):
		return



	if is_instance_valid(keyboard) and keyboard.is_inside_tree():
		keyboard._oabc4109e(field, title, password)








static func _o557fae47(field: Control) -> bool:
	if not Integration._o46571fb7 or Integration.steam == null:
		return false

	if not Integration.steam.has_method("showFloatingGamepadTextInput"):
		return false

	var rect: Rect2 = field.get_global_rect()

	return Integration.steam.showFloatingGamepadTextInput(
		_ofdd84812, 
		int(rect.position.x), 
		int(rect.position.y), 
		int(rect.size.x), 
		int(rect.size.y)
	)
