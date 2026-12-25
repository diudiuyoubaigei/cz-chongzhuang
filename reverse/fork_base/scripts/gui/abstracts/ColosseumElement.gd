class_name ColosseumElement

extends ElementBase










@onready var detail_label: Label = $"Container/Detail"








func populate(_0: Dictionary) -> void :
	super.populate(_0)

	detail_label.text = str(_0.get("detail", ""))
