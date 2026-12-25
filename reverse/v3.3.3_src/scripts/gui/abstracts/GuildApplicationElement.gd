class_name GuildApplicationElement

extends PanelContainer













@onready var name_label: Label = $"Container/Top/Info/Name"


@onready var detail_label: Label = $"Container/Top/Info/Detail"


@onready var expiry_label: Label = $"Container/Top/Expiry"


@onready var _od700a7b8: Button = $"Container/Top/Actions/Profile"


@onready var approve_button: Button = $"Container/Top/Actions/Approve"


@onready var decline_button: Button = $"Container/Top/Actions/Decline"


@onready var _ob4401591: PanelContainer = $"Container/Note"
@onready var _o0aa9a3ff: Label = $"Container/Note/Label"







var key: String = ""


var guild_side: bool = false


var expires_at: int = 0


var approved: bool = false


var awaiting: bool = false


var _o79af1a3a: Timer






const _oc2ed46be: = Color(1, 1, 1, 0.4)


const _ob4542090: = 3.0


const _ofdf8620d: = 3600000


const _offd608f4: = Color(0.9, 0.45, 0.35)


const _od7eaa7be: = Color(0.55, 0.9, 0.45)


const _o6e22f7d7: = Color(1, 1, 1, 0.7)






signal approve_pressed(key: String)


signal decline_pressed(key: String)


signal withdraw_pressed(key: String)


signal answer_expired(key: String)


signal profile_requested(key: String)





func _ready() -> void :
	approve_button.pressed.connect(_oc9d9dd4f)
	decline_button.pressed.connect(_odf348b60)
	_od700a7b8.pressed.connect(handle_profile_pressed)

	_o79af1a3a = Timer.new()
	_o79af1a3a.one_shot = true
	_o79af1a3a.wait_time = _ob4542090
	_o79af1a3a.timeout.connect(_of3e0a88b)

	add_child(_o79af1a3a)




func populate(_0: Dictionary) -> void :
	guild_side = bool(_0.get("guild_side", false))
	key = str(_0.get("key", ""))
	expires_at = int(_0.get("expires_at", 0))

	name_label.text = str(_0.get("name", ""))

	var _1: int = int(Time.get_unix_time_from_system() - int(_0.get("created_at", 0)) / 1000.0)


	approved = bool(_0.get("approved", false)) and not guild_side

	detail_label.text = tr("GUILD_APPLICATION_APPROVED") if approved else tr("GUILD_APPLICATION_SENT") % Utils._o2007cefe(maxi(_1, 0))
	detail_label.modulate = _od7eaa7be if approved else _o6e22f7d7
	expiry_label.visible = not approved

	var _2: String = str(_0.get("note", ""))


	_ob4401591.visible = not _2.is_empty()
	_o0aa9a3ff.text = _2


	approve_button.visible = guild_side
	decline_button.text = "DECLINE" if guild_side else "WITHDRAW"


	_od700a7b8.visible = guild_side

	_o822e5df5()


func _o822e5df5() -> void :

	if approved:
		return

	var _3: int = expires_at - int(Time.get_unix_time_from_system() * 1000.0)


	if _3 <= 0:
		expiry_label.text = tr("G_I_EXPIRED")
		expiry_label.modulate = _offd608f4

		return

	expiry_label.text = Utils._of3bb28bf(_3)


	expiry_label.modulate = _offd608f4 if _3 <= _ofdf8620d else Color.WHITE


func mark_awaiting() -> void :
	awaiting = true

	approve_button.disabled = true
	decline_button.disabled = true

	approve_button.modulate = _oc2ed46be
	decline_button.modulate = _oc2ed46be

	_o79af1a3a.start()


func _of3e0a88b() -> void :
	awaiting = false

	approve_button.disabled = false
	decline_button.disabled = false

	approve_button.modulate = Color.WHITE
	decline_button.modulate = Color.WHITE

	answer_expired.emit(key)


func _oc9d9dd4f() -> void :
	mark_awaiting()

	approve_pressed.emit(key)


func _odf348b60() -> void :
	mark_awaiting()


	if guild_side:
		decline_pressed.emit(key)
	else:
		withdraw_pressed.emit(key)


func handle_profile_pressed() -> void :
	profile_requested.emit(key)
