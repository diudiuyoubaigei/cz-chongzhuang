class_name PrototypeWorld

extends Node2D


























@onready var map: Map = $"Map"


@onready var player: Player = $"Entities/Player"


@onready var status: Label = $"HUD/Status"






var show_status: bool = true



var spawned: bool = false








const _odf4bc5ce: String = "prototype-player"



const _o1b8ac983: Dictionary = {
	KEY_1: Modules.Equipment.Helmet, 
	KEY_2: Modules.Equipment.Chestplate, 
	KEY_3: Modules.Equipment.Legplates
}


const _o01eb31e1: int = 12



const _o5e442086: int = 600






func _ready() -> void :

	Modules.INSTANCE = _odf4bc5ce
	player.instance = _odf4bc5ce




	player.light.hide()

	map._oe772ecb8 = player
	player.region_changed.connect(map._oc9fb0d76)



	player._o6271739c(Modules.MovementMode.Free, map, true)


	if not map._o4d0eeb1d:
		await map.cache_loaded

	_o006428b7()


func _o006428b7() -> void :
	var _0: int = _oc7891d0c()

	if _0 < 0:
		status.text = "No cached regions in %s. Play the game once to populate it." % Storage._o2c674de5("map.kd")
		return



	map._oc9fb0d76(_0)


	var _1: int = 0

	while not map._o6bc34744() and _1 < _o5e442086:
		await get_tree().process_frame
		_1 += 1

	var _2: Vector2i = _oef634efc(MapParser._o3bae5b39(_0).get_center())

	player.grid_position = _2
	player.old_grid_position = _2
	player.position = MapParser._od3833b97(_2)


	player.region = _0

	spawned = true





func _oc7891d0c() -> int:
	var _3: int = -1
	var _4: int = -1

	for _5 in map._o0abb2599:
		var _6: int = int(map._o0abb2599[_5].get("s", 0))

		if _6 > _4:
			_3 = _5
			_4 = _6

	return _3






func _oef634efc(_7: Vector2i) -> Vector2i:
	for _8 in range(_o01eb31e1 + 1):
		for _9 in range(_7.y - _8, _7.y + _8 + 1):
			for _10 in range(_7.x - _8, _7.x + _8 + 1):

				if _8 > 0 and absi(_10 - _7.x) != _8 and absi(_9 - _7.y) != _8:
					continue

				var _11: Vector2i = Vector2i(_10, _9)

				if not map._o79947f6d(_11) and not map.is_colliding(_11):
					return _11

	return _7


func update_status() -> void :
	var _12: PrototypeAnimation = player.animation as PrototypeAnimation
	var _13: String = Orientation.Points.keys()[_12.orientation]

	status.text = "\n".join([
		"body       %s" % ("male" if _12.body == 0 else "female"), 
		"armour     %s" % _oc06abbc4(_12), 
		"facing     %s%s" % [_13, "  (mirrored)" if _12._oe668c1b0 else ""], 
		"clip       %s" % _12.animation.current_animation, 
		"frame      %d" % _12.base_sprite.frame, 
		"grid       %s   region %d" % [player.grid_position, player.region], 
		"", 
		"WASD move   TAB body   1-3 armour   0 strip   F hide"
	])





func _oc06abbc4(_14: PrototypeAnimation) -> String:
	var _15: Array = []

	for _16 in _o1b8ac983.values():
		var _17: String = _14._oc528bb9b(_16)

		if not _17.is_empty():
			_15.append("%s=%s" % [Modules._o128a04ca[_16].to_lower(), _17])

	return "none" if _15.is_empty() else " ".join(_15)



func _physics_process(_18: float) -> void :
	player.movement_controller.set_movement_vector(player._oadbe42d0())

	if show_status and spawned:
		update_status()


func _unhandled_input(_19: InputEvent) -> void :
	if not _19 is InputEventKey or not _19.is_pressed() or _19.is_echo():
		return



	var _20: InputEventKey = _19
	var _21: PrototypeAnimation = player.animation as PrototypeAnimation

	if _20.keycode in _o1b8ac983:
		return _21._o238103b9(_o1b8ac983[_20.keycode])

	match _20.keycode:
		KEY_0:
			_21._o6c8a978c()
		KEY_TAB:
			_21._o1d22a0eb()
		KEY_F:
			show_status = not show_status
			status.visible = show_status
