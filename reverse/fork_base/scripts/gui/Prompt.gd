class_name Prompt

extends Menu












@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"



@onready var info_label: Label = $"Frame/Container/Content/Margin/Info Label"


@onready var _o6acc9fd7: HBoxContainer = $"Frame/Container/Content/Buttons"
@onready var accept_button: Button = $"Frame/Container/Content/Buttons/Accept"
@onready var decline_button: Button = $"Frame/Container/Content/Buttons/Decline"


@onready var _o5c0c287a: NinePatchRect = $"Frame"


@onready var options_container: GridContainer = $"Frame/Container/Content/Options"
@onready var option_buttons: Array[Button] = [
	$"Frame/Container/Content/Options/Option1", 
	$"Frame/Container/Content/Options/Option2", 
	$"Frame/Container/Content/Options/Option3", 
	$"Frame/Container/Content/Options/Option4"
]


@onready var _o99d7bd7a: HBoxContainer = $"Frame/Container/Content/Warning Container"
@onready var _of7613547: Label = $"Frame/Container/Content/Warning Container/Warning Label"






var key: String = ""
var type: Modules.PromptType = Modules.PromptType.None



var shown: Dictionary = {}


var _ob1968b83: float = 0.0






const _o257da040: Color = Color.WHITE
const _o8ce99f03: Color = Color(1.0, 0.3, 0.3, 1.0)


const _o78f81f63: int = 2


const _of2c0d942: float = 30.0






func _ready() -> void :




	for _0 in option_buttons.size():
		option_buttons[_0].pressed.connect(_odb2658fc.bind(_0))

	_ob1968b83 = _o5c0c287a.offset_bottom - _o5c0c287a.offset_top


func display(_1: Dictionary) -> void :
	accept_button.visible = not _1.hide_accept if "hide_accept" in _1 else true
	decline_button.visible = not _1.hide_decline if "hide_decline" in _1 else true

	key = _1.key
	type = _1.type
	shown = _1

	options_container.visible = false
	_o6acc9fd7.visible = true
	_o99d7bd7a.visible = false
	info_label.add_theme_color_override("font_color", _o257da040)

	_ob2b13d34(0)



	title_label.text = tr("PROMPT")

	if _1.type == Modules.PromptType.Quest:
		var _2: Dictionary = Utils._oc3c1aff9(key)


		var _3: String = Utils._o56132f10(_1.text).get("title", "")

		title_label.text = tr(_3) if _3 != "" else Utils._o21becd7d(_2.name)

		if _1.text == "":
			info_label.text = Utils._o21becd7d(_2.description).split("|")[0]
		else:
			info_label.text = Utils._o21becd7d(_1.text)
	elif "options" in _1 and _1.options.size() > 0:
		setup_options_prompt(_1)
	elif _1.type == Modules.PromptType.Instance and (_1.text.begins_with("misc:JOIN_INSTANCE") or _1.text.begins_with("misc:REJOIN_INSTANCE")):
		setup_instance_join_prompt(_1)
	else:
		info_label.text = Utils._o21becd7d(_1.text)

	accept_button.text = Utils._o21becd7d(_1.accept_text) if _1.get("accept_text", "") != "" else tr("ACCEPT")
	decline_button.text = Utils._o21becd7d(_1.decline_text) if _1.get("decline_text", "") != "" else tr("DECLINE")

	show()


func setup_instance_join_prompt(_4: Dictionary) -> void :
	var _5: String = _4.text

	var _6: bool = _5.begins_with("misc:REJOIN_INSTANCE")

	var _7: Dictionary = Utils._o56132f10(_5)
	var _8: String = _7.get("remaining", "")
	var _9: int = int(_7.get("remainingseconds", "-1"))

	if _8.is_empty():
		info_label.text = tr("misc:REJOIN_INSTANCE") if _6 else tr("misc:JOIN_INSTANCE")
	else:
		var _10: String = "misc:REJOIN_INSTANCE_REMAINING" if _6 else "misc:JOIN_INSTANCE_REMAINING"
		info_label.text = tr(_10).replace("{{remaining}}", _8)


		if _9 >= 0 and _9 <= 900:
			info_label.add_theme_color_override("font_color", _o8ce99f03)
			_o99d7bd7a.visible = true
			_of7613547.text = tr("misc:INSTANCE_LOW_TIME_WARNING")


func setup_options_prompt(_11: Dictionary) -> void :
	if "text" in _11:
		info_label.text = Utils._o21becd7d(_11.text)

	if "warning" in _11 and _11.warning:
		info_label.add_theme_color_override("font_color", _o8ce99f03)
		_o99d7bd7a.visible = true
		_of7613547.text = Utils._o21becd7d(_11.warning_text) if "warning_text" in _11 else ""

	_o6acc9fd7.visible = false
	options_container.visible = true

	var _12: Array = _11.options

	add_option_buttons(_12.size())
	_ob2b13d34(_12.size())

	for _13 in range(option_buttons.size()):
		var _14: Button = option_buttons[_13]

		if _13 < _12.size():
			var _15: Dictionary = _12[_13]


			var _16: String = _15.get("label", "")

			_14.text = Utils._o21becd7d(_16)
			_14.visible = true
		else:
			_14.visible = false





func add_option_buttons(_17: int) -> void :
	while option_buttons.size() < _17:
		var _18: int = option_buttons.size()
		var _19: Button = option_buttons[_18 % 2].duplicate(0) as Button

		options_container.add_child(_19)
		_19.pressed.connect(_odb2658fc.bind(_18))
		option_buttons.append(_19)





func _ob2b13d34(_20: int) -> void :
	var _21: int = ceili(float(_20) / float(options_container.columns))
	var _22: float = _ob1968b83 + maxi(_21 - _o78f81f63, 0) * _of2c0d942

	_o5c0c287a.offset_top = - _22 / 2.0
	_o5c0c287a.offset_bottom = _22 / 2.0


func _odb2658fc(_23: int) -> void :
	Network.send(Packets.Prompt, Opcodes.Prompt.Option, {
		"type_byte" = type, 
		"key_string" = key, 
		"index_byte" = _23
	})

	reset()


func close(_24 = null) -> void :
	if type != Modules.PromptType.None:
		handle_close()
		return
	super.close()


func toggle() -> void :
	if visible:
		handle_close()
	else:
		show()


func reset() -> void :
	key = ""
	type = Modules.PromptType.None
	shown = {}
	options_container.visible = false
	_o6acc9fd7.visible = true
	_o99d7bd7a.visible = false
	info_label.add_theme_color_override("font_color", _o257da040)

	hide()


func handle_accept() -> void :
	Network.send(Packets.Prompt, Opcodes.Prompt.Accept, {
		"type_byte" = type, 
		"key_string" = key
	})

	reset()


func handle_decline() -> void :
	Network.send(Packets.Prompt, Opcodes.Prompt.Decline, {
		"type_byte" = type, 
		"key_string" = key
	})

	reset()


func handle_close() -> void :
	Network.send(Packets.Prompt, Opcodes.Prompt.Close, {
		"type_byte" = type, 
		"key_string" = key
	})

	reset()
