class_name StatBarElement

extends HBoxContainer













@onready var icon: TextureRect = $"Icon"


@onready var bar: ProgressBar = $"ProgressBar"


@onready var value_label: Label = $"ProgressBar/Value"






var value_tween: Tween






@export var initial_icon_texture: Texture2D
@export var initial_fill_texture: Texture2D






const _oa4aaeb14: float = 0.25






func _ready() -> void :
	if initial_icon_texture:
		icon.texture = initial_icon_texture

	if initial_fill_texture:
		apply_fill_texture(initial_fill_texture)










func apply_fill_texture(_0: Texture2D) -> void :
	var _1: StyleBoxTexture = bar.get_theme_stylebox("fill").duplicate()

	_1.texture = _0

	bar.add_theme_stylebox_override("fill", _1)





func _o3d876907(_2: Color) -> void :
	var _3: StyleBoxTexture = bar.get_theme_stylebox("fill").duplicate()

	_3.modulate_color = _2

	bar.add_theme_stylebox_override("fill", _3)






func update(_4: int, _5: int, _6: bool = true) -> void :
	bar.max_value = maxi(_5, 1)



	value_label.text = str(_4) + " / " + str(_5)


	if value_tween:
		value_tween.kill()

	if not _6:
		bar.value = _4
		return

	value_tween = create_tween()
	value_tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	value_tween.tween_property(bar, "value", float(_4), _oa4aaeb14)







func set_tint(_7: Color) -> void :
	bar.modulate = _7
