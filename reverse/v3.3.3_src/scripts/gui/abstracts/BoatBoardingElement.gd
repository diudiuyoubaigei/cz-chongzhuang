class_name BoatBoardingElement

extends PanelContainer















@onready var name_label: Label = $"Container/Info/Name"


@onready var owner_label: Label = $"Container/Info/Owner"


@onready var _oe73e1682: Label = $"Container/Crew"


@onready var board_button: Button = $"Container/Board"






var instance: String = ""







const _of2da25f4: Color = Color(0.9, 0.45, 0.35, 1)


const _o86cff617: Color = Color(1, 1, 1, 1)






signal board_requested(instance: String)





func _ready() -> void :
	board_button.pressed.connect(_oc5e3317a)




func populate(_0: Dictionary) -> void :
	instance = str(_0.instance)

	var _1: int = int(_0.crew)
	var _2: int = int(_0.capacity)
	var _3: bool = _1 >= _2


	var _4: Dictionary = Utils._o320bc0f7(_0.tier)

	name_label.text = tr(_4.get("name", _0.tier))
	owner_label.text = str(_0.owner)
	_oe73e1682.text = tr("BOAT_BOARDING_CREW") % [_1, _2]
	_oe73e1682.add_theme_color_override("font_color", _of2da25f4 if _3 else _o86cff617)



	board_button.text = "BOAT_BOARDING_FULL" if _3 else "BOAT_BOARDING_BOARD"
	board_button.disabled = _3


func _oc5e3317a() -> void :
	board_requested.emit(instance)
