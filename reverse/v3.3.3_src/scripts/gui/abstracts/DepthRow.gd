class_name DepthRow

extends PanelContainer








@onready var price_label: Label = $"Row/Price"


@onready var quantity_label: Label = $"Row/Quantity"









func update(_0: int, _1: int) -> void :
	price_label.text = Utils._o5395c18f(_0)
	quantity_label.text = "x" + Utils._o1d4231fd(_1)
