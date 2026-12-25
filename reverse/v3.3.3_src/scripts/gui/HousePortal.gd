class_name HousePortal

extends Menu












@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var rename_button: TextureButton = $"Frame/Container/Header/Elements/Rename"


@onready var _oe9a5c057: Label = $"Frame/Container/Content/Leads/Row/Destination"
@onready var _o3be4157f: Button = $"Frame/Container/Content/Leads/Row/Travel"


@onready var _o9d13b887: Label = $"Frame/Container/Content/Choices Header/Caption"


@onready var choices_grid: GridContainer = $"Frame/Container/Content/Choices/Scroll/Grid"
@onready var _of8b6c0a4: Label = $"Frame/Container/Content/Choices/Empty"


@onready var rename_popup: MenuPopup = $"Rename Popup"
@onready var rename_field: LineEdit = $"Rename Popup/Frame/Container/Content/Body/Field"
@onready var rename_error: PopupRow = $"Rename Popup/Frame/Container/Content/Body/Error"






var instance: String = ""
var _o8de1ea18: String = ""
var portal_name: String = ""
var destination: String = ""






const _od1140911: PackedScene = preload("res://resources/housing/portal_destination_element.tscn")


const _ob3620e9f: Color = Color(1, 1, 1, 1)
const _o080f254d: Color = Color(0.72, 0.72, 0.72, 1)


const _o976d99e5: Color = Color(1.0, 0.4, 0.4, 1)


const _o1d3d18ce: Vector2 = Vector2(322, 144)
const _oa70139e1: float = 28.0



const _o2c03930b: float = 12.0 + 1.0 + 6.0






func _ready() -> void :
	register_popups([rename_popup])

	Tooltip.attach(rename_button, "Tooltip").set_text("PORTAL_RENAME")

	rename_button.pressed.connect(_o5f108791)
	_o3be4157f.pressed.connect(_od408be4d)

	rename_popup.accepted.connect(_o92dfb517)
	rename_field.text_submitted.connect(_o92dfb517.unbind(1))

	rename_error.label.add_theme_color_override("font_color", _o976d99e5)





func display(_0: Dictionary) -> void :

	if _0.instance != instance:
		rename_popup.close()

	instance = _0.instance
	_o8de1ea18 = _0.key
	portal_name = _0.name
	destination = _0.destination

	render(_0.destinations)

	if not visible:
		open()




func render(_1: Array) -> void :
	title_label.text = get_title()

	var _2: bool = not destination.is_empty()

	_oe9a5c057.text = destination if _2 else tr("PORTAL_NOWHERE")
	_oe9a5c057.add_theme_color_override("font_color", _ob3620e9f if _2 else _o080f254d)

	_o3be4157f.disabled = not _2
	_o9d13b887.text = tr("PORTAL_LEAD_ELSEWHERE" if _2 else "PORTAL_CHOOSE_DESTINATION")

	_o8aba4b7d(_1)


func get_title() -> String:
	return portal_name if not portal_name.is_empty() else Utils._o2d088361(_o8de1ea18)




func _o8aba4b7d(_3: Array) -> void :

	for _4 in choices_grid.get_children():
		choices_grid.remove_child(_4)
		_4.queue_free()

	for _5 in _3:
		var _6: Button = _od1140911.instantiate() as Button

		_6.text = str(_5.name)
		_6.pressed.connect(_o01da51c2.bind(int(_5.warp)))

		choices_grid.add_child(_6)

	_of8b6c0a4.visible = _3.is_empty()

	bind_grid_neighbours(_3.size(), choices_grid)


func _od408be4d() -> void :
	Network.send(Packets.Housing, Opcodes.Housing.PortalTravel, {
		"instance_string" = instance
	})

	close()




func _o01da51c2(_7: int) -> void :
	Network.send(Packets.Housing, Opcodes.Housing.PortalAttune, {
		"instance_string" = instance, 
		"warp_byte" = _7
	})


func _o5f108791() -> void :
	rename_field.text = portal_name

	rename_popup.open()
	_o9596cabb("")

	TextEntry.request(rename_field, "PORTAL_RENAME")



func _o92dfb517() -> void :
	Network.send(Packets.Housing, Opcodes.Housing.PortalRename, {
		"instance_string" = instance, 
		"name_string" = rename_field.text.strip_edges()
	})




func _o7eb75bae(_8: String) -> void :
	if _8.is_empty():
		rename_popup.close()
		return

	_o9596cabb(Utils._o21becd7d(_8))




func _o9596cabb(_9: String) -> void :
	rename_error.set_text(_9)
	rename_error.visible = not _9.is_empty()

	rename_popup.frame_size = _o1d3d18ce + Vector2(0, _oa70139e1 if rename_error.visible else 0.0)


	_o793c0c1e()



func _o793c0c1e() -> void :
	await get_tree().process_frame


	if not rename_popup.is_visible_in_tree() or rename_popup.body.size.x < 1.0:
		return

	var _10: Control = rename_popup.get_node("Frame/Container/Header") as Control


	var _11: float = _10.get_combined_minimum_size().y + rename_popup.body.get_combined_minimum_size().y + _o2c03930b

	if _11 > rename_popup.frame_size.y:
		rename_popup.frame_size = Vector2(_o1d3d18ce.x, ceilf(_11))


func close(_12 = null) -> void :
	rename_popup.close()

	super.close()
