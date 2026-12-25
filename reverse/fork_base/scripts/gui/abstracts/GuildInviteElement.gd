class_name GuildInviteElement

extends PanelContainer

















@onready var banner: TextureRect = $"Container/Banner"


@onready var outline: TextureRect = $"Container/Banner/Outline"


@onready var name_label: Label = $"Container/Info/Name"


@onready var detail_label: Label = $"Container/Info/Detail"


@onready var expiry_label: Label = $"Container/Expiry"


@onready var _od700a7b8: Button = $"Container/Actions/Profile"


@onready var accept_button: TextureButton = $"Container/Actions/Accept"


@onready var decline_button: TextureButton = $"Container/Actions/Decline"







var key: String = ""


var outgoing: bool = false


var expires_at: int = 0


var awaiting: bool = false


var _o79af1a3a: Timer







const _oc2ed46be: = Color(1, 1, 1, 0.4)



const _ob4542090: = 3.0


const _ofdf8620d: = 3600000


const _offd608f4: = Color(0.9, 0.45, 0.35)






signal resolved(key: String, action: int)


signal answer_expired(key: String)


signal profile_requested(key: String)





func _ready() -> void :
	accept_button.pressed.connect(handle_accept_pressed)
	decline_button.pressed.connect(_odf348b60)
	_od700a7b8.pressed.connect(handle_profile_pressed)

	_o79af1a3a = Timer.new()
	_o79af1a3a.one_shot = true
	_o79af1a3a.wait_time = _ob4542090
	_o79af1a3a.timeout.connect(_of3e0a88b)

	add_child(_o79af1a3a)




func populate(_0: Dictionary) -> void :
	outgoing = bool(_0.get("outgoing", false))
	expires_at = int(_0.get("expires_at", 0))


	key = str(_0.get("identifier", ""))

	banner.visible = not outgoing
	accept_button.visible = not outgoing


	_od700a7b8.visible = outgoing

	name_label.text = str(_0.get("name", ""))

	if outgoing:
		detail_label.text = tr("G_I_INVITED_BY") % str(_0.get("inviter", ""))
	else:
		detail_label.text = tr("G_I_MEMBERS") % int(_0.get("members", 0))

		_oc89a3915(_0.get("decoration", {}))

	_o822e5df5()





func _oc89a3915(_1: Dictionary) -> void :
	banner.texture = Resources._o7c6e8c7a

	Utils._o163fc5af(banner, _1.get("banner", Modules._oe86a8e83))

	var _2: int = _1.get("outline", Modules.GuildOutline.StyleOne)

	if Resources._odb473437.has(_2):
		outline.texture = Resources._odb473437[_2]

		Utils._o163fc5af(outline, _1.get("outline_colour", Modules._oe4a1bf7f))



func _o822e5df5() -> void :
	var _3: int = expires_at - int(Time.get_unix_time_from_system() * 1000.0)

	if _3 <= 0:
		expiry_label.text = tr("G_I_EXPIRED")
		expiry_label.modulate = _offd608f4

		return

	expiry_label.text = Utils._of3bb28bf(_3)


	expiry_label.modulate = _offd608f4 if _3 <= _ofdf8620d else Color.WHITE



func mark_awaiting() -> void :
	awaiting = true

	accept_button.disabled = true
	decline_button.disabled = true

	accept_button.modulate = _oc2ed46be
	decline_button.modulate = _oc2ed46be

	_o79af1a3a.start()



func _of3e0a88b() -> void :
	awaiting = false

	accept_button.disabled = false
	decline_button.disabled = false

	accept_button.modulate = Color.WHITE
	decline_button.modulate = Color.WHITE

	answer_expired.emit(key)


func handle_accept_pressed() -> void :
	mark_awaiting()

	resolved.emit(key, Modules.InviteAction.Accept)


func _odf348b60() -> void :
	mark_awaiting()

	resolved.emit(key, Modules.InviteAction.Revoke if outgoing else Modules.InviteAction.Decline)


func handle_profile_pressed() -> void :
	profile_requested.emit(key)
