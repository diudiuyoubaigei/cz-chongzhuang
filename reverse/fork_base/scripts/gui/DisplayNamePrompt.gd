class_name DisplayNamePrompt

extends Menu












@onready var error_message: Label = $"Frame/Container/Content/Error Message"


@onready var name_input: LineEdit = $"Frame/Container/Content/Name Input"


@onready var accept_button: Button = $"Frame/Container/Content/Buttons/Accept"






var regex: RegEx = RegEx.new()






const _o63a4d0b7: int = 3


const _o630f83d5: int = 16






func _ready() -> void :
	regex.compile("^[A-Za-z0-9_]+( [A-Za-z0-9_]+)*$")



func _ob43a8916() -> void :
	error_message.text = ""
	name_input.text = ""

	show()
	TextEntry.request(name_input, "DISPLAY_NAME")


func _oc78d1579(_0: String) -> void :
	error_message.text = tr(_0)


func handle_accepted(_1: String) -> void :
	Modules.DISPLAY_NAME = _1
	error_message.text = ""

	hide()


func handle_accept_pressed() -> void :
	var _2: String = name_input.text.strip_edges()


	error_message.text = ""


	if _2.length() < _o63a4d0b7:
		error_message.text = tr("DISPLAY_NAME_TOO_SHORT")
		return

	if _2.length() > _o630f83d5:
		error_message.text = tr("DISPLAY_NAME_TOO_LONG")
		return


	if not regex.search(_2):
		error_message.text = tr("DISPLAY_NAME_INVALID")
		return

	Network.send(Packets.DisplayNamePrompt, Opcodes.DisplayName.Submit, {
		"name_string": _2
	})
