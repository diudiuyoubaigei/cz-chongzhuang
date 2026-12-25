class_name Hitsplat

extends Node2D









@onready var icons: HBoxContainer = $"Alignment/Icons"
@onready var amount: Label = $"Alignment/Amount"






var _o7c49cc02: String = ""


var inflicted = false


var type: String = "damage"


var sub_type: int = 0


var _o67cc17a5: bool = false


var velocity: Vector2 = Vector2.ZERO


var elapsed: float = 0.0


var base_scale: Vector2 = Vector2.ZERO


var _oa80cf766: float = _o3938e9d7


var _o18bd3d0d: float = _of8b4f9b2


var legacy: bool = false






const _o3938e9d7: float = 0.6


const _of1e8e8b3: float = 1.0


const _of8b4f9b2: float = 360.0


const _o4f75b67e: float = 180.0


const _oed10c90c: float = 1.4


const _o7ef1160e: float = 0.5


const _o6f5d6af1: float = 20.0


const _o58018858: float = 0.6






func _ready() -> void :
	if _o67cc17a5:
		position.x += randi_range(-20, 20)
		position.y += randi_range(-20, 20)

	amount.text = _o7c49cc02

	if type != "experience":
		if sub_type == Modules.Hits.Miss:
			amount.text = "MISS"
		elif sub_type == Modules.Hits.Block:
			amount.text = "BLOCK"
		elif sub_type == Modules.Hits.Drain:
			amount.text = "-" + _o7c49cc02

	_od67a2bc5()


	base_scale = scale * Modules.GameSettings.hitsplat_size
	legacy = Modules.GameSettings.legacy_hitsplats

	if legacy:
		return


	var _0: float = Modules.GameSettings.hitsplat_duration

	if type == "damage":
		velocity = Vector2(randf_range(-30, 30), randf_range(-100, -70))
		_oa80cf766 = _o3938e9d7 * _0
		_o18bd3d0d = _of8b4f9b2 / _0
	else:
		velocity = Vector2(randf_range(-20, 20), randf_range(-70, -45))
		_oa80cf766 = _of1e8e8b3 * _0
		_o18bd3d0d = _o4f75b67e / _0


	scale = base_scale * _oed10c90c
	position += velocity * get_process_delta_time()


func add_icon(_1: String) -> void :
	if not ResourceLoader.exists("res://images/sprites/skills/" + _1.to_lower() + ".png"):
		return

	var _2: TextureRect = TextureRect.new()

	_2.texture = load("res://images/sprites/skills/" + _1.to_lower() + ".png")

	icons.add_child(_2)



func _o0f65f1d4() -> Dictionary:
	if type == "damage" or type == "healing":
		if sub_type in Modules._o7c2ce4f0:
			return Modules._o7c2ce4f0[sub_type]
		else:
			return Modules._o7c2ce4f0[Modules.Hits.Normal]
	else:
		if sub_type in Modules._o5557375c:
			return Modules._o5557375c[sub_type]
		else:
			return Modules._o5557375c[Modules.Skills.Accuracy]


func _od67a2bc5() -> void :
	var _3 = _o0f65f1d4()

	if not _3:
		return

	var _4 = _3.fill
	var _5 = _3.outline


	if inflicted and "inflicted" in _3:
		_4 = _3.inflicted.fill
		_5 = _3.inflicted.outline

	amount.add_theme_color_override("font_color", Color(_4))
	amount.add_theme_color_override("font_outline_color", Color(_5))


func _process(_6: float) -> void :
	if legacy:
		position.y -= _o6f5d6af1 * _6
		modulate.a -= _o58018858 * _6

		if modulate.a <= 0.0:
			queue_free()

		return

	elapsed += _6

	var _7: float = clampf(elapsed / _oa80cf766, 0.0, 1.0)


	velocity.y += _o18bd3d0d * _6
	position += velocity * _6


	scale = base_scale * lerpf(_oed10c90c, _o7ef1160e, ease(_7, 0.6))


	modulate.a = 1.0 - ease(_7, 2.5)

	if _7 >= 1.0:
		queue_free()
