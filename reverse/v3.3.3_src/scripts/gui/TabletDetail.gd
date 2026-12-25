class_name TabletDetail

extends PanelContainer












@onready var icon_rect: TextureRect = $"Row/Icon"
@onready var lock: TabletLock = $"Row/Icon/Lock"


@onready var name_label: Label = $"Row/Text/Name"
@onready var status_label: Label = $"Row/Text/Status"
@onready var requirement_label: Label = $"Row/Text/Requirement"


@onready var store_button: Button = $"Row/Store"


@onready var _oa4d992aa: Button = $"Row/Teleport"






var key: String = ""


var _of807ae1c: int = 0






const _o140bb262: Color = Color(1, 1, 0, 1)


const _o190810ef: int = 3






signal store_pressed(key: String)


signal teleport_pressed(key: String)






func _ready() -> void :
	store_button.pressed.connect(handle_store_pressed)
	_oa4d992aa.pressed.connect(_oa2cfb693)

	clear()








func display(tablet: Dictionary, title: String, stored: int, bag: int, missing: Array = []) -> void :
	var requirement: String = _oe5cc7082(tablet, missing)

	key = tablet.key
	_of807ae1c = bag

	var textures: Dictionary = Resources._oa4eb3ce0(key)

	icon_rect.visible = not _o4eb51878()
	icon_rect.texture = textures.normal if (stored > 0 or bag > 0) and missing.is_empty() else textures.pressed

	lock.display(missing, false)
	lock._o0618c5ed(Rect2(Vector2.ZERO, icon_rect.custom_minimum_size), 1.0)

	name_label.text = title
	name_label.add_theme_color_override("font_color", _o140bb262)

	status_label.text = get_status(stored, bag)

	requirement_label.text = requirement
	requirement_label.visible = not requirement.is_empty()

	store_button.text = tr("TABLETS_STORE").format({"count": bag}, "{{_}}")
	store_button.visible = bag > 0

	_oa4d992aa.visible = true
	_oa4d992aa.disabled = (stored == 0 and bag == 0) or not missing.is_empty()


func clear() -> void :
	key = ""
	_of807ae1c = 0

	icon_rect.visible = false

	name_label.text = tr("TABLETS_PICK")
	name_label.remove_theme_color_override("font_color")

	status_label.text = tr("TABLETS_PICK_HINT")

	requirement_label.visible = false
	store_button.visible = false
	_oa4d992aa.visible = false





func get_status(stored: int, bag: int) -> String:

	if stored > 0 and bag > 0:
		return tr("TABLETS_STORED_AND_BAG").format({"count": stored, "bag": bag}, "{{_}}")


	if stored > 0:
		return tr("TABLETS_STORED").format({"count": stored}, "{{_}}")


	if bag > 0:
		return tr("TABLETS_IN_BAG").format({"count": bag}, "{{_}}")

	return tr("TABLETS_NONE")






func _oe5cc7082(tablet: Dictionary, missing: Array) -> String:
	var lines: Array[String] = []

	for requirement in missing:
		lines.append(_o710ea975(requirement))


	if not str(tablet.origin).is_empty():
		lines.append(tr("TABLETS_ESCAPE_NOTE").format({"seconds": tablet.channel}, "{{_}}"))

	return "\n".join(PackedStringArray(lines))




func _o710ea975(requirement: Dictionary) -> String:
	var names: Array[String] = []

	for entry in requirement.get("entries", []):
		names.append(_o303e2a21(entry))

	match int(requirement.get("type", Enums.TabletRequirement.Quest)):
		Enums.TabletRequirement.Quest:
			return tr("TABLETS_LOCK_QUEST").format({"name": names.front() if not names.is_empty() else ""}, "{{_}}")

		Enums.TabletRequirement.Achievement:
			return tr("TABLETS_LOCK_ACHIEVEMENT").format({"name": names.front() if not names.is_empty() else ""}, "{{_}}")

		_:
			return tr("TABLETS_LOCK_ANY").format({"names": join_names(names)}, "{{_}}")




func _o303e2a21(entry: Dictionary) -> String:
	var entry_name: String = str(entry.get("name", ""))

	return tr("TABLETS_LOCK_HIDDEN") if entry_name.is_empty() else tr(entry_name)





func join_names(names: Array[String]) -> String:
	if names.size() <= 1:
		return names.front() if not names.is_empty() else ""

	var separator: String = tr("TABLETS_LIST_SEPARATOR")


	if names.size() > _o190810ef:
		return tr("TABLETS_LIST_MORE").format({"names": separator.join(PackedStringArray(names.slice(0, _o190810ef))), "count": names.size() - _o190810ef}, "{{_}}")

	if names.size() == 2:
		return tr("TABLETS_LIST_OR_TWO").format({"first": names[0], "last": names[1]}, "{{_}}")

	return tr("TABLETS_LIST_OR_LAST").format({"names": separator.join(PackedStringArray(names.slice(0, -1))), "last": names[-1]}, "{{_}}")


func _o4eb51878() -> bool:
	return name_label.theme_type_variation == TextConstants._o39b2399a




func _o1b342a9c(compact: bool) -> void :
	name_label.theme_type_variation = TextConstants._o39b2399a if compact else TextConstants._o25d192d8


	icon_rect.visible = not compact and not key.is_empty()


func handle_store_pressed() -> void :
	store_pressed.emit(key)


func _oa2cfb693() -> void :
	teleport_pressed.emit(key)
