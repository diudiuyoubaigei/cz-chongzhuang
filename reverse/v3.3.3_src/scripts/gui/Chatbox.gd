class_name Chatbox

extends Menu




















@onready var frame: Control = $"Frame"


@onready var background: NinePatchRect = $"Frame/Background"



@onready var input_row: HBoxContainer = $"Frame/Body/Input Row"


@onready var input: LineEdit = $"Frame/Body/Input Row/Input"



@onready var suggestions: CommandSuggestions = $"Frame/Body/Suggestions"



@onready var minimize_button: TextureButton = $"Frame/Minimize Button"


@onready var timer: Timer = $"Timer"




@onready var tabs: HBoxContainer = $"Frame/Tabs"


@onready var chatbox_global_button: Button = $"Frame/Tabs/Global"


@onready var _oecc7c1e9: Button = $"Frame/Tabs/Game"


@onready var _ob8232a82: Button = $"Frame/Tabs/Guild"


@onready var _oa54ea1bb: Button = $"Frame/Tabs/Party"


@onready var _oad7dd1f3: Button = $"Frame/Tabs/Private Messages"


@onready var unread: TextureRect = $"Frame/Tabs/Private Messages/Unread"


@onready var unread_amount: Label = $"Frame/Tabs/Private Messages/Unread/Amount"


@onready var _o1647ef70: TextureRect = $"Frame/Minimize Button/Unread"


@onready var _o9154bd71: Label = $"Frame/Minimize Button/Unread/Amount"





@onready var chat_log_container: MarginContainer = $"Frame/Body/Chat Log"


@onready var chat_log: VBoxContainer = $"Frame/Body/Chat Log/Scroll/List"


@onready var chat_log_scroll: ChatLogScroll = $"Frame/Body/Chat Log/Scroll"


@onready var _o44a6d069: MarginContainer = $"Frame/Private Chat Log"


@onready var private_message_chat_log_scroll: ChatLogScroll = $"Frame/Private Chat Log/Scroll"


@onready var _o93ec8a81: VBoxContainer = $"Frame/Private Chat Log/Scroll/List"


@onready var private_message_empty_hint: Label = $"Frame/Private Chat Log/Empty Hint"


@onready var private_message_player_list: VBoxContainer = $"Frame/Background/Scroll/Container"



@onready var _o71569fc3: ColorRect = $"Frame/Background/Divider"




@onready var _o88bbc1de: HFlowContainer = $"Frame/Emoji Menu/Scroll/Grid"


@onready var emoji_button: TextureButton = $"Frame/Body/Input Row/Emoji Button"


@onready var emoji_menu: NinePatchRect = $"Frame/Emoji Menu"


@onready var emoji_popup: MenuPopup = $"Emoji Popup"


@onready var _o80defd94: Label = $"Emoji Popup/Frame/Container/Content/Body/Info/Label"







var _o74b1d7cb: float = 0.0
var _oeb8ac913: float = 0.0
var _o4f60af45: float = 0.0
var _o34523171: float = 0.0



var _o01392eef: float = 0.0
var _o606054c2: float = 0.0
var _o8de717d4: float = 0.0








var _od22db055: float = 0.0


var preview_restore: bool = false


var preview_unparked: bool = false


var is_retracted: bool = false


var retract_tween: Tween


var arrow_texture: Texture2D = preload("res://resources/misc/arrow_button_right.tres")
var _o1a766a1a: Texture2D = preload("res://resources/misc/arrow_button_right_hover.tres")
var _o68533a3e: Texture2D = preload("res://resources/misc/arrow_button_right_pressed.tres")



var _oe3a656f5: Texture2D
var _od929ce70: Texture2D
var _o94b1f794: Texture2D


var _o9769ebc7: int = 0


var is_closing: bool = false


var total_unread_messages: int = 0


var global_cooldown_end_ms: int = 0



var global_cooldown_timer: Timer


var selected_chat_type: int = Modules.ChatType.Game








var tab_scroll_state: Dictionary = {}



var filter_generation: int = 0



var _o5c8992ce: bool = false


var selected_private_message_username: String = ""


var chat_element: PackedScene = preload("res://resources/chat/chat_element.tscn")


var chat_player_element: PackedScene = preload("res://resources/chat/chat_player_element.tscn")


var command_history: Array[String] = []




var history_index: int = -1


var _oc315a6ae: String = ""



var suppress_completion: bool = false



var option_menu: OptionMenu






const _obc861ef5: int = 150



const _o6fbb1fb9: StringName = &"chatbox_log_filter"


const _of79541db: float = 32.0



const _ocaee1b04: float = 16.0


const _o69f89982: float = 7.0



const _o8c88ceea: Array[String] = ["server", "trade", "guild"]







const _of819a009: String = "GLOBAL"


const _o60ef9b69: int = 50


const _o4e9ece76: Array[String] = ["misc:MEMBERSHIP_LAPSED", "misc:MEMBERSHIP_LAPSED_PETS"]







signal profile_requested(target: String)


signal store_requested






func _ready() -> void :

	tab_rail = tabs


	focus_companion = true

	InputDeviceManager.device_changed.connect(_o30c05478)


	recapture_frame_baseline()


	_oe3a656f5 = minimize_button.texture_normal
	_od929ce70 = minimize_button.texture_hover
	_o94b1f794 = minimize_button.texture_pressed


	register_popups([emoji_popup])

	emoji_popup.set_title("MEMBERSHIP")
	_o80defd94.text = "EMOJI_NOT_AVAILABLE"
	emoji_popup.accepted.connect(_oeed91cf0)
	emoji_popup.declined.connect(_oeed91cf0)


	background.hide()
	tabs.hide()
	emoji_menu.hide()
	hide_emoji_not_available()



	_ofc65de9b()



	apply_chatbox_position(Modules.GameSettings.chatbox_position)

	_o39ce7bde()



	StateHub.party.changed.connect(_o46476c0e)

	_o46476c0e()



	is_retracted = Modules.GameSettings.chatbox_retracted




	apply_retraction.call_deferred(false)

	_ofc65de9b()






	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE


	_o290f8a13(false)














	chat_log_scroll.hide()



	LessonTargets._o7ff80223(chat_log_scroll)


	for child in _o88bbc1de.get_children():
		var button: EmojiButton = child as EmojiButton

		button.pressed.connect(_ob82f8fe7.bind(button))


	emoji_menu.visibility_changed.connect(_ofc65de9b)


	global_cooldown_timer = Timer.new()
	global_cooldown_timer.wait_time = 1.0
	global_cooldown_timer.timeout.connect(_o465a0a2a)
	add_child(global_cooldown_timer)



func get_active_log_scroll() -> ChatLogScroll:
	if selected_chat_type == Modules.ChatType.PrivateMessage:
		return private_message_chat_log_scroll

	return chat_log_scroll







func focus_chat_log() -> void :
	var line: ChatElement = _oef88bcd8()


	if line != null:
		line.grab_focus()

		return

	var scroll: ChatLogScroll = get_active_log_scroll()

	scroll.focus_mode = Control.FOCUS_ALL
	scroll.grab_focus()


func _oef88bcd8() -> ChatElement:
	var whispers: bool = selected_chat_type == Modules.ChatType.PrivateMessage
	var list: VBoxContainer = _o93ec8a81 if whispers else chat_log

	for index in range(list.get_child_count() - 1, -1, -1):
		var line: ChatElement = list.get_child(index) as ChatElement


		if line != null and UIManager._o505c358b(line):
			return line

	return null


func release_chat_log() -> void :
	for scroll in [chat_log_scroll, private_message_chat_log_scroll]:
		scroll.focus_mode = Control.FOCUS_NONE





func set_line_focus(enabled: bool) -> void :
	for list in [chat_log, _o93ec8a81]:
		for child in list.get_children():
			var line: ChatElement = child as ChatElement


			if line != null:
				line._o149bc04b(enabled)


func _o30c05478(_device: int) -> void :

	set_line_focus(InputDeviceManager._ode4fd6e0() and background.visible)

	if not InputDeviceManager._ode4fd6e0():
		release_chat_log()
	elif visible:
		focus_chat_log()












func _o290f8a13(interactive: bool) -> void :
	apply_log_filter(chat_log_scroll, interactive)
	apply_log_filter(private_message_chat_log_scroll, interactive)


	set_line_focus(interactive and InputDeviceManager._ode4fd6e0())




func apply_log_filter(node: Node, interactive: bool) -> void :
	var control: Control = node as Control

	if control != null:
		if interactive:
			if control.has_meta(_o6fbb1fb9):
				control.mouse_filter = control.get_meta(_o6fbb1fb9)

				control.remove_meta(_o6fbb1fb9)
		elif not control.has_meta(_o6fbb1fb9):
			control.set_meta(_o6fbb1fb9, control.mouse_filter)

			control.mouse_filter = Control.MOUSE_FILTER_IGNORE

	for child in node.get_children():
		apply_log_filter(child, interactive)








func _ofbc16293(shown: bool) -> void :
	private_message_player_list.visible = shown
	_o71569fc3.visible = shown
	private_message_chat_log_scroll.visible = shown
	_o44a6d069.visible = shown









func apply_chatbox_position(index: int) -> void :
	var frame_height: float = _o34523171 - _o4f60af45

	if index == 1:
		frame.anchor_top = 1.0
		frame.anchor_bottom = 1.0
		frame.offset_bottom = - _of79541db
		frame.offset_top = - _of79541db - frame_height
	else:
		frame.anchor_top = _o74b1d7cb
		frame.anchor_bottom = _oeb8ac913
		frame.offset_bottom = _o34523171
		frame.offset_top = _o4f60af45









func recapture_frame_baseline() -> void :
	var anchor_shift: float = frame.anchor_left * frame.get_parent_area_size().x

	_o74b1d7cb = frame.anchor_top
	_oeb8ac913 = frame.anchor_bottom
	_o4f60af45 = frame.offset_top
	_o34523171 = frame.offset_bottom
	_o8de717d4 = frame.offset_right - frame.offset_left
	_od22db055 = Utils._oc98a2063(frame)

	_o01392eef = _od22db055 - anchor_shift
	_o606054c2 = _o69cbe77d() - anchor_shift







func _o69cbe77d() -> float:
	var handle_edge: float = (_o8de717d4 + minimize_button.offset_left) * frame.scale.x
	var pivot_shift: float = Utils._o050e86da(frame, frame.pivot_offset.x) * (1.0 - frame.scale.x)

	return _ocaee1b04 - handle_edge - pivot_shift





func get_hud_slide() -> Vector2:
	var sliding: bool = retract_tween != null and retract_tween.is_running()

	if not sliding and ( not is_retracted or preview_unparked):
		return Vector2.ZERO


	var slide: float = frame.offset_left - _o01392eef

	return Vector2( - slide if frame.is_layout_rtl() else slide, 0.0)




func apply_retraction(animated: bool) -> void :
	var target: float = _o606054c2 if is_retracted else _o01392eef

	_oa856964c()
	_o78f38650()


	if retract_tween:
		retract_tween.kill()

	if not animated or fade_duration <= 0.0:
		frame.offset_left = target
		frame.offset_right = target + _o8de717d4
		return



	var easing: Tween.EaseType = Tween.EASE_IN if is_retracted else Tween.EASE_OUT

	retract_tween = create_tween()
	retract_tween.set_trans(Tween.TRANS_QUAD).set_ease(easing)
	retract_tween.tween_property(frame, "offset_left", target, fade_duration)
	retract_tween.parallel().tween_property(frame, "offset_right", target + _o8de717d4, fade_duration)



func _oa856964c() -> void :

	minimize_button.flip_h = minimize_button.is_layout_rtl()
	minimize_button.texture_normal = arrow_texture if is_retracted else _oe3a656f5
	minimize_button.texture_hover = _o1a766a1a if is_retracted else _od929ce70
	minimize_button.texture_pressed = _o68533a3e if is_retracted else _o94b1f794



func handle_gui_scale_changed() -> void :
	super ()

	_oa856964c()




func set_retracted(retracted: bool) -> void :
	if is_retracted == retracted:
		return

	is_retracted = retracted

	apply_retraction(true)

	_ofc65de9b()

	_o3fd48550(retracted)






func _ofc65de9b() -> void :
	input_row.visible = background.visible


	if not background.visible:
		suggestions.dismiss()


	minimize_button.visible = is_retracted or (background.visible and not emoji_menu.visible)

	_o290f8a13(background.visible)


func _o8415d3d8(keys: Array) -> void :
	for child in _o88bbc1de.get_children():
		var button: EmojiButton = child as EmojiButton
		var key: String = button.chatbox_value.replace("@", "")

		if key in keys:
			button.show()
			button.enable()


func _o41d01876(has_membership: bool = false) -> void :
	for child in _o88bbc1de.get_children():
		var button: EmojiButton = child as EmojiButton


		if not button.membership:
			continue

		if has_membership:
			button.enable()
		else:
			button._oed4c866e()


func display() -> void :


	set_retracted(false)


	var was_closing: bool = is_closing


	is_closing = false
	background.modulate.a = 1.0
	tabs.modulate.a = 1.0
	input_row.modulate.a = 1.0

	if not timer.is_stopped():
		timer.stop()


	background.show()
	tabs.show()

	_ofc65de9b()


	hide_emoji_not_available()


	if InputDeviceManager._ode4fd6e0():
		focus_chat_log()
	elif not Modules._o8fc0f70e:
		TextEntry.request(input, "CHAT")


	chat_log_scroll.visible = selected_chat_type != Modules.ChatType.PrivateMessage

	_ofbc16293(selected_chat_type == Modules.ChatType.PrivateMessage)


	frame.mouse_filter = Control.MOUSE_FILTER_STOP


	_o290f8a13(true)



	tab_scroll_state.clear()

	filter_chat_type(selected_chat_type)




	get_active_log_scroll()._o824f9ba9()


	if fade_tween:
		fade_tween.kill()

	if not was_closing:
		modulate.a = 0.0
		fade_tween = create_tween()
		fade_tween.tween_property(self, "modulate:a", 1.0, fade_duration)









func _oa09f0541(info: Dictionary) -> bool:
	var source: String = info.source.to_lower()


	if source == "server":
		return true


	if info.chat_type == Modules.ChatType.Global:
		return true



	if info.chat_type == Modules.ChatType.Guild:
		return true


	return not source in _o8c88ceea



func display_chat_log(force: bool = false) -> void :


	if not is_inside_tree():
		return


	if background.visible:
		return












	if is_retracted or (Modules.GameSettings.hide_chatbox and not force):


		chat_log_scroll.hide()



		frame.mouse_filter = Control.MOUSE_FILTER_IGNORE

		_o290f8a13(false)

		return


	_ofbc16293(false)



	chat_log.show()
	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE



	_o290f8a13(false)


	filter_chat_type(-1)



	chat_log_scroll._o824f9ba9()




	if not fading_out:

		if fade_tween and fade_tween.is_running():
			fade_tween.kill()

		modulate.a = 1.0


	timer.start(_o69f89982)



func hide_with_timer() -> void :

	if not background.visible:
		return

	is_closing = true


	_o9769ebc7 = Time.get_ticks_msec()

	input.release_focus()
	emoji_menu.hide()
	hide_emoji_not_available()



	if fade_duration > 0.0:
		if fade_tween:
			fade_tween.kill()

		fade_tween = create_tween()
		fade_tween.tween_property(background, "modulate:a", 0.0, fade_duration)
		fade_tween.parallel().tween_property(tabs, "modulate:a", 0.0, fade_duration)
		fade_tween.parallel().tween_property(input_row, "modulate:a", 0.0, fade_duration)
		fade_tween.finished.connect(complete_chatbox_hide)
	else:
		complete_chatbox_hide()


func complete_chatbox_hide() -> void :
	is_closing = false

	background.hide()
	background.modulate.a = 1.0
	tabs.hide()
	tabs.modulate.a = 1.0
	input_row.modulate.a = 1.0

	_ofc65de9b()




	display_chat_log(true)






func handle_hud_recached() -> void :
	if is_retracted and not preview_unparked:
		return

	recapture_frame_baseline()





func handle_hud_placed(_moved: bool) -> void :
	recapture_frame_baseline()

	if is_retracted and not preview_unparked:
		apply_retraction(false)












func handle_hud_preview(active: bool) -> void :
	if active:
		preview_restore = background.visible




		if is_retracted:
			preview_unparked = true

			if retract_tween:
				retract_tween.kill()

			frame.offset_left = _o01392eef
			frame.offset_right = _o01392eef + _o8de717d4

		if fade_tween:
			fade_tween.kill()

		timer.stop()

		background.show()
		background.modulate.a = 1.0
		tabs.show()
		tabs.modulate.a = 1.0
		input_row.modulate.a = 1.0

		chat_log_scroll.show()
		_ofc65de9b()

		return

	background.visible = preview_restore
	tabs.visible = preview_restore

	if preview_unparked:
		preview_unparked = false

		apply_retraction(false)

	_ofc65de9b()
	display_chat_log(false)









func _obca88280(should_hide: bool) -> void :
	if Modules.GameSettings.hide_chatbox == should_hide:
		return

	Modules.GameSettings.hide_chatbox = should_hide

	Storage.save(Modules.GameSettings, true)







func _o3fd48550(retracted: bool) -> void :
	if Modules.GameSettings.chatbox_retracted == retracted:
		return

	Modules.GameSettings.chatbox_retracted = retracted

	Storage.save(Modules.GameSettings, true)







func handle_minimize_button_pressed() -> void :
	if is_retracted:
		return display()

	set_retracted(true)

	hide_with_timer()


func toggle() -> void :

	emoji_menu.hide()



	if background.visible and not is_closing:
		hide_with_timer()
	else:
		display()



func filter_chat_type(chat_type: int) -> void :




	var is_tab_change: bool = chat_type != -1 and chat_type != selected_chat_type



	if is_tab_change and not _o5c8992ce:
		tab_scroll_state[selected_chat_type] = get_active_log_scroll()._ob744631d()



	if chat_type != -1:
		selected_chat_type = chat_type

		_o39ce7bde()

	if chat_type == Modules.ChatType.PrivateMessage:
		chat_log_scroll.hide()
		_ofbc16293(true)

		private_message_empty_hint.visible = selected_private_message_username.is_empty()
	else:
		chat_log_scroll.show()
		_ofbc16293(false)


	if not selected_private_message_username.is_empty() and chat_type == Modules.ChatType.PrivateMessage:
		handle_clear_unread(selected_private_message_username)

	_o856d39a5(chat_type, is_tab_change)














func _o856d39a5(chat_type: int, is_tab_change: bool) -> void :
	filter_generation += 1

	var generation: int = filter_generation
	var tree: SceneTree = get_tree()

	if tree == null:
		return






	if not is_tab_change and chat_type == -1:
		for element in chat_log.get_children():
			element.visible = true

		for element in _o93ec8a81.get_children():
			element.visible = element.username == selected_private_message_username

		_o5c8992ce = false

		return

	_o5c8992ce = true


	for element in chat_log.get_children():
		element.visible = false

	for element in _o93ec8a81.get_children():
		element.visible = false

	await tree.process_frame

	if generation != filter_generation or not is_inside_tree():
		return


	for element in chat_log.get_children():
		element.visible = true if chat_type == -1 else chat_type == element.type

	for element in _o93ec8a81.get_children():
		element.visible = element.username == selected_private_message_username


	await tree.process_frame
	await tree.process_frame

	if generation != filter_generation or not is_inside_tree():
		return

	_o5c8992ce = false




	if is_tab_change:
		get_active_log_scroll()._oc5701043(tab_scroll_state.get(selected_chat_type, 0.0))


	_oc1e33373()


func _o469bd163(info: Dictionary) -> void :

	if not "source" in info or not "message" in info or not "colour" in info or not "chat_type" in info:
		return Log.error("Received invalid chat message.", "Chatbox")






	var source_name: String = Utils._o46a4f0d4(info.source).to_lower()


	var store_link: bool = source_name == "server" and str(info.message).get_slice(";", 0) in _o4e9ece76

	if source_name == "server" or source_name == "trade" or source_name == "guild" or Utils._o84a7d8a2(info.message):
		info.message = Utils._o21becd7d(info.message)



	info.message = Utils._o67e8cf1d(Utils._o17a407cb(info.message))


	if info.message.is_empty():
		return



	var repeats: int = 1

	if Modules.GameSettings.consolidate_duplicate_messages and chat_log.get_child_count() > 0:
		for child in chat_log.get_children():
			var chat_element_child: ChatElement = child as ChatElement
			if chat_element_child and chat_element_child.base_message == info.message and chat_element_child.original_source == info.source and info.source.to_lower() == "server":



				if chat_element_child.visible:
					var separation: float = float(chat_log.get_theme_constant("separation"))
					var removed_above: float = clampf(float(chat_log_scroll.scroll_vertical) - chat_element_child.position.y, 0.0, chat_element_child.size.y + separation)

					chat_log_scroll._o8d8ad93e(removed_above)

				repeats = chat_element_child._o2499aa69 + 1

				chat_log.remove_child(child)
				child.queue_free()
				break

	var sender: Dictionary = _o2f685baa(info)


	var element: ChatElement = chat_element.instantiate()

	chat_log.add_child(element)


	element._o7b988008 = store_link

	_o87cdcc84(element, sender)

	element.update(info.chat_type, info.source, info.message, info.colour, info.username if "username" in info else "", false, repeats, 
		info.get("name_icons", []))



	if not background.visible:
		apply_log_filter(element, false)


	if info.chat_type == Modules.ChatType.PrivateMessage:
		var private_element: ChatElement = chat_element.instantiate()

		_o93ec8a81.add_child(private_element)

		_o87cdcc84(private_element, sender)



		private_element.update(info.chat_type, info.source, info.message, info.colour, info.username, true, 1, 
			info.get("name_icons", []))


		private_element.visible = info.username == selected_private_message_username

		_oed7a1b48(info.username, info.display_name if "display_name" in info else "")


	element.visible = selected_chat_type == element.type



	_o15701f9b(chat_log, chat_log_scroll)
	_o15701f9b(_o93ec8a81, private_message_chat_log_scroll)


	_oc1e33373()






	if not Modules.GameSettings.hide_chat:
		display_chat_log(_oa09f0541(info))



func _oed7a1b48(username: String, display_name: String = "") -> void :
	var player_element: ChatPlayerElement = get_player(username)


	if not player_element:
		player_element = chat_player_element.instantiate()

		private_message_player_list.add_child(player_element)

		player_element.update(username, display_name)
		player_element._o475d748f()


		_o511a16a4()

		player_element.pressed.connect(_oadc77a04.bind(username))
		player_element.context_requested.connect(_o4b4ebccf)


		if private_message_player_list.get_child_count() == 1:
			player_element.grab_click_focus()
			_oadc77a04(username)

		return


	player_element._o475d748f()

	_o511a16a4()


func _oadc77a04(username: String) -> void :


	var conversation_changed: bool = username != selected_private_message_username

	if conversation_changed:
		tab_scroll_state.erase(Modules.ChatType.PrivateMessage)

	selected_private_message_username = username
	private_message_empty_hint.hide()


	if selected_chat_type == Modules.ChatType.PrivateMessage:
		filter_chat_type(Modules.ChatType.PrivateMessage)

		if conversation_changed:
			private_message_chat_log_scroll._o824f9ba9()

		handle_clear_unread(username)


func handle_clear_unread(username: String) -> void :

	var element: ChatPlayerElement = get_player(username)

	if element:
		handle_unread_decrement(element.unread_amount)


		element._oaeb4a52f()


func _o511a16a4() -> void :
	total_unread_messages += 1

	_o78f38650()


func handle_unread_decrement(count: int = 1) -> void :
	total_unread_messages -= count

	_o78f38650()





func _o78f38650() -> void :
	var has_unread: bool = total_unread_messages > 0
	var amount: String = str(total_unread_messages)

	unread.visible = has_unread
	unread_amount.text = amount

	_o1647ef70.visible = has_unread and is_retracted
	_o9154bd71.text = amount



func _o2eb6659e(time: int) -> void :

	if time <= 0:
		reset_global_cooldown()
		return

	global_cooldown_end_ms = Time.get_ticks_msec() + time * 1000

	_o2ed6c808(time)


	if is_inside_tree():
		global_cooldown_timer.start()


func _o465a0a2a() -> void :
	var remaining: int = int(ceil((global_cooldown_end_ms - Time.get_ticks_msec()) / 1000.0))

	if remaining <= 0:
		reset_global_cooldown()
		return

	_o2ed6c808(remaining)



func reset_global_cooldown() -> void :
	global_cooldown_end_ms = 0
	global_cooldown_timer.stop()


	chatbox_global_button.text = tr(_of819a009)


func _o2ed6c808(time: int) -> void :

	var minutes: int = floori(time / 60.0)
	var seconds: int = time % 60


	var seconds_str: String = str(seconds)
	if seconds < 10:
		seconds_str = "0" + seconds_str


	chatbox_global_button.text = str(minutes) + ":" + seconds_str









func _o15701f9b(list: VBoxContainer, scroll: ChatLogScroll) -> void :
	var removal_count: int = list.get_child_count() - _obc861ef5


	if removal_count < 1:
		return


	var separation: float = float(list.get_theme_constant("separation"))
	var removed_height: float = 0.0

	for i in range(removal_count):
		var child: Control = list.get_child(0) as Control



		if child and child.visible:
			removed_height += child.size.y + separation

		list.remove_child(child)
		child.queue_free()

	scroll._o8d8ad93e(removed_height)







func _o39ce7bde() -> void :
	chatbox_global_button.set_pressed_no_signal(selected_chat_type == Modules.ChatType.Global)
	_oecc7c1e9.set_pressed_no_signal(selected_chat_type == Modules.ChatType.Game)
	_ob8232a82.set_pressed_no_signal(selected_chat_type == Modules.ChatType.Guild)
	_oa54ea1bb.set_pressed_no_signal(selected_chat_type == Modules.ChatType.Party)
	_oad7dd1f3.set_pressed_no_signal(selected_chat_type == Modules.ChatType.PrivateMessage)





func _o46476c0e() -> void :
	var in_party: bool = StateHub.party.in_party



	if _oa54ea1bb.visible == in_party:
		return

	_oa54ea1bb.visible = in_party


	UIManager._ocede837d(self)

	if in_party or selected_chat_type != Modules.ChatType.Party:
		return

	filter_chat_type(Modules.ChatType.Game)


func get_player(username: String) -> ChatPlayerElement:
	for child in private_message_player_list.get_children():
		if child.username == username.to_lower():
			return child

	return null





func _o97f45d54(menu: OptionMenu) -> void :
	option_menu = menu






func _o2f685baa(info: Dictionary) -> Dictionary:
	var source_name: String = Utils._o46a4f0d4(str(info.get("source", "")))
	var character_id: String = str(info.get("username", ""))
	var guild_line: bool = int(info.get("chat_type", -1)) == Modules.ChatType.Guild
	var target: String = character_id if not character_id.is_empty() else source_name


	if source_name.to_lower() in _o8c88ceea or target.is_empty()\
	or (character_id.is_empty() and not guild_line):
		return {}


	return {"target": target, "name": str(info.get("display_name", source_name))}






func _o87cdcc84(line: ChatElement, sender: Dictionary) -> void :
	line._o78393696(str(sender.get("target", "")), str(sender.get("name", "")))
	line._o149bc04b(background.visible and InputDeviceManager._ode4fd6e0())

	line.profile_requested.connect(profile_requested.emit)
	line.store_requested.connect(store_requested.emit)
	line.context_requested.connect(_o631ce9f3)
	line.focus_entered.connect(_ofd3b96d9.bind(line))



func _oc1e33373() -> void :

	if not InputDeviceManager._ode4fd6e0() or not background.visible or not is_inside_tree():
		return


	if get_viewport().gui_get_focus_owner() != null:
		return

	focus_chat_log()





func _ofd3b96d9(line: ChatElement) -> void :
	var whisper_line: bool = line.get_parent() == _o93ec8a81
	var scroll: ChatLogScroll = private_message_chat_log_scroll if whisper_line else chat_log_scroll

	scroll.ensure_control_visible(line)


	scroll.handle_reader_moved()




func _o631ce9f3(line: ChatElement) -> void :

	if line._o7b988008:
		store_requested.emit()
		return

	open_sender_menu(line.profile_target, line._o948db7d7, line._o605d491b(), line)




func _o4b4ebccf(contact: ChatPlayerElement) -> void :
	open_sender_menu(contact.username, contact.display_name, contact._o605d491b(), contact)







func open_sender_menu(target: String, display_name: String, at: Vector2, raised_from: Control) -> void :

	if target.is_empty() or option_menu == null:
		return


	if UIManager._o7e35155a():
		return

	option_menu._o7f7d39a2(display_name, [{
		"label": "VIEW_PROFILE", 
		"callback": request_sender_profile.bind(target, raised_from)
	}], at, raised_from)






func request_sender_profile(target: String, raised_from: Variant) -> void :

	if InputDeviceManager._ode4fd6e0() and is_instance_valid(raised_from) and UIManager._o505c358b(raised_from):
		raised_from.grab_focus()

	profile_requested.emit(target)


func _o6b4946ea() -> bool:
	return Time.get_ticks_msec() - _o9769ebc7 < 600


func _o13062d8d() -> bool:
	return background.visible


func _of9676708() -> bool:
	return blocks_movement and _o13062d8d()


func _odf32f58d() -> bool:
	return blocks_healing and _o13062d8d()


func _oaf76981e() -> bool:
	return blocks_zooming and _o13062d8d()


func _o8cd67300() -> void :
	emoji_popup.open()


func hide_emoji_not_available() -> void :
	emoji_popup.close()
	emoji_button.set_pressed_no_signal(emoji_menu.visible)


func _oeed91cf0() -> void :
	hide_emoji_not_available()


func handle_submit_button_pressed() -> void :
	handle_input_text_submitted(input.text)
	TextEntry.request(input, "CHAT")


func handle_input_text_submitted(new_text: String) -> void :

	await get_tree().create_timer(0.1).timeout


	if not is_inside_tree():
		return



	suggestions.dismiss()




	_of61c565d(new_text)

	history_index = -1
	_oc315a6ae = ""


	if len(new_text) == 0:
		return hide_with_timer()









	if selected_chat_type == Modules.ChatType.Global and global_cooldown_end_ms > 0:
		if not new_text.begins_with("/") or new_text.begins_with("/global"):
			return

	var whisper: bool = selected_chat_type == Modules.ChatType.PrivateMessage and not new_text.begins_with("/")



	if whisper and selected_private_message_username.is_empty():
		private_message_empty_hint.show()
		return


	input.text = ""


	if whisper:
		Network.send(Packets.Chat, selected_chat_type, {"data_string": new_text, "target_string": selected_private_message_username.to_lower()})
	else:
		Network.send(Packets.Chat, selected_chat_type, {"data_string": new_text})


	hide_with_timer()








func _of61c565d(command: String) -> void :
	if not Modules.ADMIN or not command.begins_with("/"):
		return

	if not command_history.is_empty() and command_history.back() == command:
		return

	command_history.push_back(command)

	if command_history.size() > _o60ef9b69:
		command_history.pop_front()




func _od22cb628(direction: int) -> void :
	if command_history.is_empty():
		return

	if history_index == -1:

		if direction > 0:
			return

		_oc315a6ae = input.text
		history_index = command_history.size() - 1
	else:
		history_index += direction



	if history_index >= command_history.size():
		history_index = -1

		_oa5f4cd45(_oc315a6ae)
		return


	history_index = maxi(history_index, 0)

	_oa5f4cd45(command_history[history_index])




func _oa5f4cd45(text: String) -> void :
	write_input(text)


	suggestions.dismiss()




func write_input(text: String) -> void :
	suppress_completion = true

	input.text = text
	input.caret_column = text.length()

	suppress_completion = false






func handle_suggestions_visibility_changed() -> void :


	if chat_log_container == null:
		return

	if suggestions.visible:
		chat_log_container.visible = false

		_ofbc16293(false)
		return

	chat_log_container.visible = true

	_ofbc16293(selected_chat_type == Modules.ChatType.PrivateMessage)





func handle_input_text_changed(new_text: String) -> void :
	if suppress_completion:
		return


	if not Modules.GameSettings.command_suggestions and not suggestions.is_open():
		return

	suggestions.refresh(new_text)





func complete_with_tab(backward: bool) -> void :

	if backward:
		suggestions.move(-1)
		return

	if not suggestions.is_open():
		suggestions._oe5fc0cd4()
		suggestions.refresh(input.text)


		if suggestions._oc8b2697f() != 1:
			return

	accept_completion()






func accept_completion() -> void :
	var accepted: String = suggestions._o2758afff()

	if accepted.is_empty():
		return

	if not suggestions._of8389c18(accepted):
		write_input(accepted)
		suggestions.dismiss()
		return

	var line: String = accepted + " "

	write_input(line)



	suggestions.refresh(line)



func handle_completion_picked() -> void :
	accept_completion()

	TextEntry.request(input, "CHAT")



func handle_input_gui_input(event: InputEvent) -> void :
	if not event is InputEventKey and not event.is_echo():
		return


	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:

			if suggestions.is_open():
				suggestions.mute()
				input.accept_event()
				return

			hide_with_timer()
			return


		if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
			if not suggestions._oe0f30a95():
				return

			accept_completion()


			input.accept_event()
			return



		if event.keycode == KEY_TAB:
			complete_with_tab(event.shift_pressed)
			input.accept_event()
			return

		if event.keycode != KEY_UP and event.keycode != KEY_DOWN:
			return


		if suggestions.is_open():
			suggestions.move(-1 if event.keycode == KEY_UP else 1)
			input.accept_event()
			return

		if not Modules.ADMIN:
			return

		_od22cb628(-1 if event.keycode == KEY_UP else 1)



		input.accept_event()


func handle_timer_timeout() -> void :
	if fade_tween:
		fade_tween.kill()

	fade_tween = create_tween()
	fade_tween.tween_property(self, "modulate:a", 0.0, fade_duration)
	fade_tween.finished.connect(_o96e403f8)


func _o96e403f8() -> void :
	chat_log_scroll.hide()
	_ofbc16293(false)
	background.hide()
	tabs.hide()
	modulate.a = 1.0

	_ofc65de9b()

	_o290f8a13(false)



func select_tab(chat_type: int) -> void :
	filter_chat_type(chat_type)


	if not InputDeviceManager._ode4fd6e0() and not Modules._o8fc0f70e:
		TextEntry.request(input, "CHAT")


func handle_global_tab_pressed() -> void :
	select_tab(Modules.ChatType.Global)


func handle_game_tab_pressed() -> void :
	select_tab(Modules.ChatType.Game)


func handle_guild_tab_pressed() -> void :
	select_tab(Modules.ChatType.Guild)


func handle_party_tab_pressed() -> void :
	select_tab(Modules.ChatType.Party)


func handle_private_messages_tab_pressed() -> void :
	select_tab(Modules.ChatType.PrivateMessage)


func handle_emoji_button_pressed() -> void :
	emoji_menu.visible = not emoji_menu.visible



func handle_emoji_close_pressed() -> void :
	emoji_menu.hide()
	hide_emoji_not_available()



func _ob82f8fe7(button: EmojiButton) -> void :
	if button.is_locked:
		return _o8cd67300()

	input.text += button.chatbox_value
	TextEntry.request(input, "CHAT")

	input.caret_column = input.text.length()


func _gui_input(event: InputEvent) -> void :
	if not visible or not InputDeviceManager._ode4fd6e0() or not event.is_action_pressed("ui_accept"):
		return

	if get_active_log_scroll().has_focus():
		TextEntry.open(input)

		accept_event()
