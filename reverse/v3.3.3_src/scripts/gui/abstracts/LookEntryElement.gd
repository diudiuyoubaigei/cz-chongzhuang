class_name LookEntryElement

extends Button









@onready var container: Tooltip = $"Container"


@onready var _o5cfe2838: NinePatchRect = $"Container/Frame Thumb"
@onready var _o8577f53f: ProfileBanner = $"Container/Banner Thumb"


@onready var name_label: Label = $"Container/Lines/Name"
@onready var status_label: Label = $"Container/Lines/Status"


@onready var lock_icon: TextureRect = $"Container/Lock"






var key: String = ""


var row_floor: float = 0.0






const _o01b27c7d: float = 6.0


const _oc16f3e94: Color = Color(0.3, 0.8, 0.3, 1)
const _o857f67cd: Color = Color(0.8, 0.8, 0.8, 1)


const _o531579cb: Color = Color(0.55, 0.55, 0.55, 1)






func _ready() -> void :
	row_floor = custom_minimum_size.y








func display(entry_key: String, kind: String, loadout: Dictionary, owned: bool, tooltip: String) -> void :
	var definition: Dictionary = ProfileLook._oa2d2261a(kind, entry_key)
	var primary: int = int(loadout.get("primary", ProfileLook._ob01b1325(ProfileLook._oe32934c8)))
	var accent: int = int(loadout.get("accent", ProfileLook._ob01b1325(ProfileLook._o4d239920)))
	var framed: bool = kind == "frames"

	key = entry_key

	name_label.text = tr(str(definition.get("name", entry_key)))
	status_label.text = tr("PROFILE_OWNED" if owned else "PROFILE_NOT_OWNED")
	status_label.modulate = _oc16f3e94 if owned else _o857f67cd
	lock_icon.visible = not owned

	container.set_text(tooltip)

	_o5cfe2838.visible = framed
	_o8577f53f.visible = not framed


	if framed:
		ProfileLook._o98e1e17b(_o5cfe2838, definition, primary)
	else:
		ProfileLook._o204365d0(_o8577f53f, definition, primary, accent)


	_o5cfe2838.modulate = Color.WHITE if owned else _o531579cb
	_o8577f53f.modulate = Color.WHITE if owned else _o531579cb


	custom_minimum_size.y = maxf(row_floor, container.get_combined_minimum_size().y + _o01b27c7d)
