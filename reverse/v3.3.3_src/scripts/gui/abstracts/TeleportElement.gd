class_name TeleportElement

extends Button








@onready var name_label: Label = $"Name"






var index: int = -1


var authored_height: float = 0.0






func _ready() -> void :
	authored_height = custom_minimum_size.y

	name_label.minimum_size_changed.connect(_oaa114917)
	resized.connect(_oaa114917)


func _o7bf6b2bd(_0: String) -> void :
	name_label.text = _0



func _oaa114917() -> void :
	var _1: float = maxf(name_label.anchor_bottom - name_label.anchor_top, 0.1)

	custom_minimum_size.y = maxf(authored_height, ceilf(name_label.get_minimum_size().y / _1))
