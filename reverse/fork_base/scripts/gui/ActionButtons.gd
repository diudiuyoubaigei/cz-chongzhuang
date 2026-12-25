class_name ActionButtons

extends Control




















@onready var desktop: HBoxContainer = $"Desktop"
@onready var _o9c3cfddc: TextureButton = $"Desktop/Attack Last"
@onready var auto_retaliate_button: TextureButton = $"Desktop/Auto Retaliate"
@onready var mount_button: TextureButton = $"Desktop/Mount"
@onready var _o20911341: TextureButton = $"Desktop/Fishing"




@onready var styles: HBoxContainer = $"Styles"


@onready var touch: Control = $"Touch"



@onready var _o963235c3: Control = _o689c2a5a()



@onready var _oe0f8be0d: TouchGate = _o665ac918()
@onready var _oe9fb1fbf: TouchScreenButton = $"Touch/Attack Last Touch"
@onready var _oe8ee47c1: TouchScreenButton = $"Touch/Auto Retaliate Touch"
@onready var _of3d5c8ff: TouchScreenButton = $"Touch/Mount Touch"
@onready var _oc28b4908: TouchScreenButton = $"Touch/Cycle Touch"
@onready var interact_touch: TouchScreenButton = $"Touch/Interact Touch"


@onready var astern_touch: TouchScreenButton = $"Touch/Astern Touch"








var _ode54c997: Texture2D = preload("res://resources/action_buttons/auto_retaliate_enabled.tres")
var _oe6abcb3a: Texture2D = preload("res://resources/action_buttons/auto_retaliate_enabled_hover.tres")
var _odc67435e: Texture2D = preload("res://resources/action_buttons/auto_retaliate_enabled_pressed.tres")
var _o0064e4db: Texture2D = preload("res://resources/action_buttons/auto_retaliate_disabled.tres")
var _odda2dfee: Texture2D = preload("res://resources/action_buttons/auto_retaliate_disabled_hover.tres")
var _o50430312: Texture2D = preload("res://resources/action_buttons/auto_retaliate_disabled_pressed.tres")
var _o2c562aea: Texture2D = preload("res://resources/action_buttons/mount_equip.tres")
var mount_equip_hover: Texture2D = preload("res://resources/action_buttons/mount_equip_hover.tres")
var mount_equip_pressed: Texture2D = preload("res://resources/action_buttons/mount_equip_pressed.tres")
var _o90a7c093: Texture2D = preload("res://resources/action_buttons/mount_unequip.tres")
var mount_unequip_hover: Texture2D = preload("res://resources/action_buttons/mount_unequip_hover.tres")
var mount_unequip_pressed: Texture2D = preload("res://resources/action_buttons/mount_unequip_pressed.tres")


var _oc5ed600e: Texture2D = preload("res://resources/action_buttons/interact.tres")
var _o3c27611b: Texture2D = preload("res://resources/action_buttons/interact_pressed.tres")
var _odf25ec44: Texture2D = preload("res://resources/action_buttons/attack.tres")
var _odf0a82f9: Texture2D = preload("res://resources/action_buttons/attack_pressed.tres")
var _o0a8f62ce: Texture2D = preload("res://resources/action_buttons/fishing.tres")
var _oad0a7ddb: Texture2D = preload("res://resources/action_buttons/fishing_pressed.tres")


var _o124bf82c: Texture2D = preload("res://resources/action_buttons/drive.tres")
var _o83e6cb51: Texture2D = preload("res://resources/action_buttons/drive_pressed.tres")
var _o237a61be: Texture2D = preload("res://resources/action_buttons/reverse.tres")
var _o93913aeb: Texture2D = preload("res://resources/action_buttons/reverse_pressed.tres")


var style_element: PackedScene = preload("res://resources/style_element.tscn")




var auto_retaliate: bool = true


var mount_equipped: bool = false



var interact_attackable: bool = false


var fishing_available: bool = false


var fishing_engaged: bool = false


var _o10a93469: bool = false


var _o5c1df543: bool = false




var _o6f0f0c18: bool = false


var _o876ad94c: int = _o49e6bef6


var _o05370a70: int = 0



var input_blocked: bool = false



var press_claimed: bool = false


var refused_buttons: Array[TouchScreenButton] = []


var touch_actions: Dictionary[TouchScreenButton, Callable] = {}







const _oa6081373: float = 0.45



const _o49e6bef6: int = 0
const _oedea90b6: int = 1
const FACE_ATTACK: int = 2


const _od864386d: Array[String] = ["boat:fish", "fishing"]


const _o60aa2892: String = "lessons:FISH_TAP_WATER"


const _o8b6ef471: float = 2.0








signal interact_pressed


signal cycle_pressed


signal fishing_pressed


signal astern_pressed






func _ready() -> void :


	InputDeviceManager.device_changed.connect(_o30c05478)
	_o30c05478(InputDeviceManager.device)




	for target in _od864386d:
		LessonTargets.register(target, _o20911341)
		LessonTargets.register(target + LessonRunner._o0d6c9b87, _o963235c3)


	LessonTargets.register(FishingCast._o91a6e50a + LessonRunner._o0d6c9b87, _o963235c3)


	LessonTargets._o7ff80223(desktop)
	LessonTargets._o7ff80223(_o963235c3)



	_o7679cb4e()




	_o37796f4e(null)

	_o8fe7b3e1()
	_o39872013()


	visible = Modules.GameSettings.show_action_buttons










func _o034f8609(point: Vector2) -> TouchScreenButton:
	for button in _od1d9dd48():
		if not button.is_visible_in_tree() or button.is_pressed():
			continue

		var local: Vector2 = button.get_global_transform_with_canvas().affine_inverse() * point

		if Rect2(Vector2.ZERO, button.texture_normal.get_size()).has_point(local):
			return button

	return null


func _od1d9dd48() -> Array[TouchScreenButton]:
	var buttons: Array[TouchScreenButton] = []

	for child in touch.get_children():

		if child is TouchScreenButton:
			buttons.append(child)

	return buttons









func _o783aa5fc(span: Vector2) -> float:
	var leftmost: float = size.x

	if _od8273a58():
		for button in _od1d9dd48():
			var drawn: Vector2 = button.texture_normal.get_size() * button.scale
			var top: float = touch.position.y + button.position.y - size.y

			if top + drawn.y > span.x and top < span.y:
				leftmost = minf(leftmost, touch.position.x + button.position.x)
	else:
		for button in desktop.get_children():
			var top: float = desktop.position.y + button.position.y - size.y

			if top + button.size.y > span.x and top < span.y:
				leftmost = minf(leftmost, desktop.position.x + button.position.x)

	return size.x - leftmost






func _od8273a58() -> bool:
	return Modules._o8fc0f70e


func _o30c05478(_device: int) -> void :
	refresh_variant()





func refresh_variant() -> void :
	var touch_variant: bool = _od8273a58()


	desktop.visible = not touch_variant and not InputDeviceManager._ode4fd6e0() and not _o3007c17f()


	touch.visible = touch_variant and not input_blocked and not _o3007c17f()

	_oae9e9573()


func _o3007c17f() -> bool:
	return Modules.GameSettings.hud_layout.get("action_buttons", {}).get("hidden", false)





func _o689c2a5a() -> Control:
	var bounds: Control = Control.new()

	bounds.name = "Bounds"
	bounds.mouse_filter = Control.MOUSE_FILTER_IGNORE

	touch.add_child(bounds)

	return bounds




func _o665ac918() -> TouchGate:
	var gate: TouchGate = TouchGate.new()

	gate.name = "Gate"
	gate.cluster = self

	touch.add_child(gate)

	return gate


func _o8fe7b3e1() -> void :
	touch_actions = {
		_oe8ee47c1: handle_auto_retaliate_pressed, 
		_of3d5c8ff: handle_mount_pressed, 
		_oe9fb1fbf: handle_attack_last_pressed, 
		_oc28b4908: handle_cycle_pressed, 
		interact_touch: handle_interact_pressed, 
		astern_touch: handle_astern_pressed, 
	}

	for button in touch_actions:
		button.pressed.connect(_o441952ad.bind(button))
		button.released.connect(_o448c8e76.bind(button))




func _off2286e5(event: InputEvent) -> void :
	var landing: InputEventScreenTouch = event as InputEventScreenTouch


	if landing == null or not landing.pressed:
		return


	press_claimed = _o034f8609(landing.position) != null and _oaab638d5(landing.position)









func _oaab638d5(point: Vector2) -> bool:
	var node: Node = self


	while node.get_parent() is CanvasItem:
		var parent: Node = node.get_parent()

		for index in range(parent.get_child_count() - 1, node.get_index(), -1):
			var sibling: Node = parent.get_child(index)
			var picked: Control = ControlPicker._o3838e93d(sibling, point)


			if picked != null:
				return ControlPicker._ob4edb5ef(picked, sibling)

		node = parent

	return false





func _o39872013() -> void :
	if _o963235c3 == null:
		return

	var top_left: Vector2 = Vector2.INF
	var bottom_right: Vector2 = - Vector2.INF

	for drawn in _od1d9dd48():

		if not drawn.visible:
			continue

		top_left = top_left.min(drawn.position)
		bottom_right = bottom_right.max(drawn.position + drawn.texture_normal.get_size() * drawn.scale)


	if top_left == Vector2.INF:
		return

	_o963235c3.position = top_left
	_o963235c3.size = bottom_right - top_left






func _o7679cb4e() -> void :
	var is_free: bool = Modules.GameSettings.movement_mode == Modules.MovementMode.Free


	_o9c3cfddc.visible = not is_free
	auto_retaliate_button.visible = not is_free

	_oe9fb1fbf.visible = not is_free
	_oe8ee47c1.visible = not is_free

	_o39872013()









func _o37796f4e(node: Node) -> void :
	interact_attackable = node is Entity and (node.is_mob() or (node.is_player() and Modules.PVP))
	_o6f0f0c18 = node != null

	_oe9d088dc()










func _oe9d088dc() -> void :
	var face: int = _o49e6bef6

	if interact_attackable:
		face = FACE_ATTACK
	elif fishing_engaged:
		face = _oedea90b6
	elif _o6f0f0c18:
		face = _o49e6bef6
	elif fishing_available:
		face = _oedea90b6



	var helming: bool = StateHub.vehicle._o77d30a25(Modules.INSTANCE)



	interact_touch.modulate.a = 1.0 if _o6f0f0c18 or fishing_available or helming else _oa6081373

	if face == _o876ad94c:
		return

	_o876ad94c = face

	_oae9e9573()

	match face:
		FACE_ATTACK:
			interact_touch.texture_normal = _odf25ec44
			interact_touch.texture_pressed = _odf0a82f9
		_oedea90b6:
			interact_touch.texture_normal = _o0a8f62ce
			interact_touch.texture_pressed = _oad0a7ddb
		_:
			interact_touch.texture_normal = _oc5ed600e
			interact_touch.texture_pressed = _o3c27611b





func _oae9e9573() -> void :
	var casts: bool = _oa0d4f61e()

	for target in _od864386d:
		var touch_target: String = target + LessonRunner._o0d6c9b87

		LessonTargets._o5c9c3ca2(target, FishingCast._ofae2f71b if not desktop.visible else target)
		LessonTargets._o5c9c3ca2(touch_target, touch_target if casts else FishingCast._ofae2f71b, "" if casts else _o60aa2892)

	var reel: String = FishingCast._o91a6e50a + LessonRunner._o0d6c9b87

	LessonTargets._o5c9c3ca2(reel, reel if casts else FishingCast._o91a6e50a)





func _o87d1b70b(available: bool, engaged: bool = false) -> void :
	if fishing_available == available and fishing_engaged == engaged:
		return

	fishing_available = available
	fishing_engaged = engaged

	_o20911341.visible = available and not _od8273a58()

	_oe9d088dc()








func _o6c1f298a(available: bool, engaged: bool) -> void :
	if _o10a93469 == available and _o5c1df543 == engaged:
		return


	if _o10a93469 != available:
		astern_touch.visible = available

		_o39872013()

	_o10a93469 = available
	_o5c1df543 = engaged


	astern_touch.texture_normal = _o237a61be if engaged else _o124bf82c
	astern_touch.texture_pressed = _o93913aeb if engaged else _o83e6cb51



func _oa0d4f61e() -> bool:
	return _o876ad94c == _oedea90b6





func _oe9b84cb3() -> bool:
	if _od8273a58():
		return interact_touch.is_pressed() and not refused_buttons.has(interact_touch) and _o876ad94c == _oedea90b6

	return _o20911341.button_pressed















func _o05d0466e(blocked: bool) -> void :
	input_blocked = blocked

	_o9c3cfddc.disabled = blocked
	auto_retaliate_button.disabled = blocked
	mount_button.disabled = blocked
	_o20911341.disabled = blocked




	refresh_variant()


func handle_attack_last_pressed() -> void :


	if input_blocked:
		return



	if Modules.GameSettings.movement_mode == Modules.MovementMode.Free:
		return

	if Time.get_ticks_msec() - _o05370a70 < 300:
		return

	_o05370a70 = Time.get_ticks_msec()

	Network.send(Packets.Combat, Opcodes.Combat.AttackLast)


func handle_auto_retaliate_pressed() -> void :


	if input_blocked:
		return







	Network.send(Packets.Settings, Opcodes.Settings.AutoRetaliate, {"state_boolean" = not auto_retaliate})


func handle_mount_pressed() -> void :
	if input_blocked:
		return

	Network.send(Packets.Equipment, Opcodes.Equipment.Mount)


func _od48491fd(state: bool) -> void :
	auto_retaliate = state
	_oabbbc87c()


func _oabbbc87c() -> void :
	if auto_retaliate:
		auto_retaliate_button.texture_normal = _ode54c997
		auto_retaliate_button.texture_hover = _oe6abcb3a
		auto_retaliate_button.texture_pressed = _odc67435e
		_oe8ee47c1.texture_normal = _ode54c997
		_oe8ee47c1.texture_pressed = _odc67435e
	else:
		auto_retaliate_button.texture_normal = _o0064e4db
		auto_retaliate_button.texture_hover = _odda2dfee
		auto_retaliate_button.texture_pressed = _o50430312
		_oe8ee47c1.texture_normal = _o0064e4db
		_oe8ee47c1.texture_pressed = _o50430312


func _o365b98ee(equipped: bool) -> void :
	mount_equipped = equipped

	if mount_equipped:
		mount_button.texture_normal = _o90a7c093
		mount_button.texture_hover = mount_unequip_hover
		mount_button.texture_pressed = mount_unequip_pressed
		_of3d5c8ff.texture_normal = _o90a7c093
		_of3d5c8ff.texture_pressed = mount_unequip_pressed
	else:
		mount_button.texture_normal = _o2c562aea
		mount_button.texture_hover = mount_equip_hover
		mount_button.texture_pressed = mount_equip_pressed
		_of3d5c8ff.texture_normal = _o2c562aea
		_of3d5c8ff.texture_pressed = mount_equip_pressed


func handle_cycle_pressed() -> void :
	cycle_pressed.emit()




func handle_interact_pressed() -> void :

	if _oa0d4f61e():
		fishing_pressed.emit()

		return

	interact_pressed.emit()


func handle_astern_pressed() -> void :

	if input_blocked:
		return

	astern_pressed.emit()




func _o441952ad(button: TouchScreenButton) -> void :

	if press_claimed:
		refused_buttons.append(button)

		return

	touch_actions[button].call()




func _o448c8e76(button: TouchScreenButton) -> void :
	refused_buttons.erase(button)



func handle_fishing_pressed() -> void :
	if input_blocked:
		return

	fishing_pressed.emit()








func _o7114e30b(equipment_data: Array[Dictionary]) -> void :
	var weapon: Dictionary = {}

	for slot in equipment_data:
		if slot.type == Modules.Equipment.Weapon:
			weapon = slot
			break

	if weapon.is_empty():
		return

	for child in styles.get_children():
		styles.remove_child(child)
		child.queue_free()

	for style in weapon.attack_styles:
		var element: StyleElement = style_element.instantiate() as StyleElement

		styles.add_child(element)
		element.update(style)


		element.disabled = weapon.attack_style == style

		element.pressed.connect(_o1169b013.bind(style))




func _oa5a863da(new_style: int) -> void :
	for child in styles.get_children():
		child.disabled = child.style == new_style




func _o1169b013(style: int) -> void :
	if input_blocked:
		return

	Network.send(Packets.Equipment, Opcodes.Equipment.Style, {"style_byte" = style})










func _ob84980bc(bar: Control, screen: Rect2) -> void :
	styles.reset_size()

	var drawn: Rect2 = _od662ac58(bar)
	var row: Vector2 = styles.size * styles.get_global_transform().get_scale()
	var corner: Vector2 = Vector2(drawn.position.x, drawn.end.y + _o8b6ef471)


	if corner.y + row.y > screen.end.y:
		corner.y = drawn.position.y - _o8b6ef471 - row.y

	styles.global_position = corner.clamp(screen.position, screen.end - row)








static func _od662ac58(bar: Control) -> Rect2:
	var drawn: Rect2 = Rect2()
	var found: bool = false

	for child in bar.get_children():
		var button: Control = child as Control



		if button == null or not button.visible:
			continue

		drawn = button.get_global_rect() if not found else drawn.merge(button.get_global_rect())
		found = true


	if not found:
		return bar.get_global_rect()

	return drawn


func _o39128401(state: bool) -> void :
	visible = state











func _input(event: InputEvent) -> void :
	var click: InputEventMouseButton = event as InputEventMouseButton

	if click == null or not click.pressed or click.button_index != MOUSE_BUTTON_LEFT:
		return

	var button: TouchScreenButton = _o034f8609(click.position)

	if button == null:
		return


	if _oaab638d5(click.position):
		return








	if click.device != InputEvent.DEVICE_ID_EMULATION:
		press_claimed = false

		button.pressed.emit()

	get_viewport().set_input_as_handled()









class TouchGate:
	extends Node


	var cluster: ActionButtons


	func _input(event: InputEvent) -> void :
		cluster._off2286e5(event)
