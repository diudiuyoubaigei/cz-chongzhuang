class_name UpdateInfoElement

extends Button








@onready var update_text_label: RichTextLabel = $"Container/UpdateText"


@onready var name_label: Label = $"Container/Elements/Name"


@onready var date_label: Label = $"Container/Elements/Date"






func _o5053a3d0(_0: Array) -> void :
	var _1 = ""

	for _2 in _0:
		_1 += _2 + "\n"

	update_text_label.text = _1


func _o46d57963(_3: String) -> void :
	name_label.text = _3


func _o0a1012af(_4: String) -> void :
	date_label.text = _4


func _ob4f1f875() -> void :
	update_text_label.show()


func handle_toggled(_5: bool) -> void :
	if _5:
		custom_minimum_size.y = 160
	else:
		custom_minimum_size.y = 40
