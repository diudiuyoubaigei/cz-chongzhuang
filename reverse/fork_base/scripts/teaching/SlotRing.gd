class_name SlotRing

extends Control









var progress: float = 0.0






const _ob1353961: Color = Color(1, 0.85, 0.4, 1)


const _o2d7b092d: float = 14.0
const _oa6bff332: float = 3.0
const _o58f9600a: float = 0.5


const SEGMENTS: int = 32






func _ready() -> void :
	var _0: Tween = create_tween()

	_0.tween_method(set_progress, 0.0, 1.0, _o58f9600a).set_ease(Tween.EASE_OUT)
	_0.tween_callback(queue_free)




func set_progress(_1: float) -> void :
	progress = _1

	queue_redraw()


func _draw() -> void :
	var _2: float = size.length() * 0.5 + _o2d7b092d * progress
	var _3: Color = _ob1353961

	_3.a = 1.0 - progress

	draw_arc(size * 0.5, _2, 0.0, TAU, SEGMENTS, _3, _oa6bff332)
