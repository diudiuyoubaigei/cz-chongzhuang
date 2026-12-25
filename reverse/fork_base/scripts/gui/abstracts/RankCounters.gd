class_name RankCounters

extends HBoxContainer
















@onready var counters: Array[TextureRect] = [
	$"Counter 1", $"Counter 2", $"Counter 3", $"Counter 4", $"Counter 5"
]








static var _o8f6d8557: int = 0






var active_tween: Tween
var active_atlas: AtlasTexture






const _o89855627: int = 5


const _oe9cea1fe: int = 0
const _oe368b306: int = 80


const _o168731c9: int = 10


const _o7f498bb7: int = 9


const _o4762fd46: float = 0.15




const _ob3b648bd: float = 0.018



const _o1d8d7b58: int = 400










func _o56d99039(_0: int, _1: int) -> void :
	for _2 in _o89855627:
		var _3: TextureRect = counters[_2]

		if _2 >= _1:
			_3.visible = false
			continue

		_3.visible = true

		var _4: AtlasTexture = _3.texture as AtlasTexture

		if _4 == null:
			continue



		_4.region = Rect2(_oe368b306 if _2 < _0 else _oe9cea1fe, 0, _o168731c9, _o168731c9)






func _od5ee6ff9(_5: int) -> void :
	if _5 < 0 or _5 >= _o89855627:
		return

	var _6: TextureRect = counters[_5]

	if _6 == null:
		return

	var _7: AtlasTexture = _6.texture as AtlasTexture

	if _7 == null:
		return





	if active_tween and active_tween.is_running():
		active_tween.kill()

		if active_atlas:
			active_atlas.region = Rect2(_oe368b306, 0, _o168731c9, _o168731c9)



	_7.region = Rect2(_oe9cea1fe, 0, _o168731c9, _o168731c9)




	var _8: int = Time.get_ticks_msec()
	var _9: float = _ob3b648bd if _8 - _o8f6d8557 < _o1d8d7b58 else _o4762fd46
	_o8f6d8557 = _8

	active_atlas = _7
	active_tween = create_tween()

	for _10 in _o7f498bb7:
		active_tween.tween_callback(_o922ecb1f.bind(_7, _10))
		active_tween.tween_interval(_9)





func _o922ecb1f(_11: AtlasTexture, _12: int) -> void :
	_11.region = Rect2(_12 * _o168731c9, 0, _o168731c9, _o168731c9)
