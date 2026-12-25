class_name GuildPromotedElement

extends PanelContainer




















@onready var card: Button = $"Card"


@onready var banner: TextureRect = $"Card/Container/Banner"
@onready var outline: TextureRect = $"Card/Container/Banner/Outline"


@onready var name_label: Label = $"Card/Container/Name"


@onready var members_label: Label = $"Card/Container/Members"


@onready var _obb075cad: Label = $"Card/Container/Policy"


@onready var empty_label: Label = $"Card/Container/Empty"






var key: String = ""


var promoted_until: int = 0


var lapsed_reported: bool = false






signal pressed(identifier: String)


signal lapsed









func populate(_0: Dictionary) -> void :
	var _1: String = str(_0.get("identifier", ""))
	var _2: int = int(_0.get("promoted_until", 0))



	if _1 != key or _2 != promoted_until:
		lapsed_reported = false

	key = _1
	promoted_until = _2

	name_label.text = str(_0.get("name", ""))

	members_label.text = "%d/%d" % [int(_0.get("members", 0)), int(_0.get("max_size", 0))]

	_obb075cad.text = StateHub.guild._o673532a9(int(_0.get("policy", Modules.GuildJoinPolicy.Everyone)))

	_oc89a3915(_0.get("decoration", {}))

	card.disabled = false
	banner.visible = true
	name_label.visible = true
	members_label.visible = true
	_obb075cad.visible = true
	empty_label.visible = false

	_o822e5df5()





func clear(_3: int, _4: int) -> void :
	key = ""
	promoted_until = 0
	lapsed_reported = false



	card.disabled = true
	banner.visible = false
	name_label.visible = false
	members_label.visible = false
	_obb075cad.visible = false
	empty_label.visible = true

	empty_label.text = tr("GUILD_ADVERTISE_SLOT_EMPTY") % [Utils._odaa9ab7d(_3), _4]





func _oc89a3915(_5: Dictionary) -> void :
	banner.texture = Resources._o7c6e8c7a

	Utils._o163fc5af(banner, _5.get("banner", Modules._oe86a8e83))

	var _6: int = _5.get("outline", Modules.GuildOutline.StyleOne)


	if Resources._odb473437.has(_6):
		outline.texture = Resources._odb473437[_6]

		Utils._o163fc5af(outline, _5.get("outline_colour", Modules._oe4a1bf7f))



func _o822e5df5() -> void :

	if key.is_empty():
		return


	if promoted_until <= int(Time.get_unix_time_from_system() * 1000.0) and not lapsed_reported:
		lapsed_reported = true
		lapsed.emit()


func handle_card_pressed() -> void :

	if key.is_empty():
		return

	pressed.emit(key)
