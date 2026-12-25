class_name NightcapConfirm

extends MenuPopup











@onready var preview: BedPreview = $"Frame/Container/Content/Body/Columns/Preview"


@onready var _o3c24ea71: PopupRow = $"Frame/Container/Content/Body/Columns/Lines/Info"


@onready var _o1004eaff: PopupRow = $"Frame/Container/Content/Body/Columns/Lines/Worn"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var key: String = ""


var worn: bool = false









func _oabc4109e(_0: String, _1: bool) -> void :
	key = _0
	worn = _1

	var _2: Dictionary = Utils._o18db31c8(_0)

	set_title(_2.get("name", _0))

	_o3c24ea71.text = Utils._o21becd7d(_2.get("description", ""))
	_o1004eaff.visible = _1


	buttons.accept_text = "OK" if _1 else "NIGHTCAP_WEAR"
	buttons._o57c9e3a5( not _1)
	green_accept = not _1

	preview._o0f05f4bc(_0)

	open()
