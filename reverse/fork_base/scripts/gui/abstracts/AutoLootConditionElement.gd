class_name AutoLootConditionElement

extends PanelContainer









@onready var row: Tooltip = $"Row"


@onready var _occ75ea0d: Label = $"Row/Text/Kind"


@onready var description_label: Label = $"Row/Text/Description"


@onready var edit_button: Button = $"Row/Edit"


@onready var remove_button: TextureButton = $"Row/Remove"






var index: int = 0






const _o8cca49bd: Color = Color(0.8, 0.8, 0.8, 1)






signal edit_requested(index: int)


signal remove_requested(index: int)






func _ready() -> void :
	edit_button.pressed.connect(handle_edit_pressed)
	remove_button.pressed.connect(handle_remove_pressed)


	edit_button.focus_entered.connect(row.display_from_focus.bind(edit_button))
	edit_button.focus_exited.connect(row.dismiss)





func update(condition: Dictionary, condition_index: int) -> void :
	index = condition_index

	_occ75ea0d.text = AutoLootText._od6b68415(condition.kind)
	description_label.text = AutoLootText._o7cc462c1(condition)

	description_label.add_theme_color_override("font_color", _o07b5c230(condition))

	row.set_text(AutoLootText._o460ce842(condition.kind))




static func _o07b5c230(condition: Dictionary) -> Color:

	if AutoLootText._o1033dbae(condition):
		return AutoLootRuleElement._o7d36b0e4

	return _o8cca49bd


func handle_edit_pressed() -> void :
	edit_requested.emit(index)


func handle_remove_pressed() -> void :
	remove_requested.emit(index)
