class_name NumberInput

extends LineEdit








var old_text: String = ""






const _oaa6400bf: Array[String] = ["k.", "m."]






func _ready() -> void :
	text_changed.connect(_od6858fb1)


func _od6858fb1(_0: String) -> void :
	if Modules.INPUT_REGEX.search(_0) and not Utils._of03a8fa4(_0, old_text) and not _ob532e576(_0):
		old_text = str(_0)
	else:
		text = old_text
		caret_column = old_text.length()


func _ob532e576(_1: String) -> bool:
	for _2 in _oaa6400bf:
		if _1.ends_with(_2):
			return true

	return false
