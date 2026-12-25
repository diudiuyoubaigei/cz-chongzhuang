class_name WhitelistPopup

extends MenuPopup













@onready var list: VBoxContainer = $"Frame/Container/Content/Body/Scroll/List"


@onready var empty: PopupRow = $"Frame/Container/Content/Body/Empty"


@onready var input: LineEdit = $"Frame/Container/Content/Body/Entry/Input"


@onready var add_button: Button = $"Frame/Container/Content/Body/Entry/Add"






@export var title_key: String = "":
	set(_0):
		title_key = _0

		if is_node_ready():
			apply_keys()


@export var placeholder_key: String = "":
	set(_1):
		placeholder_key = _1

		if is_node_ready():
			apply_keys()






func _ready() -> void :
	super._ready()

	apply_keys()


func apply_keys() -> void :
	if not title_key.is_empty():
		set_title(title_key)

	if not placeholder_key.is_empty():
		input.placeholder_text = placeholder_key




func _oddf0759b(_2: int) -> void :
	empty.visible = _2 == 0
