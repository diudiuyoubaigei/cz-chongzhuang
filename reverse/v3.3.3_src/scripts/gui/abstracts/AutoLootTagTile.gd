class_name AutoLootTagTile

extends Button









@onready var row: HBoxContainer = $"Row"


@onready var icon_rect: TextureRect = $"Row/Icon"



@onready var name_label: Label = $"Row/Name"






var key: String = ""


var floor_height: float = 0.0






const _o98efa75d: Color = Color(1, 1, 0, 1)


const _o140bb262: Color = Color(1, 1, 1, 1)






signal picked(key: String, chosen: bool)






func _ready() -> void :
	floor_height = custom_minimum_size.y

	toggled.connect(handle_toggled)


	name_label.resized.connect(_o08bf6895)





func update(tag_key: String, icon_item: String) -> void :
	key = tag_key

	name_label.text = AutoLootText._od4f78355(tag_key)
	icon_rect.texture = Resources._of15086a3(tag_key, icon_item)

	_o08bf6895()




func _oca68af11(chosen: bool) -> void :
	set_pressed_no_signal(chosen)

	refresh_colour()



func refresh_colour() -> void :

	if button_pressed:
		name_label.add_theme_color_override("font_color", _o98efa75d)

		return

	name_label.add_theme_color_override("font_color", _o140bb262)


func _o08bf6895() -> void :

	if name_label.size.x <= 0.0:
		return

	custom_minimum_size.y = maxf(floor_height, name_label.get_minimum_size().y + row.offset_top - row.offset_bottom)




func handle_toggled(toggled_on: bool) -> void :
	refresh_colour()

	picked.emit(key, toggled_on)
