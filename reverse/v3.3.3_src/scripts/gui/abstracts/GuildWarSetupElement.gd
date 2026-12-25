class_name GuildWarSetupElement

extends Button













@onready var name_label: Label = $"Container/Name"


@onready var _o587ecac8: Label = $"Container/Present"







var identifier: String = ""








func update(_0: Dictionary) -> void :
	identifier = _0.get("identifier", "")

	name_label.text = Utils._o8a5fe642(_0.get("name", ""))
	_o587ecac8.text = tr("GUILD_WAR_SETUP_PRESENT") % _0.get("present", 0)
