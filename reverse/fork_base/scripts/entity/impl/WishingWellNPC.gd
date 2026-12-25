class_name WishingWellNPC

extends NPC










var state: State = State.IDLE


var _o334dbbcb: Vector2 = Vector2.ZERO


var _ocf3b5dc5: bool = false







enum State{IDLE, OPENING, ACTIVE, CLOSING}


const _ofbb21ba4: float = 96.0


const _obce1ebaf: float = 3.5


const _o727902c4: float = 0.1


const INTERFACE_KEY: String = "wishing_well"



const _of96f2cb3: int = 0






func _ready() -> void :
	artwork_row = _of96f2cb3

	super._ready()


func _o5344236c() -> bool:
	return false


func _o66642375(_0: Modules.Actions) -> void :
	match _0:
		Modules.Actions.Activate:
			if state != State.IDLE:
				return

			activate()


func handle_animation_finished(_1: String) -> void :
	match _1:
		"open":
			state = State.ACTIVE

			animation.play("active_idle")

			open_interface()

		"close":
			state = State.IDLE

			animation.play("idle")


func activate() -> void :
	state = State.OPENING

	var _2: Camera2D = get_viewport().get_camera_2d()

	if not _2:
		return

	_o334dbbcb = _o139266ae(_2)
	_ocf3b5dc5 = true
	animation.play("open")


func _o139266ae(_3: Camera2D) -> Vector2:
	var _4: float = get_viewport_rect().size.y / (2.0 * _3.zoom.y)
	var _5: float = _ofbb21ba4 / _3.zoom.y
	var _6: float = global_position.y + _4 - _5 - _3.global_position.y

	return Vector2(0, _6)


func deactivate() -> void :
	if state != State.ACTIVE:
		return

	state = State.CLOSING

	animation.play("close")

	_o334dbbcb = Vector2.ZERO
	_ocf3b5dc5 = true


func open_interface() -> void :
	var _7: Game = get_parent().get_parent() as Game

	if not _7 or not _7.interface._o1083f69a(INTERFACE_KEY):
		return

	Network.send(Packets.WishingWell, Opcodes.WishingWell.Open)

	var _8: Control = _7.interface.interfaces[INTERFACE_KEY]

	if not _8.visibility_changed.is_connected(_o1c8f65f5):
		_8.visibility_changed.connect(_o1c8f65f5.bind(_8))


func _o1c8f65f5(_9: Control) -> void :
	if _9.visible:
		return

	if _9.visibility_changed.is_connected(_o1c8f65f5):
		_9.visibility_changed.disconnect(_o1c8f65f5)

	deactivate()


func _process(_10: float) -> void :
	if not _ocf3b5dc5:
		return

	var _11: Camera2D = get_viewport().get_camera_2d()

	if not _11:
		return

	_11.offset = _11.offset.lerp(_o334dbbcb, _obce1ebaf * _10)

	if _11.offset.distance_to(_o334dbbcb) < _o727902c4:
		_11.offset = _o334dbbcb
		_ocf3b5dc5 = false
