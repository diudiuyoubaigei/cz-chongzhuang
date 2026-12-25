class_name PetArrangeSlot

extends TextureButton














@onready var tooltip: Tooltip = $"Container"


@onready var icon: TextureRect = $"Container/Icon"


@onready var number_label: Label = $"Container/Number"


@onready var _o02e95044: TextureRect = $"Container/Lead"






var key: String = ""
var _o5a2a3c79: int = PetHandler._o45c397c3


var resting_texture: Texture2D


var draggable: bool = false
var _oc854ee9a: bool = false


var dragging: bool = false






const _o818266d4: float = 0.75


const _o06f23b88: Color = Color(1, 1, 1, 1)
const _oca80c82b: Color = PetFormationRow._occb5d959


const _o6326423e: Color = Color(0.6, 0.6, 0.6, 1)






signal pet_dropped(source: PetArrangeSlot)


signal drag_released(taken: bool)













func display(pet_key: String, id: int, spot: int, lead: bool, text: String) -> void :
	var item_key: String = pet_key + Utils._o963865ed
	var beds: Dictionary = Resources._oa6534d5c(int(Utils._o18db31c8(item_key).get("rarity", 0)))

	key = pet_key
	_o5a2a3c79 = id
	resting_texture = beds.normal
	texture_normal = beds.normal
	texture_hover = beds.hover
	texture_pressed = beds.pressed

	icon.texture = Resources.get_item_icon(item_key)
	number_label.text = str(spot + 1)
	_o02e95044.visible = lead

	tooltip.set_text(text)




func _o2f184447(picked: bool) -> void :
	texture_normal = texture_pressed if picked else resting_texture
	number_label.modulate = _oca80c82b if picked else _o06f23b88




func _o8b3f5bcd(locked: bool) -> void :
	disabled = locked
	modulate = _o6326423e if locked else Color.WHITE
	_oc854ee9a = not locked

	set_draggable( not locked)




func set_draggable(enabled: bool) -> void :
	draggable = enabled


	if enabled:
		LongPress.watch(self, Callable())




func _get_drag_data(at_position: Vector2) -> Variant:

	if not draggable or key.is_empty() or disabled or not LongPress._obc653593(self):
		return null

	var preview: Control = Control.new()
	var copy: Control = duplicate(0) as Control

	copy.position = - size / 2.0
	preview.modulate.a = _o818266d4
	preview.add_child(copy)

	set_drag_preview(preview)

	dragging = true

	return {"pet_arrange_slot": self}





func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return _oc854ee9a and data is Dictionary and data.get("pet_arrange_slot") is PetArrangeSlot





func _drop_data(at_position: Vector2, data: Variant) -> void :
	pet_dropped.emit(data.pet_arrange_slot as PetArrangeSlot)




func _notification(what: int) -> void :

	if what != NOTIFICATION_DRAG_END or not dragging:
		return

	dragging = false

	drag_released.emit(get_viewport().gui_is_drag_successful())
