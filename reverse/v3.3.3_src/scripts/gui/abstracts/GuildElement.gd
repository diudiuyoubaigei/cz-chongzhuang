class_name GuildElement

extends Button












@onready var banner: TextureRect = $"Banner"


@onready var outline: TextureRect = $"Banner/Outline"


@onready var name_label: Label = $"Name"


@onready var count_label: Label = $"Count"


@onready var _obb075cad: Label = $"Policy"






var guild_name: String = ""


var member_count: int = 0


var max_size: int = 0


var banner_colour: Color = Modules._oe86a8e83


var outline_type: Modules.GuildOutline = Modules.GuildOutline.StyleOne


var outline_colour: Color = Modules._oe4a1bf7f


var crest: int = Modules.BannerCrests.None


var join_policy: int = Modules.GuildJoinPolicy.Everyone






func update(_0: String, _1: int, _2: Dictionary, _3: int, _4: int) -> void :
	guild_name = _0
	member_count = _1
	join_policy = _3
	max_size = _4

	if "banner" in _2:
		banner_colour = _2.banner

	if "outline" in _2:
		outline_type = _2.outline

	if "outline_colour" in _2:
		outline_colour = _2.outline_colour

	if "crest" in _2:
		crest = _2.crest

	name_label.text = guild_name
	count_label.text = str(int(member_count)) + "/" + str(max_size)
	_obb075cad.text = StateHub.guild._o673532a9(join_policy)

	_oc89a3915()



func _oc89a3915() -> void :
	banner.texture = Resources._o7c6e8c7a
	Utils._o163fc5af(banner, banner_colour)

	if Resources._odb473437.has(outline_type):
		outline.texture = Resources._odb473437[outline_type]
		Utils._o163fc5af(outline, outline_colour)
