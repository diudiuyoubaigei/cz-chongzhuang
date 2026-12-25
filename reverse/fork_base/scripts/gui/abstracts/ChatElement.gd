class_name ChatElement

extends FlowContainer













@onready var message_label: RichTextLabel = $"Message/Text"






var type: int = Modules.ChatType.Game



var username: String = ""



var profile_target: String = ""


var _o948db7d7: String = ""



var _ofee048d5: String = ""
var _odb0d3ae2: String = ""
var _o272c59e7: String = ""


var _o3fabbda4: Array[Texture2D] = []



var _o61866de8: bool = false



var _o7b988008: bool = false


var base_message: String = ""


var _o2499aa69: int = 1


var original_source: String = ""






const _oac713050: String = "#FFFFFF"


const _od69be351: String = " » "



const _oe6498ccc: String = "profile"


const _o304fdf68: String = "store"


const _o9a1edf5e: float = 1.0


const _o79e65708: String = " "






signal profile_requested(target: String)


signal context_requested(line: ChatElement)


signal store_requested






func _ready() -> void :
	message_label.meta_clicked.connect(_o75038326)

	focus_entered.connect(_o7a1ce408)
	focus_exited.connect(_o7a1ce408)





func update(_0: int, _1: String, _2: String, _3: String, _4: String = "", _5: bool = false, _6: int = 1, _7: Array = []) -> void :
	type = _0
	username = _4
	original_source = _1
	base_message = _2
	_o2499aa69 = _6
	_o3fabbda4 = Utils._o51c6e871(_7)

	if _3.is_empty():
		_3 = _oac713050


	var _8: String = Utils._o1108a66f(_1)
	var _9: String = Utils._oc9739bcf(_1)

	if not _2.contains(" "):
		message_label.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY



	var _10: String = _3 if Utils._oc3bfad7f(_3) else "white"




	var _11: String = "[x" + str(_o2499aa69) + "] " if _o2499aa69 > 1 else ""
	var _12: String = ""


	if _9.is_empty():
		_9 = _8

	elif not _8.is_empty():
		_12 = Utils._o17a407cb(_8) + " "


	var _13: String = "[url href=" + _o304fdf68 + " underline=hover]" + _2 + "[/url]" if _o7b988008 else _2

	_ofee048d5 = "[color=" + _10 + "]" + _12
	_odb0d3ae2 = Utils._o17a407cb(_9)
	_o272c59e7 = _od69be351 + _11 + _13 + "[/color]"

	render()






func _o78393696(_14: String, _15: String) -> void :
	profile_target = _14
	_o948db7d7 = _15


	if not _o272c59e7.is_empty():
		render()


func render() -> void :

	message_label.text = ""

	_oc94e68d8(message_label, _o3fabbda4)

	message_label.append_text(_od5964a6f())



func _od5964a6f() -> String:
	var _16: String = _odb0d3ae2


	if not profile_target.is_empty() and not _16.is_empty():
		_16 = "[url href=" + _oe6498ccc + " underline=hover]" + ("[u]" + _16 + "[/u]" if _o61866de8 else _16) + "[/url]"

	return _ofee048d5 + _16 + _o272c59e7





static func _oc94e68d8(_17: RichTextLabel, _18: Array[Texture2D]) -> void :
	for _19 in _18:
		OmniaCompat.add_image(_17, _19, 0, _o9a1edf5e, Color.WHITE, INLINE_ALIGNMENT_CENTER, Rect2(), null, false, "", 
			OmniaCompat.IMAGE_UNIT_PIXEL, OmniaCompat.IMAGE_UNIT_EM)
		_17.add_text(_o79e65708)





func _o149bc04b(_20: bool) -> void :
	focus_mode = Control.FOCUS_ALL if _20 and ( not profile_target.is_empty() or _o7b988008) else Control.FOCUS_NONE


func names_person() -> bool:
	return not profile_target.is_empty()



func _o605d491b() -> Vector2:
	var _21: Rect2 = get_global_rect()

	return Vector2(_21.position.x, _21.end.y)




func _o75038326(_22: Variant) -> void :

	if str(_22) == _o304fdf68 and _o7b988008:
		store_requested.emit()
		return


	if str(_22) != _oe6498ccc or profile_target.is_empty():
		return

	profile_requested.emit(profile_target)



func _o7a1ce408() -> void :
	var _23: bool = has_focus()


	if _23 == _o61866de8:
		return

	_o61866de8 = _23

	render()



func _gui_input(_24: InputEvent) -> void :

	if not has_focus() or not _24.is_action_pressed("ui_context"):
		return

	context_requested.emit(self)
	accept_event()
