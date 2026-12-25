class_name BoatLiveryOption

extends Button















@onready var swatch_outline: ColorRect = $"SwatchOutline"
@onready var swatch: ColorRect = $"Swatch"
@onready var shade: ColorRect = $"Swatch/Shade"


@onready var icon_rect: TextureRect = $"Icon"


@onready var glyph: Label = $"Glyph"


@onready var lock: TextureRect = $"Lock"


@onready var token_badge: TextureRect = $"Token"






var value: Variant = null


var locked: bool = false


var _o41b78c7e: bool = false






const _o36ab8845: Color = Color(0.45, 0.45, 0.45, 0.8)






func _ready() -> void :
	swatch.resized.connect(_o209534ce)


func _o209534ce() -> void :
	BoatLivery._o11bed31c(swatch)





func show_paint(paint: String) -> void :
	var ramp: PackedColorArray = BoatLivery._o65d3e2af(paint)

	value = paint

	swatch_outline.visible = not ramp.is_empty()
	swatch.visible = not ramp.is_empty()
	icon_rect.visible = false
	glyph.visible = false


	if ramp.is_empty():
		swatch.material = null

		return

	swatch.color = ramp[BoatLivery.RAMP_STEPS / 2]
	shade.color = ramp[1]

	BoatLivery._oe3533e0b(swatch, paint)


	shade.visible = swatch.material == null




func tick(clock: float) -> void :
	BoatLivery._of1803f58(swatch, clock)





func _oe62b22ad(option_value: Variant, texture: Texture2D) -> void :
	value = option_value

	swatch_outline.visible = false
	swatch.visible = false
	glyph.visible = false
	icon_rect.visible = true
	icon_rect.texture = texture




func _obe9974f7(paint: String) -> void :

	if BoatLivery.is_custom(paint):
		show_paint(paint)
	else:
		swatch_outline.visible = false
		swatch.visible = false
		icon_rect.visible = false

	value = paint
	_o41b78c7e = true
	glyph.visible = true


	swatch.material = null
	shade.visible = true




func _o8b3f5bcd(is_locked: bool) -> void :
	locked = is_locked
	lock.visible = is_locked






func _o8fe03f20(owned: bool, on_sale: bool) -> void :
	token_badge.visible = not owned
	token_badge.self_modulate = Color.WHITE if on_sale else _o36ab8845
