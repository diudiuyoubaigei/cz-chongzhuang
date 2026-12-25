class_name FamRow

extends Button









@onready var name_label: Label = $"Elements/Name"


@onready var count_label: Label = $"Elements/Count"






var family: String = ""








func populate(data: Dictionary) -> void :
	family = data.family

	name_label.text = data.name
	count_label.text = "%d/%d" % [data.discovered, data.total]


	if data.get("completed", false):
		name_label.add_theme_color_override("font_color", BestiaryRow._ofc78ab0a)
