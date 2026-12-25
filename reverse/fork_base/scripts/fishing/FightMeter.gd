class_name FightMeter

extends VBoxContainer











@onready var _o853c632f: ProgressBar = $"Catch Frame/Catch Progress"


@onready var _oc452312b: ProgressBar = $"Tension Frame/Line Tension"



@onready var _of37ab417: StyleBoxTexture = _oc452312b.get_theme_stylebox("fill")






var tween: Tween






const _o55cfefa1: Color = Color(0.85, 0.65, 0.05, 1)



const _oa6416187: Color = Color(0.93, 0.34, 0.29, 1)



const _o891b51f6: float = 0.15


const _o7d104f16: float = 0.5


const SIZE_MULTIPLIERS: Array[float] = [1.0, 1.5, 2.0]










func _o34fe33c3(_0: int, _1: int, _2: bool) -> void :

	apply_size(Modules.GameSettings.fishing_meter_size)

	show()

	_of37ab417.modulate_color = _oa6416187 if _2 else _o55cfefa1

	if tween != null:
		tween.kill()

	tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(_o853c632f, "value", _0, _o891b51f6)
	tween.tween_property(_oc452312b, "value", _1, _o891b51f6)


func clear() -> void :
	if tween != null:
		tween.kill()

	_o853c632f.value = 0
	_oc452312b.value = 0

	hide()




func apply_size(_3: int) -> void :
	var _4: float = SIZE_MULTIPLIERS[clampi(_3, 0, SIZE_MULTIPLIERS.size() - 1)]

	scale = Vector2.ONE * _o7d104f16 * _4


func _o7d7ede33() -> Vector2:
	return get_combined_minimum_size() * scale
