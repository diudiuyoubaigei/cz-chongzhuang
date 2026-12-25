class_name GuildRankElement

extends HBoxContainer










@onready var banner: TextureRect = $"Banner"


@onready var name_input: LineEdit = $"Name"



@onready var edit_button: Button = $"Edit"






var rank: int = 0






signal name_edited(rank: int, rank_name: String)


signal name_submitted(rank: int)


signal permissions_pressed(rank: int)






func _ready() -> void :
	name_input.text_changed.connect(_oeced0ef9)
	name_input.text_submitted.connect(_ob2e4a62c)
	edit_button.pressed.connect(handle_edit_pressed)


	name_input.focus_entered.connect(_o79d4ba6c)










func update(_0: int, _1: String, _2: String, _3: bool, _4: bool) -> void :
	rank = _0

	banner.texture = Resources._of1e534e9(rank)

	name_input.text = _1
	name_input.placeholder_text = _2
	name_input.editable = _3


	var _5: bool = rank == Modules._o37c9d382

	edit_button.disabled = not _4
	edit_button.text = "GUILD_OWNER_SEAT" if _5 else "GUILD_PERMISSIONS"


func _oeced0ef9(_6: String) -> void :
	name_edited.emit(rank, _6.strip_edges())


func _ob2e4a62c(_7: String) -> void :
	name_submitted.emit(rank)


func handle_edit_pressed() -> void :
	permissions_pressed.emit(rank)


func _o79d4ba6c() -> void :
	TextEntry.request(name_input, "GUILD_RANK_NAME")
