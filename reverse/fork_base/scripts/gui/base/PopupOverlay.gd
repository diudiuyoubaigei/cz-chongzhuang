class_name PopupOverlay

extends Menu




























@export var dim_rect_path: NodePath = ^"Dim"


@export var panel_path: NodePath = ^"Panel"



@export var dim_color: Color = Color(0, 0, 0, 0.5)


var dim_rect: ColorRect


var panel: Control






signal popup_opened()


signal popup_closed()







func _ready() -> void :

	darken_background = false

	if not dim_rect_path.is_empty():
		dim_rect = get_node_or_null(dim_rect_path) as ColorRect

	if not panel_path.is_empty():
		panel = get_node_or_null(panel_path) as Control

	if dim_rect:
		dim_rect.color = dim_color

	hide()




func open() -> void :
	dim_behind(true)
	super.open()
	popup_opened.emit()


func close(_0 = null) -> void :
	dim_behind(false)
	super.close()
	popup_closed.emit()




func dim_behind(_1: bool) -> void :
	if not dim_rect:
		return

	dim_rect.color = dim_color
	dim_rect.visible = _1





func _o13062d8d() -> bool:
	return visible
