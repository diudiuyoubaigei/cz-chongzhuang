class_name CatalogSection

extends VBoxContainer








@export var caption: Label


@export var grid: GridContainer


@export var list: VBoxContainer





func _o3b6bae43(_0: String, _1: String = "") -> void :
	caption.text = _0


	if not _1.is_empty():
		caption.add_theme_color_override("font_color", Color(_1))
