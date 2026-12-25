class_name CatalogSlotElement

extends TextureButton









@onready var tooltip: Tooltip = $"Container"


@onready var icon: TextureRect = $"Container/Icon"


@onready var quantity_label: Label = $"Container/QuantityLabel"






@export var item_key: String = ""


var is_owned: bool = false


var quantity: int = 0






const _oaf138d7b: Color = Color("#38ffac")
const _o6910af38: Color = Color("#ffac38")
const _o3bbdf807: Color = Color("#bcb639")


const _oa010d6fa: int = 9999999
const _o7f1cbe71: int = 999999


const _o6210d67a: int = 2


const _o38804920: Color = Color(0.4, 0.4, 0.4, 1.0)






func _ready() -> void :
	load_icon()
	set_quantity(quantity)
	_o6327f10b()


func load_icon() -> void :
	var _0: Dictionary = Utils._o18db31c8(item_key)

	if _0:
		icon.texture = Resources.get_item_icon(item_key)



func _o6327f10b() -> void :
	tooltip.set_text(Utils._o18db31c8(item_key).get("name", ""))


func set_quantity(_1: int) -> void :
	quantity = _1

	if quantity_label == null:
		return

	if _1 > 1:
		var _2: bool = Modules.GameSettings.font_size >= _o6210d67a
		quantity_label.text = Utils._o1d4231fd(_1, _2)
		quantity_label.visible = true
		_odd343852()
	else:
		quantity_label.text = ""


func _odefa087c(_3: bool) -> void :
	is_owned = _3

	if _3:
		modulate = Color.WHITE
	else:
		modulate = _o38804920


func update(_4: int) -> void :
	set_quantity(_4)
	_odefa087c(_4 > 0)


func _oe4a0b3c4() -> String:
	return item_key


func _ob6715196() -> int:
	return quantity


func _o907cf89d() -> bool:
	return is_owned


func _odd343852() -> void :
	if quantity > _oa010d6fa:
		quantity_label.add_theme_color_override("font_color", _oaf138d7b)
	elif quantity > _o7f1cbe71:
		quantity_label.add_theme_color_override("font_color", _o6910af38)
	else:
		quantity_label.add_theme_color_override("font_color", _o3bbdf807)
