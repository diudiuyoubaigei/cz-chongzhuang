class_name SkillInfo

extends NinePatchRect









@onready var icon: TextureRect = $"Icon/TextureRect"


@onready var skill_name: Label = $"Name"
@onready var level: Label = $"Margin/Info/Level"
@onready var experience: Label = $"Margin/Info/Experience"
@onready var next_experience: Label = $"Margin/Info/Next Experience"
@onready var percent: Label = $"Margin/Info/Percent"
@onready var remaining: Label = $"Margin/Info/Remaining"


@onready var track_button: Button = $"Track Button"


@onready var info_button: TextureButton = $"Info"






var type: Modules.Skills = Modules.Skills.Health


var tracked: bool = false






signal info_pressed(type: Modules.Skills)


signal track_pressed(type: Modules.Skills)






func update(_0: Modules.Skills, _1: int, _2: int, _3: int, _4: float) -> void :
	type = _0

	var _5 = Modules._occbfc01c[type].to_upper()

	skill_name.text = tr(_5 + "_NAME")
	level.text = tr("SKILL_INFO_LEVEL") % str(_1)
	experience.text = tr("SKILL_INFO_EXPERIENCE") % str(_2)
	next_experience.text = tr("SKILL_INFO_NEXT_LEVEL") % str(_3)


	var _6 = _3 - _2

	if _6 < 0:
		_6 = 0

	remaining.text = tr("SKILL_INFO_REMAINING") % str(_6)

	percent.text = tr("SKILL_INFO_PERCENT") % str(snapped(_4, 0.01))


	icon.texture = Resources._o85e94027[type]

	_o5bbb5763(tracked)


func handle_info_pressed() -> void :
	info_pressed.emit(type)


func _o5bbb5763(_7: bool) -> void :
	tracked = _7

	track_button.text = tr("UNTRACK_SKILL") if tracked else tr("TRACK_SKILL")


func handle_track_pressed() -> void :
	track_pressed.emit(type)
