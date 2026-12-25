class_name ListStaticValueStepperElement

extends ListStaticValueElement





















@onready var detail_label: Label = $"Row/Detail"


@onready var _o8efac46b: BaseButton = $"Row/Down"


@onready var up_button: BaseButton = $"Row/Up"


@onready var edit_button: BaseButton = $"Row/Edit"









signal stepped(key: Variant, offset: int)




signal edit_pressed(key: Variant)






func _ready() -> void :
	super._ready()

	_o8efac46b.pressed.connect(_odea1802c.bind(-1))
	up_button.pressed.connect(_odea1802c.bind(1))
	edit_button.pressed.connect(handle_edit_pressed)






func set_bounds(_0: bool, _1: bool) -> void :
	up_button.disabled = not _0
	_o8efac46b.disabled = not _1


	edit_button.disabled = not _0 and not _1




func set_detail(_2: String) -> void :
	detail_label.text = _2
	detail_label.visible = not _2.is_empty()




func _odea1802c(_3: int) -> void :
	stepped.emit(key, _3)


func handle_edit_pressed() -> void :
	edit_pressed.emit(key)
