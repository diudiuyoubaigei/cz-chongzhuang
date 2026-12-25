class_name DecorationStorage

extends ContainerNode










@onready var frame: NinePatchRect = $"Container"


@onready var _o694fccd3: Label = $"Container/Container/Header/Elements/Counter"


@onready var _o6de526b7: Label = $"Container/Container/Header/Elements/Stack Size"


@onready var input_menu: AmountPopup = $"Container/Input Menu"


@onready var _o40d10e67: TextureButton = $"Container/Container/Content/Storage/Header/Deposit Lock"
@onready var _obaca03ed: Label = $"Container/Container/Content/Storage/Header/Deposit Label"
@onready var _o9bdb9783: TextureButton = $"Container/Container/Content/Storage/Header/Withdraw Lock"
@onready var _o773790e1: Label = $"Container/Container/Content/Storage/Header/Withdraw Label"


@onready var _o87345bd7: Button = $"Container/Container/Content/Storage/Header/Deposit Whitelist"
@onready var _oca21ce73: Button = $"Container/Container/Content/Storage/Header/Withdraw Whitelist"


@onready var whitelist_panel: MenuPopup = $"Whitelist Popup"



@onready var _o25d1b7d5: ScrollContainer = $"Whitelist Popup/Frame/Container/Content/Body/Scroll"
@onready var _of4183da4: VBoxContainer = $"Whitelist Popup/Frame/Container/Content/Body/Scroll/List"
@onready var _o95c92d0d: PanelContainer = $"Whitelist Popup/Frame/Container/Content/Body/Empty"
@onready var _oa64a9db0: LineEdit = $"Whitelist Popup/Frame/Container/Content/Body/Entry/Input"
@onready var _o9c7def1c: Button = $"Whitelist Popup/Frame/Container/Content/Body/Entry/Add"






var _oa2cf7464: PackedScene = preload("res://resources/lists/list_static_remove_element.tscn")


var _oe14aa444: Texture2D = preload("res://resources/lock/locked.tres")
var _oa13b2fe9: Texture2D = preload("res://resources/lock/locked_hover.tres")
var _oe89edf01: Texture2D = preload("res://resources/lock/locked_pressed.tres")
var _o53139a7f: Texture2D = preload("res://resources/lock/unlocked.tres")
var _o73f8cc5a: Texture2D = preload("res://resources/lock/unlocked_hover.tres")
var _o9ff6e77e: Texture2D = preload("res://resources/lock/unlocked_pressed.tres")


var inventory: ContainerNode


var housing: Housing
var social: Social


var deposit_access_level: int = Modules.ContainerAccess.Owner
var withdraw_access_level: int = Modules.ContainerAccess.Owner


var whitelist_is_deposit: bool = true


var deposit_allowed_players: Array = []
var withdraw_allowed_players: Array = []


var total_size: int = 0


var current_items: int = 0


var max_stack_size: int = 0


var selected_from_container: Modules.ContainerType
var _o2e15eb83: int
var _o0b961161: Modules.ContainerType






const _o1cde2bd2: Array = ["ACCESS_EVERYONE", "ROOMMATES", "FRIENDS", "ACCESS_WHITELIST", "ACCESS_OWNER"]






func _ready() -> void :
	container_type = Modules.ContainerType.Decoration

	supports_amount_buttons = true
	_o30384def = true


	grid = $"Container/Container/Content/Storage/Frame/Scroll/Grid"
	scroll = $"Container/Container/Content/Storage/Frame/Scroll"


	register_popups([whitelist_panel, input_menu])


	_oa64a9db0.text_submitted.connect(_oc5cc2647)
	_o9c7def1c.pressed.connect(_oc5cc2647)


	input_menu.accepted.connect(handle_accept_pressed)



func _oa5f59491() -> Control:
	return frame



func load(slot_count: int, _tab_count: int, stack_size: int = 0) -> void :
	total_size = slot_count
	max_stack_size = stack_size


	set_current_items(0)
	_o6de526b7.text = tr("STACK_SIZE_LABEL") % [stack_size]


	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()


	for i in range(slot_count):
		create_empty_slot()


func display() -> void :

	input_menu.close()

	reset_scroll()


	set_current_items(0)

	super.open()


func close(_unused = null) -> void :
	if not visible:
		return


	input_menu.close()


	_o40d10e67.visible = false
	_obaca03ed.visible = false
	_o9bdb9783.visible = false
	_o773790e1.visible = false
	_o87345bd7.visible = false
	_oca21ce73.visible = false
	whitelist_panel.close()
	deposit_access_level = Modules.ContainerAccess.Owner
	withdraw_access_level = Modules.ContainerAccess.Owner
	deposit_allowed_players = []
	withdraw_allowed_players = []

	reset_scroll()

	super.close()


func clear() -> void :
	super.clear()

	set_current_items(0)


func set_current_items(count: int) -> void :
	current_items = count

	_o694fccd3.text = str(current_items) + "/" + str(total_size)


func display_prompt(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType) -> void :
	selected_from_container = from_container
	_o2e15eb83 = index
	_o0b961161 = to_container



	var slot: SlotElement = grid.get_node(str(container_type) + str(index)) if from_container == Modules.ContainerType.Decoration else inventory.grid.get_child(index)


	var input_field_count = int(input_menu.input_field.text)
	var last_count = input_field_count if input_field_count < slot.count else slot.count


	input_menu.set_title("INPUT_AMOUNT")
	input_menu.open()


	if slot:
		input_menu._of684e766(slot.count, last_count)


	if not Modules._o8fc0f70e:
		TextEntry.request(input_menu.input_field, "ENTER_AMOUNT")


func create_empty_slot() -> void :
	var index = grid.get_child_count()
	var slot: SlotElement = _o74ba09fb(true, false) as SlotElement

	if not slot:
		return


	slot.pressed.connect(handle_slot_press.bind(container_type, index, Modules.ContainerType.Inventory))


	slot.gui_input.connect(handle_gui_input.bind(container_type, index, Modules.ContainerType.Inventory))


func set_slot(info: Dictionary, slot: SlotElement = null) -> void :
	var identifier = str(container_type) + str(int(info.index))
	var child: SlotElement = grid.get_node(identifier)
	var is_empty: bool = false

	if child:
		is_empty = child.is_empty()

	super.set_slot(info, slot)

	if child:
		if is_empty and not child.is_empty():
			set_current_items(current_items + 1)
		elif not is_empty and child.is_empty():
			set_current_items(current_items - 1)


func _obb391281(slots: Array) -> void :
	super._obb391281(slots)


	var count: int = 0

	for child in grid.get_children():
		if not child.is_empty():
			count += 1

	set_current_items(count)



func handle_slot_press(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType, count = null) -> void :
	if from_container == Modules.ContainerType.Inventory:
		var slot: SlotElement = inventory.grid.get_child(index)


		if slot.is_locked():
			return


	if not count and inventory.x_amount:
		display_prompt(from_container, index, to_container)
		return


	if not count and inventory.all_amount and from_container == Modules.ContainerType.Decoration:
		var slot: SlotElement = grid.get_node(str(container_type) + str(index))

		if slot:
			count = slot.count


	if not count and inventory.all_but_one_amount and from_container == Modules.ContainerType.Decoration:
		var stored: SlotElement = grid.get_node(str(container_type) + str(index))


		if not stored or stored.count <= 1:
			return

		count = stored.count - 1

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte" = container_type, 
		"fromContainer_byte" = from_container, 
		"toContainer_byte" = to_container, 
		"index_short" = index, 
		"toIndex_short" = -1, 
		"count_int" = count if count else inventory.transfer_amount, 
		"tab_byte" = 0, 
		"noteEnabled_bool" = false, 
	})


func handle_gui_input(event: InputEvent, from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType) -> void :
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		display_prompt(from_container, index, to_container)


func _ob80d8660(index: int, count: int = 1) -> void :
	handle_slot_press(Modules.ContainerType.Inventory, index, container_type, count)


func _o5cacb5b5() -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte" = Modules.ContainerType.Decoration, 
		"tab_byte" = 0, 
		"lockedSlots_short_array" = inventory.get_locked_slots()
	})


func handle_accept_pressed() -> void :

	var formatted_amount = Utils._ob31cb750(input_menu.input_field.text)


	if not formatted_amount.is_valid_int():
		return

	var amount: int = int(formatted_amount)


	if amount < 1:
		input_menu.close()
		return


	handle_slot_press(selected_from_container, _o2e15eb83, _o0b961161, amount)


	input_menu.close()


func _o3905cecf(level: int, can_toggle: bool, allowed_players: Array = []) -> void :
	deposit_access_level = level
	_o40d10e67.visible = can_toggle
	_obaca03ed.visible = can_toggle

	if can_toggle:
		deposit_allowed_players = allowed_players
		_o1e7d0c8c(_o40d10e67, _obaca03ed, level)


		if whitelist_is_deposit and whitelist_panel.visible:
			update_whitelist_panel(allowed_players)

	_oa74b4e5b()


func _o61614909(level: int, can_toggle: bool, allowed_players: Array = []) -> void :
	withdraw_access_level = level
	_o9bdb9783.visible = can_toggle
	_o773790e1.visible = can_toggle

	if can_toggle:
		withdraw_allowed_players = allowed_players
		_o1e7d0c8c(_o9bdb9783, _o773790e1, level)


		if not whitelist_is_deposit and whitelist_panel.visible:
			update_whitelist_panel(allowed_players)

	_oa74b4e5b()


func handle_deposit_lock_pressed() -> void :
	deposit_access_level = _odcb90652(deposit_access_level)
	_o1e7d0c8c(_o40d10e67, _obaca03ed, deposit_access_level)
	_oa74b4e5b()

	Network.send(Packets.Housing, Opcodes.Housing.LockDeposit, {
		"accessLevel_byte": deposit_access_level
	})


func handle_withdraw_lock_pressed() -> void :
	withdraw_access_level = _odcb90652(withdraw_access_level)
	_o1e7d0c8c(_o9bdb9783, _o773790e1, withdraw_access_level)
	_oa74b4e5b()

	Network.send(Packets.Housing, Opcodes.Housing.LockWithdraw, {
		"accessLevel_byte": withdraw_access_level
	})


func _odcb90652(current_level: int) -> int:
	return (current_level + 1) % Modules.ContainerAccess.size()


func _o1e7d0c8c(button: TextureButton, label: Label, level: int) -> void :
	var is_locked: bool = level != Modules.ContainerAccess.Everyone

	button.texture_normal = _oe14aa444 if is_locked else _o53139a7f
	button.texture_hover = _oa13b2fe9 if is_locked else _o73f8cc5a
	button.texture_pressed = _oe89edf01 if is_locked else _o9ff6e77e

	label.text = tr(_o1cde2bd2[level] if level >= 0 and level < _o1cde2bd2.size() else "ACCESS_OWNER")


func update_whitelist_panel(players: Array) -> void :
	for child in _of4183da4.get_children():
		child.queue_free()

	for username in players:
		var entry: ListStaticRemoveElement = _oa2cf7464.instantiate() as ListStaticRemoveElement


		_of4183da4.add_child(entry)

		entry.update(username, _o359220a7(username))
		entry.removed.connect(_oe0b7f173)



	_o95c92d0d.visible = players.is_empty()
	_o25d1b7d5.visible = not players.is_empty()


func _oc5cc2647(_text: String = "") -> void :
	var username: String = _oa64a9db0.text.strip_edges().to_lower()

	if username.is_empty():
		return

	_oa64a9db0.text = ""

	var opcode: int = Opcodes.Housing.WhitelistDeposit if whitelist_is_deposit else Opcodes.Housing.WhitelistWithdraw

	Network.send(Packets.Housing, opcode, {
		"isAdd_bool": true, 
		"username_string": username
	})


func _oe0b7f173(username: String) -> void :
	var opcode: int = Opcodes.Housing.WhitelistDeposit if whitelist_is_deposit else Opcodes.Housing.WhitelistWithdraw

	Network.send(Packets.Housing, opcode, {
		"isAdd_bool": false, 
		"username_string": username
	})


func _oa74b4e5b() -> void :
	var can_toggle: bool = _o40d10e67.visible

	_o87345bd7.visible = can_toggle and deposit_access_level == Modules.ContainerAccess.Whitelist
	_oca21ce73.visible = can_toggle and withdraw_access_level == Modules.ContainerAccess.Whitelist


	var active_level: int = deposit_access_level if whitelist_is_deposit else withdraw_access_level

	if whitelist_panel.visible and active_level != Modules.ContainerAccess.Whitelist:
		whitelist_panel.close()


func handle_deposit_whitelist_pressed() -> void :
	show_whitelist_panel(true)


func handle_withdraw_whitelist_pressed() -> void :
	show_whitelist_panel(false)


func show_whitelist_panel(is_deposit: bool) -> void :
	whitelist_is_deposit = is_deposit

	whitelist_panel.set_title("DEPOSIT_WHITELIST" if is_deposit else "WITHDRAW_WHITELIST")
	update_whitelist_panel(deposit_allowed_players if is_deposit else withdraw_allowed_players)

	whitelist_panel.open()


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory


func _o761915c6(new_housing: Housing) -> void :
	housing = new_housing


func _od260b8bc(new_social: Social) -> void :
	social = new_social


func _o359220a7(username: String) -> String:
	if housing and housing.house_names.get(username, "") != "":
		return housing.house_names[username]

	var friend_element: FriendElement = social._o49a2be7f(username) if social else null

	return friend_element._o9a0d7d08() if friend_element else Utils._o8a5fe642(username)
