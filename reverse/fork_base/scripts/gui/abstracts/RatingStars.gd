class_name RatingStars

extends HBoxContainer










var stars: Array[TextureRect] = []






const _o28f15dea: Texture2D = preload("res://images/interface/icons/rating_star.png")
const _of361e225: Texture2D = preload("res://images/interface/icons/rating_star_empty.png")


const _o4320df28: String = "res://images/interface/icons/rating_star.png"
const _o65957365: String = "res://images/interface/icons/rating_star_empty.png"


const _o6cced05a: int = 5






func _ready() -> void :
	for _0 in get_children():
		stars.append(_0 as TextureRect)




func _o12df480a(_1: float) -> void :
	var _2: int = _o19fc920f(_1)

	for _3 in stars.size():
		stars[_3].texture = _o28f15dea if _3 < _2 else _of361e225




static func _o19fc920f(_4: float) -> int:
	return clampi(roundi(_4), 0, _o6cced05a)




static func _o37493b7d(_5: float) -> String:
	var _6: int = _o19fc920f(_5)
	var _7: String = ""

	for _8 in _o6cced05a:
		_7 += "[img=16x16]%s[/img]" % (_o4320df28 if _8 < _6 else _o65957365)

	return _7
