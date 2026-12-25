class_name KeyCap

extends Control











@onready var plate: NinePatchRect = $"Plate"
@onready var text_label: Label = $"Plate/Text"


@onready var picture: TextureRect = $"Picture"






var cap: Dictionary = {}


var press_tween: Tween


var text_top: float = 0.0
var _od0b09285: float = 0.0






const _o93a970f2: Texture2D = preload("res://images/interface/keycaps/key_24.png")
const _oef5119f7: Texture2D = preload("res://images/interface/keycaps/key_pressed_24.png")


const _of03734da: float = 24.0
const _o6721a33d: float = 6.0


const _o18756813: float = 3.0


const _od32606ec: float = 0.9
const _o0d39110f: float = 0.25


const _occ41d726: float = 0.35
const _oa7128424: float = 1.6






func _ready() -> void :
	text_top = text_label.offset_top
	_od0b09285 = text_label.offset_bottom




func _o58b00429(new_cap: Dictionary) -> void :
	cap = new_cap

	var is_key: bool = cap.art == InputGlyphs._oa4b78013

	plate.visible = is_key
	picture.visible = not is_key

	if not is_key:
		picture.texture = InputGlyphs._o830abc51(cap.art)
		custom_minimum_size = Vector2(InputGlyphs._o779b3f8e, InputGlyphs._o779b3f8e)

		return

	text_label.text = cap.text

	var width: float = maxf(_of03734da, text_label.get_minimum_size().x + _o6721a33d)

	custom_minimum_size = Vector2(width, InputGlyphs._o779b3f8e)

	_ob3f17ee2()



func _ob3f17ee2() -> void :
	var held: bool = cap.get("hold", false)

	if press_tween != null:
		press_tween.kill()

	if Modules.GameSettings.reduced_effects:
		set_pressed_look(held)

		return

	press_tween = create_tween().set_loops()
	press_tween.tween_interval(_occ41d726 if held else _od32606ec)
	press_tween.tween_callback(set_pressed_look.bind(true))
	press_tween.tween_interval(_oa7128424 if held else _o0d39110f)
	press_tween.tween_callback(set_pressed_look.bind(false))




func set_pressed_look(pressed: bool) -> void :
	plate.texture = _oef5119f7 if pressed else _o93a970f2

	var drop: float = _o18756813 if pressed else 0.0

	text_label.offset_top = text_top + drop
	text_label.offset_bottom = _od0b09285 + drop
