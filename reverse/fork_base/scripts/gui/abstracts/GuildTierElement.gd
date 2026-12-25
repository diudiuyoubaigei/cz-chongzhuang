class_name GuildTierElement

extends PanelContainer










@onready var label: Label = $"Label"








func update(tier: int) -> void :
	label.text = tr(GuildHousing._oacab218a(tier))
