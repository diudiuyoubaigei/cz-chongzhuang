class_name ConfirmDialog

extends PopupOverlay





























@export var title_path: NodePath = ^"Panel/Content/Title"


@export var message_path: NodePath = ^"Panel/Content/Message"


@export var confirm_button_path: NodePath = ^"Panel/Content/Buttons/Confirm"


@export var cancel_button_path: NodePath = ^"Panel/Content/Buttons/Cancel"


var title_label: Label



var message_label: Control


var confirm_button: Button


var cancel_button: Button



var context: Dictionary = {}







signal confirmed(context: Dictionary)


signal cancelled(context: Dictionary)







func _ready() -> void :
	super._ready()

	title_label = get_node_or_null(title_path) as Label
	message_label = get_node_or_null(message_path) as Control
	confirm_button = get_node_or_null(confirm_button_path) as Button
	cancel_button = get_node_or_null(cancel_button_path) as Button

	if confirm_button:
		confirm_button.pressed.connect(handle_confirm_pressed)

	if cancel_button:
		cancel_button.pressed.connect(handle_cancel_pressed)










func prompt(_0: String, _1: String, _2: Dictionary = {}, _3: String = "", _4: String = "") -> void :
	context = _2

	if title_label:
		title_label.text = _0

	set_message(_1)

	if confirm_button and _3 != "":
		confirm_button.text = _3

	if cancel_button and _4 != "":
		cancel_button.text = _4

	open()





func _o9a49d890(_5: Dictionary) -> void :
	prompt(
		_5.get("title", ""), 
		_5.get("message", ""), 
		_5.get("context", {}), 
		_5.get("confirm_text", ""), 
		_5.get("cancel_text", "")
	)



func set_message(_6: String) -> void :
	if message_label is RichTextLabel:
		(message_label as RichTextLabel).text = _6
	elif message_label is Label:
		(message_label as Label).text = _6




func handle_confirm_pressed() -> void :
	var _7: Dictionary = context
	close()
	confirmed.emit(_7)


func handle_cancel_pressed() -> void :
	var _8: Dictionary = context
	close()
	cancelled.emit(_8)
