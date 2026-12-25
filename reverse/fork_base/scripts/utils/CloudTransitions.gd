extends Node2D









var timer = 0


var speed = Vector2(0.03, 0.05)






func _ready() -> void :
	randomize()
	timer = randf() * 100

	set_process(is_visible_in_tree())




func _notification(_0: int) -> void :
	if _0 != NOTIFICATION_VISIBILITY_CHANGED:
		return

	set_process(is_visible_in_tree())


func _process(_1: float) -> void :
	timer += _1 * 0.2


	position.x += sin(timer * speed.x) * 0.06
	position.y += cos(timer * speed.y) * 0.02




	var _2: float = sin(timer)
	var _3: float = cos(timer)



	var _4: Transform2D = transform
	_4.x = Vector2(1 + _3 * 0.2, _2 * 0.1)
	_4.y = Vector2(_2 * 0.2, 1 + _3 * 0.1)

	transform = _4
