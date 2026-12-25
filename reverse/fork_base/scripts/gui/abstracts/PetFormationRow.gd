class_name PetFormationRow

extends Button









@onready var container: Tooltip = $"Container"


@onready var name_label: Label = $"Container/Lines/Name"
@onready var status_label: Label = $"Container/Lines/Status"


@onready var lock_icon: TextureRect = $"Container/Lock"






var key: String = ""






const _occb5d959: Color = Color(1, 0.85, 0.4, 1)
const _oc16f3e94: Color = Color(0.3, 0.8, 0.3, 1)
const _o857f67cd: Color = Color(0.8, 0.8, 0.8, 1)













func display(_0: String, _1: String, _2: String, _3: bool, _4: bool, _5: String) -> void :
	key = _0

	name_label.text = _1
	status_label.text = _2
	lock_icon.visible = not _3


	if _4:
		status_label.modulate = _occb5d959
	elif _3:
		status_label.modulate = _oc16f3e94
	else:
		status_label.modulate = _o857f67cd

	container.set_text(_5)
