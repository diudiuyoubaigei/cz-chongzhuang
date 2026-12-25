class_name TabletStorePopup

extends MenuPopup











@onready var _o61c53555: Label = $"Frame/Container/Content/Body/Info/Lines/Have"


@onready var _ob3d4ced4: HBoxContainer = $"Frame/Container/Content/Body/Amounts"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"


@onready var column: VBoxContainer = $"Frame/Container"
@onready var header: Control = $"Frame/Container/Header"






var key: String = ""


var _of807ae1c: int = 0


var amount: int = 1






const _o30a42394: float = 304.0






signal amount_requested(maximum: int)






func _ready() -> void :
	super._ready()

	for button in _ob3d4ced4.get_children():
		(button as Button).pressed.connect(_odf5b8040.bind(str(button.name)))






func _oabc4109e(tablet_key: String, title: String, bag: int) -> void :
	key = tablet_key
	_of807ae1c = bag

	set_title(tr("TABLETS_STORE_TITLE").format({"name": title}, "{{_}}"))

	_o61c53555.text = tr("TABLETS_STORE_HAVE").format({"count": bag}, "{{_}}")

	select_amount(TabletConstants._o28be2f6a)

	open()

	_o180d3a29()




func _o180d3a29() -> void :
	await get_tree().process_frame


	if not is_visible_in_tree():
		return

	var body_height: float = body.get_combined_minimum_size().y + body.offset_top - body.offset_bottom
	var column_insets: float = column.offset_top - column.offset_bottom
	var separation: float = column.get_theme_constant("separation")

	frame_size = Vector2(_o30a42394, ceilf(header.get_combined_minimum_size().y + separation + body_height + column_insets))




func select_amount(button_name: String) -> void :
	for button in _ob3d4ced4.get_children():
		(button as Button).set_pressed_no_signal(button.name == button_name)

	match button_name:
		TabletConstants._o28be2f6a:
			set_amount(_of807ae1c)


		TabletConstants._o041dede5:
			return

		_:
			set_amount(int(button_name))




func set_amount(value: int) -> void :
	amount = clampi(value, 1, maxi(_of807ae1c, 1))

	buttons.accept_text = tr("TABLETS_STORE").format({"count": amount}, "{{_}}")




func _odf5b8040(button_name: String) -> void :
	select_amount(button_name)


	if button_name == TabletConstants._o041dede5:
		amount_requested.emit(_of807ae1c)
