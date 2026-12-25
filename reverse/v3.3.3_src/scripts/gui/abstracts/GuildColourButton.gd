class_name GuildColourButton

extends TextureButton








@onready var colour: TextureRect = $"Colour"


@onready var glyph: Label = $"Glyph"









func set_colour(_0: Color) -> void :
	colour.texture = Resources._o69ea3cd4

	Utils._o163fc5af(colour, _0)




func set_custom(_1: bool) -> void :
	glyph.visible = _1
	tooltip_text = "GUILD_COLOUR_CUSTOM" if _1 else ""
