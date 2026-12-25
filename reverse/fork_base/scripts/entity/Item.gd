class_name ItemObject

extends Entity












@onready var note_sprite: Sprite2D = $"Note Sprite"


@onready var base_sprite: Sprite2D = $"Base Sprite"


@onready var mask_sprite: Sprite2D = $"Mask Sprite"


@onready var shadow_sprite: Sprite2D = $"Shadow"


@onready var _oc14f0a69: Sprite2D = $"Sparkles"







static var entity_info_scene: PackedScene = null


var count: int = 1


var outline = preload("res://shaders/outline.tres")


var bop_index: int = 0
var bop_decreasing: bool = false


var blinking: bool = false


var bop_elapsed: float = 0.0
var _o2d095677: float = 0.0


var noted = false


var original_transform_y: float = 0



var _o8f16904a: int = 0


var _oe639dec7: bool = false


var animation: AnimationPlayer


var owner_name: String = ""


var untradeable: bool = false


var toss_tween: Tween = null






const _o36fe084d: float = 0.1


const _o43a068f4: float = 0.2


const _oba0e209d: float = 0.6



const _oac0a31f9: String = "lootbag"






func _ready() -> void :
	original_transform_y = base_sprite.offset.y
	_o8f16904a = z_index


func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	var bag: bool = String(info.key).begins_with(_oac0a31f9)
	var definition: Dictionary = Utils._o18db31c8(_oac0a31f9 if bag and not info.key in Utils.item_definitions else info.key)

	key = info.key
	display_name = definition.get("name", "")
	count = info.get("count", 1)
	owner_name = info.get("owner", "")
	untradeable = definition.get("untradeable", false)

	set_sprite("items", _oac0a31f9 if bag and not info.key in Resources._o21a1d3df else info.key)



	if count > 1:
		display_count = count
		_o094b5ca0()
		entity_info.show()

	if info.get("blinking", false):
		blink()

	_o710c2743()





static func _o82fb30a6() -> PackedScene:
	if entity_info_scene == null:
		entity_info_scene = load("res://scenes/abstracts/entity_info.tscn")

	return entity_info_scene





func _o094b5ca0(_offset: int = 0) -> void :
	if not _oe639dec7:

		entity_info = _o82fb30a6().instantiate()
		add_child(entity_info)

		_oe639dec7 = true
		entity_info._o8988f052 = true

	@warning_ignore("integer_division")
	var sprite_height: int = (base_sprite.texture.get_height() / base_sprite.vframes)

	super._o094b5ca0(sprite_height)






func reset() -> void :
	count = 1
	display_count = -1

	noted = false
	note_sprite.hide()

	blinking = false
	_o2d095677 = 0.0



	base_sprite.visible = true
	mask_sprite.visible = true


	base_sprite.material = null
	note_sprite.material = null

	bop_index = 0
	bop_decreasing = false
	bop_elapsed = 0.0

	_oe5dbf666()


	kill_toss()



	scale = Vector2.ONE
	z_index = _o8f16904a
	shadow_sprite.visible = true




	if _oe639dec7:
		entity_info.set_display_name("")
		entity_info.hide()


func blink() -> void :
	blinking = true
	_o2d095677 = 0.0

	_o710c2743()


func _o40a86db7() -> void :
	blinking = false

	_o710c2743()


func destroy() -> void :
	kill_toss()

	super.destroy()


func _o64d102cd() -> bool:

	return not owner_name.is_empty() and owner_name.nocasecmp_to(Modules.DISPLAY_NAME) != 0


func _oa17fdee8() -> bool:
	return _o64d102cd() and (untradeable or not blinking)


func _o710c2743() -> void :
	modulate.a = _oba0e209d if _oa17fdee8() else 1.0


	_oc14f0a69.visible = not _oa17fdee8() and toss_tween == null



func _o7a8d971b() -> String:

	if owner_name.is_empty():
		return ""

	return tr("LOOT_OWNER").format({"item": display_name, "owner": owner_name}, "{{_}}")


func kill_toss() -> void :

	if toss_tween == null:
		return

	toss_tween.kill()
	toss_tween = null


func _oe43550df() -> void :
	toss_tween = null
	z_index = _o8f16904a
	shadow_sprite.visible = true

	_o710c2743()


func show_outline() -> void :
	if noted:
		note_sprite.material = outline
	else:
		base_sprite.material = outline


func hide_outline() -> void :
	if noted:
		note_sprite.material = null
	else:
		base_sprite.material = null


func set_sprite(_sprite_type: String, sprite_key: String, _sprite_info = null) -> void :
	if sprite_key.contains("_noted"):
		sprite_key = sprite_key.replace("_noted", "")
		note_sprite.show()

		noted = true

	base_sprite.texture = Resources.get_item_icon(sprite_key, count)
	mask_sprite.texture = Resources.get_item_icon(sprite_key, count)


	_oe5dbf666()


func _o25053fe6() -> void :
	if bop_decreasing:
		bop_index -= 1
		if bop_index <= 0:
			bop_decreasing = false
	else:
		bop_index += 1
		if bop_index >= 3:
			bop_decreasing = true

	_oe5dbf666()





func _oe5dbf666() -> void :
	base_sprite.offset.y = original_transform_y + bop_index
	mask_sprite.offset.y = base_sprite.offset.y

	if note_sprite.visible:
		note_sprite.offset.y = base_sprite.offset.y + 1


func handle_mouse_entered() -> void :
	if Modules._o8fc0f70e:
		return

	var hover_name: String = _o7a8d971b()

	Cursor.update("loot", instance, hover_name)
	Cursor._o32cb5c09("loot", instance, hover_name)

	show_outline()


func handle_mouse_exited() -> void :
	if Modules._o8fc0f70e:
		return

	Cursor.update()
	Cursor.mouse_left(instance)

	hide_outline()


func is_interactable() -> bool:
	return true






func _process(delta: float) -> void :
	bop_elapsed += delta

	if bop_elapsed >= _o36fe084d:
		bop_elapsed = 0.0

		_o25053fe6()

	if not blinking:
		return

	_o2d095677 += delta

	if _o2d095677 < _o43a068f4:
		return

	_o2d095677 = 0.0

	base_sprite.visible = not base_sprite.visible
	mask_sprite.visible = base_sprite.visible
