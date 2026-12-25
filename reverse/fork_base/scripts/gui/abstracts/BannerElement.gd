class_name BannerElement

extends RichTextLabel








const _ob4d638ca: int = 24
const _o2e046f43: int = 16






func update(_0: String, _1: Color) -> void :
	var _2: String = "#" + _1.to_html(false)


	var _3: PackedStringArray = _0.split("\n")
	var _4: PackedStringArray = []

	for _5 in _3:
		_4.append(Utils._o67e8cf1d(Utils._o21becd7d(_5)))

	text = "[center][color=" + _2 + "]" + "\n".join(_4) + "[/color][/center]"



func _o3b465644(_6: String, _7: Color) -> void :
	var _8: String = "#" + _7.to_html(false)

	var _9: PackedStringArray = _6.split("\n")



	var _10: String = "[font_size=%d]" % _ob4d638ca + Utils._o67e8cf1d(Utils._o21becd7d(_9[0])) + "[/font_size]"


	for _11 in range(1, _9.size()):
		_10 += "\n[font_size=%d]" % _o2e046f43 + Utils._o67e8cf1d(Utils._o21becd7d(_9[_11])) + "[/font_size]"

	text = "[center][color=" + _8 + "]" + _10 + "[/color][/center]"
