class_name GuildEventElement

extends PanelContainer










@onready var _of7ec0c03: Label = $"Body/Heading/Type"


@onready var title_label: Label = $"Body/Heading/Title"


@onready var remove_button: Button = $"Body/Heading/Remove"


@onready var _oa47cd043: Label = $"Body/When"


@onready var detail_label: Label = $"Body/Detail"


@onready var confirmed_button: Button = $"Body/Answers/Confirmed"
@onready var _o10882680: Button = $"Body/Answers/Standby"
@onready var _o4f618d1f: Button = $"Body/Answers/Out"






var event_id: int = 0






signal answer_pressed(event_id: int, status: int)


signal remove_pressed(event_id: int)






func _ready() -> void :
	confirmed_button.pressed.connect(_oc0f15757.bind(Modules.GuildEventRsvp.Confirmed))
	_o10882680.pressed.connect(_oc0f15757.bind(Modules.GuildEventRsvp.Standby))
	_o4f618d1f.pressed.connect(_oc0f15757.bind(Modules.GuildEventRsvp.Out))
	remove_button.pressed.connect(_o3be3e8a5)





func update(_0: Dictionary, _1: bool) -> void :
	event_id = int(_0.get("id", 0))

	_of7ec0c03.text = type_name(_0.get("type", -1))
	title_label.text = _0.get("title", "")
	detail_label.text = _0.get("detail", "")
	detail_label.visible = detail_label.text != ""

	_oa47cd043.text = tr("GUILD_EVENT_STARTS").format(
		{"when": Utils._o3b94163b(_0.get("starts_at", 0))}, "{{_}}")

	remove_button.visible = _1

	var _2: Array = _0.get("counts", [])
	var _3: int = _0.get("own_status", -1) if _0.get("answered", false) else -1

	_o370b3715(confirmed_button, "GUILD_EVENT_RSVP_CONFIRMED", _2, Modules.GuildEventRsvp.Confirmed, _3)
	_o370b3715(_o10882680, "GUILD_EVENT_RSVP_STANDBY", _2, Modules.GuildEventRsvp.Standby, _3)
	_o370b3715(_o4f618d1f, "GUILD_EVENT_RSVP_OUT", _2, Modules.GuildEventRsvp.Out, _3)








func _o370b3715(_4: Button, _5: String, _6: Array, _7: int, _8: int) -> void :
	var _9: int = _6[_7] if _7 < _6.size() else 0

	_4.text = tr("GUILD_EVENT_RSVP_COUNT").format({"answer": tr(_5), "count": _9}, "{{_}}")



	var _10: Color = Modules._o0545b3d8 if _7 == _8 else Color.WHITE

	for _11 in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		_4.add_theme_color_override(_11, _10)




func type_name(_12: int) -> String:
	var _13: Array = Modules.GuildEventType.keys()

	if _12 < 0 or _12 >= _13.size():
		return ""

	return tr("GUILD_EVENT_TYPE_" + String(_13[_12]).to_snake_case().to_upper())




func _oc0f15757(_14: int) -> void :
	answer_pressed.emit(event_id, _14)


func _o3be3e8a5() -> void :
	remove_pressed.emit(event_id)
