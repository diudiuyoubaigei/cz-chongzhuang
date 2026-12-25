class_name AchievementElement

extends Control








@onready var medal: TextureRect = $"Container/Slot/Medal"


@onready var name_label: Label = $"Container/Name"


@onready var description_label: Label = $"Container/Description"






var key: String = ""


var stage: int = 0


var description: String = ""


var region: String = ""


var stage_count: int = 1


var icon: String = ""


var hidden_description: bool = false


var secret: bool = false


var beginner: bool = false






const _of1461744: String = "?????????????"






func update(_0: Dictionary) -> void :
	if "key" in _0:
		key = _0.key

	if "stage" in _0:
		stage = _0.stage

	var _1: Dictionary = Utils._o8076586a(key)

	if "name" in _1:
		name = _1.name

	if "description" in _1:
		description = Utils._o21becd7d(_1.description)

	if "region" in _1:
		region = _1.region

	if "stageCount" in _1:
		stage_count = _1.stageCount

	if "icon" in _1:
		icon = _1.icon

	if "secret" in _1:
		secret = _1.secret

	if "hidden" in _1:
		hidden_description = _1.hidden

	if "beginner" in _1:
		beginner = _1.beginner

	if is_finished():
		medal.show()

	else:
		medal.hide()

	var _2: bool = hidden_description and not is_started()

	name_label.text = _of1461744 if _2 else Utils._o21becd7d(_1.name)
	description_label.text = _of1461744 if _2 else description


func is_started() -> bool:
	return stage > 0


func is_finished() -> bool:
	return stage >= stage_count
