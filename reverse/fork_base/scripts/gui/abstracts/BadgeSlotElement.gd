class_name BadgeSlotElement

extends TextureButton
















@onready var tooltip: Tooltip = $"Container"


@onready var icon: TextureRect = $"Container/Icon"


@onready var _o45741121: Label = $"Container/Numeral"


@onready var lock_icon: TextureRect = $"Container/Lock"


@onready var marker: NinePatchRect = $"Container/Marker"






var family: String = ""


var resting_texture: Texture2D



var draggable: bool = false


var _oc854ee9a: bool = false


var dragging: bool = false


var current: bool = false






const _oe8332b70: ShaderMaterial = preload("res://shaders/greyscale.tres")


const _o818266d4: float = 0.75






signal badge_dropped(source: BadgeSlotElement)


signal drag_released(taken: bool)






func _ready() -> void :
	resting_texture = texture_normal









func display(key: String, texture: Texture2D, numeral: String, locked: bool, text: String) -> void :
	family = key

	icon.texture = texture
	icon.material = _oe8332b70 if locked else null
	_o45741121.text = numeral
	lock_icon.visible = locked

	tooltip.set_text(text)




func _o2f184447(picked: bool) -> void :
	texture_normal = texture_pressed if picked else resting_texture






func set_current(held: bool, marked: bool = false) -> void :
	current = held
	marker.visible = held and marked


	texture_normal = texture_hover if held and not marked else resting_texture


func clear() -> void :
	display("", null, "", false, "")
	_o2f184447(false)
	set_current(false)





func set_draggable(enabled: bool) -> void :
	draggable = enabled


	if enabled:
		LongPress.watch(self, Callable())




func _o85f865df(lifted: bool) -> void :
	modulate.a = SlotElement._oe6c8aab6 if lifted else 1.0




func _get_drag_data(_at_position: Vector2) -> Variant:

	if not draggable or family.is_empty() or disabled or not LongPress._obc653593(self):
		return null

	var preview: Control = Control.new()
	var copy: Control = duplicate(0) as Control

	copy.position = - size / 2.0
	preview.modulate.a = _o818266d4
	preview.add_child(copy)

	set_drag_preview(preview)

	dragging = true

	return {"badge_slot": self}





func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return _oc854ee9a and data is Dictionary and data.get("badge_slot") is BadgeSlotElement





func _drop_data(_at_position: Vector2, data: Variant) -> void :
	badge_dropped.emit(data.badge_slot as BadgeSlotElement)




func _notification(what: int) -> void :

	if what != NOTIFICATION_DRAG_END or not dragging:
		return

	dragging = false

	drag_released.emit(get_viewport().gui_is_drag_successful())
