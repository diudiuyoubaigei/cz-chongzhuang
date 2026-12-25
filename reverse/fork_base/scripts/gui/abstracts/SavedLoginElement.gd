class_name SavedLoginElement

extends HBoxContainer








@onready var login_button: Button = $"Login"


@onready var remove_button: Button = $"Remove"






var username: String = ""






signal login_selected(username: String)


signal login_removed(username: String)






func _ready() -> void :
	login_button.pressed.connect( func(): login_selected.emit(username))
	remove_button.pressed.connect( func(): login_removed.emit(username))


func update(_0: String) -> void :
	username = _0


	login_button.text = Utils._o8a5fe642(username)
