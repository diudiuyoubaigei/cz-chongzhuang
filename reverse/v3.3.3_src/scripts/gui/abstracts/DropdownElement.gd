class_name DropdownElement

extends OptionButton













@export var opaque_list: bool = false



static var open_list: PopupMenu = null




static var last_closed_frame: Vector2i = Vector2i(-1, -1)






const _o41f182a0: StyleBox = preload("res://styles/list/list_item.tres")


const _o7ec7104e: StyleBox = preload("res://styles/popup_entry_hover.tres")






func _ready() -> void :


	get_popup().canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	get_popup().about_to_popup.connect(_o58dd1e83)
	get_popup().popup_hide.connect(_o803b878e)

	if opaque_list:
		get_popup().add_theme_stylebox_override("panel", _o41f182a0)
		get_popup().add_theme_stylebox_override("hover", _o7ec7104e)


func _o58dd1e83() -> void :
	open_list = get_popup()


func _o803b878e() -> void :
	last_closed_frame = Utils._o0839447c()



static func _ob6e169ca() -> bool:
	return (is_instance_valid(open_list) and open_list.visible) or Utils._o81461437(last_closed_frame)
