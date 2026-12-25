class_name LookPickerPopup

extends MenuPopup









@onready var list: VBoxContainer = $"Frame/Container/Content/Body/Columns/Scroll/List"


@onready var mini_card: ProfileMiniCard = $"Frame/Container/Content/Body/Columns/Preview/Mini Card"


@onready var detail_name: Label = $"Frame/Container/Content/Body/Columns/Preview/Detail/Lines/Name"
@onready var detail_status: Label = $"Frame/Container/Content/Body/Columns/Preview/Detail/Lines/Status"
@onready var _oec53590d: Label = $"Frame/Container/Content/Body/Columns/Preview/Detail/Lines/Tint"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






@export var field: String = "frame"


var loadout: Dictionary = {}


var owned: Array = []


var display_name: String = ""


var _o57d734c5: PackedScene = preload("res://resources/profile/look_entry_element.tscn")






const _o61d6f1e3: Dictionary = {
	"none": "PROFILE_TINT_NONE", 
	"banner": "PROFILE_TINT_BANNER", 
	"palette": "PROFILE_TINT_PALETTE", 
	"gradient": "PROFILE_TINT_GRADIENT"
}










func _o6796efb9(current: Dictionary, owned_keys: Array, card_name: String) -> void :
	loadout = current.duplicate(true)
	owned = owned_keys
	display_name = card_name

	_oe5c9c521()
	refresh()
	open()


func get_kind() -> String:
	return field + "s"


func get_selected() -> String:
	return str(loadout.get(field, ProfileLook._o616c4e37))


func _o2616622a() -> Control:
	for row in list.get_children():

		if (row as LookEntryElement).key == get_selected():
			return row

	return buttons.decline_button



func _oaf11a50b() -> Array[String]:
	var yours: Array[String] = []
	var others: Array[String] = []

	for key in Utils.profile_definitions.get(get_kind(), {}):

		if key in owned:
			yours.append(str(key))
		else:
			others.append(str(key))

	yours.append_array(others)

	return yours





func _oe5c9c521() -> void :
	var listed: Array[String] = _oaf11a50b()
	var rows: Dictionary = {}

	for child in list.get_children():
		var row: LookEntryElement = child as LookEntryElement


		if row.key in listed:
			rows[row.key] = row
		else:
			list.remove_child(row)
			row.queue_free()

	for index in listed.size():
		var key: String = listed[index]
		var row: LookEntryElement = rows.get(key)
		var yours: bool = key in owned


		if row == null:
			row = _o57d734c5.instantiate() as LookEntryElement
			row.size_flags_vertical = Control.SIZE_EXPAND_FILL

			list.add_child(row)
			row.pressed.connect(_o4a538ec2.bind(key))

		list.move_child(row, index)
		row.display(key, get_kind(), loadout, yours, _o36a34be1(key, yours))

	UIManager._ocede837d(self)





func _o36a34be1(key: String, yours: bool) -> String:

	if yours:
		return tr("PROFILE_OWNED")

	return BadgeText._o3029afb0(ProfileLook._oa2d2261a(get_kind(), key))



func refresh() -> void :
	var selected: String = get_selected()
	var definition: Dictionary = ProfileLook._oa2d2261a(get_kind(), selected)
	var yours: bool = selected in owned

	for row in list.get_children():
		(row as LookEntryElement).set_pressed_no_signal((row as LookEntryElement).key == selected)

	mini_card.display(loadout, display_name)

	detail_name.text = tr(str(definition.get("name", selected)))


	if yours:
		detail_status.text = tr("PROFILE_OWNED")
		detail_status.modulate = LookEntryElement._oc16f3e94
	else:
		detail_status.text = BadgeText._o3029afb0(definition)
		detail_status.modulate = LookEntryElement._o857f67cd

	_oec53590d.text = tr(_o31e88e5d(definition))


	buttons._o0df99a29(yours)





func _o31e88e5d(definition: Dictionary) -> String:
	var tint: String = str(definition.get("tint", "none"))


	if field == "banner" and tint == "banner":
		return _o61d6f1e3.gradient

	return _o61d6f1e3.get(tint, _o61d6f1e3.none)




func _o4a538ec2(key: String) -> void :
	loadout[field] = key

	refresh()
