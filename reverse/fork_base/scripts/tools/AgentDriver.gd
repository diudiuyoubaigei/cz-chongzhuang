extends Node









































var enabled: bool = false


var _o85475f8d: TCPServer = TCPServer.new()


var _o9f78e6a4: String = _o84774e12


var _o2dce5295: int = _o65f00e1b


var client: StreamPeerTCP = null


var line_buffer: String = ""


var game_host: String = _oe179dd35


var game_port: int = _o2e088114


var account_username: String = ""


var account_password: String = ""



var _o47413311: String = ""



var _oe15d53a8: bool = false




var world_name: String = ""


var character_created: bool = false


var _o1900230e: int = 0


var _oac0fc8c0: bool = false


var _o4beda459: bool = false


var login_wait_attempts: int = 0


var login_settled: bool = false


var character_select_attempts: int = 0



var _o9ef231bb: int = 0
var longest_frame: int = 0
var slow_frames: int = 0



var hud_restore: Dictionary = {}


var _o371218f9: bool = false


var _o9cbeb6d7: int = 0


var _o59410dc5: int = 0


var _ofe2d9b86: Array[Image] = []


var _o63e6fd7f: String = ""
var _of4517c77: int = 0
var record_mutex: Mutex = Mutex.new()


var pick_overlay: Node2D = null
var pick_overlay_audits: Array[Dictionary] = []



var keyboard_layer: CanvasLayer = null
var _od623f382: ColorRect = null


var _o6959cd15: Array = []






const _o68498520: String = "--agent"


const _oe27e1861: String = "AGENT_DRIVER"


const _o2ffb6b5b = preload("res://scripts/utils/MobileInput.gd")


const _o84774e12: String = "127.0.0.1"


const _o65f00e1b: int = 7771


const _oe179dd35: String = "127.0.0.1"


const _o2e088114: int = 9001


const _o44bc30c6: Dictionary = {
	"accept": "Frame/Container/Content/Stakes Pane/Accept", 
	"close": "Frame/Container/Header/Elements/Close Button", 
	"chat": "Frame/Container/Header/Elements/Chatbox Button", 
	"profile": "Frame/Container/Header/Elements/Profile Button", 
	"confirm": "Confirmation/Frame/Container/Content/Buttons/Accept", 
	"cancel": "Confirmation/Frame/Container/Content/Buttons/Decline"
}



const _oa08f6212: Dictionary = {
	"door": {
		"enter": "Frame/Container/Body/Panels/Pane/Play Page/Actions/Enter", 
		"practice": "Frame/Container/Body/Panels/Pane/Practice Page/Actions/Enter", 
		"watch": "Frame/Container/Body/Panels/Pane/Spectate Page/Actions/Watch", 
		"profile": "Frame/Container/Body/Panels/Pane/Spectate Page/Actions/Profile", 
		"close": "Frame/Container/Header/Elements/Close Button"
	}, 
	"hub": {
		"reroll": "Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Reroll Row/Reroll", 
		"priest": "Frame/Container/Body/Panels/Pane/Levels Page/Scroll/Content/Priest Row/Buy", 
		"ready": "Frame/Container/Body/Panels/Pane/Party Page/Scroll/Content/Actions/Ready", 
		"revive": "Frame/Container/Body/Panels/Pane/Party Page/Scroll/Content/Actions/Revive", 
		"cash_out": "Frame/Container/Body/Panels/Pane/Party Page/Scroll/Content/Actions/Cash Out", 
		"close": "Frame/Container/Header/Elements/Close Button"
	}, 
	"draft": {
		"reroll": "Frame/Container/Offers/Reroll", 
		"hub": "Frame/Container/Buttons/Hub", 
		"cash_out": "Frame/Container/Buttons/Cash Out"
	}, 

	"party_invite": {
		"accept": "Frame/Container/Buttons/Accept"
	}, 
	"settings": {
		"logout": "Frame/Container/Header/Elements/Log Out"
	}
}


const _obaca920e: int = 8



const _o98716dd7: int = 600


const _o42eb8e68: int = 300



const _o0d3c3241: float = 0.1
const _oad191f19: int = 600



const _oc5491191: float = 3.0


const _o5ce8afd6: int = 8


const _o2405c087: int = 100


const _of44810e3: int = 50


const _o0904a6ca: Dictionary = {
	"focus_out": NOTIFICATION_APPLICATION_FOCUS_OUT, 
	"focus_in": NOTIFICATION_APPLICATION_FOCUS_IN, 
	"paused": NOTIFICATION_APPLICATION_PAUSED, 
	"resumed": NOTIFICATION_APPLICATION_RESUMED
}


const _oacefdf60: Dictionary = {
	"left": MOUSE_BUTTON_LEFT, 
	"right": MOUSE_BUTTON_RIGHT, 
	"middle": MOUSE_BUTTON_MIDDLE
}


const _o4805f5bd: Dictionary = {
	"a": JOY_BUTTON_A, 
	"b": JOY_BUTTON_B, 
	"x": JOY_BUTTON_X, 
	"y": JOY_BUTTON_Y, 
	"lb": JOY_BUTTON_LEFT_SHOULDER, 
	"rb": JOY_BUTTON_RIGHT_SHOULDER, 
	"back": JOY_BUTTON_BACK, 
	"start": JOY_BUTTON_START, 
	"l3": JOY_BUTTON_LEFT_STICK, 
	"r3": JOY_BUTTON_RIGHT_STICK, 
	"up": JOY_BUTTON_DPAD_UP, 
	"down": JOY_BUTTON_DPAD_DOWN, 
	"left": JOY_BUTTON_DPAD_LEFT, 
	"right": JOY_BUTTON_DPAD_RIGHT
}


const _o75f625b8: int = 80


const _oce2aedf5: Dictionary = {
	"lt": JOY_AXIS_TRIGGER_LEFT, 
	"rt": JOY_AXIS_TRIGGER_RIGHT
}


const _oda418091: Dictionary = {
	"up": Vector2i.UP, 
	"down": Vector2i.DOWN, 
	"left": Vector2i.LEFT, 
	"right": Vector2i.RIGHT
}


const _o9e69b6e5: int = 20000


const _o64ce30ce: float = 20.0



const _oba8195c0: Dictionary = {
	"hide_chatbox": true, 
	"hide_other_names": true, 
	"hide_own_name": true, 
	"show_fps": false, 
	"hover_info": false, 
	"virtual_joystick": false
}


const _o746c0990: Array[String] = ["quest_tracker", "skill_tracker", "party_tracker"]


const _o05d4e078: Array[String] = ["chatbox", "top_buttons"]


const _o3fa890ff: int = 30


const _o49cf8266: int = 6442450944


const _of31865ed: float = 1.25


const _ocffcb3d8: float = 3.0
const _of2023c22: float = 5.0


const _o0c7150e8: int = 120000






signal command_handled(cmd: String, response: Dictionary)






func _ready() -> void :
	enabled = _o5f606410()

	if not enabled:

		set_process(false)
		return

	_o54addcb3()



	PlatformEmulation._o5ad69b7f()

	Log.info("Enabled. Game target " + str(game_host) + ":" + str(game_port) + ", JSON channel " + str(_o9f78e6a4) + ":" + str(_o2dce5295), "Agent")










	if DisplayServer.get_name() == "headless":
		get_tree().change_scene_to_file.call_deferred("res://scenes/updater.tscn")

	_oea067d32()


	if _oac0fc8c0:
		call_deferred("attempt_auto_login")




func _o5f606410() -> bool:
	if OS.get_cmdline_args().has(_o68498520) or OS.get_cmdline_user_args().has(_o68498520):
		return true

	return OS.get_environment(_oe27e1861) == "1"



func _o54addcb3() -> void :
	var args: Dictionary = _o78446e35()

	game_host = _o0f6ebaae(args, "agent-host", "AGENT_HOST", _oe179dd35)
	game_port = int(_o0f6ebaae(args, "agent-port", "AGENT_PORT", str(_o2e088114)))





	_oe15d53a8 = ("agent-host" in args) or not OS.get_environment("AGENT_HOST").is_empty()

	_o9f78e6a4 = _o0f6ebaae(args, "agent-channel-host", "AGENT_CHANNEL_HOST", _o84774e12)
	_o2dce5295 = int(_o0f6ebaae(args, "agent-channel-port", "AGENT_CHANNEL_PORT", str(_o65f00e1b)))

	account_username = _o0f6ebaae(args, "agent-user", "AGENT_USER", "")
	account_password = _o0f6ebaae(args, "agent-pass", "AGENT_PASS", "")



	_o47413311 = _o0f6ebaae(args, "agent-charname", "AGENT_CHARNAME", account_username.get_slice("@", 0))



	world_name = _o0f6ebaae(args, "agent-world", "AGENT_WORLD", "")




	_oac0fc8c0 = not (args.has("agent-no-login") or OS.get_environment("AGENT_NO_LOGIN") == "1")

	_oebdabd40(args)





func _oebdabd40(args: Dictionary) -> void :
	var hub_host: String = _o0f6ebaae(args, "agent-hub-host", "AGENT_HUB_HOST", "")
	var hub_port: String = _o0f6ebaae(args, "agent-hub-port", "AGENT_HUB_PORT", "")
	var api: String = _o0f6ebaae(args, "agent-api", "AGENT_API", "")


	if not hub_host.is_empty():
		if Modules.Network.SHOWCASE_HOST == Modules.Network.HUB_HOST:
			Modules.Network.SHOWCASE_HOST = hub_host

		Modules.Network.HUB_HOST = hub_host


	if hub_port.is_valid_int():
		Modules.Network.HUB_PORT = int(hub_port)


	if not api.is_empty():
		Modules.Network.SERVER_API_ENDPOINT = api


func _o78446e35() -> Dictionary:
	var options: Dictionary = {}
	var all_args: PackedStringArray = OS.get_cmdline_args() + OS.get_cmdline_user_args()

	for arg in all_args:
		if not arg.begins_with("--") or not arg.contains("="):
			continue

		var pair: PackedStringArray = arg.substr(2).split("=", true, 1)

		if pair.size() == 2:
			options[pair[0]] = pair[1]

	return options


func _o0f6ebaae(args: Dictionary, cmd_key: String, env_key: String, default_value: String) -> String:
	if cmd_key in args:
		return args[cmd_key]

	var env_value: String = OS.get_environment(env_key)

	if not env_value.is_empty():
		return env_value

	return default_value








func attempt_auto_login() -> void :
	if _o4beda459:
		return

	var menu: Node = get_tree().current_scene








	if not _o6dbd8416(menu):
		login_wait_attempts += 1

		if login_wait_attempts > _oad191f19:
			Log.error("Menu scene never became active after %d attempts; aborting auto-login." % _oad191f19, "Agent")
			return

		get_tree().create_timer(_o0d3c3241).timeout.connect(attempt_auto_login, CONNECT_ONE_SHOT)
		return




	if not login_settled:
		login_settled = true
		get_tree().create_timer(_oc5491191).timeout.connect(attempt_auto_login, CONNECT_ONE_SHOT)
		return

	_o4beda459 = true



	if not account_username.is_empty():
		if "username_field" in menu and "password_field" in menu:
			menu.username_field.text = account_username
			menu.password_field.text = account_password

		if menu.has_method("handle_login_pressed"):
			menu.handle_login_pressed()
			Log.info("Password login submitted for " + str(account_username) + " (explicit --agent-user).", "Agent")



			_o9c05e09f()
		else:
			Log.error("Menu has no handle_login_pressed(); cannot password-login.", "Agent")

		return






	if not Network._o5c16e70a():
		Log.warning("No stored session token; the client will wait at the login screen. Log in once manually to enable token auto-login on future runs.", "Agent")
		return

	Log.info("Stored session token present, auto-restoring the session, then selecting a character.", "Agent")
	_oe9ebf547()



func _oe9ebf547() -> void :
	if is_in_game():
		return

	var menu: Node = get_tree().current_scene
	var select_ready: bool = (
		menu != null
		and "character_select_container" in menu
		and menu.character_select_container.visible
		and "character_select_list" in menu
		and menu.character_select_list.get_child_count() > 0
	)

	if not select_ready:
		character_select_attempts += 1

		if character_select_attempts > _o42eb8e68:
			Log.error("Character-select screen never appeared with characters after %d attempts; aborting." % _o42eb8e68, "Agent")
			return

		get_tree().create_timer(_o0d3c3241).timeout.connect(_oe9ebf547, CONNECT_ONE_SHOT)
		return


	if "world_list" in menu:
		for world in menu.world_list.get_children():
			override_world_host(world)

	play_character(menu, str(menu.character_select_list.get_child(0).username))



func override_world_host(world: Node) -> void :

	if not _oe15d53a8 or world == null or world.host == game_host:
		return

	Log.info("Overriding world host %s:%d -> %s:%d." % [world.host, world.port, game_host, game_port], "Agent")
	world.host = game_host
	world.port = game_port




func play_character(menu: Node, username: String) -> void :
	menu._ofe2afd94(username)

	if menu.has_method("handle_detail_play_pressed"):
		menu.handle_detail_play_pressed(username)

	Log.info("Selected + played character: " + username, "Agent")





func _o9c05e09f() -> void :
	if is_in_game():
		return

	_o1900230e += 1

	if _o1900230e > _o98716dd7:
		Log.error("Character select/create never completed after %d attempts; aborting." % _o98716dd7, "Agent")
		return

	var menu: Node = get_tree().current_scene










	if menu != null and "world_list" in menu:
		for world in menu.world_list.get_children():
			if world == null:
				continue

			if not world_name.is_empty():
				if world._o4d817cf2.to_lower().contains(world_name.to_lower())\
				and Modules.GameSettings.last_world_selected != world.host:
					Log.info("Pinned world \"%s\" (%s:%d)." % [world._o4d817cf2, world.host, world.port], "Agent")
					Modules.GameSettings.last_world_selected = world.host



				if world._o4d817cf2.to_lower().contains(world_name.to_lower()) and world.get_index() != 0:
					menu.world_list.move_child(world, 0)
			else:
				override_world_host(world)





	var world_ready: bool = world_name.is_empty()

	if not world_ready and menu != null and "world_list" in menu:
		for world in menu.world_list.get_children():
			if world != null and world._o4d817cf2.to_lower().contains(world_name.to_lower()):
				world_ready = true
				break



	if _o1900230e % 50 == 0 and menu != null and "error_popup" in menu:
		var worlds: String = ""

		for child in menu.world_list.get_children():
			if child != null:
				worlds += "\"%s\"%s:%d(avail=%s) " % [child._o4d817cf2, child.host, child.port, str(child.is_available())]

		Log.info("select_or_create state: select=%s create=%s world_ready=%s worlds=[%s] error=\"%s\"" % [
			str(menu.character_select_container.visible), 
			str(menu._o68a103ea.visible), 
			str(world_ready), 
			worlds.strip_edges(), 
			menu._o393c5c34.text if menu.error_popup.visible else ""
		], "Agent")

	var on_select: bool = (
		menu != null
		and "character_select_container" in menu
		and menu.character_select_container.visible
		and "character_select_list" in menu
	)

	if on_select and world_ready:
		if menu.character_select_list.get_child_count() > 0:
			play_character(menu, str(menu.character_select_list.get_child(0).username))
			return


		if not character_created and not _o47413311.is_empty():
			character_created = true

			Log.info("No characters on this account, creating \"" + _o47413311 + "\".", "Agent")

			menu.handle_character_select_create_pressed()

			if "platform_create_username_field" in menu:
				menu.platform_create_username_field.text = _o47413311

			menu.handle_login_pressed(true)

	get_tree().create_timer(_o0d3c3241).timeout.connect(_o9c05e09f, CONNECT_ONE_SHOT)



func _o6dbd8416(node: Node) -> bool:
	return (
		node != null
		and node.has_method("handle_login_pressed")
		and "username_field" in node
		and "password_field" in node
	)


func is_in_game() -> bool:
	var game: Node = get_tree().current_scene



	if game == null or not game is GameBase:
		return false

	return game.is_ready


func _o1922588d() -> Node:
	var game: Node = get_tree().current_scene

	if game == null or not game is GameBase:
		return null

	return game




func _oea067d32() -> void :
	var error: int = _o85475f8d.listen(_o2dce5295, _o9f78e6a4)

	if error != OK:
		Log.error("Could not bind JSON channel on " + _o9f78e6a4 + ":" + str(_o2dce5295) + " (error " + str(error) + ").", "Agent")
		return

	Log.info("JSON channel listening on " + str(_o9f78e6a4) + ":" + str(_o2dce5295), "Agent")


func _oef76c973() -> void :

	if _o85475f8d.is_connection_available():
		client = _o85475f8d.take_connection()
		line_buffer = ""
		Log.info("Control client connected.", "Agent")

	if client == null:
		return

	client.poll()

	if client.get_status() != StreamPeerTCP.STATUS_CONNECTED:
		client = null
		return


	var available: int = client.get_available_bytes()

	if available > 0:
		var chunk: Array = client.get_data(available)

		if chunk[0] == OK:
			line_buffer += (chunk[1] as PackedByteArray).get_string_from_utf8()

	_o3fd1b373()


func _o3fd1b373() -> void :
	while true:
		var newline_index: int = line_buffer.find("\n")

		if newline_index == -1:
			return

		var line: String = line_buffer.substr(0, newline_index).strip_edges()
		line_buffer = line_buffer.substr(newline_index + 1)

		if not line.is_empty():
			handle_line(line)



func handle_line(line: String) -> void :
	var json: JSON = JSON.new()
	var parse_error: int = json.parse(line)

	if parse_error != OK:
		send_response({"ok": false, "cmd": "", "error": "Invalid JSON: " + json.get_error_message()})
		return

	if not json.data is Dictionary:
		send_response({"ok": false, "cmd": "", "error": "Expected a JSON object."})
		return

	var request: Dictionary = json.data
	var cmd: String = str(request.get("cmd", ""))

	var response: Dictionary = _o4a24df70(cmd, request)


	if response.is_empty():
		return

	send_response(response)
	command_handled.emit(cmd, response)


func send_response(response: Dictionary) -> void :
	if client == null or client.get_status() != StreamPeerTCP.STATUS_CONNECTED:
		return

	client.put_data((JSON.stringify(response) + "\n").to_utf8_buffer())




func _o4a24df70(cmd: String, request: Dictionary) -> Dictionary:
	match cmd:

		"login":
			return _o984da16d(request)
		"move_to":
			return _obb24ef0b(request)
		"walk":
			return _o091a07a1(request)
		"interact":
			return _o3bb617a6(request)
		"attack":
			return _o4f8870dc(request)
		"open_interface":
			return _of1147c60(request)
		"say":
			return _oa2881cd3(request)
		"press_action":
			return _o033ffbc2(request)
		"respawn":
			return _o4d38b004()
		"cast":
			return _o698fcbef(request)
		"get_chat":
			return _od88610e7(request)
		"craft":
			return _obf57d962(request)
		"interact_tile":
			return _oa155a4ef(request)
		"get_leaderboards":
			return _od2bb7881(request)


		"get_player":
			return _ob871ebc4()
		"get_entities_near":
			return _oc4e23e1d(request)
		"get_entity":
			return _od3ddedce(request)
		"get_appearance":
			return _o339a2a9b(request)
		"get_inventory":
			return _o0178821b()
		"get_interface":
			return _o96808bb4(request)

		"get_collection_log":
			return _o2de9f5bc()

		"examine":
			return _o3fd8d19f(request)
		"get_interfaces":
			return _ob35c0a45()
		"get_all_entities":
			return _o1c940702(request)
		"get_settings":
			return _oad03eb84()
		"set_setting":
			return _oe833a7b3(request)
		"set_locale":
			return _o68d7dd7f(request)
		"get_state":
			return _o72efd6ba()
		"get_focus_owner":
			return _o3b97866f()
		"get_action_buttons":
			return _ocbe53181()
		"vehicle":
			return _o077d1d10(request)
		"lesson":
			return _o1c94a5f4(request)
		"get_profile":
			return _o706c294a(request)
		"pet_arrange":
			return _o77b3a9d6(request)
		"get_target":
			return _o1c7cc80c()
		"get_showcase":
			return _oaa1d58ec()
		"get_collision":
			return _o83fd3163(request)
		"get_regions":
			return _o6f55cf96()
		"walk_check":
			return _oc4d49cea(request)


		"screenshot":
			return _o495f1744(request)
		"record":
			return _o54b55905(request)
		"hud":
			return _o04e72429(request)
		"tile_point":
			return _o40ec19ad(request)
		"pick_audit":
			return _o581ff6dd(request)
		"pick_overlay":
			return _o16c25792(request)
		"reach_sweep":
			return _oe99a9fd4(request)
		"stage_npc":
			return _od5a1c062(request)
		"ui_texts":
			return _o49f9c5f9(request)
		"option_menu":
			return _o3e21e5f5(request)
		"request_prompt":
			return _o9e6964e8(request)
		"duel":
			return _of7e76942(request)
		"colosseum":
			return _o69035656(request)
		"inventory_ui":
			return _oa8e490cf(request)
		"loot":
			return _oe06162ca(request)
		"hover":
			return _oca74d5d2(request)
		"exchange":
			return _o9bc2687d(request)
		"enchanter":
			return _o5c81ce5a(request)
		"pad":
			return _o4b9bedc5(request)


		"click":
			return _o1d713af8(request)
		"drag":
			return _of001d3d2(request)
		"touch":
			return _obe581ea7(request)
		"touch_drag":
			return _o029e4c3a(request)
		"key":
			return _o417fd3df(request)
		"type_text":
			return _o9d58f36e(request)
		"wheel":
			return _o38d1712f(request)
		"app_notification":
			return _oc0cd0ba3(request)
		"node_info":
			return _oc5a418d1(request)
		"find_nodes":
			return _o5e69da81(request)
		"window_size":
			return _o6a47f168(request)

		"emulate":
			return _ob8bd976d(request)
		"open_panel":
			return _o1a978f55(request)
		"set_flag":
			return _o009ed3df(request)
		"keyboard":
			return _o1ba4d5fd(request)

		"quit":
			get_tree().quit.call_deferred()
			return ok(cmd, {"quitting": true})

		"enchant_probe":
			return _o8de17464(request)


		"ping":
			return ok(cmd, {"in_game": is_in_game()})

		_:
			return fail(cmd, "Unknown command: " + cmd)


func ok(cmd: String, result: Dictionary = {}) -> Dictionary:
	return {"ok": true, "cmd": cmd, "result": result}


func fail(cmd: String, error: String) -> Dictionary:
	return {"ok": false, "cmd": cmd, "error": error}


func _od4a92528(out_error: Array) -> Node:
	var game: Node = _o1922588d()

	if game == null or not game.is_ready:
		out_error.append("Not in game yet (no ready Game scene).")
		return null

	return game





func _o984da16d(request: Dictionary) -> Dictionary:
	if is_in_game():
		return ok("login", {"already_in_game": true})

	if "host" in request:
		game_host = str(request["host"])
	if "port" in request:
		game_port = int(request["port"])
	if "user" in request:
		account_username = str(request["user"])
	if "pass" in request:
		account_password = str(request["pass"])

	if account_username.is_empty():
		return fail("login", "No username supplied (set --agent-user / AGENT_USER or pass \"user\").")


	_o4beda459 = false
	attempt_auto_login()

	return ok("login", {"started": true, "host": game_host, "port": game_port, "user": account_username})








func _obb24ef0b(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("move_to", error[0])

	if not ("x" in request and "y" in request):
		return fail("move_to", "move_to requires integer \"x\" and \"y\".")

	var destination_grid: Vector2i = Vector2i(int(request["x"]), int(request["y"]))
	var player: Node = game.player

	if game.map._o79947f6d(destination_grid):
		return fail("move_to", "Destination is out of bounds.")



	if player.movement_mode == Modules.MovementMode.Free:
		player.set_grid_position(destination_grid)
		return ok("move_to", {"mode": "free_snap", "grid": vector2i_to_dict(destination_grid)})

	var path: Array[Vector2i] = game.map._o787554f5(player.grid_position, destination_grid)

	if path.size() <= 1:
		return fail("move_to", "No path to destination (unreachable or same tile).")

	player._o2dfba0f7 = false
	player.move(path, Vector2.ZERO, Enums.MovementOrigin.Click)

	return ok("move_to", {"mode": "path", "path_length": path.size(), "grid": vector2i_to_dict(destination_grid)})






func _o091a07a1(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("walk", error[0])

	var vector: Vector2 = Vector2.ZERO


	if "dx" in request or "dy" in request:
		vector = Vector2(float(request.get("dx", 0.0)), float(request.get("dy", 0.0))).clampf(-1.0, 1.0)
	else:
		var direction: String = str(request.get("dir", "")).to_lower()
		vector = _o5b87f765(direction)


		if direction != "stop" and vector == Vector2.ZERO:
			return fail("walk", "Unknown direction \"" + direction + "\".")

	_o3579513c("left", - vector.x)
	_o3579513c("right", vector.x)
	_o3579513c("up", - vector.y)
	_o3579513c("down", vector.y)

	return ok("walk", {"vector": vector2_to_dict(vector), "focused": game.focused})





func _o3579513c(action: String, strength: float) -> void :

	if strength <= 0.0:
		Input.action_release(action)

		return

	Input.action_press(action, strength)






func _o3bb617a6(request: Dictionary) -> Dictionary:
	return _o7e5baf11("interact", request)






func _o4f8870dc(request: Dictionary) -> Dictionary:
	return _o7e5baf11("attack", request)



func _o7e5baf11(cmd: String, request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail(cmd, error[0])

	var instance: String = str(request.get("instance", ""))

	if instance.is_empty():
		return fail(cmd, cmd + " requires an entity \"instance\".")

	var entity: Node = game.entities.find(instance)

	if entity == null:
		return fail(cmd, "No entity with instance \"" + instance + "\".")




	game.interaction.handle_entity_interaction(entity, entity.position)

	return ok(cmd, {"instance": instance, "is_mob": entity.is_mob(), "is_npc": entity.is_npc()})






func _of1147c60(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("open_interface", error[0])

	var key: String = str(request.get("key", ""))

	if key.is_empty():
		return fail("open_interface", "open_interface requires an interface \"key\".")

	var gui: Node = game.interface

	if not gui._o1083f69a(key):
		return fail("open_interface", "Unknown interface key \"" + key + "\".")

	var was_open: bool = gui.is_open(key)


	var desire: String = str(request.get("state", "toggle"))

	if (desire == "open" and was_open) or (desire == "close" and not was_open):
		return ok("open_interface", {"key": key, "open": was_open, "changed": false})

	gui.toggle(key)

	return ok("open_interface", {"key": key, "open": gui.is_open(key), "changed": true})






func _oa2881cd3(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("say", error[0])

	var text: String = str(request.get("text", ""))

	if text.is_empty():
		return fail("say", "say requires \"text\".")

	var channel: String = str(request.get("channel", "game")).to_lower()
	var chat_type: int = _o56110d14(channel)

	if chat_type == Modules.ChatType.PrivateMessage:
		var recipient: String = str(request.get("target", ""))

		if recipient.is_empty():
			return fail("say", "Private message requires \"target\".")

		Network.send(Packets.Chat, chat_type, {"data_string": text, "target_string": recipient.to_lower()})
	else:
		Network.send(Packets.Chat, chat_type, {"data_string": text})

	return ok("say", {"channel": channel, "text": text})





func _o033ffbc2(request: Dictionary) -> Dictionary:
	var action: String = str(request.get("action", ""))

	if action.is_empty() or not InputMap.has_action(action):
		return fail("press_action", "Unknown action: " + action)

	var event: InputEventAction = InputEventAction.new()
	event.action = action
	event.pressed = not bool(request.get("released", false))
	event.strength = 1.0 if event.pressed else 0.0

	Input.parse_input_event(event)

	return ok("press_action", {"action": action, "pressed": event.pressed})




func _o3b97866f() -> Dictionary:
	var owner_control: Control = get_viewport().gui_get_focus_owner()

	return ok("get_focus_owner", {
		"path": str(owner_control.get_path()) if owner_control else "", 
		"name": str(owner_control.name) if owner_control else "", 
		"class": owner_control.get_class() if owner_control else "", 
		"session": UIManager.focus_session_key
	})



func _ocbe53181() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_action_buttons", error[0])

	var buttons: ActionButtons = game.interface.action_buttons
	var target: Node = game.interaction.resolve_interact_target()
	var button: TouchScreenButton = buttons.interact_touch
	var transform: Transform2D = button.get_global_transform_with_canvas()
	var size: Vector2 = button.texture_normal.get_size() * transform.get_scale() if button.texture_normal else Vector2.ZERO
	var zones: Array = []


	for zone in game.interaction.zones.values():
		if is_instance_valid(zone):
			zones.append({"type": zone.get_meta("zone_type"), "x": zone.get_meta("zone_x"), "y": zone.get_meta("zone_y")})

	return ok("get_action_buttons", {
		"face": ["interact", "fishing", "attack"][buttons._o876ad94c], 
		"target": "" if target == null else str(target.get("instance") if target is Entity else target.name), 
		"target_key": str(target.get("key")) if target is Entity else "", 
		"fishing_available": buttons.fishing_available, 
		"fishing_engaged": buttons.fishing_engaged, 
		"aiming": game.fishing_cast.aiming, 
		"aboard": StateHub.vehicle.boarded, 
		"driver": StateHub.vehicle._o77d30a25(Modules.INSTANCE), 
		"touch_visible": button.is_visible_in_tree(), 
		"center": vector2_to_dict(transform.origin + size / 2.0), 
		"texture": ["interact", "fishing", "attack"][[buttons._oc5ed600e, buttons._o0a8f62ce, buttons._odf25ec44].find(button.texture_normal)], 
		"path": str(button.get_path()), 
		"zones": zones
	})



func _o1c94a5f4(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("lesson", error[0])

	var runner: LessonRunner = game.interface.lesson_runner

	if request.has("replay"):
		runner.replay(request.replay)

	var target: String = runner._o28975742()

	return ok("lesson", {
		"lesson": runner.lesson_id, 
		"step": runner.step_index, 
		"target": target, 
		"resolved": LessonTargets.resolve(target), 
		"caption": runner._of082bf42, 
		"caption_visible": runner.caption.visible
	})



func _o077d1d10(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("vehicle", error[0])

	var op: String = str(request.get("op", ""))

	match op:
		"select":
			game._o1c47b148(str(request.get("tier", "small_boat")))
		"deploy":
			Network.send(Packets.Vehicle, Opcodes.Vehicle.Deploy)
		"dock":
			Network.send(Packets.Vehicle, Opcodes.Vehicle.Dock)
		_:
			return fail("vehicle", "op must be select, deploy or dock.")

	return ok("vehicle", {"op": op})


func _ob871ebc4() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_player", error[0])

	return ok("get_player", _o53bcc19c(game.player))



func _oc4e23e1d(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_entities_near", error[0])

	var radius: int = int(request.get("radius", _obaca920e))
	var nearby: Array = game.entities._odf409941(game.player.grid_position, radius)

	var serialized: Array = []

	for entity in nearby:

		if entity.instance == Modules.INSTANCE:
			continue

		serialized.append(_oa7dab576(entity))

	return ok("get_entities_near", {"radius": radius, "count": serialized.size(), "entities": serialized})


func _od3ddedce(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_entity", error[0])

	var instance: String = str(request.get("instance", ""))

	if instance.is_empty():
		return fail("get_entity", "get_entity requires an entity \"instance\".")

	var entity: Node = game.entities.find(instance)

	if entity == null:
		return fail("get_entity", "No entity with instance \"" + instance + "\".")

	return ok("get_entity", _oa7dab576(entity))



func _o339a2a9b(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_appearance", error[0])

	var instance: String = str(request.get("instance", Modules.INSTANCE))
	var entity: Node = game.entities.find(instance)


	if entity == null or not entity.is_player():
		return fail("get_appearance", "No player with instance \"" + instance + "\".")

	var slots: Array = []

	for type in entity.animation.equipments:
		var equipment: Equipment = entity.animation.equipments[type] as Equipment


		if equipment.is_empty():
			continue

		slots.append({
			"type": Modules.Equipment.keys()[type], 
			"key": equipment.key, 
			"e_visible": equipment.e_visible, 
			"sprite_visible": equipment.sprite.visible if equipment.sprite else false
		})

	return ok("get_appearance", {
		"instance": instance, 
		"display_name": entity.display_name, 
		"pvp": entity.animation.pvp, 
		"in_duel": Modules._oa9bec664, 
		"fight_opponent_instance": game.interface.duel.fight_opponent_instance, 
		"base_texture": entity.animation.base_sprite.texture.resource_path if entity.animation.base_sprite.texture else "", 
		"slots": slots
	})





func _o0178821b() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_inventory", error[0])

	var inventory: Node = game.interface.inventory
	var slots: Array = []

	for slot in inventory.grid.get_children():

		if slot.is_empty():
			continue

		slots.append({
			"index": slot.index, 
			"key": slot.key, 
			"count": slot.count, 
			"noted": slot.noted, 
			"locked": slot.locked
		})

	return ok("get_inventory", {"size": Modules._o9e538697.INVENTORY_SIZE, "filled": slots.size(), "slots": slots})




func _o96808bb4(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_interface", error[0])

	var key: String = str(request.get("key", ""))

	if key.is_empty():
		return fail("get_interface", "get_interface requires an interface \"key\".")

	var gui: Node = game.interface

	if not gui._o1083f69a(key):
		return fail("get_interface", "Unknown interface key \"" + key + "\".")

	return ok("get_interface", {"key": key, "open": gui.is_open(key)})




func _o2de9f5bc() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_collection_log", error[0])

	var panel: CollectionLog = game.interface.collection_log

	return ok("get_collection_log", {
		"counter": panel.counter.text, 
		"progress": panel.progress, 
		"statistics": panel.statistics, 
		"rarity": panel.rarity
	})





func _od2bb7881(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_leaderboards", error[0])

	var panel: Leaderboards = game.interface.collection_log._o728077cd

	if request.has("category"):
		panel.select_category(str(request.category))


	if request.has("board"):
		for child in panel.board_list.get_children():
			var board_row: BoardRow = child as BoardRow

			if board_row != null and board_row.key == str(request.board):
				board_row.pressed.emit()

	if request.has("filter"):
		panel._o1fa10dab.text = str(request.filter)
		panel.apply_board_filter()


	if request.has("page"):
		var arrow: TextureButton = panel._o5e8e4f0b if str(request.page) == "next" else panel._o1206860b

		if not arrow.disabled:
			arrow.pressed.emit()

	if request.has("lookup"):
		panel._o0dc7600c.text = str(request.lookup)
		panel.handle_find_pressed()


	if request.has("open_placing"):
		var placing: RankRow = panel._o7e45072e(str(request.open_placing))

		if placing != null:
			placing.pressed.emit()

	if bool(request.get("view_profile", false)):
		panel._o7926267e.pressed.emit()

	var boards: Array = []

	for child in panel.board_list.get_children():
		var row: BoardRow = child as BoardRow

		if row != null and row.visible:
			boards.append(row.key)

	var placings: Array = []

	for child in panel._oee5c2a98.get_children():
		var row: RankRow = child as RankRow


		if row != null and not row.is_queued_for_deletion():
			placings.append({
				"rank": row.rank, 
				"name": row.name_label.text, 
				"value": row.value_label.text, 
				"medal": row.medal.visible, 
				"crown": row.crown.visible, 
				"kind": "plate" if row.mouse_filter == Control.MOUSE_FILTER_IGNORE else "button", 
				"fills": row.size_flags_vertical == Control.SIZE_EXPAND_FILL
			})

	var standings: Array = []

	for child in panel._oab3e0018.get_children():
		var standing: PlayerStatRow = child as PlayerStatRow

		if standing != null and not standing.is_queued_for_deletion():
			standings.append({
				"name": standing.name_label.text, 
				"rank": standing.rank_label.text, 
				"kind": "plate" if standing.mouse_filter == Control.MOUSE_FILTER_IGNORE else "button", 
				"fills": standing.size_flags_vertical == Control.SIZE_EXPAND_FILL
			})

	return ok("get_leaderboards", {
		"board_empty_visible": panel._od39071a0.visible, 
		"board_scroll_visible": panel._o2263a14a.visible, 
		"results_scroll_visible": panel._o7c75b021.visible, 
		"results_empty_text": panel.result_empty.text, 
		"player": {
			"view_visible": panel._oe9433921.visible, 
			"identity_visible": panel._o9324fa32.visible, 
			"name": panel._o5faf3713.text, 
			"account": panel._o5c38380f.text, 
			"profile_visible": panel._o7926267e.visible, 
			"tab": panel.player_tab, 
			"standings": standings.slice(0, 5), 
			"standing_count": standings.size(), 
			"empty_visible": panel.player_empty.visible, 
			"empty_text": panel.player_empty.text, 
			"table_visible": panel._o58d4dd74.visible, 
			"columns": [panel._o542691d2.text, panel._o71878851.text if panel._o71878851.visible else "", 
				panel._od73ebfc6.text], 
			"loading_visible": panel._o3af8b06c.visible
		}, 
		"category": panel.category, 
		"board": panel.board_key, 
		"board_title": panel.board_title.text, 
		"standing": panel.standing.text, 
		"account": panel._oc58ddb5f(), 
		"account_options": panel._o7cc7378c.item_count, 
		"board_count": boards.size(), 
		"boards_sample": boards.slice(0, 6), 
		"placings": placings.slice(0, 5), 
		"placing_count": placings.size(), 
		"page": panel._ofe62277c.text, 
		"previous_disabled": panel._o1206860b.disabled, 
		"next_disabled": panel._o5e8e4f0b.disabled, 
		"empty_visible": panel.result_empty.visible, 
		"loading_visible": panel.result_loading.visible
	})


func _o4d38b004() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("respawn", error[0])

	if not game.player.dead:
		return ok("respawn", {"already_alive": true})

	Network.send(Packets.Respawn)

	return ok("respawn", {})




func _o698fcbef(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("cast", error[0])

	var key: String = str(request.get("key", ""))

	if key.is_empty():
		return fail("cast", "cast requires \"key\".")


	if bool(request.get("toggle", false)):
		Network.send(Packets.Ability, Opcodes.Ability.Toggle, {"key_string" = key})

		return ok("cast", {"key": key, "toggle": true})


	game.player.movement_controller.send_position_immediately(true)

	var target: Vector2 = Vector2(float(request.get("x", 0.0)), float(request.get("y", 0.0)))

	Network.send(Packets.Ability, Opcodes.Ability.Use, {
		"key_string" = key, 
		"target_x_double" = target.x, 
		"target_y_double" = target.y
	})

	return ok("cast", {"key": key, "target": vector2_to_dict(target)})



func _oa155a4ef(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("interact_tile", error[0])

	if not request.has("x") or not request.has("y"):
		return fail("interact_tile", "interact_tile requires integer \"x\" and \"y\".")

	Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
		"instance_string": "", 
		"x_short": int(request.x), 
		"y_short": int(request.y)
	})

	return ok("interact_tile", {"x": int(request.x), "y": int(request.y)})



func _obf57d962(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("craft", error[0])

	var key: String = str(request.get("key", ""))

	if key.is_empty():
		return fail("craft", "craft requires a recipe \"key\".")

	Network.send(Packets.Crafting, Opcodes.Crafting.Select, {
		"key_string" = key
	})

	Network.send(Packets.Crafting, Opcodes.Crafting.Craft, {
		"key_string" = key, 
		"count_short" = int(request.get("count", 1))
	})

	return ok("craft", {"key": key, "count": int(request.get("count", 1))})



func _od88610e7(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_chat", error[0])

	var count: int = int(request.get("count", 20))
	var lines: Array = []
	var chat_lines: Node = game.interface.chatbox.chat_log



	for child in chat_lines.get_children():
		if "base_message" in child and "original_source" in child:
			lines.append({"source": child.original_source, "message": child.base_message})

	if lines.size() > count:
		lines = lines.slice(lines.size() - count)

	return ok("get_chat", {"lines": lines})



func _o3fd8d19f(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("examine", error[0])

	var instance: String = str(request.get("instance", ""))

	if instance.is_empty():
		return fail("examine", "examine requires an entity \"instance\".")

	Network.send(Packets.Interact, Opcodes.Interact.OptionMenu, {
		"instance_string": instance, 
		"menuAction_string": "Examine"
	})

	return ok("examine", {"instance": instance})



func _ob35c0a45() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_interfaces", error[0])

	var gui: Node = game.interface
	var interfaces: Array = []

	for key in gui.interfaces:
		interfaces.append({"key": key, "open": gui.is_open(key)})

	return ok("get_interfaces", {"count": interfaces.size(), "interfaces": interfaces})




func _o1c940702(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_all_entities", error[0])

	var include_self: bool = bool(request.get("include_self", false))
	var serialized: Array = []
	var counts: Dictionary = {"mob": 0, "player": 0, "npc": 0, "item": 0, "other": 0}

	for entity in game.entities.entities.values():
		if not include_self and entity.instance == Modules.INSTANCE:
			continue

		serialized.append(_oa7dab576(entity))

		if entity.is_mob():
			counts["mob"] += 1
		elif entity.is_player():
			counts["player"] += 1
		elif entity.is_npc():
			counts["npc"] += 1
		elif entity.is_item():
			counts["item"] += 1
		else:
			counts["other"] += 1

	return ok("get_all_entities", {"count": serialized.size(), "counts": counts, "entities": serialized})


func _oad03eb84() -> Dictionary:
	var settings: Dictionary = {}

	for key in Modules.GameSettings.keys():
		settings[key] = Modules.GameSettings[key]

	return ok("get_settings", {"count": settings.size(), "settings": settings})



func _o72efd6ba() -> Dictionary:
	return ok("get_state", {
		"display_name": Modules.DISPLAY_NAME, 
		"username": Modules.USERNAME, 
		"server_id": Modules._o883cb6b7, 
		"social": {
			"friend_count": StateHub.social.friends.size(), 
			"friends_sample": StateHub.social.friends.values().slice(0, 3), 
		}, 
		"guild": {
			"in_guild": StateHub.guild.in_guild, 
			"owner": StateHub.guild.owner, 
			"member_count": StateHub.guild.members.size(), 
			"members": StateHub.guild.members.values(), 
		}, 
		"party": {
			"in_party": StateHub.party.in_party, 
			"id": StateHub.party.id, 
			"leader_id": StateHub.party.leader_id, 
			"experience_share": StateHub.party.experience_share, 
			"loot_mode": StateHub.party.loot_mode, 
			"members": StateHub.party._o8504f753(), 
		}, 
		"store": {
			"currency": StateHub.store.currency, 
			"item_count": StateHub.store.items.size(), 
			"items_sample": StateHub.store.items.slice(0, 3), 
		}, 
	})




func _oe833a7b3(request: Dictionary) -> Dictionary:
	var key: String = str(request.get("key", ""))

	if key.is_empty():
		return fail("set_setting", "set_setting requires a setting \"key\".")

	if not Modules.GameSettings.has(key):
		return fail("set_setting", "Unknown setting \"" + key + "\".")

	if not "value" in request:
		return fail("set_setting", "set_setting requires a \"value\".")

	var old_value: Variant = Modules.GameSettings[key]
	var new_value: Variant = _o7a565b7e(request["value"], old_value)

	Modules.GameSettings[key] = new_value
	Storage.save(Modules.GameSettings, true)

	return ok("set_setting", {"key": key, "old": old_value, "new": new_value})




func _o68d7dd7f(request: Dictionary) -> Dictionary:
	var locale: String = str(request.get("locale", ""))


	if not Modules._ofe7274b5.has(Modules._o9d367a98(locale)):
		return fail("set_locale", "Unknown locale \"" + locale + "\".")

	var old_locale: String = Modules.GameSettings.locale

	Modules._o702d64c5(locale)

	return ok("set_locale", {"old": old_locale, "new": Modules.GameSettings.locale, 
		"font_size": Modules._o5d4807f9.default_font_size})


func _o7a565b7e(value: Variant, reference: Variant) -> Variant:
	match typeof(reference):
		TYPE_BOOL:
			return bool(value)
		TYPE_INT:
			return int(value)
		TYPE_FLOAT:
			return float(value)
		TYPE_STRING:
			return str(value)

	return value









func _o706c294a(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_profile", error[0])

	var gui: Node = game.interface
	var profile: Node = gui.profile


	if bool(request.get("close", false)):
		gui.hide_interface("profile")

	if bool(request.get("open", false)) and not profile.visible:
		gui.toggle("profile")

	if request.has("page"):
		profile.select_page(int(request.page))


	if request.has("opening_page"):
		profile.customise_page.commit({"page": int(request.opening_page)})

	if request.has("view"):
		gui.view_profile(str(request.view), str(request.get("summoner", "")))


	match str(request.get("picker", "")):
		"icons":
			profile.customise_page.icons_requested.emit()
		"featured":
			profile.customise_page.featured_requested.emit()
		"board":
			profile.customise_page.board_requested.emit()

	_o3c55947b(profile, request)


	if bool(request.get("save", false)):
		for picker in [profile.board_picker, profile.badge_picker]:

			if picker.visible:
				picker.buttons.accepted.emit()


	if bool(request.get("overlay_click", false)):
		var click: InputEventMouseButton = InputEventMouseButton.new()

		click.button_index = MOUSE_BUTTON_LEFT
		click.pressed = true

		gui._o934694ba(click)

	return ok("get_profile", _oabdb4982(gui, profile, game.player))




func _o3c55947b(profile: Node, request: Dictionary) -> void :
	var board_picker: Node = profile.board_picker
	var badge_picker: Node = profile.badge_picker


	if board_picker.visible:
		if request.has("carry"):
			board_picker._o44f95765(int(request.carry))

		if request.has("drop"):
			board_picker._o1c4823ed(int(request.drop[0]), int(request.drop[1]))

		return


	if not badge_picker.visible:
		return


	if request.has("carry"):
		var slot: Node = _o53176a81(badge_picker, request.carry)

		if slot != null:
			badge_picker._o12dd4e58(slot)

	if request.has("drop"):
		var source: Node = _o53176a81(badge_picker, request.drop.get("source", {}))
		var target: Node = _o53176a81(badge_picker, {"order": int(request.drop.get("target", 0))})

		if source != null and target != null:
			badge_picker._od2a54b3d(source, target)

	if request.has("drag_off"):
		var dragged: Node = _o53176a81(badge_picker, {"order": int(request.drag_off)})

		if dragged != null:
			badge_picker._o05046598(false, dragged)


func _o53176a81(picker: Node, spec: Variant) -> Node:

	if not spec is Dictionary:
		return null


	if spec.has("order"):
		var place: int = int(spec.order)

		return picker._o44aa75a4.get_child(place) if place >= 0 and place < picker._o44aa75a4.get_child_count() else null

	for slot in picker.grid.get_children():

		if slot.family == str(spec.get("family", "")):
			return slot

	return null






func _o77b3a9d6(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("pet_arrange", error[0])

	var profile: Node = game.interface.profile
	var popup: Node = profile.pets_page.formation_popup


	if bool(request.get("open", false)) and not popup.visible:
		if not profile.visible:
			game.interface.toggle("profile")

		profile.select_page(Enums.ProfilePage.Pets)
		profile.pets_page._o3bb83833()

	for id in request.get("click", []):
		popup._od7af33e6(int(id))


	if request.has("drop"):
		for slot in popup.arrange_slots.get_children():

			if slot._o5a2a3c79 == int(request.drop[0]):
				popup._o1546e696(slot, int(request.drop[1]))

	if request.has("random"):
		popup._o500af14a.button_pressed = bool(request.random)

	if bool(request.get("back", false)):
		profile._o18ba81da()

	var strip: Array = []

	for slot in popup.arrange_slots.get_children():
		strip.append({"id": slot._o5a2a3c79, "key": slot.key, "number": slot.number_label.text, "lead": slot._o02e95044.visible, "locked": slot.disabled})

	return ok("pet_arrange", {
		"open": popup.visible, "strip": strip, "picked": popup.picked, "random": popup.random, "help": popup._o838c9fd4.text, 
		"walkers": popup.preview.pet_keys, "zoom": popup.preview.zoom
	})






func _oabdb4982(gui: Node, profile: Node, player: Node) -> Dictionary:
	var tiles: Array = []
	var badges: Array = []
	var recent: Array = []
	var skills: Node = profile.equipment_page._o9f5a4324
	var shown_skills: int = 0
	var cover: Dictionary = gui.open_over_panels.get("profile", {})
	var summoner: Node = gui.interfaces.get(str(cover.get("summoner", "")))
	var plate_icons: Array = []
	var mini_card: Node = profile._o8531cbe7

	for tile in profile.overview_page.board.get_children():
		tiles.append({
			"shown": tile.visible, 
			"value": tile.get_node("Content/Lines/Value").text, 
			"caption": tile.get_node("Content/Lines/Caption").text, 
			"icon": vector2_to_dict(tile.get_node("Content/Icon").size), 
			"content": vector2_to_dict(tile.get_node("Content").size), 
			"tile": vector2_to_dict(tile.size)
		})

	for entry in profile.overview_page._oa6581f66:

		if entry.visible:
			recent.append({"name": entry.get_node("Lines/Name").text, "date": entry.get_node("Lines/Date").text})

	var sections: Array = profile.badges_page.get_sections()

	for index in sections.size():
		var section: Node = sections[index]
		var earned: int = 0
		var current: int = -1

		var slots: Array = section.get_slots()
		var rows: Array = []

		for tier in slots.size():

			if not slots[tier].lock_icon.visible:
				earned += 1


			if slots[tier].current:
				current = tier

		for row in section.track.get_children():
			rows.append(row.get_child_count())

		badges.append({
			"family": section.family, 
			"row": floori(float(index) / profile.badges_page._o8997363e.columns), 
			"column": index % profile.badges_page._o8997363e.columns, 
			"caption": section.name_label.text, 
			"readout": section._o1e611bbf.text, 
			"tiers": slots.size(), 
			"track_rows": rows, 
			"earned": earned, 
			"current": current, 
			"line": section.status_label.text if section.status_label.visible else "", 
			"progress": section.progress_label.text if section._o30748b0e.visible else "", 
			"current_progress": section._oc256059e.text if section._oe8b30ca4.visible else "", 
			"position": vector2_to_dict(section.position), 
			"size": vector2_to_dict(section.size)
		})

	for tile in skills.get_children():

		if tile.visible:
			shown_skills += 1

	for rect in player.entity_info.icons_row.get_children():

		if rect.visible and rect.texture != null:
			var path: String = rect.texture.resource_path


			plate_icons.append(path if not path.is_empty() else rect.texture.resource_name)

	return {
		"open": profile.visible, 
		"others": profile.displaying_others, 
		"page": profile._o9370fe2b, 
		"opening_page": profile._o1a8fe8bd(), 
		"page_row": profile.customise_page.page_dropdown.get_selected_id(), 
		"awaiting_own_values": profile.awaiting_own_values, 
		"own_values": profile.own_values, 
		"values": profile.view.get("values", {}), 
		"board": tiles, 
		"recent": {"visible": profile.overview_page.recent.visible, "entries": recent}, 
		"badges": {"intro": profile.badges_page.badge_intro_label.text, "sections": badges}, 
		"skills": {"visible": profile.equipment_page.skills.visible, "columns": skills.columns, "shown": shown_skills}, 
		"look": serialize_look(profile.frame, profile._oe811f60f, profile.header, profile.overview_page.banner), 
		"mini_look": serialize_look(mini_card, mini_card.container, mini_card.header, mini_card.banner), 
		"overlay": {
			"visible": gui.darken_overlay.visible, 
			"index": gui.darken_overlay.get_index(), 
			"z_index": gui.darken_overlay.z_index, 
			"card_index": profile.get_index(), 
			"card_z_index": profile.z_index, 
			"covers": str(cover.get("summoner", "")), 
			"summoner_index": summoner.get_index() if summoner != null else -1, 
			"summoner_z_index": summoner.z_index if summoner != null else 0, 
			"inventory_docked": gui.inventory.visible and gui.inventory.active_context == profile
		}, 
		"pickers": serialize_profile_pickers(profile), 
		"nameplate": {"icons": plate_icons, "name_icons": player.name_icons}
	}



func serialize_look(frame: NinePatchRect, container: Control, header: PanelContainer, banner: PanelContainer) -> Dictionary:
	var header_style: StyleBox = header.get_theme_stylebox("panel")
	var banner_style: StyleBox = banner.get_theme_stylebox("panel")
	var banner_look: Dictionary = {"style": banner_style.get_class(), "size": vector2_to_dict(banner.size)}


	if banner_style is StyleBoxTexture:
		var art: StyleBoxTexture = banner_style as StyleBoxTexture

		banner_look["texture"] = art.texture.resource_path if art.texture != null else ""
		banner_look["region"] = [art.region_rect.position.x, art.region_rect.position.y, art.region_rect.size.x, art.region_rect.size.y]
		banner_look["slice"] = [art.texture_margin_left, art.texture_margin_top, art.texture_margin_right, art.texture_margin_bottom]

	banner_look["tint"] = serialize_tint(banner)

	return {
		"frame": {
			"texture": frame.texture.resource_path if frame.texture != null else "", 
			"slice": [frame.patch_margin_left, frame.patch_margin_top, frame.patch_margin_right, frame.patch_margin_bottom], 
			"inset": [container.offset_left, container.offset_top, - container.offset_right, - container.offset_bottom], 
			"tint": serialize_tint(frame)
		}, 
		"header": {
			"texture": (header_style as StyleBoxTexture).texture.resource_path if header_style is StyleBoxTexture else "", 
			"tint": serialize_tint(header)
		}, 
		"banner": banner_look
	}


func serialize_tint(node: CanvasItem) -> Dictionary:
	var tint: ShaderMaterial = node.material as ShaderMaterial


	if tint == null:
		return {}

	var parameters: Dictionary = {}

	for parameter in ["tint_colour", "grey_reference", "run_down", "run_colour", "run_rows", "color_left", "color_right", 
			"tint_primary", "strength", "material_hue", "material_hue_range"]:
		var value: Variant = tint.get_shader_parameter(parameter)


		if value != null:
			parameters[parameter] = var_to_str(value)

	return {"shader": tint.shader.resource_path, "parameters": parameters}



func serialize_profile_pickers(profile: Node) -> Dictionary:
	var board_picker: Node = profile.board_picker
	var badge_picker: Node = profile.badge_picker
	var rows: Array = []
	var order: Array = []

	for row in board_picker.list.get_children():
		rows.append(int(row.key))

	for slot in badge_picker._o44aa75a4.get_children():
		order.append(slot.family)

	return {
		"board": {
			"open": board_picker.visible, 
			"rows": rows, 
			"board": board_picker.board, 
			"carried": board_picker.carried, 
			"help": board_picker.help.label.text
		}, 
		"badge": {
			"open": badge_picker.visible, 
			"icons": badge_picker.for_icons, 
			"order": order, 
			"picks": badge_picker.picks, 
			"carried": badge_picker.carried_slot.family if badge_picker.carried_slot != null else "", 
			"hint": badge_picker._o0453a402.text
		}
	}




func _o6f55cf96() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_regions", error[0])

	var map: Map = game.map
	var view: Rect2i = map.view_region_rect

	return ok("get_regions", {
		"player": MapParser._o13d780bb(game.player.grid_position), 
		"pass": map.last_cache_pass_region, 
		"view": {"x": view.position.x, "y": view.position.y, "w": view.size.x, "h": view.size.y}, 
		"side_length": MapParser.side_length, 
		"loaded": map.regions_loaded.duplicate(), 
		"held": map._o0abb2599.keys(), 
		"pending": map._oedea1f9f.keys(), 
		"queued": map.queued_regions.keys()
	})









func _o83fd3163(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_collision", error[0])


	if not ("x1" in request and "y1" in request and "x2" in request and "y2" in request):
		return fail("get_collision", "get_collision requires integer \"x1\", \"y1\", \"x2\" and \"y2\".")

	var map: Map = game.map
	var start: Vector2i = Vector2i(int(request.x1), int(request.y1))
	var end: Vector2i = Vector2i(int(request.x2), int(request.y2))


	if end.x < start.x or end.y < start.y or map._o79947f6d(start) or map._o79947f6d(end)\
	or (end.x - start.x + 1) * (end.y - start.y + 1) > _o9e69b6e5:
		return fail("get_collision", "The rectangle is inverted, off the map or over %d tiles." % _o9e69b6e5)

	var region_ids: Array = _o8dbf93d9(start, end)
	var held: Dictionary = _od59b2e7d(region_ids, map.cache_data.regions.dynamic)
	var own: Dictionary = _od59b2e7d(region_ids, map.cache_data.regions.static )
	var rows: Array = []

	for y in range(start.y, end.y + 1):
		rows.append(_o2a1ad988(map, y, start.x, end.x, held, own))

	var regions: Array = []

	for region_id in region_ids:
		regions.append({
			"id": region_id, "loaded": map.regions_loaded.has(region_id), "pending": map._oedea1f9f.has(region_id), 
			"collided": map._o19d7b1c2.has(region_id), "held_dynamic": map.cache_data.regions.dynamic.get(region_id, []).size(), 
			"reloaded": map.reloaded_regions.has(region_id), "deferred": map.deferred_region_updates.get(region_id, []).size()
		})

	return ok("get_collision", {
		"rect": [start.x, start.y, end.x, end.y], 
		"player": vector2i_to_dict(game.player.grid_position), 
		"window": [map._oe0ccc9d8.position.x, map._oe0ccc9d8.position.y, map._oe0ccc9d8.size.x, map._oe0ccc9d8.size.y], 
		"streaming_idle": map._o8b5631f4(), 
		"division_size": MapParser.division_size, 
		"side_length": MapParser.side_length, 
		"regions": regions, 
		"rows": rows
	})










func _o2a1ad988(map: Map, y: int, from_x: int, to_x: int, held: Dictionary, own: Dictionary) -> Dictionary:
	var row: Dictionary = {"y": y, "solid": "", "astar": "", "physics": "", "body": "", "stamp": "", "held": "", "drawn": "", "ids": []}

	for x in range(from_x, to_x + 1):
		var cell: Vector2i = Vector2i(x, y)
		var centre: Vector2 = MapParser._od3833b97(cell)


		var ids: Array = map._obb70885b(held.get(cell, own.get(cell, {})).get("data"))

		row.solid += "1" if map.is_colliding(cell) else "0"
		row.physics += "1" if map._occb911b0(centre) else "0"
		row.body += "1" if is_body_blocked(map, centre) else "0"
		row.stamp += "1" if map.collision_layer.get_cell_source_id(cell) != -1 else "0"
		row.held += "1" if held.has(cell) else "0"
		row.drawn += "1" if _oec7f532e(map, cell, ids) else "0"
		row.ids.append("-" if ids.is_empty() else "+".join(PackedStringArray(ids.map( func(id: Variant) -> String: return str(int(id))))))


		if map._oe0ccc9d8.has_point(cell):
			row.astar += "1" if map.pathing_grid.is_point_solid(cell) else "0"
		else:
			row.astar += "-"

	return row






func _o8dbf93d9(start: Vector2i, end: Vector2i) -> Array:
	var region_ids: Array = []

	for y in range(start.y, end.y + 1):
		for x in range(start.x, end.x + 1):
			var region_id: int = MapParser._o13d780bb(Vector2i(x, y))


			if not region_ids.has(region_id):
				region_ids.append(region_id)

	return region_ids






func _od59b2e7d(region_ids: Array, store: Dictionary) -> Dictionary:
	var tiles: Dictionary = {}

	for region_id in region_ids:
		for tile in store.get(region_id, []):
			tiles[Vector2i(int(tile.x), int(tile.y))] = tile

	return tiles





func is_body_blocked(map: Map, point: Vector2) -> bool:
	map._o5b0bf586()
	map._o31d124db.transform = Transform2D(0.0, point)

	return not map.get_world_2d().direct_space_state.intersect_shape(map._o31d124db, 1).is_empty()






func _oec7f532e(map: Map, cell: Vector2i, ids: Array) -> bool:
	var layers: Array = map.get_children().filter( func(child: Node) -> bool: return child is TileMapLayer)

	for index in layers.size():
		var layer: TileMapLayer = layers[index]


		if index >= ids.size():
			if layer.get_cell_source_id(cell) != -1:
				return false

			continue

		var id: int = int(ids[index])


		if layer.get_cell_source_id(cell) != MapParser._o7e56d481(id) or layer.get_cell_atlas_coords(cell) != MapParser._o8ed0e4c2(id):
			return false

	return true





func _oc4d49cea(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("walk_check", error[0])


	if not ("x" in request and "y" in request):
		return fail("walk_check", "walk_check requires integer \"x\" and \"y\".")

	var map: Map = game.map
	var player: Node = game.player
	var target: Vector2i = Vector2i(int(request.x), int(request.y))


	if map._o79947f6d(target):
		return fail("walk_check", "The tile is off the map.")

	var centre: Vector2 = MapParser._od3833b97(target)
	var entries: Dictionary = {}


	var from: Transform2D = player.global_transform

	for direction in _oda418091:
		from.origin = MapParser._od3833b97(target + _oda418091[direction])


		if map._occb911b0(from.origin):
			entries[direction] = "blocked"
			continue

		entries[direction] = "refused" if player.test_move(from, centre - from.origin) else "open"

	var path: Array[Vector2i] = map._o787554f5(player.grid_position, target)

	return ok("walk_check", {
		"tile": vector2i_to_dict(target), 
		"player": vector2i_to_dict(player.grid_position), 
		"colliding": map.is_colliding(target), 
		"astar": map.pathing_grid.is_point_solid(target) if map._oe0ccc9d8.has_point(target) else null, 
		"physics": map._occb911b0(centre), 
		"body": is_body_blocked(map, centre), 
		"entries": entries, 
		"path": {"length": path.size(), "reaches": not path.is_empty() and path[path.size() - 1] == target}
	})




func _o495f1744(request: Dictionary) -> Dictionary:
	var path: String = str(request.get("path", ""))

	if path.is_empty():
		return fail("screenshot", "screenshot requires an absolute \"path\".")

	var image: Image = get_viewport().get_texture().get_image()

	if image == null:
		return fail("screenshot", "The viewport has no image to read.")

	var error: int = image.save_png(path)

	if error != OK:
		return fail("screenshot", "save_png failed with error " + str(error) + ".")

	return ok("screenshot", {"path": path, "width": image.get_width(), "height": image.get_height()})








func _o54b55905(request: Dictionary) -> Dictionary:
	var directory: String = str(request.get("dir", ""))

	if directory.is_empty():
		return fail("record", "record requires an absolute \"dir\".")


	if _o371218f9:
		return fail("record", "A buffered record is still running.")

	DirAccess.make_dir_recursive_absolute(directory)

	var frames: int = maxi(1, int(request.get("frames", 30)))


	if bool(request.get("buffered", false)):
		return _o555e205c(directory, frames, maxi(1, int(request.get("fps", _o3fa890ff))))

	_ob5ab510d(directory, frames, bool(request.get("images", false)))

	return ok("record", {"dir": directory, "frames": frames})




func _o04e72429(request: Dictionary) -> Dictionary:
	if not request.has("visible"):
		return fail("hud", "hud requires \"visible\" (true or false).")

	var visible: bool = bool(request.visible)


	if visible == hud_restore.is_empty():
		return ok("hud", {"visible": visible, "changed": false})


	if visible:
		restore_hud()

		return ok("hud", {"visible": true, "changed": true})

	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("hud", error[0])

	_o16924170(game.interface)

	return ok("hud", {"visible": false, "changed": true, "hidden": hud_restore})



func _o40ec19ad(request: Dictionary) -> Dictionary:
	var tile: Vector2 = Vector2(float(request.get("x", 0)), float(request.get("y", 0)))
	var world: Vector2 = (tile + Vector2(0.5, 0.5)) * MapParser.tile_size

	return ok("tile_point", vector2_to_dict(get_viewport().canvas_transform * world))





func _o581ff6dd(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("pick_audit", error[0])

	var targets: Array = []
	var instance: String = str(request.get("instance", ""))

	if instance.is_empty():
		targets = game.entities._odf409941(game.player.grid_position, int(request.get("radius", _obaca920e)))
	elif game.entities.find(instance) != null:
		targets = [game.entities.find(instance)]
	else:
		return fail("pick_audit", "No entity with instance \"" + instance + "\".")

	var audits: Array = []

	for target in targets:

		if target is Entity and (target as Entity).instance != Modules.INSTANCE:
			audits.append(_obe262cab(game, target as Entity))

	var player: Player = game.player as Player

	return ok("pick_audit", {
		"player": {
			"position": vector2_to_dict(player.position), 
			"tile": vector2i_to_dict(MapParser._o459270e2(Vector2i(player.position))), 
			"detector": rect2_to_dict(_of904b554(player)), 
			"walkup": describe_node(game.interaction.resolve_interact_target()), 
			"dialogue": get_dialogue_npc(game), 
			"target": describe_node(game.target) if "target" in game else ""
		}, 
		"count": audits.size(), 
		"entities": audits
	})


func get_dialogue_npc(game: Node) -> String:
	if game.interface.dialogue_choice.visible:
		return game.interface.dialogue_choice.current_npc_instance

	return game.interface.npc_dialogue.npc_instance if game.interface.npc_dialogue.visible else ""




func _o16c25792(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("pick_overlay", error[0])

	if bool(request.get("clear", false)):
		pick_overlay_audits.clear()

		if is_instance_valid(pick_overlay):
			pick_overlay.queue_free()

		pick_overlay = null

		return ok("pick_overlay", {"cleared": true})

	var audit: Dictionary = _o581ff6dd(request)

	if not audit.ok:
		return fail("pick_overlay", str(audit.get("error", "")))

	pick_overlay_audits.clear()

	for entry in audit.result.entities:
		pick_overlay_audits.append(entry)

	pick_overlay_audits.append({"detector": audit.result.player.detector})


	if not is_instance_valid(pick_overlay):
		pick_overlay = Node2D.new()
		pick_overlay.name = "Agent Pick Overlay"
		pick_overlay.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
		pick_overlay.z_as_relative = false
		pick_overlay.draw.connect(_oeb40229b)
		game.add_child(pick_overlay)

	pick_overlay.queue_redraw()

	return ok("pick_overlay", {"count": audit.result.count})


func _oeb40229b() -> void :
	for audit in pick_overlay_audits:
		if audit.has("detector"):
			pick_overlay.draw_rect(_o29842c79(audit.detector), Color(1, 0, 1), false, 1.0)
			continue

		pick_overlay.draw_rect(_o29842c79(audit.drawn), Color(0.3, 0.5, 1), false, 1.0)

		if audit.has("art"):
			pick_overlay.draw_rect(_o29842c79(audit.art), Color(1, 1, 1, 0.8), false, 1.0)

		for pick in audit.pick:
			pick_overlay.draw_rect(_o29842c79(pick.rect), Color(0, 1, 0, 0.3), true)

		for cell in audit.objects:
			pick_overlay.draw_rect(Rect2(Vector2(cell.x, cell.y) * MapParser.tile_size, Vector2.ONE * MapParser.tile_size), Color(1, 1, 0, 0.35), true)

		for cell in audit.blocked:
			pick_overlay.draw_rect(Rect2(Vector2(cell.x, cell.y) * MapParser.tile_size, Vector2.ONE * MapParser.tile_size).grow(-1), Color(1, 0.6, 0), false, 1.0)

		var footprint: Dictionary = audit.footprint

		var tile: float = MapParser.tile_size

		pick_overlay.draw_rect(Rect2(Vector2(footprint.x, footprint.y) * tile, Vector2(footprint.w, footprint.h) * tile), Color(1, 0.1, 0.1), false, 1.0)





func _obe262cab(game: Node, entity: Entity) -> Dictionary:
	var footprint: Rect2i = entity.get_footprint()
	var drawn: Rect2 = _od662ac58(entity)
	var picks: Array = []
	var blocked: Array = []
	var objects: Array = []

	for area in entity.find_children("*", "Area2D", true, false):

		if not (area as Area2D).input_pickable or not _o35deb562(area as Area2D, entity):
			continue

		for shape_node in area.find_children("*", "CollisionShape2D", false, false):
			var collision: CollisionShape2D = shape_node as CollisionShape2D

			if collision.shape != null and not collision.disabled:
				picks.append({"shape": collision.shape.get_class(), "rect": rect2_to_dict(collision.global_transform * collision.shape.get_rect())})

	if entity is NPC:
		for cell in (entity as NPC)._oc740b328:
			blocked.append(vector2i_to_dict(cell))


	if drawn.has_area():
		var first: Vector2i = MapParser._o459270e2(Vector2i(drawn.position.floor()))
		var last: Vector2i = MapParser._o459270e2(Vector2i(drawn.end.ceil()) - Vector2i.ONE)

		for x in range(first.x, last.x + 1):
			for y in range(first.y, last.y + 1):
				if game.map.get_object(Vector2i(x, y)) != null:
					objects.append(vector2i_to_dict(Vector2i(x, y)))

	var entry: Dictionary = {
		"instance": entity.instance, 
		"key": entity.key, 
		"type": int(entity.type), 
		"grid": vector2i_to_dict(entity.grid_position), 
		"footprint": {"x": footprint.position.x, "y": footprint.position.y, "w": footprint.size.x, "h": footprint.size.y}, 
		"drawn": rect2_to_dict(drawn), 
		"pick": picks, 
		"blocked": blocked, 
		"objects": objects, 
		"interactable": entity.is_interactable(), 
		"in_detector": game.player._o64f3c9d9.has(entity), 
		"in_reach": game.interaction._o6be6130c(entity, game.interaction._o4b85fbad(entity))
	}


	if entity is Character and (entity as Character).animation != null:
		var sprite: Sprite2D = (entity as Character).animation.base_sprite
		var bounds: Rect2 = (entity as Character).measure_artwork_bounds()

		if bounds.has_area():
			entry["art"] = rect2_to_dict(sprite.global_transform * Rect2(sprite.offset + bounds.position, bounds.size))

	return entry





func _od662ac58(entity: Entity) -> Rect2:
	if entity is Character and (entity as Character).animation != null:
		var base: Sprite2D = (entity as Character).animation.base_sprite

		return base.global_transform * base.get_rect()

	var drawn: Rect2 = Rect2()

	for node in entity.find_children("*", "Sprite2D", true, false):
		var sprite: Sprite2D = node as Sprite2D
		var skipped: bool = sprite.texture == null or not sprite.is_visible_in_tree() or ["Shadow", "Mask", "Outline"].any( func(word: String) -> bool: return word in String(sprite.name))


		if skipped or (entity.entity_info != null and entity.entity_info.is_ancestor_of(sprite)):
			continue

		var rect: Rect2 = sprite.global_transform * sprite.get_rect()

		drawn = rect if not drawn.has_area() else drawn.merge(rect)

	return drawn





func _o35deb562(area: Area2D, entity: Entity) -> bool:
	for connection in area.input_event.get_connections():
		if connection.callable.get_object() == entity:
			return true

	return false




func _of904b554(player: Player) -> Rect2:
	if player.interaction_detector == null:
		return Rect2()

	for node in player.interaction_detector.find_children("*", "CollisionShape2D", false, false):
		var collision: CollisionShape2D = node as CollisionShape2D

		return collision.global_transform * collision.shape.get_rect()

	return Rect2()







func _oe99a9fd4(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("reach_sweep", error[0])

	var holder: Node2D = Node2D.new()
	var results: Array = []

	holder.visible = false
	add_child(holder)

	for placement in request.get("placements", []):
		var key: String = str((placement as Dictionary).get("key", ""))
		var definition: Dictionary = Utils._o1538c7b6(key)

		if definition.is_empty():
			continue

		var npc: NPC = _oa9643e32(definition)

		holder.add_child(npc)

		npc._o97410544({
			"instance": "sweep-" + str(results.size()), 
			"key": key, 
			"x": float(placement.x) + 0.5, 
			"y": float(placement.y) + 0.5, 
			"movement_speed": 0, 
			"width": int(placement.get("width", 1)), 
			"height": int(placement.get("height", 1))
		})

		results.append(_o7554e956(game, npc, bool(request.get("collision", true))))

		npc.free()

	holder.free()

	return ok("reach_sweep", {"count": results.size(), "npcs": results})




func _od5a1c062(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("stage_npc", error[0])

	if request.get("clear", false):
		for npc in _o6959cd15:
			if is_instance_valid(npc):
				npc.queue_free()

		var count: int = _o6959cd15.size()

		_o6959cd15.clear()

		return ok("stage_npc", {"cleared": count})

	var key: String = str(request.get("key", ""))
	var definition: Dictionary = Utils._o1538c7b6(key)

	if definition.is_empty() or not ("x" in request and "y" in request):
		return fail("stage_npc", "stage_npc requires a known NPC \"key\", \"x\" and \"y\".")

	var npc: NPC = _oa9643e32(definition)

	game.entities.add_child(npc)
	npc._o97410544({
		"instance": "staged-" + str(_o6959cd15.size()), 
		"key": key, 
		"x": float(request.x) + 0.5, 
		"y": float(request.y) + 0.5, 
		"movement_speed": 0, 
		"width": int(request.get("width", 1)), 
		"height": int(request.get("height", 1))
	})
	_o6959cd15.append(npc)

	var sprite: Sprite2D = npc.animation.base_sprite
	var bounds: Rect2 = npc.measure_artwork_bounds()
	var footprint: Rect2i = npc.get_footprint()
	var tile: float = float(MapParser.tile_size)


	return ok("stage_npc", {
		"footprint": rect2_to_dict(Rect2(Vector2(footprint.position) * tile, Vector2(footprint.size) * tile)), 
		"drawn": rect2_to_dict(_od662ac58(npc)), 
		"art": rect2_to_dict(sprite.global_transform * Rect2(sprite.offset + bounds.position, bounds.size))
	})


func _oa9643e32(definition: Dictionary) -> NPC:
	var path: String = "res://scenes/entities/impl/" + str(definition.get("scene", "")) + ".tscn"

	if definition.has("scene") and ResourceLoader.exists(path):
		return (load(path) as PackedScene).instantiate() as NPC

	return (load("res://scenes/entities/rig_npc.tscn" if "appearance" in definition else "res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC


func _o7554e956(game: Node, npc: NPC, collision: bool) -> Dictionary:
	var footprint: Rect2i = npc.get_footprint()
	var now: Rect2 = Rect2(npc.position + npc.interaction_area.position + npc.interaction_shape.position, Vector2.ZERO)
	var box: RectangleShape2D = npc.interaction_shape.shape as RectangleShape2D

	if box != null:
		now = now.grow_individual(box.size.x / 2.0, box.size.y / 2.0, box.size.x / 2.0, box.size.y / 2.0)

	var capped: Rect2 = _o29e369a6(npc)
	var in_reach: int = 0
	var missed_now: Array = []
	var missed_capped: int = 0
	var offered: bool = true

	for x in range(footprint.position.x - InteractionHandler._of0c6ce16, footprint.end.x + InteractionHandler._of0c6ce16):
		for y in range(footprint.position.y - InteractionHandler._of0c6ce16, footprint.end.y + InteractionHandler._of0c6ce16):
			var tile: Vector2i = Vector2i(x, y)



			if footprint.has_point(tile) or (collision and game.map.is_colliding(tile)):
				continue

			if not _o92f9ab9f(footprint, tile):
				continue

			in_reach += 1

			var centre: Vector2 = (Vector2(tile) + Vector2(0.5, 0.5)) * MapParser.tile_size

			if not _oeda8a24f(centre, now, 0.0):
				missed_now.append(vector2i_to_dict(tile))

			if not _oeda8a24f(centre, capped, 0.0 if npc._off32b64d() else capped.size.x / 2.0):
				missed_capped += 1


			offered = offered and footprint.grow(InteractionHandler._of0c6ce16).has_point(tile)

	return {
		"key": npc.key, 
		"tile": vector2i_to_dict(npc.grid_position), 
		"size": vector2i_to_dict(footprint.size), 
		"interactable": npc.is_interactable(), 
		"in_reach": in_reach, 
		"missed_now": missed_now.size(), 
		"missed_capped": missed_capped, 
		"missed_tiles": missed_now.slice(0, 6), 
		"offered_by_reach": offered
	}



func _o92f9ab9f(footprint: Rect2i, tile: Vector2i) -> bool:
	if footprint.size == Vector2i.ONE:
		return Vector2(tile - footprint.position).length() < InteractionHandler._o01f20b22

	return footprint.grow(1).has_point(tile)



func _o29e369a6(npc: NPC) -> Rect2:
	var bounds: Rect2 = npc.measure_artwork_bounds()
	var origin: Vector2 = npc.animation.base_sprite.get_relative_transform_to_parent(npc).origin
	var art: Rect2 = Rect2(npc.position + origin + npc.animation.base_sprite.offset + bounds.position, bounds.size)

	if npc._off32b64d():
		return art.merge(Rect2(npc.position + npc._of57b9172().position, npc._of57b9172().size))

	var extent: Vector2 = bounds.size.min(Character._o12a3c39c)
	var minimum: float = Character._o5c6316c6 if Modules._o8fc0f70e else Character._oc7cc7d6a
	var radius: float = maxf(extent.x * 0.5, minimum * 0.5)
	var height: float = maxf(extent.y, radius * 2.0)

	return Rect2(art.get_center() - Vector2(radius, height / 2.0), Vector2(radius * 2.0, height))



func _oeda8a24f(centre: Vector2, shape: Rect2, radius: float) -> bool:
	var reach: float = Player._od6a284b0
	var half: float = Player._o8ccc0bf1 / 2.0 - reach


	var segment: Rect2 = shape.grow_individual( - radius, - radius, - radius, - radius) if radius > 0.0 else shape
	var dx: float = maxf(maxf(segment.position.x - centre.x, centre.x - segment.end.x), 0.0)
	var dy: float = maxf(maxf(segment.position.y - (centre.y + half), (centre.y - half) - segment.end.y), 0.0)

	return Vector2(dx, dy).length() < reach + radius




func describe_node(node: Variant) -> String:
	if not is_instance_valid(node):
		return ""

	if node is Entity:
		return (node as Entity).instance + " " + (node as Entity).key

	return str((node as Node).name)






func _ob5ab510d(directory: String, frames: int, images: bool) -> void :
	var times: Array = []
	var last: int = Time.get_ticks_usec()

	for index in frames:
		await RenderingServer.frame_post_draw

		var now: int = Time.get_ticks_usec()

		times.append({"frame_ms": (now - last) / 1000.0, "process_ms": Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0})
		last = now

		if images:
			get_viewport().get_texture().get_image().save_png(directory.path_join("frame_%03d.png" % index))

	write_record_times(directory, times)







func _o555e205c(directory: String, frames: int, fps: int) -> Dictionary:

	var size: Vector2i = get_viewport().get_texture().get_image().get_size()
	var bytes: int = _oc7e2a6eb(frames, size)


	if bytes > _o49cf8266:
		return fail("record", "%d frames at %dx%d need %d MB, over the %d MB limit." % [frames, size.x, size.y, bytes / 1048576, _o49cf8266 / 1048576])

	_o703249a1(directory, frames, fps)

	return {}






func _o703249a1(directory: String, frames: int, fps: int) -> void :
	var target_ms: float = 1000.0 / fps
	var times: Array = []
	var seconds: float = frames / float(fps) * _ocffcb3d8 + _of2023c22
	var watchdog: Callable = _oe47595b9.bind(frames, seconds)
	var timer: SceneTreeTimer = get_tree().create_timer(seconds)

	_o9cbeb6d7 += 1

	var take: int = _o9cbeb6d7

	_o371218f9 = true
	_ofe2d9b86.clear()
	_o59410dc5 = Engine.max_fps
	Engine.max_fps = fps
	timer.timeout.connect(watchdog)


	await RenderingServer.frame_post_draw

	var last: int = Time.get_ticks_usec()

	for index in frames:
		await RenderingServer.frame_post_draw


		if take != _o9cbeb6d7:
			return

		var now: int = Time.get_ticks_usec()

		times.append({"frame_ms": (now - last) / 1000.0, "process_ms": Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0})
		last = now

		_ofe2d9b86.append(get_viewport().get_texture().get_image())

	timer.timeout.disconnect(watchdog)
	Engine.max_fps = _o59410dc5

	var result: Dictionary = _oeeb0d864(times, target_ms)
	var failures: int = await _o9346844a(directory)

	result.merge({"dir": directory, "frames": frames, "fps": fps, "target_ms": target_ms})

	var response: Dictionary = ok("record", result)


	if failures < 0:
		response = fail("record", "The frames did not finish writing within %d s." % (_o0c7150e8 / 1000))
	else:
		write_record_times(directory, times)
		_o371218f9 = false


	if failures > 0:
		response = fail("record", "%d of %d frames could not be saved to %s." % [failures, frames, directory])

	send_response(response)
	command_handled.emit("record", response)






func _oe47595b9(frames: int, seconds: float) -> void :
	var response: Dictionary = fail("record", "TIMEOUT after %d s: %d of %d frames were drawn. Is the window visible?" % [seconds, _ofe2d9b86.size(), frames])

	_o9cbeb6d7 += 1
	Engine.max_fps = _o59410dc5
	_ofe2d9b86.clear()
	_o371218f9 = false

	Log.error(response.error, "Agent")
	send_response(response)
	command_handled.emit("record", response)





func _o9346844a(directory: String) -> int:
	var deadline: int = Time.get_ticks_msec() + _o0c7150e8

	_o63e6fd7f = directory
	_of4517c77 = 0

	var task: int = WorkerThreadPool.add_group_task(_o81f6c94b, _ofe2d9b86.size())

	while not WorkerThreadPool.is_group_task_completed(task):

		if Time.get_ticks_msec() > deadline:
			Log.error("TIMEOUT after %d s writing %d frames to %s." % [_o0c7150e8 / 1000, _ofe2d9b86.size(), directory], "Agent")

			return -1

		await get_tree().process_frame

	WorkerThreadPool.wait_for_group_task_completion(task)
	_ofe2d9b86.clear()

	return _of4517c77




func _o81f6c94b(index: int) -> void :
	var error: int = _ofe2d9b86[index].save_png(_o63e6fd7f.path_join("frame_%03d.png" % index))


	if error != OK:
		record_mutex.lock()
		_of4517c77 += 1
		record_mutex.unlock()





func write_record_times(directory: String, times: Array) -> void :
	var file: FileAccess = FileAccess.open(directory.path_join("times.json"), FileAccess.WRITE)

	file.store_string(JSON.stringify(times))
	file.close()






func _oeeb0d864(times: Array, target_ms: float) -> Dictionary:
	var longest: float = 0.0
	var slow: int = 0

	for time in times:
		longest = maxf(longest, time.frame_ms)


		if time.frame_ms > target_ms * _of31865ed:
			slow += 1

	return {"longest_ms": longest, "slow_frames": slow, "dropped": slow > 0}






func _oc7e2a6eb(frames: int, size: Vector2i) -> int:
	return frames * size.x * size.y * 4




func _o16924170(gui: GUI) -> void :
	var settings: Dictionary = {}
	var trackers: Array[String] = []
	var members: Array[String] = []

	for key in _oba8195c0:

		if Modules.GameSettings[key] == _oba8195c0[key]:
			continue

		settings[key] = Modules.GameSettings[key]
		apply_hud_setting(gui, key, _oba8195c0[key])

	for member in _o746c0990:
		var tracker: DraggableTracker = gui.get(member)


		if not tracker.enabled:
			continue

		trackers.append(member)
		tracker._o4bb1408c(false)

	for member in _o05d4e078:
		var control: CanvasItem = gui.get(member)


		if not control.visible:
			continue

		members.append(member)
		control.hide()


	var interface: bool = gui.hud.visible

	if interface:
		gui._o88621df5(true)

	hud_restore = {"settings": settings, "trackers": trackers, "members": members, "interface": interface}


func restore_hud() -> void :
	var game: Node = _o1922588d()
	var gui: GUI = game.interface if game != null and game.is_ready else null

	for key in hud_restore.settings:
		apply_hud_setting(gui, key, hud_restore.settings[key])


	if gui == null:
		hud_restore = {}
		return

	for member in hud_restore.trackers:
		var tracker: DraggableTracker = gui.get(member)

		tracker._o4bb1408c(true)

	for member in hud_restore.members:
		var control: CanvasItem = gui.get(member)

		control.show()


	if hud_restore.interface:
		gui._o88621df5(false)

	hud_restore = {}






func apply_hud_setting(gui: GUI, key: String, value: Variant) -> void :
	var signal_name: String = key + "_toggled"

	Modules.GameSettings[key] = value


	if gui != null and gui.settings.has_signal(signal_name):
		gui.settings.emit_signal(signal_name, value)




func _o49f9c5f9(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("ui_texts", error[0])

	var gui: Node = game.interface
	var root: Node = null

	if request.has("key") and gui._o1083f69a(str(request.key)):
		root = gui.interfaces[str(request.key)]
	elif request.has("node"):
		root = gui.get(str(request.node)) as Node

	if root == null or not root is Control:
		return fail("ui_texts", "No interface or GUI control by that name.")

	var frame: Control = root.get_node_or_null(str(request.get("frame", "Frame"))) as Control
	var bounds: Rect2 = frame.get_global_rect() if frame != null else (root as Control).get_global_rect()
	var texts: Array = []

	collect_texts(root, root, bounds, texts)

	return ok("ui_texts", {
		"root_visible": (root as Control).is_visible_in_tree(), 
		"bounds": rect_to_dict(bounds), 
		"viewport": rect_to_dict(get_viewport().get_visible_rect()), 
		"texts": texts
	})







func collect_texts(node: Node, root: Node, bounds: Rect2, out: Array) -> void :
	if node is CanvasItem and not (node as CanvasItem).visible:
		return

	if node is Label or node is Button or node is RichTextLabel or node is LineEdit:
		var control: Control = node as Control
		var raw: String = str(control.get("text"))

		if not raw.strip_edges().is_empty():
			var shown: String = control.atr(raw)
			var rect: Rect2 = control.get_global_rect()
			var minimum: Vector2 = control.get_combined_minimum_size()
			var wraps: bool = node is Label and (node as Label).autowrap_mode != TextServer.AUTOWRAP_OFF

			out.append({
				"path": str(root.get_path_to(node)), 
				"text": shown, 
				"raw": raw, 
				"rect": rect_to_dict(rect), 
				"colour": control.get_theme_color("font_color").to_html(), 
				"disabled": bool(control.get("disabled")) if node is Button else false, 
				"overflow": not wraps and (minimum.x > rect.size.x + 1.0 or minimum.y > rect.size.y + 1.0), 
				"outside_bounds": not bounds.grow(1.0).encloses(rect), 
				"untranslated": shown.contains("misc:") or (shown == raw and shown.to_upper() == shown and shown.contains("_"))
			})

	for child in node.get_children():
		collect_texts(child, root, bounds, out)



func _o3e21e5f5(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("option_menu", error[0])

	var entity: Node = game.entities.find(str(request.get("instance", "")))

	if entity == null:
		return fail("option_menu", "No entity with that instance.")

	var menu: OptionMenu = game.interface.option_menu

	if bool(request.get("open", false)):
		menu.display([entity], game.player.level)
		menu.position = entity.get_global_transform_with_canvas().origin + Vector2(-40, -60)

	if request.has("choose"):
		menu.handle_button_pressed(entity.instance, str(request.choose))

	return ok("option_menu", {
		"actions": menu._o4addb0ac(entity), 
		"minigame_area": str(Modules._oa94db18d), 
		"menu_visible": menu.visible
	})



func _o9e6964e8(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("request_prompt", error[0])

	var prompt: RequestPrompt = game.interface.request_prompt
	var buttons: Dictionary = {
		"accept": prompt.accept_button, "decline": prompt.decline_button, "profile": prompt._od700a7b8
	}
	var pressed: String = ""

	if request.has("press"):
		var button: Button = buttons.get(str(request.press)) as Button

		if button == null:
			return fail("request_prompt", "Unknown button.")

		if not button.is_visible_in_tree() or button.disabled:
			return fail("request_prompt", "Button is hidden or disabled.")

		button.pressed.emit()
		pressed = str(request.press)

	return ok("request_prompt", {
		"pressed": pressed, 
		"visible": prompt.visible, 
		"title": prompt.title_label.text, 
		"details": prompt.details_label.text, 
		"countdown": prompt.countdown.value, 
		"remaining_ms": prompt.expires_at_ms - Time.get_ticks_msec(), 
		"current": prompt.current, 
		"queued": prompt.queue.size(), 
		"accept": {"visible": prompt.accept_button.visible, "text": prompt.accept_button.atr(prompt.accept_button.text)}, 
		"decline": {"visible": prompt.decline_button.visible, "text": prompt.decline_button.atr(prompt.decline_button.text)}, 
		"profile_visible": prompt._od700a7b8.visible
	})




func _of7e76942(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("duel", error[0])

	var panel: Duel = game.interface.duel
	var acted: String = ""

	if request.has("press"):
		var button: BaseButton = panel.get_node_or_null(str(_o44bc30c6.get(str(request.press), request.press))) as BaseButton

		if button == null:
			return fail("duel", "No duel button by that name.")

		if not button.is_visible_in_tree() or button.disabled:
			return fail("duel", "Button \"" + str(request.press) + "\" is hidden or disabled.")

		button.pressed.emit()
		acted = "press " + str(request.press)

	if request.has("toggle_rule"):
		var checkmark: Checkmark = panel.checkmarks.get(int(request.toggle_rule)) as Checkmark

		if checkmark == null:
			return fail("duel", "No rule with that ordinal.")

		if not checkmark.is_visible_in_tree() or checkmark.disabled:
			return fail("duel", "Rule checkmark is hidden or disabled.")

		checkmark.button_pressed = not checkmark.button_pressed
		acted = "toggle_rule " + str(request.toggle_rule)

	if request.has("unstake"):
		var stake: SlotElement = panel._o907d51fe.get_child(int(request.unstake)) as SlotElement

		if stake == null or stake.disabled or not stake.is_visible_in_tree():
			return fail("duel", "Stake slot is missing, hidden or disabled.")

		stake.pressed.emit()
		acted = "unstake " + str(request.unstake)

	var rules: Dictionary = {}
	var confirmation_rules: Dictionary = {}

	for restriction in panel.checkmarks:
		var checkmark: Checkmark = panel.checkmarks[restriction]
		var label: Label = checkmark.get_parent().get_node("Label") as Label

		rules[str(restriction)] = {"label": label.atr(label.text), "on": checkmark.button_pressed, "disabled": checkmark.disabled}

	for restriction in panel._ob1d810d6:
		var label: Label = panel._oec4de120[restriction]

		confirmation_rules[str(restriction)] = {
			"on": (panel._ob1d810d6[restriction] as Checkmark).button_pressed, 
			"colour": label.get_theme_color("font_color").to_html()
		}

	return ok("duel", {
		"acted": acted, 
		"visible": panel.visible, 
		"stage": panel.stage, 
		"in_duel": Modules._oa9bec664, 
		"no_movement": Modules._o55012eb6, 
		"rules_mask": panel.rules, 
		"opponent": panel.opponent_name, 
		"plates": [panel._o0ca42f6f.text, panel._o55cd88f6.text], 
		"status": panel.status_message.text, 
		"accept": {"text": panel.accept_button.text, "disabled": panel.accept_button.disabled}, 
		"stakes": serialize_slots(panel._o907d51fe), 
		"other_stakes": serialize_slots(panel._o4a5f6433), 
		"rules": rules, 
		"confirmation": {
			"visible": panel.confirmation.visible, 
			"status": panel.confirmation_status_message.text, 
			"captions": [panel.confirmation_stakes_caption.text, panel._od08edb39.text], 
			"caption_colours": [
				panel.confirmation_stakes_caption.get_theme_color("font_color").to_html(), 
				panel._od08edb39.get_theme_color("font_color").to_html()
			], 
			"stakes": serialize_slots(panel._obc099444), 
			"other_stakes": serialize_slots(panel._o41c1cf45), 
			"rules": confirmation_rules
		}, 
		"adrift_visible": panel.adrift_confirm.visible
	})









func _o69035656(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("colosseum", error[0])

	var gui: Node = game.interface
	var acted: String = ""
	var hovered: String = ""

	if request.has("press"):
		var panel_name: String = str(request.get("panel", "door"))
		var control: BaseButton = _odf1e6876(gui, panel_name, str(request.press), int(request.get("index", 0)))

		if control == null:
			return fail("colosseum", "No control \"" + str(request.press) + "\" on the " + panel_name + " panel.")

		if not control.is_visible_in_tree() or control.disabled:
			return fail("colosseum", "Control \"" + str(request.press) + "\" is hidden or disabled.")

		if bool(request.get("mouse", false)):
			hovered = _o682320bc(control)
		elif control.toggle_mode:

			control.button_pressed = not control.button_pressed
			control.pressed.emit()
		else:
			control.pressed.emit()

		acted = panel_name + " " + str(request.press) + " " + str(request.get("index", ""))

	if request.has("scroll"):
		scroll_colosseum_panel(gui, str(request.get("panel", "door")), str(request.scroll))

	var result: Dictionary = _o8435d0e5(gui)

	result["acted"] = acted
	result["hovered"] = hovered

	return ok("colosseum", result)








func _odf1e6876(gui: Node, panel_name: String, press: String, index: int) -> BaseButton:
	var panels: Dictionary = {"door": gui.colosseum, "hub": gui.colosseum_hub, "draft": gui.colosseum_draft}
	var panel: Node = panels.get(panel_name) as Node


	if panel == null and gui._o1083f69a(panel_name):
		panel = gui.interfaces[panel_name]

	if panel == null:
		return null

	var named: Dictionary = _oa08f6212.get(panel_name, {})

	if named.has(press):
		return panel.get_node_or_null(str(named[press])) as BaseButton

	var list: Node = null
	var child: String = ""

	match [panel_name, press]:
		["door", "page"], ["hub", "page"]:
			list = panel.rail
		["door", "class"]:
			return panel.class_checkmarks[index] if index < panel.class_checkmarks.size() else null
		["door", "difficulty"]:
			return panel.checkmarks[index] if index < panel.checkmarks.size() else null
		["door", "act"]:
			return panel.act_checkmarks[index] if index < panel.act_checkmarks.size() else null
		["door", "row"]:
			return panel._o7e45072e(panel._o0d41f804[index]) as BaseButton if index < panel._o0d41f804.size() else null
		["hub", "take"]:
			list = panel.offers
			child = "Content/Row/Take"
		["hub", "raise"]:
			list = panel._of1e857dd
			child = "Raise"
		["hub", "brew"]:
			list = panel._o64e5896b
			child = "Buy"
		["hub", "ware"]:
			list = panel._oe198ee54
			child = "Buy"
		["draft", "offer"]:
			list = panel.offers

	if list == null or index < 0 or index >= list.get_child_count():
		return null

	var row: Node = list.get_child(index)

	return (row if child.is_empty() else row.get_node_or_null(child)) as BaseButton






func _o682320bc(control: Control) -> String:
	var viewport: Viewport = get_viewport()
	var centre: Vector2 = viewport.get_final_transform() * (control.get_global_transform_with_canvas() * (control.size / 2.0))
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()

	motion.position = centre
	motion.global_position = centre
	viewport.push_input(motion)

	var hovered: Control = viewport.gui_get_hovered_control()

	for pressed in [true, false]:
		var event: InputEventMouseButton = InputEventMouseButton.new()

		event.button_index = MOUSE_BUTTON_LEFT
		event.button_mask = MOUSE_BUTTON_MASK_LEFT if pressed else 0
		event.pressed = pressed
		event.position = centre
		event.global_position = centre
		viewport.push_input(event)

	return str(hovered.get_path()) if hovered != null else ""







func scroll_colosseum_panel(gui: Node, panel_name: String, where: String) -> void :
	var panels: Dictionary = {"door": gui.colosseum, "hub": gui.colosseum_hub, "draft": gui.colosseum_draft}
	var panel: Node = panels.get(panel_name) as Node

	if panel == null:
		return

	for node in panel.find_children("*", "ScrollContainer", true, false):
		var scroll: ScrollContainer = node as ScrollContainer

		if not scroll.is_visible_in_tree():
			continue

		scroll.scroll_vertical = 0 if where == "top" else int(scroll.get_v_scroll_bar().max_value)





func _o8435d0e5(gui: Node) -> Dictionary:
	var state: ColosseumState = StateHub.colosseum
	var door: Colosseum = gui.colosseum
	var hub: ColosseumHub = gui.colosseum_hub
	var draft: ColosseumDraft = gui.colosseum_draft
	var offers: Array = []

	for button in draft.offers.get_children():
		if button is Button and (button as Button).is_visible_in_tree():
			offers.append(str(button.name) + ": " + (button as Button).text)

	return {
		"profile": {
			"loaded": state.profile_loaded, "completions": state.completions, "runs_left": state.runs_left, 
			"daily_runs": state.daily_runs, "class": state.selected_class, "best_act": state.best_act, 
			"learner": state.learner
		}, 
		"run": state.run, 
		"draft": state.draft, 
		"hub": state.hub, 
		"result": state.result, 
		"spectate": state.spectate_instances, 
		"door": {
			"visible": door.visible, "page": door.page, "class": door.selected_class, 
			"difficulty": door.selected_difficulty, "act": door.selected_act, "door_line": door.door_label.text, 
			"enter_disabled": door._o060841a9.disabled, "practice_disabled": door._o6eeeac20.disabled, 
			"watch_disabled": door._o5947e12e.disabled
		}, 
		"hub_panel": {
			"visible": hub.visible, "page": hub.page, "ready": hub._o94eae22e.text, 
			"ready_disabled": hub._o94eae22e.disabled, "revive_visible": hub._o1bcd92a0.visible, 
			"reroll_disabled": hub._o0a76edf5.disabled, "priest_disabled": hub._o3e5f2816.disabled
		}, 
		"draft_popup": {
			"visible": draft.visible, "title": draft.title_label.text, "details": draft.details_label.text, 
			"offers": offers, "reroll_visible": draft._o0a76edf5.visible
		}, 
		"hud_visible": (gui.colosseum_hud as Control).visible
	}






func _oa8e490cf(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("inventory_ui", error[0])

	var inventory: Inventory = game.interface.inventory

	if request.has("drag_from") and request.has("drag_to"):
		var onto_hotbar: bool = str(request.get("drag_onto", "inventory")) == "hotbar"
		var target_grid: Node = game.interface.hotbar.grid if onto_hotbar else inventory.grid
		var source: SlotElement = inventory.grid.get_child(int(request.drag_from)) as SlotElement
		var target: SlotElement = target_grid.get_child(int(request.drag_to)) as SlotElement

		if source == null or target == null or source.is_empty() or source.locked:
			return fail("inventory_ui", "Drag source is empty or locked, or the target slot is missing.")


		target.drag_and_drop.emit(source.index, target.index, source.container_type, target.container_type)

	if request.has("amount_button"):
		inventory.select_amount_button(str(request.amount_button))

	if request.has("click"):
		var slot: SlotElement = inventory.grid.get_child(int(request.click)) as SlotElement

		if slot == null or slot.disabled or not slot.is_visible_in_tree():
			return fail("inventory_ui", "Inventory slot is missing, hidden or disabled.")

		slot.pressed.emit()

	if request.has("amount_input"):
		if not inventory.input_menu.visible:
			return fail("inventory_ui", "The amount popup is not open.")

		inventory.input_menu.input_field.text = str(request.amount_input)
		inventory.handle_accept_pressed()

	return ok("inventory_ui", {
		"visible": inventory.visible, 
		"context": str(inventory.active_context.name) if inventory.active_context else "", 
		"amount_buttons_visible": inventory.buttons_frame.visible, 
		"input_visible": inventory.input_menu.visible, 
		"slots": serialize_slots(inventory.grid)
	})



func _oe06162ca(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("loot", error[0])

	var panel: LootBag = game.interface.loot_bag
	var acted: String = ""

	if request.has("take"):
		var slot: SlotElement = panel.loot_bag_grid.get_child(int(request.take)) as SlotElement

		if slot == null or not panel.is_visible_in_tree():
			return fail("loot", "The loot panel is closed or has no slot there.")

		slot.pressed.emit()
		acted = "take " + str(request.take)

	if bool(request.get("take_all", false)):
		if not panel.take_all_button.is_visible_in_tree() or panel.take_all_button.disabled:
			return fail("loot", "Take All is hidden or disabled.")

		panel.take_all_button.pressed.emit()
		acted = "take_all"

	var title: Control = panel.get_node_or_null("Frame/Container/Header/Elements/Title") as Control

	return ok("loot", {
		"acted": acted, 
		"visible": panel.visible, 
		"title": title.atr(str(title.get("text"))) if title != null else "", 
		"take_all": panel.take_all_button.text, 
		"slots": serialize_slots(panel.loot_bag_grid)
	})







func _o5c81ce5a(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("enchanter", error[0])

	var panel: Enchanter = game.interface.enchanter
	var acted: Dictionary = {}

	if request.has("tab"):
		if str(request.tab) == "auto":
			panel.show_auto()
		else:
			panel.show_manual()

		acted.tab = str(request.tab)

	if request.has("place"):
		panel._ob80d8660(int(request.place))
		acted.place = int(request.place)

	if request.has("choice"):
		var row: int = int(request.choice.row)
		var choice: OptionButton = panel.get_choice(row)
		var index: int = choice.get_item_index(int(request.choice.id))

		if index < 0:
			return fail("enchanter", "Row %d does not offer id %d." % [row, int(request.choice.id)])

		choice.select(index)
		panel._obe4669ce(index, row)
		acted.choice = request.choice

	if request.has("tick"):
		var tick: Control = panel._od59ff176(int(request.tick.row))

		if not tick is BaseButton:
			return fail("enchanter", "Row %d has no tick." % int(request.tick.row))

		(tick as BaseButton).button_pressed = bool(request.tick.on)
		acted.tick = request.tick

	if request.has("step"):
		panel._o1021e017(int(request.step.row), int(request.step.step))
		acted.step = request.step

	if request.has("click"):
		var target: Control = panel.get_node_or_null(str(request.click)) as Control

		if target == null:
			return fail("enchanter", "No control at that path under the enchanter.")

		if not target.is_visible_in_tree():
			return fail("enchanter", "Control \"" + str(request.click) + "\" is hidden.")

		var centre: Vector2 = _o348e0081(target).get_center()
		var window_point: Vector2 = _oca9c56ff(centre)

		send_mouse_motion(window_point, Vector2.ZERO, 0)
		send_mouse_button(window_point, MOUSE_BUTTON_LEFT, true, false)
		send_mouse_button(window_point, MOUSE_BUTTON_LEFT, false, false)

		acted.clicked = str(request.click)
		acted.hovered = hovered_control_path()

	if request.get("go", false):
		panel.handle_go()
		acted.go = true

	if request.get("start", false):
		panel.handle_start()
		acted.start = true

	if request.get("stop", false):
		panel.handle_stop()
		acted.stop = true

	var popup: MenuNotification = panel.notification_popup

	if request.has("answer") and popup and popup.visible:
		if str(request.answer) == "accept":
			popup.handle_accepted()
		else:
			popup.dismiss()

		acted.answer = str(request.answer)

	if request.get("close", false):
		panel.close()
		acted.close = true


	if request.has("hover_slot") and is_instance_valid(panel.inventory):
		var grid: Node = panel.inventory.grid
		var index: int = int(request.hover_slot)

		if index >= 0 and index < grid.get_child_count():
			send_mouse_motion(_oca9c56ff(_o348e0081(grid.get_child(index) as Control).get_center()), Vector2.ZERO, 0)
			acted.hover_slot = index

	var bag: Array = []

	for index in range(StateHub.inventory.slots.size()):
		var slot: Dictionary = StateHub.inventory.slots[index]

		if not str(slot.get("key", "")).is_empty():
			bag.append({"index": index, "key": slot.key, "count": int(slot.get("count", 0)), 
				"enchantments": slot.get("enchantments", {})})

	var rows: Array = []

	for row in range(panel._o9bce67bd.size()):
		var choice: OptionButton = panel.get_choice(row)
		var options: Array = []

		for index in range(choice.item_count):
			options.append({"id": choice.get_item_id(index), "text": choice.get_item_text(index)})

		var tick: Control = panel._od59ff176(row)

		rows.append({
			"visible": panel._o9bce67bd[row].visible, "target": panel.targets[row], "options": options, 
			"selected": choice.get_selected_id(), "choice_disabled": choice.disabled, 
			"ticked": (tick as BaseButton).button_pressed if tick is BaseButton else true, 
			"level": (panel._o9bce67bd[row].get_node("Level/Label") as Label).text, 
			"minus_disabled": panel._of3846c7d(row).disabled, "plus_disabled": panel._oca85b0db(row).disabled
		})

	var label_texts: Callable = func(labels: Array) -> Array:
		return labels.filter( func(label: Label) -> bool: return label.visible).map( func(label: Label) -> String: return label.text)

	return ok("enchanter", {
		"acted": acted, 
		"visible": panel.visible, 
		"auto": panel._o1874ef5c(), 
		"manual": {
			"item": panel.manual_item, "shard": panel.manual_shard, 
			"odds": panel._o0b132279(panel.manual_item, panel.manual_shard), 
			"hint": panel._od56ad022.text, 
			"item_name": panel._o479ceffc.text, "holds": panel.item_holds_label.text, 
			"enchantments": panel._o06e3ec01.filter( func(row: Control) -> bool: return row.visible).map(_o9dc6e93c), 
			"legacy": panel._o4e97ca64.text if panel._o4e97ca64.visible else "", 
			"empty": panel._odaec4b52.text if panel._odaec4b52.visible else "", 
			"odds_lines": label_texts.call(panel.odds_lines), 
			"go": panel.go_button.text, "go_disabled": panel.go_button.disabled, 
			"result": panel.result_label.text
		}, 
		"automatic": {
			"item": panel.auto_item, "shard": panel.auto_shard, "cleansing": panel.auto_cleansing, 
			"odds": panel._o0b132279(panel.auto_item, panel.auto_shard), 
			"target_holds": panel._o6204622f.text, "rows": rows, 
			"preview": panel.preview, "running": panel.running, "run": panel.run, 
			"odds_lines": label_texts.call(panel._of0cf7b10), 
			"progress_lines": label_texts.call(panel.progress_lines), 
			"start_disabled": panel._o216f4103.disabled, "stop_disabled": panel.stop_button.disabled, 
			"stop_visible": panel.stop_button.visible, "membership_visible": panel._o06bf0ddf.visible
		}, 
		"manual_tab_disabled": panel._oa3d210dc.disabled, 
		"bag": bag, 
		"popup": {
			"visible": popup.visible if popup else false, 
			"text": popup.message_label.get_parsed_text() if popup and popup.visible else "", 
			"asks": popup.pending_accept.is_valid() if popup else false
		}
	})




func _o9bc2687d(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("exchange", error[0])

	var panel: Exchange = game.interface.exchange
	var acted: Dictionary = {}

	if request.has("click"):
		var target: Control = panel.get_node_or_null(str(request.click)) as Control

		if target == null:
			return fail("exchange", "No control at that path under the exchange.")

		if not target.is_visible_in_tree():
			return fail("exchange", "Control \"" + str(request.click) + "\" is hidden.")

		var centre: Vector2 = _o348e0081(target).get_center()
		var window_point: Vector2 = _oca9c56ff(centre)

		send_mouse_motion(window_point, Vector2.ZERO, 0)
		send_mouse_button(window_point, MOUSE_BUTTON_LEFT, true, false)
		send_mouse_button(window_point, MOUSE_BUTTON_LEFT, false, false)

		acted = {"clicked": str(request.click), "canvas": vector2_to_dict(centre), "hovered": hovered_control_path()}

	var offers: Array = []

	for id in panel.offer_order:
		var info: Dictionary = panel.offers_by_id[id]

		offers.append({
			"id": str(id), "key": info.get("key", ""), "type": int(info.get("type", 0)), "count": int(info.get("count", 0)), 
			"remaining": int(info.get("remaining", 0)), "price": int(info.get("price", 0)), 
			"cancelled": bool(info.get("cancelled", false)), "items": info.get("items", {})
		})

	var rows: Array = []

	for row in panel._ob9cd7243.get_children():
		rows.append({"key": (row as MarketRow).key, "quote": (row as MarketRow).quote_label.text})

	var page: int = -1

	for index in panel.pages.size():
		if panel.pages[index].visible:
			page = index

	var popups: Array = []

	for popup in [panel.offer_info, panel.confirmation, panel.purchase_slots, panel.history_info, panel._oa44d9b63]:
		if popup.visible:
			popups.append(str(popup.name))

	return ok("exchange", {
		"acted": acted, 
		"visible": panel.visible, 
		"page": page, 
		"filter": panel.market_filter, 
		"search": panel._oad881783.text, 
		"rows": rows, 
		"scroll": panel.market_scroll.scroll_vertical, 
		"selected": panel.selected_key, 
		"quote": {"ask": panel._odf91b190.text, "bid": panel._o8036a65a.text, "last": panel._ob6bb882f.text, "shop": panel._o09e12d03.text if panel._o09e12d03.visible else ""}, 
		"book_view": panel.book.visible, 
		"book": {"asks": panel._od96bebf2.get_children().map(_o9dc6e93c), "bids": panel._o11a93a0c.get_children().map(_o9dc6e93c), "loading": panel._o78c47e28.visible}, 
		"chart_range": panel.chart_range, 
		"ticket": {
			"visible": panel.ticket.visible, "side": panel.ticket_side, "count": panel.ticket_count, "price": panel.ticket_price, 
			"quantity_text": panel._oe93d5fc4.text, "price_text": panel._o8a5d580c.text, 
			"total": panel._o5dcf5ebf.text, "tax": panel._o07332bb2.text if panel._ofca0b683.visible else "", 
			"net": panel._o9a68e1c6.text + " " + panel._oc2fac274.text, 
			"have": panel._oc5bb0119.text, "have_colour": panel._oc5bb0119.get_theme_color("font_color").to_html(), 
			"warning": panel._o970d0ea1.visible, "notice": panel._o10f07d4f.text if panel._o10f07d4f.visible else "", 
			"place_disabled": panel._o58cea356.disabled, "place_tooltip": panel._o58cea356.tooltip_text, 
			"sell_disabled": panel._o76f040db.disabled
		}, 
		"pending_order": panel.pending_order, 
		"confirmation": panel._obaef265f.text if panel.confirmation.visible else "", 
		"popups": popups, 
		"offers": offers, 
		"summary": {"slots": panel._ofb138df8.text, "ready": panel._o794a7b36.text, "tax": panel._of2f87e00.text, "badge": panel._o841974f6.text if panel._o841974f6.visible else "", "collect_all_disabled": panel._od46182bf.disabled, "caption": panel._o3da9682c.text}, 
		"gold": panel.gold_amount.text, 
		"history": {"tab": panel.history_tab, "page": panel._o32e0d178.text, "rows": panel.history_list.get_child_count(), "previous_disabled": panel._o10e42ac6.disabled, "next_disabled": panel._o3654b99a.disabled}, 
		"focus": focus_owner_path(), 
		"session": UIManager.focus_session_key, 
		"pad": InputDeviceManager._ode4fd6e0()
	})





func _o9dc6e93c(node: Node) -> String:
	var texts: Array = []

	if node is Label:
		texts.append((node as Label).text)

	for label in node.find_children("*", "Label", true, false):
		texts.append((label as Label).text)

	return " ".join(texts)





func _o4b9bedc5(request: Dictionary) -> Dictionary:
	var button_name: String = str(request.get("button", ""))

	OmniaCompat.set_ignore_joypad_on_unfocused_application(false)

	if not _o4805f5bd.has(button_name) and not _oce2aedf5.has(button_name):
		return fail("pad", "button must be one of " + str(_o4805f5bd.keys() + _oce2aedf5.keys()) + ".")

	_o77ca208e(button_name, true)


	_oaf897e90(button_name, maxi(0, int(request.get("hold_ms", _o75f625b8))))

	return ok("pad", {"button": button_name, "pad": InputDeviceManager._ode4fd6e0(), "focus": focus_owner_path(), "session": UIManager.focus_session_key})





func _o77ca208e(button_name: String, pressed: bool) -> void :
	if _o4805f5bd.has(button_name):
		var event: InputEventJoypadButton = InputEventJoypadButton.new()

		event.device = 0
		event.button_index = _o4805f5bd[button_name]
		event.pressed = pressed
		event.pressure = 1.0 if pressed else 0.0
		Input.parse_input_event(event)

		return

	var motion: InputEventJoypadMotion = InputEventJoypadMotion.new()

	motion.device = 0
	motion.axis = _oce2aedf5[button_name]
	motion.axis_value = 1.0 if pressed else 0.0
	Input.parse_input_event(motion)





func _oaf897e90(button_name: String, hold_ms: int) -> void :
	await get_tree().create_timer(hold_ms / 1000.0).timeout

	_o77ca208e(button_name, false)





func _oca74d5d2(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("hover", error[0])

	var router: EntityInputRouter = EntityInputRouter.active

	if router == null:
		return fail("hover", "No entity input router in the world.")


	if Modules._o8fc0f70e:
		return fail("hover", "Touch mode has no hover.")

	if bool(request.get("leave", false)):
		router._o4ebe2e31()
	elif request.has("instance"):
		var entity: Node2D = game.entities.find(str(request.instance))

		if entity == null:
			return fail("hover", "No entity with that instance.")

		router._oce88637f(get_viewport().canvas_transform * _o3a4b6237(entity))
	elif request.has("x") and request.has("y"):
		router._oce88637f(Vector2(float(request.x), float(request.y)))


		send_mouse_motion(_oca9c56ff(Vector2(float(request.x), float(request.y))), Vector2.ZERO, 0)
	else:
		return fail("hover", "hover requires an \"instance\", or \"x\" and \"y\", or \"leave\".")

	var hovered: Character = router.hovered_character if is_instance_valid(router.hovered_character) else null
	var hover: HoverInfo = game.interface.hover_info

	return ok("hover", {
		"pinned": router.pointer_pinned, 
		"point": vector2_to_dict(router.pinned_pointer), 
		"hovered": hovered.instance if hovered != null else "", 
		"hovered_name": hovered.display_name if hovered != null else "", 
		"cursor": Cursor._ode739e02, 
		"cursor_name": Cursor.entity_name, 
		"frame_visible": hover.frame.visible, 
		"frame_name": hover.name_label.text
	})





func _o3a4b6237(entity: Node2D) -> Vector2:
	for node in entity.find_children("*", "CollisionShape2D", true, false):

		if node.get_parent() is Area2D:
			return (node as CollisionShape2D).global_position

	return entity.global_position




func serialize_slots(grid: Node) -> Array:
	var slots: Array = []

	for child in grid.get_children():
		var slot: SlotElement = child as SlotElement

		if slot == null or slot.is_empty():
			continue

		slots.append({
			"index": slot.index, 
			"key": slot.key, 
			"count": slot.count, 
			"label": slot.count_label.text if slot.count_label.visible else "", 
			"reserved": slot.reserved, 
			"reserved_count": slot.reserved_count, 
			"inventory_index": slot.inventory_index, 
			"enchantments": slot.enchantments, 
			"modulate": slot.modulate.to_html()
		})

	return slots


func rect_to_dict(value: Rect2) -> Dictionary:
	return {"x": value.position.x, "y": value.position.y, "w": value.size.x, "h": value.size.y}





func _o1d713af8(request: Dictionary) -> Dictionary:
	var button_name: String = str(request.get("button", "left"))

	if not _oacefdf60.has(button_name):
		return fail("click", "button must be one of " + str(_oacefdf60.keys()) + ".")

	var canvas_point: Vector2 = Vector2(float(request.get("x", 0)), float(request.get("y", 0)))
	var window_point: Vector2 = _oca9c56ff(canvas_point)
	var button: int = _oacefdf60[button_name]

	send_mouse_motion(window_point, Vector2.ZERO, 0)
	send_mouse_button(window_point, button, true, false)
	send_mouse_button(window_point, button, false, false)


	if bool(request.get("double", false)):
		send_mouse_button(window_point, button, true, true)
		send_mouse_button(window_point, button, false, false)

	return ok("click", {"canvas": vector2_to_dict(canvas_point), "window": vector2_to_dict(window_point), "hovered": hovered_control_path()})



func _of001d3d2(request: Dictionary) -> Dictionary:
	if not request.has("from") or not request.has("to"):
		return fail("drag", "drag requires \"from\" and \"to\" as [x, y].")

	var from: Vector2 = _oca9c56ff(_o8f01d8bb(request.from))
	var to: Vector2 = _oca9c56ff(_o8f01d8bb(request.to))
	var steps: int = maxi(1, int(request.get("steps", _o5ce8afd6)))
	var hold_ms: int = maxi(0, int(request.get("hold_ms", _o2405c087)))

	_oc8f2d766(from, to, steps, hold_ms)

	return ok("drag", {"from": vector2_to_dict(from), "to": vector2_to_dict(to), "steps": steps, "duration_ms": hold_ms + steps * 20 + 100})







func _oc8f2d766(from: Vector2, to: Vector2, steps: int, hold_ms: int) -> void :
	send_mouse_motion(from, Vector2.ZERO, 0)
	send_mouse_button(from, MOUSE_BUTTON_LEFT, true, false)


	if hold_ms > 0:
		await get_tree().create_timer(hold_ms / 1000.0).timeout

	var previous: Vector2 = from

	for step in range(1, steps + 1):
		var point: Vector2 = from.lerp(to, float(step) / steps)

		send_mouse_motion(point, point - previous, MOUSE_BUTTON_MASK_LEFT)
		previous = point
		await get_tree().process_frame

	send_mouse_button(to, MOUSE_BUTTON_LEFT, false, false)




func _obe581ea7(request: Dictionary) -> Dictionary:
	var action: String = str(request.get("action", "tap"))
	var index: int = int(request.get("index", 0))
	var long_press: bool = bool(request.get("long_press", false))
	var canvas_point: Vector2 = Vector2(float(request.get("x", 0)), float(request.get("y", 0)))
	var window_point: Vector2 = _oca9c56ff(canvas_point)

	match action:

		"tap":
			send_touch(window_point, index, true)
			send_touch(window_point, index, false)
		"press":
			send_touch(window_point, index, true, long_press)
		"release":
			send_touch(window_point, index, false)

		_:
			return fail("touch", "action must be tap, press or release.")

	return ok("touch", {"action": action, "index": index, "long_press": long_press, "canvas": vector2_to_dict(canvas_point), "window": vector2_to_dict(window_point)})



func _o029e4c3a(request: Dictionary) -> Dictionary:
	if not request.has("from") or not request.has("to"):
		return fail("touch_drag", "touch_drag requires \"from\" and \"to\" as [x, y].")

	var from: Vector2 = _oca9c56ff(_o8f01d8bb(request.from))
	var to: Vector2 = _oca9c56ff(_o8f01d8bb(request.to))
	var steps: int = maxi(1, int(request.get("steps", _o5ce8afd6)))
	var index: int = int(request.get("index", 0))

	_o20d716c2(from, to, steps, index)

	return ok("touch_drag", {"from": vector2_to_dict(from), "to": vector2_to_dict(to), "steps": steps, "duration_ms": steps * 20 + 100})







func _o20d716c2(from: Vector2, to: Vector2, steps: int, index: int) -> void :
	send_touch(from, index, true)
	await get_tree().process_frame

	var previous: Vector2 = from

	for step in range(1, steps + 1):
		var point: Vector2 = from.lerp(to, float(step) / steps)
		var drag: InputEventScreenDrag = InputEventScreenDrag.new()

		drag.index = index
		drag.position = point
		drag.relative = point - previous
		drag.velocity = (point - previous) * Engine.get_frames_per_second()
		Input.parse_input_event(drag)
		previous = point
		await get_tree().process_frame

	send_touch(to, index, false)



func _o417fd3df(request: Dictionary) -> Dictionary:
	var keycode: int = int(request.get("keycode", 0))


	if request.has("key"):
		keycode = OS.find_keycode_from_string(str(request.key))

	if keycode == KEY_NONE:
		return fail("key", "Unknown key; pass \"key\" (e.g. \"Enter\") or a numeric \"keycode\".")

	var modifiers: Dictionary = {"shift": bool(request.get("shift", false)), "ctrl": bool(request.get("ctrl", false)), "alt": bool(request.get("alt", false))}


	if request.has("pressed"):
		send_key(keycode, 0, bool(request.pressed), modifiers)
	else:
		send_key(keycode, 0, true, modifiers)
		send_key(keycode, 0, false, modifiers)

	return ok("key", {"keycode": keycode, "name": OS.get_keycode_string(keycode), "focus": focus_owner_path()})



func _o9d58f36e(request: Dictionary) -> Dictionary:
	var text: String = str(request.get("text", ""))
	var focus: String = focus_owner_path()

	for character in text:
		var keycode: int = OS.find_keycode_from_string(character.to_upper())
		var modifiers: Dictionary = {"shift": character != character.to_lower(), "ctrl": false, "alt": false}

		send_key(keycode, character.unicode_at(0), true, modifiers)
		send_key(keycode, 0, false, modifiers)

	return ok("type_text", {"typed": text.length(), "focus": focus})


func _o38d1712f(request: Dictionary) -> Dictionary:
	var delta: int = int(request.get("delta", 1))
	var window_point: Vector2 = _oca9c56ff(Vector2(float(request.get("x", 0)), float(request.get("y", 0))))
	var button: int = MOUSE_BUTTON_WHEEL_UP if delta > 0 else MOUSE_BUTTON_WHEEL_DOWN

	send_mouse_motion(window_point, Vector2.ZERO, 0)

	for notch in absi(delta):
		send_mouse_button(window_point, button, true, false)
		send_mouse_button(window_point, button, false, false)

	return ok("wheel", {"delta": delta, "window": vector2_to_dict(window_point), "hovered": hovered_control_path()})



func _oc0cd0ba3(request: Dictionary) -> Dictionary:
	var what: String = str(request.get("what", ""))

	if not _o0904a6ca.has(what):
		return fail("app_notification", "what must be one of " + str(_o0904a6ca.keys()) + ".")

	get_tree().root.propagate_notification(_o0904a6ca[what])

	return ok("app_notification", {"what": what})




func _oc5a418d1(request: Dictionary) -> Dictionary:
	var node: Node = _o6daadfeb(str(request.get("path", "")))

	if node == null:
		return fail("node_info", "No node at that path.")

	var info: Dictionary = {"path": str(node.get_path()), "class": node.get_class(), "script_class": script_class_name(node)}


	if node is CanvasItem:
		info.visible_in_tree = (node as CanvasItem).is_visible_in_tree()


	if node is Control:
		var control: Control = node as Control
		var rect: Rect2 = _o348e0081(control)

		info.rect = rect_to_dict(rect)
		info.centre = vector2_to_dict(rect.get_center())
		info.mouse_filter = ["stop", "pass", "ignore"][control.mouse_filter]
		info.has_focus = control.has_focus()
	elif node is Node2D:
		info.position = vector2_to_dict((node as Node2D).get_global_transform_with_canvas().origin)


	if "text" in node:
		info.text = str(node.get("text"))

	if "disabled" in node:
		info.disabled = bool(node.get("disabled"))


	for property in request.get("properties", []):
		info[str(property)] = _o799902c5(node.get(str(property))) if str(property) in node else null

	return ok("node_info", info)



func _o5e69da81(request: Dictionary) -> Dictionary:
	var pattern: String = str(request.get("pattern", "*"))
	var class_filter: String = str(request.get("class", ""))
	var visible_only: bool = bool(request.get("visible_only", false))
	var root: Node = _o6daadfeb(str(request.get("root", "/root")))

	if root == null:
		return fail("find_nodes", "No node at that root path.")

	var found: Array = []
	var queue: Array[Node] = [root]
	var truncated: bool = false

	while not queue.is_empty():
		var node: Node = queue.pop_front()
		var subject: String = str(node.get_path()) if pattern.contains("/") else str(node.name)


		if visible_only and node is CanvasItem and not (node as CanvasItem).is_visible_in_tree():
			continue

		if subject.matchn(pattern) and (class_filter.is_empty() or node.is_class(class_filter) or script_class_name(node) == class_filter):

			if found.size() >= _of44810e3:
				truncated = true
				break

			found.append({"path": str(node.get_path()), "class": node.get_class(), "script_class": script_class_name(node)})

		queue.append_array(node.get_children())

	return ok("find_nodes", {"nodes": found, "truncated": truncated})


func _oca9c56ff(point: Vector2) -> Vector2:
	return get_viewport().get_final_transform() * point


func _o348e0081(control: Control) -> Rect2:
	var transform: Transform2D = control.get_global_transform_with_canvas()

	return Rect2(transform.origin, control.size * transform.get_scale())


func _o8f01d8bb(value: Variant) -> Vector2:

	if value is Array and (value as Array).size() >= 2:
		return Vector2(float(value[0]), float(value[1]))

	if value is Dictionary:
		return Vector2(float(value.get("x", 0)), float(value.get("y", 0)))

	return Vector2.ZERO


func _o6daadfeb(path: String) -> Node:

	if path.begins_with("/"):
		return get_tree().root.get_node_or_null(path)

	var scene: Node = get_tree().current_scene

	return scene.get_node_or_null(path) if scene != null else null


func script_class_name(node: Node) -> String:
	var script: Script = node.get_script() as Script

	return script.get_global_name() if script != null else ""


func hovered_control_path() -> String:
	var hovered: Control = get_viewport().gui_get_hovered_control()

	return str(hovered.get_path()) if hovered != null else ""


func focus_owner_path() -> String:
	var focus: Control = get_viewport().gui_get_focus_owner()

	return str(focus.get_path()) if focus != null else ""






func send_mouse_motion(point: Vector2, relative: Vector2, mask: int) -> void :
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()

	motion.position = point
	motion.global_position = point
	motion.relative = relative
	motion.button_mask = mask
	Input.parse_input_event(motion)







func send_mouse_button(point: Vector2, button: int, pressed: bool, double: bool) -> void :
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = button
	event.button_mask = (1 << (button - 1)) if pressed else 0
	event.pressed = pressed
	event.double_click = double
	event.position = point
	event.global_position = point
	Input.parse_input_event(event)







func send_touch(point: Vector2, index: int, pressed: bool, long_press: bool = false) -> void :
	var touch: InputEventScreenTouch = InputEventScreenTouch.new()

	touch.index = index
	touch.position = point
	touch.pressed = pressed
	touch.long_press = long_press
	Input.parse_input_event(touch)







func send_key(keycode: int, unicode: int, pressed: bool, modifiers: Dictionary) -> void :
	var event: InputEventKey = InputEventKey.new()

	event.keycode = keycode
	event.physical_keycode = keycode
	event.unicode = unicode
	event.pressed = pressed
	event.shift_pressed = modifiers.shift
	event.ctrl_pressed = modifiers.ctrl
	event.alt_pressed = modifiers.alt
	Input.parse_input_event(event)




func _o6a47f168(request: Dictionary) -> Dictionary:
	var window: Window = get_window()

	if request.has("width") and request.has("height"):
		var size: Vector2i = Vector2i(int(request.width), int(request.height))

		if size.x <= 0 or size.y <= 0:
			return fail("window_size", "width and height must be positive.")


		var minimum: Vector2i = DisplayServer.window_get_min_size()

		DisplayServer.window_set_min_size(Vector2i(mini(minimum.x, size.x), mini(minimum.y, size.y)))

		window.mode = Window.MODE_WINDOWED
		window.size = size

	return ok("window_size", {
		"window": vector2i_to_dict(window.size), 
		"canvas": vector2_to_dict(get_viewport().get_visible_rect().size), 
		"screen_scale": DisplayServer.screen_get_scale(window.current_screen), 
		"ui_scale": Utils._odd8e7250()
	})






func _ob8bd976d(request: Dictionary) -> Dictionary:
	var options: Dictionary = {}

	if request.has("dpi"):
		options["dpi"] = int(request.dpi)

	if request.has("keyboard_height"):
		options["keyboard_height"] = int(request.keyboard_height)

	if request.has("safe_area"):
		var edges: Array = request.safe_area

		if edges.size() != 4:
			return fail("emulate", "safe_area takes [left, top, right, bottom].")

		options["safe_area"] = Vector4i(int(edges[0]), int(edges[1]), int(edges[2]), int(edges[3]))

	PlatformEmulation.apply(options)

	var safe_area: Rect2i = PlatformEmulation._o9f6aa4fa()

	return ok("emulate", {
		"platform": PlatformEmulation.platform, 
		"touch": Modules._o8fc0f70e, 
		"dpi": PlatformEmulation._oe6f19113(), 
		"safe_area": {"x": safe_area.position.x, "y": safe_area.position.y, "w": safe_area.size.x, "h": safe_area.size.y}, 
		"ui_scale": Utils._odd8e7250(), 
		"minimum_ui_scale": Utils._o1315b135()
	})




func _o1a978f55(request: Dictionary) -> Dictionary:
	var node: Node = _o6daadfeb(str(request.get("path", "")))

	if not (node is MenuPopup or node is Menu):
		return fail("open_panel", "No popup or menu at that path.")

	if bool(request.get("close", false)):
		node.call("close")
	else:
		node.call("open")

	return ok("open_panel", {"visible": (node as CanvasItem).is_visible_in_tree()})




func _o009ed3df(request: Dictionary) -> Dictionary:
	var flag: String = str(request.get("name", ""))

	if flag.is_empty() or not flag in Modules or not "value" in request:
		return fail("set_flag", "set_flag requires a Modules flag \"name\" and a \"value\".")

	var before: Variant = Modules.get(flag)

	Modules.set(flag, type_convert(request.value, typeof(before)))

	return ok("set_flag", {"name": flag, "before": before, "value": Modules.get(flag)})






func _o1ba4d5fd(request: Dictionary) -> Dictionary:
	var node: Node = _o6daadfeb(str(request.get("path", "")))

	if not (node is LineEdit or node is TextEdit):
		return fail("keyboard", "No text field at that path.")

	var field: Control = node as Control

	if bool(request.get("focus", false)):
		field.grab_focus()
	elif bool(request.get("release", false)):
		field.release_focus()

	var screen: Rect2 = get_viewport().get_visible_rect()
	var height: int = PlatformEmulation._odf97ed24()
	var top: float = _o2ffb6b5b._odc9ceb22(screen, float(DisplayServer.window_get_size().y), height)
	var rect: Rect2 = _o348e0081(field)

	return ok("keyboard", {
		"rect": rect_to_dict(rect), 
		"focused": field.has_focus(), 
		"keyboard_px": height, 
		"keyboard_top": top, 
		"lifted": bool(field.get("lifted")) if "lifted" in field else false, 
		"clear": height == 0 or rect.end.y <= top + 0.5, 
		"top_held": rect.position.y >= screen.position.y - 0.5 and rect.position.y <= screen.position.y + 8.0
	})



func _o816ccb66() -> void :
	var height: int = PlatformEmulation._odf97ed24() if PlatformEmulation.keyboard_height > 0 else 0

	if height == 0:
		if keyboard_layer != null:
			keyboard_layer.visible = false

		return

	if keyboard_layer == null:
		keyboard_layer = CanvasLayer.new()
		keyboard_layer.layer = 127

		_od623f382 = ColorRect.new()
		_od623f382.color = Color(0.12, 0.12, 0.14, 0.82)
		_od623f382.mouse_filter = Control.MOUSE_FILTER_IGNORE

		keyboard_layer.add_child(_od623f382)
		add_child(keyboard_layer)

	var screen: Rect2 = get_viewport().get_visible_rect()
	var top: float = _o2ffb6b5b._odc9ceb22(screen, float(DisplayServer.window_get_size().y), height)

	keyboard_layer.visible = true
	_od623f382.position = Vector2(screen.position.x, top)
	_od623f382.size = Vector2(screen.size.x, screen.end.y - top)


func _o1c7cc80c() -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("get_target", error[0])

	var target: Entity = game.target if is_instance_valid(game.target) else null


	if target == null:
		return ok("get_target", {"instance": "", "name": ""})

	return ok("get_target", {
		"instance": target.instance, 
		"name": target.display_name, 
		"key": target.key, 
		"defeated": target._o1ac1d2bd()
	})


func _oaa1d58ec() -> Dictionary:
	var view: ShowcaseView = _o97e3d97d(get_tree().root)

	if view == null:
		return fail("get_showcase", "No showcase view in the tree.")

	var now: int = Time.get_ticks_msec()
	var counts: Dictionary = {"players": 0, "npcs": 0, "resources": 0, "pets": 0}

	for handle in view.playback.shown:
		counts[get_showcase_count_key(view.playback.shown[handle].look.kind)] += 1

	var frames: Dictionary = {"longest_frame_ms": longest_frame / 1000.0, "slow_frames": slow_frames}


	longest_frame = 0
	slow_frames = 0

	return ok("get_showcase", {
		"stage": ShowcaseView.Stage.keys()[view.stage], 
		"link_state": ShowcaseLink.State.keys()[view.link.state], 
		"host": "%s:%d" % [view.link.host, view.link.port], 
		"watching": view.link.watching, 
		"subscribed": view.link.subscribed, 
		"answered": view.link.answered, 
		"resends": view.link.resends, 
		"source_world": str(view.source.get("world", "")), 
		"source_state": Enums.ShowcaseSourceState.keys()[view.source.state] if view.source.has("state") else "", 
		"source_reason": Enums.ShowcaseEndReason.keys()[view.source.reason] if view.source.has("reason") else "", 
		"live": view.playback._o15a18d35(now), 
		"shown": view.playback.shown.size(), 
		"players": counts.players, 
		"npcs": counts.npcs, 
		"resources": counts.resources, 
		"entities": view.crowd.spawned.size() if view.crowd != null else 0, 
		"fixtures_shown": view.crowd.fixtures_shown if view.crowd != null else false, 
		"fixtures_standing": view.crowd.next_fixture if view.crowd != null and view.crowd.fixtures_shown else 0, 
		"fixtures": view.crowd.fixtures.size() if view.crowd != null else 0, 
		"longest_frame_ms": frames.longest_frame_ms, 
		"slow_frames": frames.slow_frames, 
		"playback_delay_ms": view.playback.clock.delay, 
		"last_chunk_age_ms": now - view._o1594890c if view._o1594890c > 0 else -1, 
		"chunks_received": view.chunks_received, 
		"snapshots_received": view.snapshots_received, 
		"decode_errors": view.decode_errors, 
		"camera_mode": "live" if view.camera.following else "local", 
		"camera_tiles": vector2_to_dict(view.camera.position / MapParser.tile_size), 
		"camera_live_weight": view.camera._o5bb73da5, 
		"covering": view.covering
	})


static func get_showcase_count_key(kind: int) -> String:
	match kind:
		Enums.ShowcaseLookKind.Player:
			return "players"
		Enums.ShowcaseLookKind.Resource:
			return "resources"
		Enums.ShowcaseLookKind.Pet:
			return "pets"

	return "npcs"


func _o97e3d97d(node: Node) -> ShowcaseView:

	if node is ShowcaseView:
		return node as ShowcaseView

	for child in node.get_children():
		var view: ShowcaseView = _o97e3d97d(child)


		if view != null:
			return view

	return null




func _o8de17464(request: Dictionary) -> Dictionary:
	var error: Array = []
	var game: Node = _od4a92528(error)

	if game == null:
		return fail("enchant_probe", error[0])

	var player: Node = game.player
	var characters: Dictionary = {}
	var radius: int = int(request.get("radius", _obaca920e))

	for entity in game.entities._odf409941(player.grid_position, radius) + [player]:
		if not entity._ofe167e56():
			continue

		var names: Array = []

		for effect in entity.effects:
			names.append(Modules.Effects.keys()[effect])

		var icons: Array = []

		for child in entity.status_effects.get_children():
			icons.append({"name": str(child.name), "visible": child.is_visible_in_tree()})

		characters[entity.instance] = {"name": entity.display_name, "effects": names, "icons": icons}

	return ok("enchant_probe", {
		"light_visible": player.light.visible, 
		"light_texture_scale": player.light.texture_scale, 
		"lantern_bonus": player._oe5068685(), 
		"speed_per_tile": player.speed_per_tile, 
		"characters": characters
	})




func _o53bcc19c(player: Node) -> Dictionary:
	var data: Dictionary = _oa7dab576(player)


	data["movement_mode"] = int(player.movement_mode)
	data["attack_range"] = player.attack_range
	data["attack_speed"] = player.attack_speed
	data["is_moving"] = player.movement_controller.is_moving()
	data["is_ranged"] = player.is_ranged()
	data["is_magic"] = player.is_magic()
	data["rank"] = int(player.rank)
	data["pets"] = player.pets.duplicate()
	data["equipment"] = player._o6787fa8e()
	data["appearance"] = player._oa562541a()

	return data


func _oa7dab576(entity: Node) -> Dictionary:


	var orientation: int = -1

	if entity._ofe167e56() and entity.animation != null:
		orientation = int(entity.animation.orientation)

	return {
		"instance": entity.instance, 
		"display_name": entity.display_name, 
		"type": int(entity.type), 
		"grid_position": vector2i_to_dict(entity.grid_position), 
		"position": vector2_to_dict(entity.position), 
		"health": serialize_entity_health(entity), 
		"max_health": serialize_entity_max_health(entity), 
		"level": entity.level, 
		"dead": entity.dead, 
		"orientation": orientation, 
		"is_mob": entity.is_mob(), 
		"is_player": entity.is_player(), 
		"is_npc": entity.is_npc(), 
		"is_item": entity.is_item()
	}


func serialize_entity_health(entity: Node) -> int:

	if entity._ofe167e56():
		return entity.health

	return -1


func serialize_entity_max_health(entity: Node) -> int:
	if entity._ofe167e56():
		return entity.max_health

	return -1


func vector2i_to_dict(value: Vector2i) -> Dictionary:
	return {"x": value.x, "y": value.y}


func vector2_to_dict(value: Vector2) -> Dictionary:
	return {"x": value.x, "y": value.y}


func rect2_to_dict(value: Rect2) -> Dictionary:
	return {"x": value.position.x, "y": value.position.y, "w": value.size.x, "h": value.size.y}


func _o29842c79(value: Dictionary) -> Rect2:
	return Rect2(float(value.x), float(value.y), float(value.w), float(value.h))



func _o799902c5(value: Variant) -> String:
	match typeof(value):
		TYPE_OBJECT, TYPE_ARRAY, TYPE_DICTIONARY:
			return str(value)

	return var_to_str(value)




func _o5b87f765(direction: String) -> Vector2:
	match direction:
		"up":
			return Vector2(0, -1)
		"down":
			return Vector2(0, 1)
		"left":
			return Vector2(-1, 0)
		"right":
			return Vector2(1, 0)
		"upleft":
			return Vector2(-1, -1).normalized()
		"upright":
			return Vector2(1, -1).normalized()
		"downleft":
			return Vector2(-1, 1).normalized()
		"downright":
			return Vector2(1, 1).normalized()
		"stop":
			return Vector2.ZERO

	return Vector2.ZERO


func _o56110d14(channel: String) -> int:
	match channel:
		"global":
			return Modules.ChatType.Global
		"guild":
			return Modules.ChatType.Guild
		"pm", "private", "whisper":
			return Modules.ChatType.PrivateMessage

	return Modules.ChatType.Game


func measure_frame() -> void :
	var now: int = Time.get_ticks_usec()
	var frame: int = now - _o9ef231bb if _o9ef231bb > 0 else 0

	_o9ef231bb = now
	longest_frame = maxi(longest_frame, frame)


	if frame > _o64ce30ce * 1000.0:
		slow_frames += 1




func _exit_tree() -> void :
	if not enabled:
		return

	if client != null:
		client.disconnect_from_host()
		client = null

	_o85475f8d.stop()


func _process(_delta: float) -> void :
	measure_frame()
	_oef76c973()
	_o816ccb66()
