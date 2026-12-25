extends Control














@export var modify_gui: bool = false


@export var override_control: Control


var active: bool = Modules._o8fc0f70e


var lifted: bool = false
var _ob4a120de: int = 0



var default_position: Vector2 = Vector2.ZERO







const _oc4f0f68a: float = 4.0






func _ready() -> void :

	if not PlatformEmulation._ocb644c0a():
		active = false


	set_process(false)

	if not active:
		return

	focus_entered.connect(handle_focus_entered)
	focus_exited.connect(_oe5f7372d)


func handle_focus_entered() -> void :
	set_process(true)


func _oe5f7372d() -> void :
	set_process(false)

	handle_hiding()


func _o2b136e48() -> Control:
	if override_control:
		return override_control

	var scene: Node = get_tree().current_scene


	if modify_gui:
		var interface: Node = scene.get("interface") as Node if scene != null else null

		return interface.get("control") as Control if interface != null else null



	return scene as Control





func handle_showing(keyboard: int) -> void :
	var control: Control = _o2b136e48()

	if control == null:
		return

	if not lifted:
		default_position = control.position
		lifted = true


	control.position = default_position


	var zoom: float = control.get_global_transform_with_canvas().get_scale().y / maxf(control.scale.y, 0.001)

	control.position.y = default_position.y - get_lift(keyboard) / maxf(zoom, 0.001)
	_ob4a120de = keyboard








func get_lift(keyboard: int) -> float:
	var screen: Rect2 = get_viewport().get_visible_rect()
	var keyboard_top: float = _odc9ceb22(screen, float(DisplayServer.window_get_size().y), keyboard)
	var field: Rect2 = get_global_transform_with_canvas() * Rect2(Vector2.ZERO, size)
	var lift: float = field.end.y + _oc4f0f68a - keyboard_top

	return clampf(lift, 0.0, maxf(field.position.y - screen.position.y - _oc4f0f68a, 0.0))









static func _odc9ceb22(screen: Rect2, window: float, keyboard: int) -> float:
	var ratio: float = screen.size.y / window if window >= 1.0 else 1.0

	return screen.end.y - float(keyboard) * ratio


func handle_hiding() -> void :
	if not lifted:
		return

	var control: Control = _o2b136e48()

	if control != null:
		control.position = default_position


		var tracker: DraggableTracker = control.get_parent() as DraggableTracker

		if tracker != null and tracker.placed:
			tracker._o766beee9()

	lifted = false
	_ob4a120de = 0


func _process(_delta: float) -> void :
	var keyboard: int = PlatformEmulation._odf97ed24()

	if keyboard == 0:
		handle_hiding()
	elif keyboard != _ob4a120de:
		handle_showing(keyboard)
