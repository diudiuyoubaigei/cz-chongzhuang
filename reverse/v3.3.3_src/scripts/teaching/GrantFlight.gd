class_name GrantFlight

extends Control










@onready var icon: TextureRect = $"Icon"






var _o28371503: Vector2 = Vector2.ZERO


var target: Control






const _o68bdddf8: Vector2 = Vector2(28, -40)


const _o27d23c5d: Vector2 = Vector2(32, 32)


const _o44399f77: float = 0.15
const _o6bede5e5: float = 0.4
const _ob9e4b4de: float = 0.7


const _oa0043418: float = 90.0






signal landed










func _ofd1f7387(_0: Texture2D, _1: Vector2, _2: Control) -> void :
	icon.texture = _0
	target = _2

	var _3: Vector2 = _2.get_global_rect().size if is_instance_valid(_2) else Vector2.ZERO

	icon.size = _3 if _3.x > 0.0 else _o27d23c5d
	icon.pivot_offset = icon.size * 0.5
	icon.scale = Vector2.ZERO

	_o28371503 = _1 + _o68bdddf8

	_o802ad729(0.0)

	var _4: Tween = create_tween()

	_4.tween_property(icon, "scale", Vector2.ONE, _o44399f77).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_4.tween_interval(_o6bede5e5)
	_4.tween_method(_o802ad729, 0.0, 1.0, _ob9e4b4de).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_4.tween_callback(land)


func get_end_point() -> Vector2:
	return target.get_global_rect().get_center() if is_instance_valid(target) else _o28371503




func _o802ad729(_5: float) -> void :
	var _6: Vector2 = get_end_point()
	var _7: Vector2 = (_o28371503 + _6) * 0.5 - Vector2(0, _oa0043418)
	var _8: Vector2 = _o28371503.lerp(_7, _5).lerp(_7.lerp(_6, _5), _5)

	icon.global_position = _8 - icon.size * 0.5


func land() -> void :
	landed.emit()

	queue_free()
