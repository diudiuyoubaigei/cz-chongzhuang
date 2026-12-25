class_name ProfileBanner

extends PanelContainer










var plain_style: StyleBox



var cut: bool = false
var focus: Vector2 = Vector2.ZERO






func _ready() -> void :
	plain_style = get_theme_stylebox("panel")




func fit_cut() -> void :
	var style: StyleBoxTexture = get_theme_stylebox("panel") as StyleBoxTexture
	var tint: ShaderMaterial = material as ShaderMaterial
	var rows: Vector2 = Vector2(0.0, 1.0)


	if cut and style != null and style.texture != null and size.x >= 1.0 and size.y >= 1.0:
		var picture: Vector2 = style.texture.get_size()
		var extent: Vector2 = size.min(picture).floor()
		var corner: Vector2 = (focus - extent / 2.0).clamp(Vector2.ZERO, picture - extent).floor()

		style.region_rect = Rect2(corner, extent)
		rows = Vector2(corner.y, corner.y + extent.y) / picture.y


	if tint != null and tint.shader == ProfileLook._o0198831a("banner"):
		tint.set_shader_parameter("run_rows", rows)




func _notification(what: int) -> void :

	if what == NOTIFICATION_RESIZED:
		fit_cut()
