class_name DivinityElement

extends TextureButton









@onready var tooltip: TextureButton = $"Tooltip"






var key: String = ""


var description: String = ""


var level: int = 1


var is_quick_divinity: bool = false


var hold_timer: Timer = Timer.new()


var hold_fired: bool = false






const _oe2e58488: float = 0.5


const _o818266d4: float = 0.75






signal quick_divinity_requested(element: DivinityElement)






func _ready() -> void :
	add_child(hold_timer)
	hold_timer.one_shot = true
	hold_timer.timeout.connect(_o1e4c49e0)


func _o1e4c49e0() -> void :
	hold_fired = true

	quick_divinity_requested.emit(self)


func _o258d2f20() -> bool:
	var fired: bool = hold_fired

	hold_fired = false

	return fired


func update(info: Dictionary) -> void :
	if "key" in info:
		key = info.key

	if "description" in info:
		description = info.description

	if "name" in info:
		name = info.name

	if "level" in info:
		level = info.level

	var type: Modules.Effects = Utils._o71fb74ae(key)

	if type in Resources._ocd899892:
		texture_normal = Resources._ocd899892[type].normal
		texture_hover = Resources._ocd899892[type].hover
		texture_pressed = Resources._ocd899892[type].pressed
		texture_disabled = Resources._ocd899892[type].disabled

	tooltip.set_text(get_text())


func get_text() -> String:
	return "[center]" + name + "\n" + (tr("abilities:TOOLTIP_LEVEL") % level) + "\n" + description + "\n[/center]"


func _o9f0e3d07(status: bool) -> void :
	is_quick_divinity = status
	self_modulate = Color(1.0, 1.0, 1.0, 1.0)



func _gui_input(event: InputEvent) -> void :



	if has_focus() and event.is_action_pressed("ui_context"):
		quick_divinity_requested.emit(self)
		accept_event()

		return

	if event is InputEventMouseButton:

		if event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
			quick_divinity_requested.emit(self)
			return


		if Finger._o7ee905de(event) and event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				hold_fired = false
				hold_timer.start(_oe2e58488)
			else:
				hold_timer.stop()


func _get_drag_data(_at_position: Vector2) -> Variant:
	if Finger._o11ffa47b() and not hold_timer.is_stopped():
		return null

	if button_pressed:
		pressed.emit()

	var control: Control = Control.new()

	control.modulate.a = _o818266d4

	control.add_child(duplicate(0))
	set_drag_preview(control)

	tooltip.close()

	return {
		from = key, 
		from_container = Modules.ContainerType.Divinity
	}
