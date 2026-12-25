class_name ColourPickerPopup

extends MenuPopup














@onready var preview: HBoxContainer = $"Frame/Container/Content/Body/Preview"


@onready var presets_grid: GridContainer = $"Frame/Container/Content/Body/Presets"


@onready var channels: ColourChannels = $"Frame/Container/Content/Body/Channels"


@onready var _o02407d6b: PopupRow = $"Frame/Container/Content/Body/Locked"



@onready var _o35bbad96: HBoxContainer = $"Frame/Container/Content/Body/Locked Buttons"
@onready var _o06bf0ddf: Button = $"Frame/Container/Content/Body/Locked Buttons/Membership"
@onready var _o90399460: Button = $"Frame/Container/Content/Body/Locked Buttons/Close"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var custom_allowed: bool = true


var _o615fe812: Array[Color] = []


var _o06f14516: PackedScene = preload("res://resources/guilds/guild_colour_button.tscn")






signal previewed(colour: Color)


signal membership_requested






func _ready() -> void :
	super._ready()

	channels.colour_changed.connect(_ocd771302)
	_o06bf0ddf.pressed.connect(_oc1b00fa0)
	_o90399460.pressed.connect(handle_declined)

	refresh_rows()







func _o1b55d365(_0: Array[Color]) -> void :

	if _0 == _o615fe812:
		refresh_rows()

		return

	_o615fe812 = _0.duplicate()

	for _1 in presets_grid.get_children():
		presets_grid.remove_child(_1)
		_1.queue_free()

	for _2 in _o615fe812:
		var _3: GuildColourButton = _o06f14516.instantiate() as GuildColourButton

		presets_grid.add_child(_3)

		_3.set_colour(_2)
		_3.pressed.connect(_ob67f3f33.bind(_2))

	refresh_rows()





func _od582a82b(_4: bool) -> void :
	custom_allowed = _4

	refresh_rows()


func refresh_rows() -> void :
	var _5: bool = not _o615fe812.is_empty()


	var _6: bool = custom_allowed or _5

	presets_grid.visible = _5
	channels.visible = custom_allowed
	_o02407d6b.visible = not custom_allowed
	_o35bbad96.visible = not custom_allowed


	_o90399460.visible = not _6

	buttons.visible = _6
	close_button.visible = _6





func _oe7e49a83(_7: Color) -> void :
	channels.set_colour(_7)

	open()



	if custom_allowed:
		TextEntry.request(channels.hex_field, "COLOUR_HEX")




func _ocd771302(_8: Color) -> void :
	previewed.emit(_8)




func _ob67f3f33(_9: Color) -> void :
	channels.set_colour(_9)

	previewed.emit(channels.colour)



func _oc1b00fa0() -> void :
	handle_declined()

	membership_requested.emit()
