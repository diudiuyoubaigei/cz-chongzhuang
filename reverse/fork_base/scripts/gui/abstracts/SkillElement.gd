class_name SkillElement

extends Button








@onready var _o388eb121: TextureRect = $"HBox/Icon/TextureRect"


@onready var progress_bar: TextureProgressBar = $"HBox/Content/Bar/Progress"


@onready var level_label: RichTextLabel = $"HBox/Content/Level"



@onready var raise_mark: Button = $"HBox/Raise"






var type: Modules.Skills = Modules.Skills.Health


var level: int = 1


var _o974b9146: int = 1


var experience: int = 0


var percentage: float = 0


var next_experience: int = 0


var remaining: int = 0






const _oace246b0: int = 32
const _o47ba9d97: int = 16


const _oe06685bc: String = "↓"
const _o6b1cab2f: String = "↑"






func _ready() -> void :
	fit_height()


func fit_height() -> void :
	custom_minimum_size.y = max(_oace246b0, _o47ba9d97 + level_label.get_theme_font_size("normal_font_size"))


func update(_0: int, _1: float, _2: int, _3: int, _4: int = 0) -> void :
	var _5: float = percentage
	var _6: int = experience
	var _7: int = level

	level = _0
	_o974b9146 = _0 - _4
	percentage = snapped(_1 * 100, 0.0001)
	experience = _2
	next_experience = _3
	remaining = next_experience - experience

	_ocd6dbc3c()
	progress_bar.value = percentage



	if _2 > _6:
		flash_xp_gain(_5, percentage, _0 != _7)







func _o84dc3f9b(_8: int, _9: int = -1) -> void :
	level = _8
	_o974b9146 = _8 if _9 < 0 else _9

	progress_bar.get_parent().hide()


	if _o974b9146 < level:
		level_label.text = "[center][color=red]%s%d[/color]/%d[/center]" % [_oe06685bc, _o974b9146, level]
	elif _o974b9146 > level:
		level_label.text = "[center][color=green]%s%d[/color]/%d[/center]" % [_o6b1cab2f, _o974b9146, level]
	else:
		level_label.text = "[center]" + str(_8) + "[/center]"




func _od750b481(_10: bool) -> void :
	raise_mark.visible = _10



func flash_xp_gain(_11: float, _12: float, _13: bool) -> void :
	var _14: Tween = create_tween().set_parallel(true)
	_14.tween_property(progress_bar, "modulate", Color(1.7, 1.7, 1.7), 0.08).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_14.chain().tween_property(progress_bar, "modulate", Color.WHITE, 0.32).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

	if _13:
		return

	var _15: float = progress_bar.size.x
	var _16: float = progress_bar.size.y
	var _17: float = _15 * _11 / 100.0
	var _18: float = _15 * _12 / 100.0

	var _19: ColorRect = ColorRect.new()
	_19.color = Color(1.0, 1.0, 1.0, 0.95)
	_19.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_19.size = Vector2(2.0, _16)
	_19.position = Vector2(_17 - 1.0, 0.0)
	progress_bar.add_child(_19)

	var _20: Tween = create_tween().set_parallel(true)
	_20.tween_property(_19, "position:x", _18 - 1.0, 0.22).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_20.tween_property(_19, "modulate:a", 0.0, 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	_20.chain().tween_callback(_19.queue_free)


func _ocd6dbc3c() -> void :
	if _o974b9146 < level:
		level_label.text = "[center][color=red]" + str(_o974b9146) + "[/color]/" + str(level) + "[/center]"
	elif _o974b9146 > level:
		level_label.text = "[center][color=green]" + str(_o974b9146) + "[/color]/" + str(level) + "[/center]"
	else:
		level_label.text = "[center]" + str(_o974b9146) + "/" + str(level) + "[/center]"




func _notification(_21: int) -> void :

	if _21 == NOTIFICATION_THEME_CHANGED and is_node_ready():
		fit_height()
