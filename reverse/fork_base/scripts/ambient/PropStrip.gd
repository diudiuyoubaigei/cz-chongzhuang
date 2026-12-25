class_name PropStrip

extends Sprite2D










var _o0f937565: float = _of740f33a / 1000.0


var _o110842f1: int = 1


var hold: bool = false


var looping: bool = false


var finished: bool = false


var frame_elapsed: float = 0.0


var runs: int = 0






const _of740f33a: int = 150






signal ended










static func create(_0: Texture2D, _1: int, _2: int = _of740f33a) -> PropStrip:
	var _3: PropStrip = PropStrip.new()

	_3.texture = _0
	_3.hframes = maxi(_1, 1)
	_3.centered = false
	_3._o0f937565 = maxf(float(_2), 1.0) / 1000.0


	if _0 != null:
		_3.offset = Vector2(0, - _0.get_height())

	return _3




static func _obb3934f7(_4: Texture2D) -> int:
	if _4 == null or _4.get_height() <= 0:
		return 1

	return maxi(roundi(float(_4.get_width()) / _4.get_height()), 1)





func _o16b5193f(_5: Vector2) -> void :
	var _6: float = float(texture.get_width()) / hframes if texture != null else 0.0

	position = _5
	offset = Vector2( - _6 / 2.0, - texture.get_height() if texture != null else 0.0)


func _o8390d8b1() -> void :
	frame = hframes - 1
	finished = true


func replay() -> void :
	frame = 0
	frame_elapsed = 0.0
	runs = 0
	finished = false




func advance(_7: float) -> void :
	if finished:
		return

	frame_elapsed += _7

	while frame_elapsed >= _o0f937565 and not finished:
		frame_elapsed -= _o0f937565

		if frame < hframes - 1:
			frame += 1
			continue

		runs += 1

		if looping or runs < _o110842f1:
			frame = 0
			continue

		finish()


func finish() -> void :
	finished = true

	ended.emit()

	if not hold:
		queue_free()


func _process(_8: float) -> void :
	advance(_8)
