class_name ListStaticRemoveElement

extends ListStaticElement












@onready var remove_button: TextureButton = $"Row/Remove"






signal removed(key: Variant)






func _ready() -> void :
	super._ready()

	remove_button.pressed.connect(handle_remove_pressed)




func _o48463788(_0: bool) -> void :
	remove_button.visible = _0



func handle_remove_pressed() -> void :
	removed.emit(key)
