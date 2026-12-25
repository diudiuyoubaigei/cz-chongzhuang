extends Node










@onready var audio: AudioStreamPlayer = $"Audio"
@onready var _oa97dabdc: AudioStreamPlayer2D = $"Audio/Effects"
@onready var mute: TextureButton = $"Buttons/Mute"


@onready var logo: TextureRect = $"Logo"
@onready var _oe5990c4b: TextureRect = $"Logo/Logo Sword"


@onready var login_container: Control = $"Container/Log In"


@onready var login_banner: TextureRect = $"Container/Log In/Banner"


@onready var login_buttons_row1: HBoxContainer = $"Container/Log In/Buttons 1"
@onready var login_buttons_row2: HBoxContainer = $"Container/Log In/Buttons 2"


@onready var _o9ce24de3: Control = $"Container/Legacy Login"

@onready var username_field: LineEdit = $"Container/Legacy Login/Fields/UsernameRow/Username"
@onready var password_field: LineEdit = $"Container/Legacy Login/Fields/Password"
@onready var remember_me: CheckBox = $"Container/Legacy Login/Remember Me"


@onready var _od4f2500e: Control = $"Container/Create Character"
@onready var create_username_field: LineEdit = $"Container/Create Character/Fields/Username"
@onready var _oef92fcbd: LineEdit = $"Container/Create Character/Fields/Password"
@onready var _o2b1c1c74: LineEdit = $"Container/Create Character/Fields/Confirm Password"
@onready var create_email_field: LineEdit = $"Container/Create Character/Fields/Email Address"


@onready var _o68a103ea: Control = $"Container/Platform Create Character"
@onready var platform_create_username_field: LineEdit = $"Container/Platform Create Character/Username"


@onready var _o19dbd61f: Control = $"Container/World Select"
@onready var world_list: VBoxContainer = $"Container/World Select/Scroll/List"
@onready var world_select_button: Button = $"World Select Button"
@onready var world_list_loading: Label = $"Container/World Select/Loading"


@onready var _oc02103ef: Control = $"Container/Reset Password"
@onready var _o37bfbe47: LineEdit = $"Container/Reset Password/Email Address"
@onready var _ob0ee782a: Control = $"Container/Two Factor"
@onready var _ob22194cd: LineEdit = $"Container/Two Factor/Code"
@onready var two_factor_error_label: Label = $"Container/Two Factor/Error Message"


@onready var _of8f5128e: Control = $"Container/Credits"

@onready var _ob34e7b03: Control = $"Container/Rules"


@onready var error_popup: NinePatchRect = $"Error Popup"


@onready var _o393c5c34: Label = $"Error Popup/Label"


@onready var _o82b56558: Control = $"Container/Saved Logins"
@onready var _oa7fc9bea: Label = $"Container/Saved Logins/Frame/Empty Message"
@onready var _o77a385e1: VBoxContainer = $"Container/Saved Logins/Frame/Scroll/List"
@onready var _o443eb4d1: TextureButton = $"Container/Legacy Login/Fields/UsernameRow/Saved Logins Button"





@onready var _odde37a26: Control = $"Container/Direct Connect"


@onready var direct_connect_address: LineEdit = $"Container/Direct Connect/Fields/Address"


@onready var _o03c403b4: LineEdit = $"Container/Direct Connect/Fields/Port"




@onready var character_select_container: Control = $"Container/Character Select"


@onready var character_select_list: VBoxContainer = $"Container/Character Select/Frame/Scroll/List"


@onready var character_select_empty_label: Label = $"Container/Character Select/Frame/Empty Label"


@onready var _oa8bb1834: Button = $"Container/Character Select/Frame/Buttons/Create Character"


@onready var _o35277372: Button = $"Container/Character Select/Frame/Buttons/Cancel"




@onready var _odb8c4828: Button = $"Container/Legacy Login/Buttons/Login"


@onready var _odbd1763e: Button = $"Container/Create Character/Buttons/Play"


@onready var _o51fe7f3f: Button = $"Container/Platform Create Character/Buttons/Create"


@onready var detail_panel: CharacterDetailPanel = $"Detail Panel"




@onready var main_container: Control = $"Container"


@onready var loading_overlay: NinePatchRect = $"Loading Overlay"


@onready var loading_overlay_label: Label = $"Loading Overlay/Label"




@onready var steam_login_button: TextureButton = $"Container/Log In/Buttons 1/Steam Login Button"


@onready var apple_login_button: TextureButton = $"Container/Log In/Buttons 2/Apple Login Button"


@onready var google_login_button: TextureButton = $"Container/Log In/Buttons 1/Google Login Button"


@onready var _o19ac8e81: TextureButton = $"Container/Log In/Buttons 2/Legacy Login Button"


@onready var _ob9af10ab: Button = $"Buttons/Exit"


@onready var transition: CanvasLayer = $"Transition"


@onready var language_option: OptionButton = $"Language Select"


@onready var _o5ea16eb7: Label = $"Version"


@onready var _occ2d915c: HTTPRequest = $"Hub Request"
@onready var _od208ebf0: HTTPRequest = $"Reset Request"





@onready var web_overlay: WebOverlay = $"WebOverlay"






var transition_destination: String = ""


var old_email_text: String = ""


var _off5eece6: int = 0


var retry_timer: SceneTreeTimer = null




var world_list_pending: bool = false



var _o8b84b0e3: int = 0





var connect_pending: bool = false


var regex: RegEx = RegEx.new()


var _o9bde8424: String = ""



var _o1751a46a: Dictionary = {}




var _o949dc6b9: MainMenuShow = MainMenuShow.Login


var closed_with_reason: bool = false


var pending_platform_opcode: int = -1


var _oc0745c1d: bool = false


var pending_character_create: bool = false



var pending_refresh_action: Callable = Callable()


var play_token_retry_attempted: bool = false


var hub_connection: bool = false


var persistent_login_active: bool = false



var persistent_retry_attempted: bool = false



var _o8b8eb798: bool = false



var character_list: Array = []


var selected_character: Dictionary = {}


var world_element: PackedScene = preload("res://resources/world_element.tscn")


var saved_login_element: PackedScene = preload("res://resources/saved_login_element.tscn")


var character_select_element: PackedScene = preload("res://resources/character_select_element.tscn")









var _o0698a58d: PackedScene = preload("res://scenes/loading.tscn")




var oauth_loopback: OAuthLoopback = null


var oauth_redirect_uri: String = ""


var pending_oauth_token: String = ""


var _o93e83f75: String = "kaetram://auth/callback"


var _obb6151fb: float = 0.0
var _oe663b367: float = 0.0


var pulse_elapsed: float = 0.0


var loading_elapsed: float = 0.0


var _ocfc6365f: String = "kaetram"


var _oba2d0b99: String = ""


var web_auth_pending_opcode: int = -1


var _ofd2a6984: String = ""



var pending_2fa_token: String = ""


var current_screen: MainMenuShow = MainMenuShow.Login


var _o5b778b5d: String = ""


var active_button: BaseButton = null


var _o0a19cf89: String = ""



var sound_button: AtlasTexture = load("res://resources/buttons/sound_button.tres")
var sound_button_hover: AtlasTexture = load("res://resources/buttons/sound_button_hover.tres")
var sound_button_pressed: AtlasTexture = load("res://resources/buttons/sound_button_pressed.tres")
var _oc892cbaa: AtlasTexture = load("res://resources/buttons/sound_mute_button.tres")
var _o23f9db8f: AtlasTexture = load("res://resources/buttons/sound_mute_button_hover.tres")
var _o9653c3a7: AtlasTexture = load("res://resources/buttons/sound_mute_button_pressed.tres")






const _odda8e311: float = 5.0


const _o3ef4a1af: int = 5


const _oc6e69e42: float = 15.0




const _o31a7cdf5: float = 12.0


const _oc631da1b: float = 0.1


const _oa5a59e3e: float = 5.0


const _o6a299eb9: int = 200




const _oc671a2cc: Dictionary = {
	"loggedin": "ALREADY_LOGGED_IN", 
	"banned": "BANNED", 
	"account-banned": "BANNED", 
	"swappedworlds": "SWAPPED_WORLDS", 
	"accountlocked": "ACCOUNT_LOCKED", 
	"invalidlogin": "INVALID_LOGIN", 
	"error": "ERROR"
}


enum MainMenuShow{
	Login, 
	LegacyLogin, 
	NewCharacter, 
	CreateCharacter, 
	Rules, 
	WorldSelect, 
	Credits, 
	ResetPassword, 
	SavedLogins, 
	CharacterSelect, 
	TwoFactor, 
	DirectConnect, 
}



const _o742150bc: int = 254



const _oddf50145: Dictionary = {
	Modules.Ranks.Admin: 20, 
	Modules.Ranks.HollowAdmin: 20, 
	Modules.Ranks.Moderator: 20, 
	Modules.Ranks.TierThree: 15, 
	Modules.Ranks.TierTwo: 12, 
	Modules.Ranks.TierOne: 8
}






func _ready() -> void :
	CrashReporter.set_boot_phase("menu_loading", true)

	_o758627d8()

	handle_return_to_login()


	_o3e7578aa()


	var banner: Texture2D = Resources._o005afcda("banner.png")

	if banner != null:
		login_banner.texture = banner


	Modules.DEAD = false


	Modules._od8714015 = ""


	Utils.apply_font_size()


	if Modules.GameSettings.menu_sound_enabled:
		handle_audio_toggle()


	InputDeviceManager.device_changed.connect(_o30c05478)


	Network._on_data.connect(handle_data)
	Network._on_connection_failed.connect(handle_connection_failed)


	if Network.unhandled_reason:
		handle_close_reason(Network.unhandled_reason)


	detail_panel.play_pressed.connect(handle_detail_play_pressed)



	detail_panel.visibility_changed.connect(_oa642cf81)


	transition.transition_finished.connect(_od3ebc5f7)


	if Modules.GameSettings.fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


		_ob9af10ab.show()


	if Modules.GameSettings.remember_me and Modules.GameSettings.last_used_login != "":
		var last_user = Modules.GameSettings.last_used_login
		if Modules.GameSettings.saved_logins.has(last_user):
			username_field.text = last_user
			password_field.text = Modules.GameSettings.saved_logins[last_user]
			remember_me.button_pressed = true


	_o5ea16eb7.text = Modules.Network.GAME_VERSION + Modules.Network.MINOR_VERSION


	regex.compile("^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\\.[a-zA-Z0-9-.]+$")


	Cursor.update()


	_o67f5fd3a()


	Network._o39fd4773()


	CrashReporter.set_boot_phase("menu_ready", true)

	if Modules.Network.DIRECT_CONNECTION:
		update_main_menu_screen(MainMenuShow.LegacyLogin)
		return


	load_server_list()


	_oddc4ea91()


	_o95ddba2f()


	_obb6151fb = logo.position.y
	_oe663b367 = main_container.position.y



func _o758627d8() -> void :






	var marker: String = "user://patches/.boot_pending." + str(OS.get_process_id())

	if FileAccess.file_exists(marker):
		DirAccess.remove_absolute(marker)


func _oef8b8ed1(rank: int) -> int:
	return _oddf50145.get(rank, _o3ef4a1af)


func _o8ba8e394(characters: Array) -> int:
	var best: int = _o3ef4a1af

	for character in characters:
		var limit: int = _oef8b8ed1(character.rank)
		if limit > best:
			best = limit

	return best


func load_server_list() -> void :


	if world_list_pending:
		Log.info("World list request already in flight, not sending another.", "Menu")
		return


	_off5eece6 = 0


	_o524a89ca(tr("WORLD_LIST_LOADING"))


	world_list_loading.show()


	for child in world_list.get_children():
		child.queue_free()

	var url: String = Modules.Network.SERVER_API_ENDPOINT + "/all"

	Log.info("Requesting the world list from %s." % url, "Menu")

	var error: int = _occ2d915c.request(url)

	if error != OK:
		Log.warning("World list request to %s could not start: %s." % [url, error_string(error)], "Menu")
		_oe48547eb()
		return

	world_list_pending = true


func _oe48547eb() -> void :


	world_list_pending = true


	if retry_timer != null:
		return

	Log.info("Retrying the world list in %d seconds." % int(_oa5a59e3e), "Menu")

	_o524a89ca(tr("WORLD_LIST_LOADING"))
	retry_timer = get_tree().create_timer(_oa5a59e3e)
	retry_timer.timeout.connect( func():
		retry_timer = null
		world_list_pending = false
		load_server_list()
	)


func _oeca86ef5() -> WorldElement:

	for child in world_list.get_children():
		if child is WorldElement and not child.is_queued_for_deletion() and child.host == Modules.GameSettings.last_world_selected and child.is_available():
			return child


	for child in world_list.get_children():
		if child is WorldElement and not child.is_queued_for_deletion() and child.is_available():
			return child

	return null









func _oca85e847() -> WorldElement:
	var server: WorldElement = _oeca86ef5()

	if server != null:
		return server


	if not world_list_pending:
		load_server_list()

	_o8b84b0e3 += 1


	if loading_overlay.visible:
		loading_overlay_label.text = tr("WORLD_LIST_LOADING")

	var waited: float = 0.0

	while world_list_pending and waited < _o31a7cdf5:
		await get_tree().create_timer(_oc631da1b).timeout
		waited += _oc631da1b

	_o8b84b0e3 -= 1

	server = _oeca86ef5()


	if server == null:
		Log.warning("No world to join after %.1f seconds: the list is %s with %d worlds." % [waited, 
			"still loading" if world_list_pending else "loaded", world_list.get_child_count()], "Menu")

	return server






func _o5decd0bb() -> Dictionary:
	if not _o1751a46a.is_empty():
		return _o1751a46a

	var server: WorldElement = await _oca85e847()

	if server == null:
		return {}

	return {"host": server.host, "port": server.port}



func _o67f5fd3a() -> void :

	for locale in Modules._ofe7274b5:
		language_option.add_item(Modules._ofe7274b5[locale])
		language_option.set_item_metadata(language_option.get_item_count() - 1, locale)

		if locale == Modules.GameSettings.locale:
			language_option.select(language_option.get_item_count() - 1)







func _o15b08a11() -> void :
	main_container.modulate = Color(0.5, 0.5, 0.5, 1)
	set_all_buttons_disabled(true)


func _odf63b194() -> void :
	if not error_popup.visible and not loading_overlay.visible and not detail_panel.visible:
		main_container.modulate = Color(1, 1, 1, 1)
		set_all_buttons_disabled(false)


func set_all_buttons_disabled(disabled: bool) -> void :
	disable_buttons_recursive(main_container, disabled)
	world_select_button.disabled = disabled


func disable_buttons_recursive(node: Node, disabled: bool) -> void :
	if node is BaseButton:
		node.disabled = disabled

	for child in node.get_children():
		disable_buttons_recursive(child, disabled)


func show_error(message: String) -> void :

	connect_pending = false


	loading_overlay.visible = false

	_o393c5c34.text = message
	error_popup.visible = true
	_o15b08a11()
	_o984d4d85()


func hide_error() -> void :
	error_popup.visible = false
	_odf63b194()


func show_loading(text: String = "") -> void :
	loading_overlay_label.text = text if text != "" else tr("LOADING")
	loading_overlay.visible = true
	loading_elapsed = 0.0
	_o15b08a11()


func _o5d42d0bd() -> void :
	loading_overlay.visible = false
	loading_elapsed = 0.0
	_odf63b194()



func _o33ecde9c() -> bool:

	if Network._o202f864b(): return true


	if oauth_loopback != null and oauth_loopback.is_active(): return true


	if web_overlay and web_overlay.active: return true


	if web_auth_pending_opcode != -1: return true


	if pending_platform_opcode != -1: return true



	if _o8b84b0e3 > 0: return true

	return false



func _o17dcf6f3() -> bool:
	if oauth_loopback != null and oauth_loopback.is_active(): return true
	if web_overlay and web_overlay.active: return true
	if web_auth_pending_opcode != -1: return true
	if not pending_2fa_token.is_empty(): return true
	return false




func expire_loading() -> void :
	loading_elapsed = 0.0


	pending_platform_opcode = -1
	_oba2d0b99 = ""
	web_auth_pending_opcode = -1
	pending_oauth_token = ""


	disconnect_web_overlay_signals()
	disconnect_web_auth_signals()


	Network.close()

	show_error(tr("CONNECTION_ERROR_RETRY"))


func set_button_status(button: BaseButton, text: String) -> void :
	if active_button == null:
		active_button = button
		_o0a19cf89 = button.text if button is Button else ""


	set_all_buttons_disabled(true)


	if button is Button:
		button.text = text


func _o984d4d85() -> void :
	if active_button:
		if active_button is Button and not _o0a19cf89.is_empty():
			active_button.text = _o0a19cf89

		active_button = null


	if not error_popup.visible and not loading_overlay.visible and not detail_panel.visible:
		set_all_buttons_disabled(false)


func _o50cc1bd5() -> Button:
	if _o68a103ea.visible:
		return _o51fe7f3f

	if _od4f2500e.visible:
		return _odbd1763e

	return _odb8c4828


func _o524a89ca(message: String) -> void :
	world_list_loading.text = message


func clear_overlays() -> void :
	error_popup.visible = false
	loading_overlay.visible = false
	main_container.modulate = Color(1, 1, 1, 1)
	set_all_buttons_disabled(false)

	if active_button:
		if active_button is Button and not _o0a19cf89.is_empty():
			active_button.text = _o0a19cf89

		active_button = null

	Network.unhandled_reason = ""





func _o3e7578aa() -> void :

	for child in login_buttons_row1.get_children():
		login_buttons_row1.remove_child(child)

	for child in login_buttons_row2.get_children():
		login_buttons_row2.remove_child(child)

	if Modules._o239d60dc:

		steam_login_button.visible = false
		login_buttons_row1.add_child(apple_login_button)
		login_buttons_row1.add_child(google_login_button)
		login_buttons_row2.add_child(_o19ac8e81)
	elif Modules._o0f1d47ce:

		steam_login_button.visible = false
		login_buttons_row1.add_child(google_login_button)
		login_buttons_row1.add_child(apple_login_button)
		login_buttons_row2.add_child(_o19ac8e81)
	elif OS.get_name() == "Linux":

		google_login_button.visible = false
		apple_login_button.visible = false
		login_buttons_row1.add_child(steam_login_button)
		login_buttons_row2.add_child(_o19ac8e81)
	else:


		login_buttons_row1.add_child(steam_login_button)
		login_buttons_row1.add_child(google_login_button)
		if Integration._od949d78d or Integration._oa6043663 or Integration._o3cd920f8:
			login_buttons_row2.add_child(apple_login_button)
		else:
			apple_login_button.visible = false
		login_buttons_row2.add_child(_o19ac8e81)


func _o81846494(destination: String) -> void :
	transition_destination = destination

	transition.start()




func _o5d53166a(create_character: bool = false) -> bool:

	var field: LineEdit = username_field

	if create_character:
		field = platform_create_username_field if _o68a103ea.visible else create_username_field


	if field.text.begins_with(" "):
		field.text = field.text.erase(0)

	if field.text.ends_with(" "):
		field.text = field.text.erase(field.text.length() - 1)


	if len(field.text) < 1:
		show_error(tr("USER_MIN_LENGTH_ERROR"))
		return false


	if not create_character and "@" in field.text:
		if len(field.text) > _o742150bc:
			show_error(tr("USER_MAX_LENGTH_ERROR"))
			return false

		return true

	if len(field.text) > TextConstants._o4343acb4:
		show_error(tr("USER_MAX_LENGTH_ERROR"))
		return false


	if field.text.begins_with(" ") or field.text.ends_with(" "):
		show_error(tr("USER_INVALID_USERNAME"))
		return false

	return true


func _o83b0e147(create_character: bool = false) -> bool:

	var field = _oef92fcbd if create_character else password_field


	if field.text.begins_with(" "):
		field.text = field.text.erase(0)

	if field.text.ends_with(" "):
		field.text = field.text.erase(field.text.length() - 1)


	var min_length: int = 6 if create_character else 3
	var min_length_key: String = "PASS_MIN_LENGTH_REGISTER_ERROR" if create_character else "PASS_MIN_LENGTH_ERROR"

	if len(field.text) < min_length:
		show_error(tr(min_length_key))
		return false


	if len(field.text) > 32:
		show_error(tr("PASS_MAX_LENGTH_ERROR"))
		return false


	if create_character and _oef92fcbd.text != _o2b1c1c74.text:
		show_error(tr("PASS_MATCH_ERROR"))
		return false

	return true


func _o8e539248() -> bool:

	if create_email_field.text.contains(" "):
		create_email_field.text = create_email_field.text.replace(" ", "")


	if not regex.search(create_email_field.text):
		show_error(tr("EMAIL_INVALID_ERROR"))
		return false

	return true


func _o1a777a00() -> bool:
	return _od4f2500e.visible




func _o1129d60a() -> void :

	if Modules.Network.DIRECT_CONNECTION:
		var opcode: int = Opcodes.Login.Register if _o1a777a00() else Opcodes.Login.Login

		Network.send(Packets.Login, opcode, {
			"username_string" = create_username_field.text.to_lower() if _o1a777a00() else username_field.text.to_lower(), 
			"password_string" = _oef92fcbd.text if _o1a777a00() else password_field.text, 
			"email_string" = create_email_field.text if _o1a777a00() else ""
		})
		return


	if not _oc0745c1d or Network.game_access_token.is_empty():
		return


	if pending_character_create:
		pending_character_create = false

		Network.send(Packets.Login, Opcodes.Login.Create, {
			"username_string" = Network.username, 
			"access_token_string" = Network.game_access_token
		})
		return

	_o3c1aad10(Network.username)


func _o59e990b0(opcode: int, token: String) -> void :
	Network.send(Packets.Login, opcode, {
		"token_string" = token
	})


func _o3ee4fe71(username: String) -> void :
	Network.send(Packets.Login, Opcodes.Login.Select, {
		"username_string" = username
	})




func _o95ddba2f() -> void :
	if not Network._o5c16e70a(): return




	var agent: Node = ToolBootstrap.get_tool("AgentDriver")

	if agent != null and agent.enabled and not agent.account_username.is_empty():
		return

	show_loading(tr("RESTORING_SESSION"))
	_oa79bc1eb(false)







func _oa79bc1eb(manual: bool = true) -> void :
	hub_connection = true
	_o8b8eb798 = manual



	var resolver_id: int = IP.resolve_hostname_queue_item(Modules.Network.HUB_HOST)


	var elapsed: float = 0.0
	var status: int = IP.RESOLVER_STATUS_WAITING

	while status == IP.RESOLVER_STATUS_WAITING:
		await get_tree().process_frame
		elapsed += get_process_delta_time()
		status = IP.get_resolve_item_status(resolver_id)

		if elapsed >= 5.0:
			IP.erase_resolve_item(resolver_id)
			handle_hub_resolve_failed()
			return

	if status != IP.RESOLVER_STATUS_DONE:
		IP.erase_resolve_item(resolver_id)
		handle_hub_resolve_failed()
		return

	var host: String = IP.get_resolve_item_address(resolver_id)
	IP.erase_resolve_item(resolver_id)

	if host.is_empty():
		handle_hub_resolve_failed()
		return

	Network.socket_connect(host, Modules.Network.HUB_PORT)


func handle_hub_resolve_failed() -> void :
	hub_connection = false
	_ocd1ad387()
	show_error(tr("COULDNT_CONNECT"))






func refresh_tokens_then(action: Callable) -> void :
	pending_refresh_action = action


	closed_with_reason = false

	show_loading(tr("RESTORING_SESSION"))
	_oa79bc1eb(false)




func _ocd1ad387() -> bool:
	if not pending_refresh_action.is_valid():
		return false

	pending_refresh_action = Callable()
	return true



func handle_hub_connected() -> void :

	persistent_login_active = false


	if not _ofd2a6984.is_empty():
		Network._o16088887(Opcodes.HubAuth.Register, {
			"email_string" = _ofd2a6984, 
			"password_string" = _o5b778b5d
		})
		_ofd2a6984 = ""
		_o5b778b5d = ""
		return




	if not _o8b8eb798 and Network._o5c16e70a():
		send_hub_refresh_auth()
		return


	if pending_platform_opcode == Opcodes.Login.Steam:
		Integration._o1182280f(_odef40a5a)
		return


	if not _oba2d0b99.is_empty():
		var provider: String = _oba2d0b99
		_oba2d0b99 = ""
		pending_platform_opcode = -1
		start_web_auth_login(provider)
		return

	if pending_platform_opcode == Opcodes.Login.Apple:
		if not pending_oauth_token.is_empty():
			var parts: Array = pending_oauth_token.split("|", true, 2)
			var code: String = parts[0] if parts.size() > 0 else ""
			var redirect_uri: String = parts[1] if parts.size() > 1 else ""
			pending_oauth_token = ""
			pending_platform_opcode = -1
			_o97fdbaa9(Opcodes.HubAuth.Apple, "", code, redirect_uri)
			return


		pending_platform_opcode = -1
		Integration.apple_sign_in_completed.connect(_o5223ce16, CONNECT_ONE_SHOT)
		Integration.apple_sign_in_error.connect(_o628c0bdc, CONNECT_ONE_SHOT)
		Integration.apple_signin.signIn()
		return

	if pending_platform_opcode == Opcodes.Login.Google:
		if not pending_oauth_token.is_empty():
			var parts: Array = pending_oauth_token.split("|", true, 2)
			var code: String = parts[0] if parts.size() > 0 else ""
			var redirect_uri: String = parts[1] if parts.size() > 1 else ""
			pending_oauth_token = ""
			pending_platform_opcode = -1
			_o97fdbaa9(Opcodes.HubAuth.Google, "", code, redirect_uri)
			return


		pending_platform_opcode = -1
		Integration.google_sign_in_completed.connect(_oea3b3719, CONNECT_ONE_SHOT)
		Integration.google_sign_in_error.connect(_odc596615, CONNECT_ONE_SHOT)
		Integration.google_signin.signIn()
		return


	if not username_field.text.is_empty() and not password_field.text.is_empty():
		send_hub_password_auth(username_field.text.to_lower(), password_field.text)
		return


	if _o1a777a00() and not create_username_field.text.is_empty() and not _oef92fcbd.text.is_empty():
		send_hub_password_auth(create_username_field.text.to_lower(), _oef92fcbd.text)
		return


func send_hub_password_auth(login_username: String, login_password: String) -> void :
	Network._o16088887(Opcodes.HubAuth.Password, {
		"username_string" = login_username, 
		"password_string" = login_password
	})


func _o97fdbaa9(opcode: int, token: String, code: String, redirect_uri: String) -> void :
	Network._o16088887(opcode, {
		"id_token_string" = token, 
		"code_string" = code, 
		"redirect_uri_string" = redirect_uri
	})


func send_hub_refresh_auth() -> void :
	var refresh_token: String = Network._oa2152cd0()

	if refresh_token.is_empty(): return


	persistent_login_active = true

	Network._o16088887(Opcodes.HubAuth.Refresh, {
		"refresh_token_string" = refresh_token
	})



func _o3a238dbc(code: String) -> void :
	if pending_2fa_token.is_empty(): return

	Network._o16088887(Opcodes.HubAuth.TwoFactorSubmit, {
		"pending_token_string" = pending_2fa_token, 
		"code_string" = code
	})


func handle_two_factor_pressed() -> void :
	var code: String = _ob22194cd.text.strip_edges()

	if code.is_empty():
		two_factor_error_label.text = tr("TWO_FACTOR_ENTER_CODE")
		return

	two_factor_error_label.text = ""
	_o3a238dbc(code)


func handle_two_factor_submitted(_text: String) -> void :
	handle_two_factor_pressed()


func handle_hub_auth_response(packet: IncomingPacket) -> void :
	var status: int = packet.read_byte()


	if status == Enums.HubAuthStatus.TwoFactor:
		pending_2fa_token = packet.read_string()
		clear_overlays()
		_ob22194cd.text = ""
		two_factor_error_label.text = ""
		update_main_menu_screen(MainMenuShow.TwoFactor)
		TextEntry.request(_ob22194cd, "TWO_FACTOR_CODE")
		return


	pending_2fa_token = ""

	var access_token: String = packet.read_string()
	var refresh_token: String = packet.read_string()
	var expires_in: int = packet.read_long()
	var user_id: String = packet.read_string()


	var count: int = packet.read_int()
	var characters: Array = []

	for _i in range(count):
		var username: String = packet.read_string()
		var display_name: String = packet.read_string()
		var total_level: int = packet.read_int()
		var rank: int = packet.read_byte()
		var account_type: int = packet.read_byte()
		var display_order: int = packet.read_short()


		var banned: bool = packet.read_byte() != 0


		var appearance: Dictionary = {
			"skin_type": packet.read_short(), 
			"skin_colour": packet.read_short(), 
			"eyes_type": packet.read_short(), 
			"eyes_colour": packet.read_short(), 
			"hair_type": packet.read_short(), 
			"hair_colour": packet.read_short(), 
			"legs_type": packet.read_short(), 
			"chest_type": packet.read_short(), 
			"chest_colour": packet.read_short()
		}


		var equip_count: int = packet.read_short()
		var equipment: Array = []

		for _j in range(equip_count):
			equipment.append({
				"type": packet.read_byte(), 
				"key": packet.read_string()
			})

		characters.append({
			"username": username, 
			"display_name": display_name, 
			"total_level": total_level, 
			"rank": rank, 
			"account_type": account_type, 
			"display_order": display_order, 
			"banned": banned, 
			"appearance": appearance, 
			"equipment": equipment
		})


	Network._o44bd2d95(access_token, refresh_token, user_id, expires_in)

	_oc0745c1d = true


	hub_connection = false
	Network.close(false)

	character_list = characters


	if pending_refresh_action.is_valid():
		var action: Callable = pending_refresh_action
		pending_refresh_action = Callable()
		action.call()
		return

	show_character_select(characters)


func _oab5404d6(host: String, port: int, character_username: String) -> void :
	hub_connection = false
	_oc0745c1d = true

	Network._o2cf252db(host, port, character_username)


func _o3c1aad10(character_username: String) -> void :
	Network.send(Packets.Login, Opcodes.Login.Token, {
		"access_token_string" = Network.game_access_token, 
		"username_string" = character_username, 
		"timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb
	})


func handle_legacy_login_pressed() -> void :
	update_main_menu_screen(MainMenuShow.LegacyLogin)


func handle_legacy_back_pressed() -> void :
	update_main_menu_screen(MainMenuShow.Login)


func handle_steam_login_pressed() -> void :
	if Integration == null or not Integration._o46571fb7:
		show_error(tr("STEAM_UNAVAILABLE"))
		return


	if Network.connecting:
		return

	closed_with_reason = false
	clear_overlays()

	set_button_status(steam_login_button, tr("SIGNING_IN"))
	show_loading(tr("CONNECTING_TO_SERVER"))

	pending_platform_opcode = Opcodes.Login.Steam


	_oa79bc1eb()


func _o46491b9f(ticket: String) -> void :
	if ticket.is_empty():
		show_error(tr("STEAM_TICKET_FAILED"))
		return

	_o59e990b0(Opcodes.Login.Steam, ticket)


func _odef40a5a(ticket: String) -> void :
	if ticket.is_empty():
		show_error(tr("STEAM_TICKET_FAILED"))
		return

	_o97fdbaa9(Opcodes.HubAuth.Steam, ticket, "", "")


func _o5223ce16(id_token: String) -> void :
	if Integration.apple_sign_in_error.is_connected(_o628c0bdc):
		Integration.apple_sign_in_error.disconnect(_o628c0bdc)

	_o97fdbaa9(Opcodes.HubAuth.Apple, id_token, "", "")


func _oea3b3719(id_token: String) -> void :
	if Integration.google_sign_in_error.is_connected(_odc596615):
		Integration.google_sign_in_error.disconnect(_odc596615)

	_o97fdbaa9(Opcodes.HubAuth.Google, id_token, "", "")


func handle_apple_login_pressed() -> void :
	start_platform_auth("apple")


func handle_google_login_pressed() -> void :
	start_platform_auth("google")










func start_platform_auth(provider: String) -> void :
	closed_with_reason = false
	clear_overlays()


	if Integration == null:
		OS.shell_open(Modules._o18dc7635 + "/login")
		show_error(tr("LINK_ACCOUNT_ON_WEBSITE"))
		return


	if provider == "apple" and Integration._od949d78d:
		set_button_status(apple_login_button, tr("SIGNING_IN"))
		show_loading(tr("CONNECTING_TO_SERVER"))
		pending_platform_opcode = Opcodes.Login.Apple
		_oa79bc1eb()
		return

	if provider == "google" and Integration._o9e0975f0:
		set_button_status(google_login_button, tr("SIGNING_IN"))
		show_loading(tr("CONNECTING_TO_SERVER"))
		pending_platform_opcode = Opcodes.Login.Google
		_oa79bc1eb()
		return



	if Integration._o3cd920f8 and web_overlay and not (provider == "apple" and Integration._oa6043663):
		start_web_overlay(provider)
		return



	if Integration._oa6043663:
		show_loading(tr("SIGNING_IN_WITH") % provider.capitalize())
		pending_platform_opcode = Opcodes.Login.Apple if provider == "apple" else Opcodes.Login.Google
		_oba2d0b99 = provider
		_oa79bc1eb()
		return



	if provider == "google" and not Modules._o0f1d47ce and not Modules._o239d60dc and not Modules._odc042c66.is_empty():
		start_google_oauth_loopback()
		return


	OS.shell_open(Modules._o18dc7635 + "/login")
	show_error(tr("LINK_ACCOUNT_ON_WEBSITE"))


func _o8403f83a(id_token: String) -> void :

	if Integration.google_sign_in_error.is_connected(_odc596615):
		Integration.google_sign_in_error.disconnect(_odc596615)


	if Modules._o239d60dc:
		Network.send(Packets.Network, Opcodes.Network.Pause, {"state_boolean" = false, "timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb})

	_o59e990b0(Opcodes.Login.Google, id_token)


func _o6e3e76f5(id_token: String) -> void :
	if Integration.apple_sign_in_error.is_connected(_o628c0bdc):
		Integration.apple_sign_in_error.disconnect(_o628c0bdc)


	if Modules._o239d60dc:
		Network.send(Packets.Network, Opcodes.Network.Pause, {"state_boolean" = false, "timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb})

	_o59e990b0(Opcodes.Login.Apple, id_token)




func _o628c0bdc(error: String) -> void :
	if Integration.apple_sign_in_completed.is_connected(_o6e3e76f5):
		Integration.apple_sign_in_completed.disconnect(_o6e3e76f5)


	if Modules._o239d60dc and Network._o202f864b():
		Network.send(Packets.Network, Opcodes.Network.Pause, {"state_boolean" = false, "timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb})


	if "cancel" in error.to_lower():
		closed_with_reason = true
		Network.close(false)
		clear_overlays()
		return


	closed_with_reason = true
	Network.close(false)
	clear_overlays()

	if Integration._o3cd920f8 and web_overlay:
		start_web_overlay("apple")
		return

	if Integration._oa6043663:
		start_web_auth_login("apple")
		return

	show_error(error)


func _odc596615(error: String) -> void :
	if Integration.google_sign_in_completed.is_connected(_o8403f83a):
		Integration.google_sign_in_completed.disconnect(_o8403f83a)

	if Integration.google_sign_in_completed.is_connected(_oea3b3719):
		Integration.google_sign_in_completed.disconnect(_oea3b3719)

	if Integration.apple_sign_in_completed.is_connected(_o6e3e76f5):
		Integration.apple_sign_in_completed.disconnect(_o6e3e76f5)


	if Modules._o239d60dc and Network._o202f864b():
		Network.send(Packets.Network, Opcodes.Network.Pause, {"state_boolean" = false, "timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb})


	closed_with_reason = true
	hub_connection = false
	pending_platform_opcode = -1
	Network.close(false)
	clear_overlays()


	if "cancel" in error.to_lower() or "12501" in error:

		return



	if error == "no_accounts" and Modules._o0f1d47ce and not Modules._odc042c66.is_empty():
		start_google_oauth_loopback()
		return


	show_error(tr("UNKNOWN_ERROR").format([error]))





func start_google_oauth_loopback() -> void :
	if oauth_loopback != null and oauth_loopback.is_active():
		return

	closed_with_reason = false
	clear_overlays()

	show_loading(tr("OPENING_BROWSER_SIGN_IN"))

	oauth_loopback = OAuthLoopback.new()
	oauth_loopback.auth_completed.connect(_oc960e5a1)
	oauth_loopback.auth_failed.connect(_o9f2317ff)

	oauth_loopback.start(_oa18e5e25)


func _oa18e5e25(redirect_uri: String) -> String:
	oauth_redirect_uri = redirect_uri

	var client_id: String = Modules._odc042c66
	var url: String = "https://accounts.google.com/o/oauth2/v2/auth"
	url += "?client_id=" + client_id.uri_encode()
	url += "&redirect_uri=" + redirect_uri.uri_encode()
	url += "&response_type=code"
	url += "&scope=" + "openid email profile".uri_encode()
	url += "&prompt=select_account"

	return url



func _oc960e5a1(params: Dictionary) -> void :
	oauth_loopback = null

	if "code" not in params:
		show_error(tr("AUTH_NO_CODE_FROM_GOOGLE"))
		return

	show_loading(tr("CONNECTING_TO_SERVER"))



	pending_oauth_token = params["code"] + "|" + oauth_redirect_uri

	pending_platform_opcode = Opcodes.Login.Google
	_oa79bc1eb()


func _o9f2317ff(error: String) -> void :
	oauth_loopback = null
	show_error(error)





func start_web_overlay(provider: String) -> void :
	closed_with_reason = false
	clear_overlays()
	show_loading(tr("OPENING_SIGN_IN"))

	var url: String = ""

	if provider == "google":
		if Modules._odc042c66.is_empty():
			show_error(tr("GOOGLE_SIGN_IN_NOT_CONFIGURED"))
			return

		web_auth_pending_opcode = Opcodes.Login.Google
		var redirect_uri: String = "http://127.0.0.1/callback"
		url = "https://accounts.google.com/o/oauth2/v2/auth"
		url += "?client_id=" + Modules._odc042c66.uri_encode()
		url += "&redirect_uri=" + redirect_uri.uri_encode()
		url += "&response_type=code"
		url += "&scope=" + "openid email profile".uri_encode()
		url += "&prompt=select_account"
	elif provider == "apple":
		web_auth_pending_opcode = Opcodes.Login.Apple
		var api_redirect: String = Modules.Network.SERVER_API_ENDPOINT + "/api/v1/auth/platform/apple/callback"
		url = "https://appleid.apple.com/auth/authorize"
		url += "?client_id=" + "com.kaetram.auth".uri_encode()
		url += "&redirect_uri=" + api_redirect.uri_encode()
		url += "&response_type=code"
	else:
		show_error(tr("AUTH_UNKNOWN_PROVIDER") % [provider])
		return

	if web_overlay.active:
		web_overlay.close_browser()

	web_overlay.auth_completed.connect(_o59d34c97, CONNECT_ONE_SHOT)
	web_overlay.auth_failed.connect(_odb1f8553, CONNECT_ONE_SHOT)
	web_overlay.auth_closed.connect(_o22d6ecce, CONNECT_ONE_SHOT)

	web_overlay.open(url, _ocfc6365f)


func _o59d34c97(callback_url: String) -> void :
	disconnect_web_overlay_signals()

	var query_start: int = callback_url.find("?")
	if query_start == -1:
		show_error(tr("AUTH_NO_CALLBACK_PARAMS"))
		web_auth_pending_opcode = -1
		return

	var query_string: String = callback_url.substr(query_start + 1)
	var pairs: PackedStringArray = query_string.split("&")
	var code: String = ""

	for pair in pairs:
		var kv: PackedStringArray = pair.split("=", true, 1)
		if kv.size() == 2 and kv[0] == "code":
			code = kv[1].uri_decode()
			break

	if code.is_empty():
		show_error(tr("AUTH_NO_CODE_IN_CALLBACK"))
		web_auth_pending_opcode = -1
		return

	show_loading(tr("CONNECTING_TO_SERVER"))


	var redirect_uri: String = "http://127.0.0.1/callback"

	if web_auth_pending_opcode == Opcodes.Login.Apple:
		redirect_uri = Modules.Network.SERVER_API_ENDPOINT + "/api/v1/auth/platform/apple/callback"

	pending_oauth_token = code + "|" + redirect_uri
	pending_platform_opcode = web_auth_pending_opcode
	web_auth_pending_opcode = -1
	_oa79bc1eb()


func _odb1f8553(error: String) -> void :
	disconnect_web_overlay_signals()
	show_error(error)
	web_auth_pending_opcode = -1
	pending_platform_opcode = -1


func _o22d6ecce() -> void :
	disconnect_web_overlay_signals()
	clear_overlays()
	web_auth_pending_opcode = -1
	pending_platform_opcode = -1


func disconnect_web_overlay_signals() -> void :
	if web_overlay:
		if web_overlay.auth_completed.is_connected(_o59d34c97):
			web_overlay.auth_completed.disconnect(_o59d34c97)
		if web_overlay.auth_failed.is_connected(_odb1f8553):
			web_overlay.auth_failed.disconnect(_odb1f8553)
		if web_overlay.auth_closed.is_connected(_o22d6ecce):
			web_overlay.auth_closed.disconnect(_o22d6ecce)





func start_web_auth_login(provider: String) -> void :
	closed_with_reason = false
	clear_overlays()

	var url: String = ""

	if provider == "google":
		if Modules._odc042c66.is_empty():
			show_error(tr("GOOGLE_SIGN_IN_NOT_CONFIGURED"))
			return

		web_auth_pending_opcode = Opcodes.Login.Google
		url = _o6a513f86()

		show_loading(tr("SIGNING_IN_WITH") % "Google")
	elif provider == "apple":
		web_auth_pending_opcode = Opcodes.Login.Apple
		url = _o3ab035bf()

		show_loading(tr("SIGNING_IN_WITH") % "Apple")
	else:
		show_error(tr("AUTH_UNKNOWN_PROVIDER") % [provider])
		return


	disconnect_web_auth_signals()

	Integration.web_auth_completed.connect(_o7216cf73, CONNECT_ONE_SHOT)
	Integration.web_auth_failed.connect(_oe787efdf, CONNECT_ONE_SHOT)
	Integration.web_auth_cancelled.connect(_o61df5989, CONNECT_ONE_SHOT)




	if provider == "apple" and Modules._o0f1d47ce:
		Integration.web_auth.authenticateWebView(url, _ocfc6365f)
	else:
		Integration.web_auth.authenticate(url, _ocfc6365f)


func _o6a513f86() -> String:
	var client_id: String = Modules._odc042c66
	var url: String = "https://accounts.google.com/o/oauth2/v2/auth"
	url += "?client_id=" + client_id.uri_encode()
	url += "&redirect_uri=" + _o93e83f75.uri_encode()
	url += "&response_type=code"
	url += "&scope=" + "openid email profile".uri_encode()

	return url





func _o3ab035bf() -> String:
	var redirect_uri: String = Modules.Network.SERVER_API_ENDPOINT + "/api/v1/auth/platform/apple/callback"
	var url: String = "https://appleid.apple.com/auth/authorize"
	url += "?client_id=" + "com.kaetram.auth".uri_encode()
	url += "&redirect_uri=" + redirect_uri.uri_encode()
	url += "&response_type=code"
	url += "&response_mode=form_post"


	url += "&state=app"

	return url



func _o7216cf73(callback_url: String) -> void :
	disconnect_web_auth_signals()


	var query_start: int = callback_url.find("?")

	if query_start == -1:
		show_error(tr("AUTH_NO_CALLBACK_PARAMS"))
		web_auth_pending_opcode = -1
		return

	var query_string: String = callback_url.substr(query_start + 1)
	var params: Dictionary = _oce1c4a16(query_string)

	if "code" not in params:
		show_error(tr("AUTH_NO_CODE_RECEIVED"))
		web_auth_pending_opcode = -1
		return

	show_loading(tr("CONNECTING_TO_SERVER"))



	var redirect_uri: String = _o93e83f75

	if web_auth_pending_opcode == Opcodes.Login.Apple:
		redirect_uri = Modules.Network.SERVER_API_ENDPOINT + "/api/v1/auth/platform/apple/callback"

	var token: String = params["code"] + "|" + redirect_uri
	var opcode: int = web_auth_pending_opcode
	web_auth_pending_opcode = -1


	if Network._o202f864b():
		var parts: Array = token.split("|", true, 2)
		var code: String = parts[0] if parts.size() > 0 else ""
		var redir: String = parts[1] if parts.size() > 1 else ""
		var hub_opcode: int = Opcodes.HubAuth.Apple if opcode == Opcodes.Login.Apple else Opcodes.HubAuth.Google
		_o97fdbaa9(hub_opcode, "", code, redir)
	else:

		pending_oauth_token = token
		pending_platform_opcode = opcode
		_oa79bc1eb()


func _oe787efdf(error: String) -> void :
	disconnect_web_auth_signals()
	web_auth_pending_opcode = -1
	clear_overlays()
	show_error(error)


func _o61df5989() -> void :
	disconnect_web_auth_signals()
	web_auth_pending_opcode = -1
	clear_overlays()


func disconnect_web_auth_signals() -> void :
	if Integration == null: return

	if Integration.web_auth_completed.is_connected(_o7216cf73):
		Integration.web_auth_completed.disconnect(_o7216cf73)

	if Integration.web_auth_failed.is_connected(_oe787efdf):
		Integration.web_auth_failed.disconnect(_oe787efdf)

	if Integration.web_auth_cancelled.is_connected(_o61df5989):
		Integration.web_auth_cancelled.disconnect(_o61df5989)


func _oce1c4a16(query: String) -> Dictionary:
	var result: Dictionary = {}
	var pairs: PackedStringArray = query.split("&")

	for pair in pairs:
		var parts: PackedStringArray = pair.split("=", true, 1)

		if parts.size() == 2:
			result[parts[0]] = parts[1].uri_decode()
		elif parts.size() == 1:
			result[parts[0]] = ""

	return result


func _ofd7a52a1(characters: Array) -> void :
	character_list = characters


	show_character_select(characters)


func show_character_select(characters: Array) -> void :
	clear_overlays()
	selected_character = {}
	_o5d42d0bd()

	update_main_menu_screen(MainMenuShow.CharacterSelect)


	_o35277372.text = tr("LOG_OUT")


	for child in character_select_list.get_children():
		child.queue_free()


	character_select_empty_label.visible = characters.is_empty()


	if detail_panel:
		detail_panel.clear()


	var max_characters: int = _o8ba8e394(characters)
	_oa8bb1834.disabled = characters.size() >= max_characters
	_oa8bb1834.text = tr("NEW_CHARACTER_COUNT") % [characters.size(), max_characters]


	for character in characters:
		var element: CharacterSelectElement = character_select_element.instantiate()

		character_select_list.add_child(element)
		element.update(character.username, character.total_level, character.rank, character.display_name, character.get("banned", false))
		element.character_selected.connect(_ofe2afd94)

	UIManager._o951c474d(character_select_list, _oa8bb1834, 
		[_oa8bb1834, _o35277372])

	_ofbf05381()


func _ofe2afd94(username: String) -> void :
	character_select_empty_label.visible = false


	for character in character_list:
		if character.username == username:
			selected_character = character
			break

	if selected_character.is_empty() or not detail_panel: return

	detail_panel.display(
		selected_character.username, 
		selected_character.total_level, 
		selected_character.rank, 
		selected_character.get("account_type", 0), 
		selected_character.get("appearance", {}), 
		selected_character.get("equipment", []), 
		selected_character.get("display_name", "")
	)

	_o8e53c2d9()





func _o8e53c2d9() -> void :
	if not InputDeviceManager._ode4fd6e0() or not detail_panel._o67de7cf1.visible:
		return


	_o0cc55290(true)

	detail_panel._o67de7cf1.grab_focus.call_deferred()


func _oa642cf81() -> void :
	if detail_panel.visible:
		return

	_o0cc55290(false)




	_odf63b194()

	if not InputDeviceManager._ode4fd6e0():
		return


	var rows: Array[Node] = character_select_list.get_children()

	for row in rows:
		var element: CharacterSelectElement = row as CharacterSelectElement

		if element and element.username == selected_character.get("username", ""):
			element.grab_focus()
			return

	_o45338563()











func _o0cc55290(enabled: bool) -> void :
	var outside: Control.FocusBehaviorRecursive = Control.FOCUS_BEHAVIOR_DISABLED if enabled else Control.FOCUS_BEHAVIOR_INHERITED

	for child in get_children():
		var control: Control = child as Control

		if control and control != detail_panel:
			control.focus_behavior_recursive = outside

	detail_panel.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED if enabled else Control.FOCUS_BEHAVIOR_INHERITED


	if enabled:
		UIManager.prepare_focus(detail_panel)




func handle_detail_play_pressed(username: String, resumed: bool = false) -> void :





	if selected_character.get("banned", false):
		detail_panel.clear()
		show_error(tr("BANNED"))
		return



	if connect_pending:
		return

	if not resumed:
		play_token_retry_attempted = false



	if _oc0745c1d and Network._od2c4a290() and Network._o5c16e70a():
		detail_panel.clear()
		refresh_tokens_then(handle_detail_play_pressed.bind(username, true))
		return

	show_loading(tr("LOADING"))
	detail_panel.clear()


	if _oc0745c1d:
		connect_pending = true


		var world: Dictionary = await _o5decd0bb()


		if not connect_pending:
			return

		if world.is_empty():
			show_error(tr("NO_SERVER_AVAILABLE"))
			return

		_oab5404d6(world.host, world.port, username)
		return


	_o3ee4fe71(username)


func handle_character_select_create_pressed() -> void :
	if detail_panel.visible:
		return

	update_main_menu_screen(MainMenuShow.CreateCharacter)


func handle_character_select_cancel_pressed() -> void :
	if detail_panel.visible:
		return


	closed_with_reason = true
	Network.close(false)

	update_main_menu_screen(MainMenuShow.Login)




	pending_platform_opcode = -1
	connect_pending = false
	character_list = []
	selected_character = {}
	_oc0745c1d = false
	hub_connection = false
	Network.clear_game_tokens()
	clear_overlays()


func handle_close_reason(reason: String) -> void :
	closed_with_reason = true


	match reason.get_slice(":", 0):

		"canceled":
			show_error(tr("AUTH_CANCELED"))

		"loadfailed":
			show_error(tr("GAME_LOAD_FAILED"))


		"error":
			show_error(tr("SERVER_ERROR"))

		"banned", "account-banned":
			show_error(tr("ACCOUNT_DISABLED"))

		"deleted":
			show_error(tr("ACCOUNT_DELETED"))

		"disallow", "disallowed":
			show_error(tr("NOT_ACCEPTING_CONNECTIONS"))

		"userexists", "usernametaken":
			show_error(tr("USER_EXISTS_ERROR"))

		"emailexists", "email-exists", "registration-failed":
			show_error(tr("REGISTRATION_FAILED"))

		"legacylogindisabled":
			show_error(tr("LEGACY_LOGIN_DISABLED"))

		"emailinvalid", "invalid-email":
			show_error(tr("EMAIL_INVALID_ERROR"))

		"invalidinput":
			show_error(tr("INVALID_INPUT"))

		"invalidinputprofane":
			show_error(tr("PROFANE_INPUT"))

		"swappedworlds":
			show_error(tr("SWAPPED_WORLDS"))

		"loggedin":
			show_error(tr("ALREADY_LOGGED_IN"))

		"invalidlogin", "invalid-credentials", "invalid-token", "invalid-auth", "invalid-refresh-token", "refresh-token-expired", "token-revoked":
			show_error(tr("INVALID_LOGIN"))

		"sessionexpired", "tokenmissing":
			show_error(tr("TWO_FACTOR_SESSION_EXPIRED"))

		"useaccountlogin":
			show_error(tr("USE_ACCOUNT_LOGIN"))

		"accountlocked":
			show_error(tr("ACCOUNT_LOCKED"))

		"worldfull":
			show_error(tr("SERVERS_FULL"))

		"toofast":
			show_error(tr("LOGIN_TOO_FAST"))

		"timeout":
			show_error(tr("INACTIVE_TOO_LONG"))

		"maintenance":
			show_error(tr("UNDER_MAINTENANCE"))

		"development":
			show_error(tr("IN_DEVELOPMENT_MODE"))

		"updated":
			show_error(tr("GAME_UPDATED"))

		"cheating":
			show_error(tr("SYNCING_ERROR"))

		"lost":
			show_error(tr("CONNECTION_ERROR_RETRY"))

		"reconnect-failed":
			show_error(tr("RECONNECT_FAILED"))

		"toomany":
			show_error(tr("TOO_MANY_DEVICES"))

		"ratelimit":
			show_error(tr("RATE_LIMIT"))

		"invalid-password":
			show_error(tr("PASS_INVALID"))

		"kick":
			show_error(tr("KICKED"))

		"nolinkedaccount", "no-linked-account", "invalid-platform-token":
			show_error(tr("NO_LINKED_ACCOUNT"))

		"email-in-use":
			show_error(tr("EMAIL_IN_USE_LINK_ACCOUNT"))

		"characterlimit":
			show_error(tr("CHARACTER_LIMIT"))


		"auth-unavailable":
			show_error(tr("AUTH_UNAVAILABLE"))

		"password-too-short":
			show_error(tr("PASS_MIN_LENGTH_REGISTER_ERROR"))

		"password-too-long":
			show_error(tr("PASS_MAX_LENGTH_ERROR"))

		"please-retry":
			show_error(tr("LOGIN_TOO_FAST"))

		"invalid-grant-type", "forbidden":
			show_error(tr("UNKNOWN_ERROR"))

		_:

			show_error(tr("UNKNOWN_ERROR").format([reason]))




func _o68fdb092(reason: String) -> String:

	if reason.get_slice(":", 0) == "account-banned":
		var expiry: int = _o1a70e82d(reason)

		if expiry <= 0:
			return tr("TWO_FACTOR_BANNED")

		var date: String = Time.get_datetime_string_from_unix_time(int(expiry / 1000), true)

		return tr("TWO_FACTOR_BANNED_UNTIL") % [date]


	match reason:
		"invalid-code":
			return tr("TWO_FACTOR_INVALID_CODE")

		"too-many-attempts":
			return tr("TWO_FACTOR_TOO_MANY_ATTEMPTS")

		"invalid-pending-token", "invalid-token-type":
			return tr("TWO_FACTOR_SESSION_EXPIRED")

		"2fa-not-enabled", "2fa-configuration-error":
			return tr("TWO_FACTOR_MISCONFIGURED")

		"please-retry":
			return tr("TWO_FACTOR_RETRY")

		"auth-unavailable":
			return tr("AUTH_UNAVAILABLE")

	return tr("LOGIN_FAILED_REASON") % [reason]


func _o1a70e82d(reason: String) -> int:
	var separator: int = reason.find(":")

	if separator == -1:
		return 0

	return reason.substr(separator + 1).to_int()


















func _oddc4ea91() -> void :
	if ResourceLoader.has_cached("res://scenes/game.tscn"):
		return

	var error: int = ResourceLoader.load_threaded_request("res://scenes/game.tscn")

	if error != OK:
		Log.warning("Could not begin warming the game scene (error %d)." % error, "Menu")


func _od3ebc5f7() -> void :

	if transition_destination == "":
		transition.start(false, true)
		return



	if transition_destination == "loading.tscn":
		get_tree().change_scene_to_packed(_o0698a58d)
		return

	get_tree().change_scene_to_file("res://scenes/" + transition_destination)


func handle_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void :


	world_list_pending = false

	var text: String = body.get_string_from_utf8()

	if result != HTTPRequest.RESULT_SUCCESS or response_code != 200:
		Log.warning("World list request failed: result %d, HTTP %d, %d bytes: %s" % [result, response_code, body.size(), 
			text.left(_o6a299eb9)], "Menu")
		_oe48547eb()
		return

	var json: JSON = JSON.new()
	var error: int = json.parse(text)

	if error != OK:
		Log.warning("World list reply is not JSON (%s, line %d): %s" % [json.get_error_message(), json.get_error_line(), 
			text.left(_o6a299eb9)], "Menu")
		_oe48547eb()
		return

	var selected_last_world: bool = false

	Log.debug("World list raw reply (%d bytes): %s" % [text.length(), text.left(400)], "Menu")

	if not json.data is Dictionary or not "servers" in json.data or not json.data.servers is Array:
		Log.warning("World list reply holds no server array: %s" % text.left(_o6a299eb9), "Menu")
		_oe48547eb()
		return

	var skipped: int = 0

	Log.info("World list received %d worlds; this client is version %s." % [json.data.servers.size(), 
		Modules.Network.GAME_VERSION], "Menu")


	for info in json.data.servers:




		if not info is Dictionary or not "version" in info or info.version != Modules.Network.GAME_VERSION:
			skipped += 1
			Log.warning("Skipping world %s: its version %s is not this client's %s." % [
				info.get("name", "?") if info is Dictionary else str(info), 
				info.get("version", "missing") if info is Dictionary else "missing", Modules.Network.GAME_VERSION], "Menu")
			continue

		Log.info("Listing world %s at %s (%s, %s players)." % [info.get("name", "?"), info.get("host", "?"), 
			info.get("status", "no status"), info.get("players", "?")], "Menu")

		var world: WorldElement = world_element.instantiate() as WorldElement

		world_list.add_child(world)


		world.update(info)


		world.pressed.connect(_ob41c2482.bind(world))


		world.pinged.connect(_o57f8fb31)


		if Modules.GameSettings.last_world_selected == world.host and world.is_available():
			selected_last_world = true
			handle_world_select(world)


	world_select_button.text = tr("WORLD_SELECT_BUTTON") % [_o9bde8424, _o0495eb7d()]

	UIManager._o951c474d(world_list)

	Log.info("World list shows %d worlds, %d skipped for their version." % [world_list.get_child_count(), skipped], "Menu")


	if world_list.get_child_count() > 0:
		world_list_loading.hide()
	else:
		Log.warning("No world matched this client, so the list reads as unavailable.", "Menu")
		_o524a89ca(tr("WORLD_NOT_AVAILABLE"))



		if login_container.visible:
			show_error(tr("GAME_UPDATED"))


	if not selected_last_world and world_list.get_child_count() > 0:
		for child in world_list.get_children():
			if child is WorldElement and child.is_available():
				handle_world_select(child)
				break


func _o57f8fb31() -> void :

	if _off5eece6 >= world_list.get_child_count() + 1:
		return


	var children: Array[Node] = world_list.get_children()


	children.sort_custom( func(a: WorldElement, b: WorldElement):
		if a.is_available() != b.is_available():
			return a.is_available()
		return a._o1d9acbdc < b._o1d9acbdc
	)


	for index in range(children.size()):
		world_list.move_child(children[index], index)


	_off5eece6 += 1


	if _off5eece6 == world_list.get_child_count() and Modules.GameSettings.last_world_selected == "":
		for child in world_list.get_children():
			if child is WorldElement and child.is_available():
				handle_world_select(child)
				break


func handle_reset_request_completed(result: int, _response_code: int, _headers: PackedStringArray, _body: PackedByteArray) -> void :
	if result != HTTPRequest.RESULT_SUCCESS:
		show_error(tr("RESET_PASSWORD_ERROR"))
		return

	show_error(tr("RESET_PASSWORD_SUCCESS"))




func _ob41c2482(world: WorldElement) -> void :
	if not world.is_available(): return

	handle_world_select(world)


	handle_return_to_login()


func handle_world_select(world: WorldElement) -> void :
	if not world.is_available(): return
	CrashReporter.set_boot_phase("world_connecting")
	CrashReporter._od6174743("network", "world_selected", {"port": world.port})

	for child in world_list.get_children():
		child.set_pressed_no_signal(false)


	_o1751a46a = {}


	Modules.GameSettings.last_world_selected = world.host
	Modules.Network.HOST = world.host
	Modules.Network.PORT = world.port

	_o9bde8424 = world.name
	Modules._od568bbac = world.name


	world_select_button.text = tr("WORLD_SELECT_BUTTON") % [_o9bde8424, _o0495eb7d()]


	world.set_pressed_no_signal(true)


func _o0495eb7d() -> int:
	var count: int = 0

	for child in world_list.get_children():
		count += child.players

	return count


func handle_data(packet: IncomingPacket) -> void :

	match packet.id:
		Packets.Error:
			var reason: String = packet.read_string()

			Log.info(reason, "Menu")


			if hub_connection and _ob0ee782a.visible:
				two_factor_error_label.text = _o68fdb092(reason)
				_ob22194cd.text = ""
				TextEntry.request(_ob22194cd, "TWO_FACTOR_CODE")
				return


			if hub_connection:
				hub_connection = false
				Network.close(false)
				clear_overlays()

				var was_persistent_restore: bool = persistent_login_active
				persistent_login_active = false



				if was_persistent_restore and not persistent_retry_attempted:
					var disk_settings: Dictionary = Storage.load(true)
					var disk_token: String = disk_settings.get("refresh_token", "")

					if not disk_token.is_empty() and disk_token != Network._oa2152cd0():
						persistent_retry_attempted = true

						Modules.GameSettings.refresh_token = disk_token

						if "token_created_at" in disk_settings:
							Modules.GameSettings.token_created_at = disk_settings.token_created_at

						_o95ddba2f()
						return



				var refresh_was_pending: bool = _ocd1ad387()



				if was_persistent_restore and reason in ["refresh-token-expired", "invalid-refresh-token", "token-revoked"]:
					Network.clear_game_tokens()


				if not was_persistent_restore:
					handle_close_reason(reason)



				if not _o9ce24de3.visible and not _od4f2500e.visible:
					if not was_persistent_restore:
						Network.clear_game_tokens()

					_oc0745c1d = false
					update_main_menu_screen(MainMenuShow.Login)

					if refresh_was_pending:
						show_error(tr("TWO_FACTOR_SESSION_EXPIRED"))

				return


			if _od4f2500e.visible or _o68a103ea.visible:
				handle_close_reason(reason)
				return



			if character_select_container.visible:


				if reason.get_slice(":", 0) == "invalidlogin" and _oc0745c1d and not play_token_retry_attempted\
				and Network._o5c16e70a() and not Network.username.is_empty():
					play_token_retry_attempted = true
					connect_pending = false



					Network.close(false)
					refresh_tokens_then(handle_detail_play_pressed.bind(Network.username, true))
					return

				show_error(tr(_oc671a2cc.get(reason.get_slice(":", 0), "ERROR")))
				return

			return handle_close_reason(reason)


		Packets.Connected:

			if hub_connection:
				handle_hub_connected()
				return


			Network.send(Packets.Handshake, -1, {
				"gVer_string" = Modules.Network.GAME_VERSION, 
				"userAgent_string" = OS.get_unique_id() + "_" + OS.get_name()
			})

		Packets.Handshake:

			var instance: String = packet.read_string()
			var server_id: int = packet.read_short()
			var server_time: int = packet.read_long()



			Modules.INSTANCE = instance
			Modules._o883cb6b7 = server_id
			Network._oa50f2291(server_time, packet._o9046cb65)


			_o1129d60a()


		Packets.Login:

			if hub_connection:
				handle_hub_auth_response(packet)
				return


			var opcode: int = packet.read_byte()

			if opcode == Opcodes.Login.Select:
				var count: int = packet.read_int()
				var characters: Array = []

				for _i in range(count):
					var character_username: String = packet.read_string()
					var character_display_name: String = packet.read_string()
					var character: Dictionary = {
						"username": character_username, 
						"display_name": character_display_name
					}
					character["total_level"] = packet.read_int()
					character["rank"] = packet.read_byte()
					character["banned"] = packet.read_byte() != 0
					characters.append(character)

				_ofd7a52a1(characters)

		Packets.Welcome:
			CrashReporter.set_boot_phase("world_loading", true)
			CrashReporter._od6174743("authentication", "welcome_received")
			var username = create_username_field.text if _o1a777a00() else username_field.text
			var password = _oef92fcbd.text if _o1a777a00() else password_field.text


			Network._o8948c8c2(username, password)


			if remember_me.button_pressed:
				var user_field = create_username_field if _o1a777a00() else username_field
				var pass_field = _oef92fcbd if _o1a777a00() else password_field
				var username_lower = user_field.text.to_lower()


				Modules.GameSettings.saved_logins[username_lower] = pass_field.text
				Modules.GameSettings.last_used_login = username_lower


				Modules.GameSettings.username = user_field.text
				Modules.GameSettings.password = pass_field.text
				Modules.GameSettings.remember_me = true
			else:
				Modules.GameSettings.username = ""
				Modules.GameSettings.password = ""
				Modules.GameSettings.remember_me = false


			Storage.save(Modules.GameSettings, true)



			if not _oc0745c1d and len(password) > 0 and len(password) < 6:
				show_error(tr("PASSWORD_TOO_SHORT_NOTICE"))



			Network._oce3cda77(packet)


			_o81846494("loading.tscn")

		_:
			Network._oce3cda77(packet)


func handle_connection_failed(is_clean: bool) -> void :


	pending_platform_opcode = -1


	if closed_with_reason:
		closed_with_reason = false
		return



	if is_clean:
		pending_character_create = false
		return


	if _ocd1ad387():
		hub_connection = false
		show_error(tr("COULDNT_CONNECT"))
		return



	if _oc0745c1d:

		if _o68a103ea.visible and not error_popup.visible:
			show_error(tr("COULDNT_CONNECT"))

		pending_character_create = false
		return


	if hub_connection:
		hub_connection = false



	if character_select_container.visible:
		character_list = []
		selected_character = {}
		update_main_menu_screen(MainMenuShow.Login)
		return

	if not error_popup.visible:
		show_error(tr("COULDNT_CONNECT"))


func handle_login_pressed(create_character: bool = false) -> void :

	if create_character and not Modules.Network.DIRECT_CONNECTION and _od4f2500e.visible:
		if not _o8e539248():
			return

		if not _o83b0e147(true):
			return

		if Network.connecting:
			return

		clear_overlays()
		set_button_status(_o50cc1bd5(), tr("REGISTERING"))

		_ofd2a6984 = create_email_field.text.strip_edges()
		_o5b778b5d = _oef92fcbd.text
		_oa79bc1eb()
		return


	if not _obfd2c6f8(create_character):
		return


	if _o68a103ea.visible:
		clear_overlays()
		set_button_status(_o50cc1bd5(), tr("CREATING"))


		if Network._o202f864b():
			Network.send(Packets.Login, Opcodes.Login.Create, {
				"username_string" = platform_create_username_field.text.to_lower(), 
				"access_token_string" = Network.game_access_token
			})
			return


		if _oc0745c1d:
			if connect_pending:
				return


			if Network._od2c4a290() and Network._o5c16e70a():
				refresh_tokens_then(handle_login_pressed.bind(true))
				return

			connect_pending = true

			var world: Dictionary = await _o5decd0bb()


			if not connect_pending:
				return

			if world.is_empty():
				show_error(tr("NO_SERVER_AVAILABLE"))
				return

			Network.socket_connect(world.host, world.port)
			pending_character_create = true
			Network.username = platform_create_username_field.text.to_lower()
			return


	if Network.connecting:
		return

	closed_with_reason = false
	pending_platform_opcode = -1

	clear_overlays()
	set_button_status(_o50cc1bd5(), tr("CONNECTING_TO_SERVER"))


	if Modules.Network.DIRECT_CONNECTION:
		Network.socket_connect()
		return


	_oa79bc1eb()


func _obfd2c6f8(create_character: bool) -> bool:


	if not _o5d53166a(create_character):
		return false



	if not create_character or _od4f2500e.visible:
		if not _o83b0e147(create_character):
			return false

	if create_character and _od4f2500e.visible and not _o8e539248():
		return false

	return true


func handle_reset_password_pressed() -> void :

	if not regex.search(_o37bfbe47.text):
		show_error(tr("EMAIL_INVALID_ERROR"))
		return

	clear_overlays()


	var data = JSON.stringify({
		email = _o37bfbe47.text
	})
	var headers = ["Content-Type: application/json"]


	_od208ebf0.request(Modules.Network.SERVER_API_ENDPOINT + "/api/v1/requestReset", headers, HTTPClient.METHOD_POST, data)


func update_main_menu_screen(screen: MainMenuShow) -> void :
	login_container.visible = screen == MainMenuShow.Login
	_o9ce24de3.visible = screen == MainMenuShow.LegacyLogin
	_odde37a26.visible = screen == MainMenuShow.DirectConnect
	_od4f2500e.visible = screen == MainMenuShow.NewCharacter
	_o68a103ea.visible = screen == MainMenuShow.CreateCharacter
	_ob34e7b03.visible = screen == MainMenuShow.Rules
	_o19dbd61f.visible = screen == MainMenuShow.WorldSelect
	_of8f5128e.visible = screen == MainMenuShow.Credits
	_oc02103ef.visible = screen == MainMenuShow.ResetPassword
	_o82b56558.visible = screen == MainMenuShow.SavedLogins
	character_select_container.visible = screen == MainMenuShow.CharacterSelect
	_ob0ee782a.visible = screen == MainMenuShow.TwoFactor


	if screen == MainMenuShow.NewCharacter and not Modules.Network.DIRECT_CONNECTION:
		create_username_field.visible = false
	else:
		create_username_field.visible = true



	if _oc0745c1d:
		world_select_button.visible = screen == MainMenuShow.CharacterSelect
	else:
		world_select_button.visible = false

	current_screen = screen

	seed_screen_focus()






func seed_screen_focus() -> void :
	if not InputDeviceManager._ode4fd6e0():

		UIManager.revert_focus(self)
		UIManager.revert_focus(detail_panel)
		return





	UIManager.prepare_focus(self)




	_o45338563.call_deferred()


func _o45338563() -> void :
	if not InputDeviceManager._ode4fd6e0():
		return

	var panel: Control = _o486f46cc(current_screen)
	var first: Control = UIManager._o1b24f247(panel) if panel else null

	if first:
		first.grab_focus()





func _o30c05478(_new_device: int) -> void :
	seed_screen_focus()






func _ofbf05381() -> void :
	UIManager._ocede837d(self)

	seed_screen_focus()







func cycle_focus(direction: int) -> void :
	var order: Array[Control] = _obe63f35a()

	if order.is_empty():
		return

	var owner_control: Control = get_viewport().gui_get_focus_owner()
	var current: int = order.find(owner_control) if is_instance_valid(owner_control) else -1

	if current == -1:
		order[0].grab_focus()
		return

	order[posmod(current + direction, order.size())].grab_focus()







func _obe63f35a() -> Array[Control]:
	var controls: Array[Control] = []

	for node in find_children("*", "Control", true, false):
		var control: Control = node as Control

		if not control.is_visible_in_tree() or control.get_focus_mode_with_override() == Control.FOCUS_NONE:
			continue

		controls.append(control)

	return FocusOrder.sorted(controls)


func _o486f46cc(screen: MainMenuShow) -> Control:
	match screen:
		MainMenuShow.Login:
			return login_container
		MainMenuShow.LegacyLogin:
			return _o9ce24de3
		MainMenuShow.NewCharacter:
			return _od4f2500e
		MainMenuShow.CreateCharacter:
			return _o68a103ea
		MainMenuShow.Rules:
			return _ob34e7b03
		MainMenuShow.WorldSelect:
			return _o19dbd61f
		MainMenuShow.Credits:
			return _of8f5128e
		MainMenuShow.ResetPassword:
			return _oc02103ef
		MainMenuShow.SavedLogins:
			return _o82b56558
		MainMenuShow.CharacterSelect:
			return character_select_container
		MainMenuShow.TwoFactor:
			return _ob0ee782a
		MainMenuShow.DirectConnect:
			return _odde37a26

	return null


func handle_new_character_button_down() -> void :
	update_main_menu_screen(MainMenuShow.NewCharacter)


func handle_return_to_login() -> void :

	if not pending_2fa_token.is_empty():
		pending_2fa_token = ""

		if hub_connection:
			hub_connection = false
			Network.close(false)

		update_main_menu_screen(MainMenuShow.Login)
		return


	if _o68a103ea.visible:
		show_character_select(character_list)
		return


	if _oc0745c1d:
		show_character_select(character_list)
		return

	update_main_menu_screen(MainMenuShow.Login)









func _o3d4ee728(event: InputEvent) -> bool:
	if not Modules._o84ccface or not event is InputEventKey or not event.pressed or event.echo:
		return false

	if not event.alt_pressed or event.keycode != KEY_8:
		return false

	get_viewport().set_input_as_handled()


	if current_screen == MainMenuShow.DirectConnect:
		close_direct_connect()

		return true

	_of0389cc3()

	return true


func _of0389cc3() -> void :
	direct_connect_address.text = str(Modules.Network.HOST)
	_o03c403b4.text = str(Modules.Network.PORT)
	_o949dc6b9 = current_screen

	update_main_menu_screen(MainMenuShow.DirectConnect)

	direct_connect_address.grab_focus()


func close_direct_connect() -> void :
	update_main_menu_screen(_o949dc6b9)






func handle_direct_connect() -> void :
	var address: String = direct_connect_address.text.strip_edges()
	var port: int = int(_o03c403b4.text.strip_edges())


	if ":" in address:
		var parts: PackedStringArray = address.rsplit(":", true, 1)

		address = parts[0]
		port = int(parts[1])

	if address.is_empty():
		return show_error(tr("DIRECT_CONNECT_NO_ADDRESS"))

	if port < 1 or port > 65535:
		return show_error(tr("DIRECT_CONNECT_BAD_PORT"))

	_o1751a46a = {"host": address, "port": port}



	Modules.Network.HOST = address
	Modules.Network.PORT = port
	Modules.GameSettings.last_world_selected = address

	_o9bde8424 = tr("DIRECT_CONNECT_WORLD")
	Modules._od568bbac = _o9bde8424
	world_select_button.text = _o9bde8424

	Log.info("Custom world selected: %s:%d." % [address, port], "Menu")

	close_direct_connect()


func handle_world_select_button_pressed() -> void :
	if detail_panel.visible:
		detail_panel.clear()

	update_main_menu_screen(MainMenuShow.WorldSelect)


func handle_reset_password_button_pressed() -> void :
	update_main_menu_screen(MainMenuShow.ResetPassword)


func handle_click_show_credits_pressed() -> void :
	update_main_menu_screen(MainMenuShow.Credits)


func handle_click_show_rules_pressed() -> void :
	update_main_menu_screen(MainMenuShow.Rules)


func handle_saved_logins_button_pressed() -> void :
	update_main_menu_screen(MainMenuShow.SavedLogins)
	_od7d5415c()


func handle_username_text_entered(_new_text: String) -> void :
	TextEntry.request(password_field, "PASSWORD", true)


func handle_login_password_text_entered(_new_text: String) -> void :
	handle_login_pressed()


func handle_create_username_text_entered(_new_text: String) -> void :
	TextEntry.request(_oef92fcbd, "PASSWORD", true)


func handle_create_password_text_entered(_new_text: String) -> void :
	TextEntry.request(_o2b1c1c74, "PASSWORD", true)


func handle_create_confirm_password_text_entered(_new_text: String) -> void :
	TextEntry.request(create_email_field, "EMAIL")


func handle_create_email_text_entered(_new_text: String) -> void :
	handle_login_pressed(true)


func handle_email_text_changed(new_text: String) -> void :
	if new_text.contains(" "):
		create_email_field.text = old_email_text
		create_email_field.caret_column = old_email_text.length()
	else:
		old_email_text = str(new_text)


func handle_exit() -> void :
	get_tree().quit()


func handle_audio_toggle() -> void :
	var volume: float = audio.volume_db

	if volume < -10:
		audio.volume_db = -10
		audio.play()
		mute.texture_normal = sound_button
		mute.texture_hover = sound_button_hover
		mute.texture_pressed = sound_button_pressed
		Modules.GameSettings.menu_sound_enabled = true
	else:
		audio.volume_db = -80
		audio.stop()
		mute.texture_normal = _oc892cbaa
		mute.texture_hover = _o23f9db8f
		mute.texture_pressed = _o9653c3a7
		Modules.GameSettings.menu_sound_enabled = false


	Storage.save(Modules.GameSettings, true)


func handle_discord() -> void :
	OS.shell_open("https://discord.gg/kaetram")


func handle_language_selected(index: int) -> void :
	var locale: String = language_option.get_item_metadata(index)


	if locale.is_empty():
		return



	Modules._o702d64c5(locale)


	Storage.save(Modules.GameSettings, true)


func handle_editing_toggled(toggled_on: bool) -> void :

	if not Modules._o8fc0f70e:
		return

	_oe5990c4b.z_index = 0 if toggled_on else 1


func _od7d5415c() -> void :

	for child in _o77a385e1.get_children():
		child.queue_free()

	await get_tree().process_frame


	var has_logins = remember_me.button_pressed and Modules.GameSettings.saved_logins.size() > 0


	_oa7fc9bea.visible = not has_logins

	if not has_logins:
		return


	for username in Modules.GameSettings.saved_logins.keys():
		var entry: SavedLoginElement = saved_login_element.instantiate() as SavedLoginElement

		_o77a385e1.add_child(entry)

		entry.update(username)

		entry.login_selected.connect(_o4d81d062)
		entry.login_removed.connect(_o5cc40ba1)

	UIManager._o951c474d(_o77a385e1)

	_ofbf05381()


func _o4d81d062(username: String) -> void :
	if Modules.GameSettings.saved_logins.has(username):

		update_main_menu_screen(MainMenuShow.LegacyLogin)

		username_field.text = username
		password_field.text = Modules.GameSettings.saved_logins[username]
		remember_me.button_pressed = true


func _o5cc40ba1(username: String) -> void :

	Modules.GameSettings.saved_logins.erase(username)


	if Modules.GameSettings.last_used_login == username:
		Modules.GameSettings.last_used_login = ""


	Storage.save(Modules.GameSettings, true)


	_od7d5415c()







func _input(event: InputEvent) -> void :
	if _o3d4ee728(event):
		return

	if not InputDeviceManager._ode4fd6e0():
		return




	if event.is_action_pressed("ui_tab_next"):
		cycle_focus(1)
		get_viewport().set_input_as_handled()

		return

	if event.is_action_pressed("ui_tab_prev"):
		cycle_focus(-1)
		get_viewport().set_input_as_handled()

		return

	if not event.is_action_pressed("ui_cancel") or current_screen == MainMenuShow.Login:
		return

	get_viewport().set_input_as_handled()

	handle_return_to_login()


func _process(delta: float) -> void :




	if Network._o202f864b():
		pulse_elapsed += delta

		if pulse_elapsed >= _odda8e311:
			pulse_elapsed = 0.0
			Network.send(Packets.Network, Opcodes.Network.Pong)


	if loading_overlay.visible:
		loading_elapsed += delta


		if loading_elapsed > 1.0 and not _o33ecde9c():
			expire_loading()



		elif loading_elapsed >= _oc6e69e42 and not _o17dcf6f3():
			expire_loading()


	if Modules._o8fc0f70e:
		logo.position.y = _obb6151fb + (main_container.position.y - _oe663b367)


	if oauth_loopback != null and oauth_loopback.is_active():
		oauth_loopback.poll(delta)

	if Input.is_action_just_pressed("fullscreen"):
		Modules.GameSettings.fullscreen = not Modules.GameSettings.fullscreen

		Storage.save(Modules.GameSettings, true)

		_ob9af10ab.visible = Modules.GameSettings.fullscreen



		if Modules.GameSettings.fullscreen:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
