class_name ATM

extends Menu









@onready var frame: NinePatchRect = $"Frame"


@onready var _ocfce78ee: TextureButton = $"Frame/Container/Content/Inventory/Buttons/Item"
@onready var _oe50b5fd8: TextureRect = $"Frame/Container/Content/Inventory/Buttons/Item/Noted Icon"
@onready var _oaa39bfba: TextureRect = $"Frame/Container/Content/Inventory/Buttons/Item/Icon"
@onready var item_select_amount: Label = $"Frame/Container/Content/Inventory/Buttons/Item/Amount"
@onready var _oaeb8cf8d: TextureRect = $"Frame/Container/Content/Inventory/Buttons/Return/Noted Icon"
@onready var _o9d18cb60: TextureRect = $"Frame/Container/Content/Inventory/Buttons/Return/Icon"
@onready var _o84f9b8f9: Label = $"Frame/Container/Content/Inventory/Buttons/Return/Amount"






var inventory: ContainerNode


var key: String = ""
var selected_index: int = -1
var selected_count: int = -1
var _o7aae46f3: int = -1
var _o6c59188c: int = -1






func _ready() -> void :
	supports_amount_buttons = true


func toggle() -> void :
	super.toggle()

	if visible:
		display()


func display() -> void :
	clear()

	super.open()


func get_input_max_count(_0: SlotElement) -> int:
	if not _0.noted:
		return inventory.get_count(_0.key, false)
	return _0.count


func close(_1 = null) -> void :
	super.close()

	clear()


func _o6f748a9e() -> void :
	frame.modulate = Color(0.5, 0.5, 0.5, 1)


func _ofa6cd081() -> void :
	frame.modulate = Color(1, 1, 1, 1)



func handle_select(_2: Dictionary) -> void :

	if "key" in _2 and _2.key != key:
		return Log.warning("Mismatch in store identifier. Cannot proceed.", "ATM")


	if not visible:
		return


	reset_selected_item()


	selected_index = -1
	selected_count = -1

	_oe50b5fd8.visible = false
	_oaa39bfba.texture = null
	item_select_amount.text = ""

	_oaeb8cf8d.visible = false
	_o9d18cb60.texture = null
	_o84f9b8f9.text = ""

	var _3: SlotElement = inventory.grid.get_child(_2.index) as SlotElement


	selected_index = _2.index
	selected_count = _2.count
	_o7aae46f3 = selected_index
	_o6c59188c = selected_count


	_oe50b5fd8.visible = _3.noted
	_oaa39bfba.texture = _3.icon_texture.texture


	_oaeb8cf8d.visible = not _3.noted
	_o9d18cb60.texture = _3.icon_texture.texture
	_o84f9b8f9.text = str(_2.count)


	if _2.count > 1:
		item_select_amount.text = Utils._o1d4231fd(_2.count)
	else:
		item_select_amount.text = ""


	if _3:
		update_slot_textures(_3.rarity, _3.key)


		_3.modulate = Color(0.5, 0.5, 0.5, 0.5)


func _o9f6bdf37() -> void :

	if _o7aae46f3 < 0 or _o6c59188c < 1:
		return


	if inventory:
		var _4: SlotElement = inventory.grid.get_child(_o7aae46f3)
		if _4:
			_4.modulate = Color(1, 1, 1, 1)


	_o7aae46f3 = -1
	_o6c59188c = -1


	update_slot_textures()


func update_slot_textures(_5: Modules.ItemRarity = Modules.ItemRarity.Common, _6: String = "") -> void :
	var _7: Dictionary = Resources._oa6534d5c(_5, _6)

	_ocfce78ee.texture_normal = _7.normal
	_ocfce78ee.texture_hover = _7.hover
	_ocfce78ee.texture_pressed = _7.pressed


func clear() -> void :

	reset_selected_item()

	update_slot_textures()


	selected_index = -1
	selected_count = -1

	_oe50b5fd8.visible = false
	_oaa39bfba.texture = null
	item_select_amount.text = ""

	_oaeb8cf8d.visible = false
	_o9d18cb60.texture = null
	_o84f9b8f9.text = ""


func reset_selected_item() -> void :
	if selected_index == -1:
		return

	if inventory:
		var _8: SlotElement = inventory.grid.get_child(selected_index)
		if _8:
			_8.modulate = Color(1, 1, 1, 1)


func _oce8466ad(_9: ContainerNode) -> void :
	inventory = _9


func _ob80d8660(_10: int, _11: int = 1) -> void :
	var _12: SlotElement = inventory.grid.get_child(_10) as SlotElement


	if not _12 or _12.is_empty() or _12.is_locked():
		return

	Network.send(Packets.ATM, Opcodes.ATM.Select, {
		"index_short" = _10, 
		"count_int" = _11
	})


func handle_confirm_button_pressed() -> void :

	if selected_index == -1 or selected_count == -1 or _oaa39bfba.texture == null or _o9d18cb60.texture == null:
		return

	Network.send(Packets.ATM, Opcodes.ATM.Confirm, {
		"index_short" = selected_index, 
		"count_int" = selected_count
	})


	reset_selected_item()


	_oe50b5fd8.visible = false
	_oaa39bfba.texture = null
	item_select_amount.text = ""

	_oaeb8cf8d.visible = false
	_o9d18cb60.texture = null
	_o84f9b8f9.text = ""

	selected_index = -1
	selected_count = -1


	update_slot_textures()
