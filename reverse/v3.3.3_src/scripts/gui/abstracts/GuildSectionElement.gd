class_name GuildSectionElement

extends PanelContainer















@onready var label: Label = $"Container/Label"


@onready var move_up: TextureButton = $"Container/Move Up"
@onready var _o4a72d110: TextureButton = $"Container/Move Down"


@onready var checkmark: Checkmark = $"Container/Checkmark"






var section: int = 0






signal moved(section: int, offset: int)


signal toggled(section: int, enabled: bool)






func _ready() -> void :
	move_up.pressed.connect(_o34f72508.bind(-1))
	_o4a72d110.pressed.connect(_o34f72508.bind(1))

	checkmark.pressed.connect(handle_toggled)













func update(_0: int, _1: String, _2: bool, _3: bool, _4: bool, _5: bool, 
		_6: bool) -> void :
	section = _0

	label.text = _1

	move_up.disabled = not _3 or _5
	_o4a72d110.disabled = not _3 or _6

	checkmark.set_pressed_no_signal(_2)


	checkmark.refresh_texture()



	checkmark.disabled = not _3 or (_2 and _4)






func _o2b75f2ec(_7: int) -> void :
	var _8: TextureButton = move_up if _7 < 0 else _o4a72d110

	if _8.disabled:
		_8 = _o4a72d110 if _7 < 0 else move_up

	if not _8.disabled:
		_8.grab_focus()




func _o34f72508(_9: int) -> void :
	moved.emit(section, _9)


func handle_toggled() -> void :
	toggled.emit(section, checkmark.button_pressed)
