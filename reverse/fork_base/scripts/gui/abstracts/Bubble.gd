class_name Bubble

extends Node2D








@onready var label: RichTextLabel = $"Label"


@onready var timer: Timer = $"Timer"






var text: String = ""


var _o041c1752: Color = Color(1, 1, 1, 1)


var displayed_text: String = ""


var index: int = 0


var closing: bool = false


var _oa57b0239: bool = true


var instant: bool = false






const _ob81eee09: float = 0.02


const _o5ec8a476: float = 5.0


const _oe99f91da: float = 0.25


const _of4224d09: int = 8






func _ready() -> void :





	text = Utils._o98fb07fd(Utils._o67e8cf1d(Utils._o17a407cb(text)))

	if instant:
		handle_opening()
	else:
		timer.start(_oe99f91da)


func handle_opening() -> void :
	if not text:
		Log.warning("Attempted to start bubble without text.", "Bubble")
		return

	if instant:
		label.text = "[center]" + text + "[/center]"
		closing = true
		timer.start(_o5ec8a476)
		return

	if index == 0:
		displayed_text += "[center]"
	elif index == len(text) - 1:
		displayed_text += "[/center]"

	displayed_text += text[index]
	label.text = displayed_text

	if index < len(text) - 1:
		index += 1
		timer.start(_ob81eee09)
	else:
		if not closing:
			closing = true
			timer.start(_o5ec8a476)


func handle_closing() -> void :
	if instant:
		queue_free()
		return

	if len(displayed_text) > 0:
		if displayed_text.contains("[/center]"):
			displayed_text = displayed_text.erase(len(displayed_text) - _of4224d09, _of4224d09)

		if displayed_text.contains("[center]"):
			displayed_text = displayed_text.erase(0, _of4224d09)

		displayed_text = displayed_text.erase(len(displayed_text) - 1, 1)
		label.text = displayed_text

		timer.start(_ob81eee09)
	else:
		queue_free()


func handle_timer_timeout() -> void :
	if closing:
		handle_closing()
	else:
		handle_opening()
