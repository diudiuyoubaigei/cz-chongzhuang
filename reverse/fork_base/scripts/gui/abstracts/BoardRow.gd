class_name BoardRow

extends Button












@onready var _o48687752: TextureRect = $"Elements/Icon"


@onready var name_label: Label = $"Elements/Name"






var key: String = ""


var _od9b3e060: String = ""








func populate(_0: Dictionary) -> void :
	key = _0.key
	_od9b3e060 = String(_0.name).to_lower()

	name_label.text = _0.name

	var _1: Texture2D = _0.get("icon", null)

	_o48687752.texture = _1
	_o48687752.visible = _1 != null
