extends Node2D














var _o79408704: AudioStream = preload("res://audio/sounds_ogg/ui/hover.ogg")


var _ob53120cd: AudioStream = preload("res://audio/sounds_ogg/ui/hover_soft.ogg")


var _o16b90ecd: AudioStream = preload("res://audio/sounds_ogg/ui/press.ogg")


var button_player: AudioStreamPlayer


var _o24da9789: float = 0






const _o66520496: int = 50






@warning_ignore("unused_signal")
signal audio_volume_changed(type: Modules.AudioType, volume: float)



@warning_ignore("unused_signal")
signal play_sfx_requested(key: String, position: Vector2)






func _ready() -> void :

	button_player = AudioStreamPlayer.new()
	button_player.bus = "UI"
	button_player.volume_db = -15
	add_child(button_player)


	audio_volume_changed.connect(_o07db0d4c)


	get_tree().node_added.connect(_o39c1a244)





func _o39c1a244(_0: Node) -> void :
	if not _0 is BaseButton: return




	if _0.has_method("is_slot_element"):
		var _1: Callable = _o76c00514.bind(_0)

		if not _0.mouse_entered.is_connected(_1):
			_0.mouse_entered.connect(_1)

		return


	if _ob5626b5e(_0):
		if not _0.mouse_entered.is_connected(_o97386db8):
			_0.mouse_entered.connect(_o97386db8)

		return


	if not _0.mouse_entered.is_connected(_o91ec1cb4):
		_0.mouse_entered.connect(_o91ec1cb4)
	if not _0.pressed.is_connected(_o1b432231):
		_0.pressed.connect(_o1b432231)




func _ob5626b5e(_2: Node) -> bool:
	var _3: Node = _2.get_parent()

	var _4: Node = _3.get_parent() if _3 else null


	if _4 and _4.has_method("is_sidebar"):
		return _2.name != "Retract"


	if _3 and _3.name == "Equipments":
		return true


	if _3 and _3.name == "Belt Slots":
		return true

	return false


func _o91ec1cb4() -> void :
	var _5: float = Time.get_ticks_msec()
	if _5 - _o24da9789 < _o66520496: return

	_o24da9789 = _5
	button_player.stream = _o79408704
	button_player.play(0)


func _o76c00514(_6: Control) -> void :
	if _6.is_empty(): return

	_o97386db8()


func _o97386db8() -> void :
	var _7: float = Time.get_ticks_msec()
	if _7 - _o24da9789 < _o66520496: return

	_o24da9789 = _7
	button_player.stream = _ob53120cd
	button_player.play(0)


func _o1b432231() -> void :
	button_player.stream = _o16b90ecd
	button_player.play(0)


func _o07db0d4c(_8: Modules.AudioType, _9: float) -> void :
	if _8 == Modules.AudioType.SFX:
		button_player.volume_db = -15 + _9
