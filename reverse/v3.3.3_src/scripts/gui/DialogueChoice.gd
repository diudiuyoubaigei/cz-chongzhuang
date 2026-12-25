class_name DialogueChoice

extends Menu











@onready var chatbox: NinePatchRect = $"Control/Chatbox"


@onready var dialogue_label: RichTextLabel = $"Control/Chatbox/VBox/Log Container/Log Margin/Dialogue Label"
@onready var _od8ecfbfc: NinePatchRect = $"Control/Chatbox/VBox/Log Container"
@onready var speaker_sprite: Sprite2D = $"Control/Speaker Sprite"
@onready var speaker_name_label: Label = $"Control/Speaker Name"
@onready var options_container: VBoxContainer = $"Control/Chatbox/VBox/Options Scroll/Options Container"


@onready var _o243f7cdc: ScrollContainer = $"Control/Chatbox/VBox/Options Scroll"
@onready var continue_prompt: Label = $"Control/Chatbox/VBox/Continue Prompt"








var _o122f77cf: Texture2D = preload("res://images/sprites/npcs/coder.png")




var current_speaker: String = ""


var current_npc_key: String = ""


var current_npc_instance: String = ""


var _o3a8a72b0: Dictionary = {}
var npc_display_name: String = ""


var _oac325874: bool = false


var cached_equipment_data: Array[Dictionary] = []
var _of8c45977: Dictionary = {}




var pending_action: Dictionary = {}


var _o2fdaed54: bool = false


var _o337927ec: bool = false





var _o3fb95c53: float = 0.0
var _o12cf0ed5: float = 0.0


var pending_choices: Array = []



var continue_touch_index: int = -1


var opened_msec: int = 0






const _o34d61adc: float = 80.0
const _o7102eb1e: float = 480.0


const _ob0007581: int = 4
const _odab04249: int = 12


const _oa94708ef: int = 6



const _oe242ad79: float = 0.3






signal option_selected(index: int, text: String)






func _ready() -> void :
	visible = false

	_o3fb95c53 = chatbox.offset_top
	_o12cf0ed5 = speaker_sprite.position.y

	if speaker_name_label:
		speaker_name_label.visible = false

	for button in options_container.get_children():
		button.visible = false




func open() -> void :

	if not visible:
		opened_msec = Time.get_ticks_msec()

	show()
	Modules._o49c93873 = true


func is_settled() -> bool:
	return visible and NPCChatDialogue._o882b9961(opened_msec)


func close(send_packet: Variant = true) -> void :
	if send_packet and current_npc_instance != "":
		send_close_packet()

	hide()
	clear_dialogue()
	Modules._o49c93873 = false


func clear_dialogue() -> void :
	dialogue_label.text = ""
	current_speaker = ""
	current_npc_key = ""
	current_npc_instance = ""
	_o3a8a72b0 = {}
	npc_display_name = ""
	pending_action = {}
	_o2fdaed54 = false
	_o337927ec = false
	pending_choices = []
	continue_touch_index = -1
	_oac325874 = false

	speaker_sprite.visible = true

	_o09b0a47f()
	_o85d09388()

	PaperDoll.clear_layers(speaker_sprite)


	speaker_sprite.position.x = _o34d61adc
	speaker_sprite.flip_h = false




func set_speaker_name(speaker: String) -> void :
	speaker_name_label.text = speaker


func _o1380bd53(npc_name: String) -> void :
	npc_display_name = npc_name



func set_speaker_sprite_npc(info: Dictionary) -> void :
	current_speaker = "npc"

	_o3a8a72b0 = info.duplicate()

	var npc_key: String = info.get("key", "coder")

	speaker_sprite.hframes = info.get("hframes", 2)
	speaker_sprite.vframes = info.get("vframes", 1)
	speaker_sprite.position.x = _o34d61adc


	if "appearance" in info:
		current_npc_key = npc_key

		PaperDoll.build(speaker_sprite, info.get("equipments", []), info.appearance)
	else:

		PaperDoll.clear_layers(speaker_sprite)

		var sprite_path: String = "res://images/sprites/npcs/" + npc_key + ".png"

		if ResourceLoader.exists(sprite_path):
			speaker_sprite.texture = load(sprite_path)
			current_npc_key = npc_key
		else:
			speaker_sprite.texture = _o122f77cf

		speaker_sprite.frame = 0
		speaker_sprite.flip_h = false

	var npc_definition: Dictionary = Utils._o1538c7b6(npc_key)
	npc_display_name = npc_definition.get("name", "Unknown NPC")
	set_speaker_name(npc_display_name)

	speaker_sprite.visible = not _oac325874


func _odd85af79(equipment_data: Array[Dictionary], appearance: Dictionary) -> void :
	cached_equipment_data = equipment_data
	_of8c45977 = appearance



func _o710d2b2c() -> void :
	current_speaker = "player"
	speaker_sprite.visible = true
	speaker_sprite.position.x = _o7102eb1e

	var player_name: String = Modules.DISPLAY_NAME if Modules.DISPLAY_NAME != "" else "Player"
	set_speaker_name(player_name)

	speaker_sprite.hframes = 4
	speaker_sprite.vframes = 12

	PaperDoll.build(speaker_sprite, cached_equipment_data, _of8c45977, true)


func _o7b3f4e52() -> void :
	if _o3a8a72b0.size() > 0:
		set_speaker_sprite_npc(_o3a8a72b0)
	if npc_display_name != "":
		set_speaker_name(npc_display_name)




func set_dialogue_text(text: String) -> void :
	dialogue_label.text = "[center]" + Utils._o67e8cf1d(Utils._o21becd7d(text)) + "[/center]"


func _o70f0b167(options: Array) -> void :
	add_option_buttons(options.size())

	var option_buttons: Array[Node] = options_container.get_children()

	for i in range(option_buttons.size()):
		var button: Button = option_buttons[i] as Button

		if i < options.size():
			button.text = options[i]
			button.visible = true
		else:
			button.visible = false

	_oce3ddbde(options.size())









func add_option_buttons(count: int) -> void :
	var template: Button = options_container.get_child(0) as Button

	while options_container.get_child_count() < count:
		var index: int = options_container.get_child_count()
		var button: Button = template.duplicate(0) as Button

		button.name = "Option" + str(index + 1)


		button.focus_mode = Control.FOCUS_NONE

		for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
			button.set_focus_neighbor(side, ^"")

		button.focus_next = ^""
		button.focus_previous = ^""

		options_container.add_child(button)
		button.pressed.connect(handle_option_pressed.bind(index))






func _oce3ddbde(count: int) -> void :
	var separation: int = _oa94708ef if count > _ob0007581 else _odab04249

	options_container.add_theme_constant_override("separation", separation)

	var growth: float = 0.0
	var height: float = 0.0

	if count > 0:
		var row: float = (options_container.get_child(0) as Button).get_combined_minimum_size().y
		var shown: int = mini(count, _o21b71440(row, separation)) if count > _ob0007581 else count

		height = shown * row + (shown - 1) * separation


		growth = maxf(0.0, height - _o335b0661()) / _o4efaab21()

	_o243f7cdc.custom_minimum_size.y = height
	_o243f7cdc.scroll_vertical = 0

	chatbox.offset_top = _o3fb95c53 - growth
	speaker_sprite.position.y = _o12cf0ed5 - growth


func _o4efaab21() -> float:
	var column: Control = _o243f7cdc.get_parent() as Control

	return maxf(column.anchor_bottom - column.anchor_top, 0.1)


func _o335b0661() -> float:
	var column: Control = _o243f7cdc.get_parent() as Control

	return (chatbox.offset_bottom - _o3fb95c53) * _o4efaab21() + column.offset_bottom - column.offset_top





func _o21b71440(row: float, separation: int) -> int:
	var screen: float = size.y


	if screen <= 0.0:
		return _ob0007581

	var frame: Control = chatbox.get_parent() as Control
	var top: float = frame.position.y + frame.size.y * chatbox.anchor_top + _o3fb95c53
	var spare: float = maxf(0.0, top - screen * _oe242ad79) * _o4efaab21()
	var rows: int = floori((_o335b0661() + spare + separation) / (row + separation))

	return maxi(rows, _ob0007581)


func _o09b0a47f() -> void :
	if not options_container.visible and _od8ecfbfc.visible:
		return

	options_container.visible = false
	_o243f7cdc.visible = false

	for button in options_container.get_children():
		button.visible = false

	_od8ecfbfc.visible = true

	_oce3ddbde(0)


func _o7f7d39a2() -> void :
	options_container.visible = true
	_o243f7cdc.visible = true
	_od8ecfbfc.visible = false


	Cursor._od2ff3339()



	UIManager.queue_refresh(self)



func _oc613d661() -> bool:
	if not is_settled():
		return false

	for button in options_container.get_children():
		if (button as Control).visible:
			return false

	return true


func _o6a0ce290(index: int) -> String:
	var buttons = options_container.get_children()

	if index >= 0 and index < buttons.size():
		return buttons[index].text

	return ""


func _o85d09388() -> void :
	if not continue_prompt:
		return

	var has_visible_options = false

	if options_container:
		for button in options_container.get_children():
			if button.visible:
				has_visible_options = true
				break


	if has_visible_options:
		continue_prompt.visible = false
		return

	if _o2fdaed54 or _o337927ec:
		continue_prompt.text = "- " + tr("CLICK_ANYWHERE_CONTINUE") + " -"
		continue_prompt.visible = true
	else:
		continue_prompt.visible = false




func handle_option_pressed(index: int) -> void :

	cancel_pending_tap()

	var option_text = _o6a0ce290(index)

	_o09b0a47f()
	set_dialogue_text(option_text)

	option_selected.emit(index, option_text)

	var node_id = get_meta("current_node_id") if has_meta("current_node_id") else ""

	pending_action = {
		"type": "select", 
		"index": index, 
		"node_id": node_id
	}

	_o2fdaed54 = true
	_o85d09388()


func handle_continue_pressed() -> void :

	cancel_pending_tap()

	var has_visible_options = false

	for button in options_container.get_children():
		if button.visible:
			has_visible_options = true
			break

	if has_visible_options:
		return



	if _o2fdaed54 and pending_action.size() > 0:
		if _o3a8a72b0.size() > 0:
			set_speaker_sprite_npc(_o3a8a72b0)
		if npc_display_name != "":
			set_speaker_name(npc_display_name)

		if pending_action.type == "select":
			send_select_packet(pending_action.index)
		else:
			send_continue_packet()

		pending_action = {}
		_o2fdaed54 = false
		return


	if _o337927ec and pending_choices.size() > 0:
		dialogue_label.text = ""
		_o710d2b2c()
		_o70f0b167(pending_choices)
		_o7f7d39a2()

		pending_choices = []
		_o337927ec = false
		_o85d09388()
		return



	if _o337927ec:
		send_continue_packet()
		return










func handle_chatbox_gui_input(event: InputEvent) -> void :


	if event.device == InputEvent.DEVICE_ID_EMULATION:
		return

	if event is InputEventScreenTouch:
		handle_chatbox_touch(event as InputEventScreenTouch)

		return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		handle_continue_pressed()


		accept_event()








func handle_chatbox_touch(touch: InputEventScreenTouch) -> void :

	if touch.pressed:
		continue_touch_index = touch.index

		return


	if touch.index != continue_touch_index:
		return

	cancel_pending_tap()


	if touch.canceled:
		return


	if not Rect2(Vector2.ZERO, chatbox.size).has_point(touch.position):
		return

	handle_continue_pressed()



func cancel_pending_tap() -> void :
	continue_touch_index = -1




func send_select_packet(choice_index: int) -> void :
	if current_npc_instance == "":
		return

	var node_id = get_meta("current_node_id") if has_meta("current_node_id") else ""

	Network.send(Packets.Dialogue, Opcodes.Dialogue.Select, {
		"source_string" = current_npc_instance, 
		"node_id_string" = node_id, 
		"choice_index_byte" = choice_index
	})


func send_continue_packet() -> void :
	if current_npc_instance == "":
		return

	var node_id = get_meta("current_node_id") if has_meta("current_node_id") else ""

	Network.send(Packets.Dialogue, Opcodes.Dialogue.Continue, {
		"source_string" = current_npc_instance, 
		"node_id_string" = node_id
	})


func send_close_packet() -> void :
	if current_npc_instance == "":
		return

	Network.send(Packets.Dialogue, Opcodes.Dialogue.Close, {
		"source_string" = current_npc_instance
	})




func _o84622311(info: Dictionary, entity) -> void :
	clear_dialogue()

	current_npc_instance = info.source

	var speaker_name = Utils._o21becd7d(info.speaker)
	set_speaker_name(speaker_name)
	_o1380bd53(speaker_name)

	if entity and entity.is_npc():
		var npc_definition: Dictionary = Utils._o1538c7b6(entity.key)
		_oac325874 = npc_definition.get("hideImage", false)

		set_speaker_sprite_npc(entity._o1767e437())

	set_meta("current_node_id", info.node_id)
	set_dialogue_text(info.text)
	_o09b0a47f()

	if "choices" in info and info.choices.size() > 0:
		var translated_choices: Array = []
		for choice in info.choices:
			translated_choices.append(Utils._o21becd7d(choice))
		pending_choices = translated_choices
	else:
		pending_choices = []

	_o337927ec = true
	_o85d09388()
	open()


func _oe638f84c(info: Dictionary) -> void :

	cancel_pending_tap()

	_o09b0a47f()
	_o7b3f4e52()

	set_meta("current_node_id", info.node_id)
	set_dialogue_text(info.text)

	if "choices" in info and info.choices.size() > 0:
		var translated_choices: Array = []
		for choice in info.choices:
			translated_choices.append(Utils._o21becd7d(choice))
		pending_choices = translated_choices
	else:
		pending_choices = []

	_o337927ec = true
	_o85d09388()


func handle_close() -> void :
	close(false)




func _oa742c579(npc_instance: String, npc_info: Dictionary, initial_text: String, options: Array) -> void :
	current_npc_instance = npc_instance

	clear_dialogue()

	if "name" in npc_info:
		set_speaker_name(npc_info.name)

	if "sprite" in npc_info:
		set_speaker_sprite_npc(npc_info.sprite)

	set_dialogue_text(initial_text)
	_o70f0b167(options)
	open()


func _o2851998e(text: String, options: Array) -> void :
	set_dialogue_text(text)
	_o09b0a47f()

	if options.size() > 0:
		pending_choices = options.duplicate()
		_o337927ec = true
	else:
		pending_choices = []
		_o337927ec = true

	_o85d09388()






func _unhandled_input(event: InputEvent) -> void :
	if not UIManager._o7e35155a() or not InputDeviceManager._ode4fd6e0():
		return

	if not InputDeviceManager._o2944b363(event, "ui_accept") or not _oc613d661():
		return

	get_viewport().set_input_as_handled()

	handle_continue_pressed()
