extends Control









@onready var progress: Label = $"Status/Progress"



@onready var _o97449678: Label = $"Status/Detail"


@onready var _o55e577cb: Button = $"Status/Bar"


@onready var progress_bar: TextureProgressBar = $"Status/Bar/ProgressBar"


@onready var refresh_button: TextureButton = $"Status/Refresh"


@onready var transition: Transition = $"Transition"






var _od838c83a: Dictionary = {}
var cache_loaded: bool = false










var cache_data: Dictionary:
	get:
		if not cache_loaded:


			cache_loaded = true
			_od838c83a = Storage.load(false, "cache.dat")

		return _od838c83a
	set(value):
		cache_loaded = true
		_od838c83a = value


var error_reason: String = ""


var completed: bool = false



var _o0ffe94f6: bool = false


var total_updates: int = 0


var received_updates: int = 0


var progress_category: String = "UPDATER_CONNECTING"


var retries: int = 0


var retry_pending: bool = false


var retry_generation: int = 0



var pack_request: HTTPRequest = null



var _odce71311: int = -1



var _o6f5bb6be: bool = false


var _o57b90121: int = 0
var _o7347989a: int = DisplayServer.VSYNC_ENABLED






const _o6113bfc2: String = "res://scenes/main.tscn"


const _oeb75546c: float = 1.5


const _o0f3070c5: float = 8.0


const _o0dc80715: int = 5



const _of0358a96: float = 5.0






const _ocf993a70: bool = true



const _oc833f28d: float = 0.25



const _oa10a3446: int = 24







const _od85a1c84: float = 0.0
const _o2e9f9104: float = 0.3
const _oc8d8541e: float = 0.4
const _o3eb5c4fc: float = 0.6
const _o17e89814: float = 0.72
const _oe6cb1289: float = 0.78


const _oae1c6475: String = "enchantment_definitions"


const _obd12875e: String = "res://scripts"






func _ready() -> void :
	uncap_frame_rate()

	CrashReporter.set_boot_phase("splash", true)
	CrashReporter._oee990043({"network_phase": "updater_connecting"})
	CrashReporter._od6174743("updater", "ready")

	Network._on_data.connect(handle_data)
	Network._on_connection_failed.connect(handle_connection_failed)


	_o55e577cb.visible = true
	progress_bar.value = 0.0








	await _o9da5b122()


	if "major_version" in cache_data and cache_data["major_version"] != Modules.Network.GAME_VERSION:
		cache_data = {}


	if not "major_version" in cache_data:
		cache_data["major_version"] = Modules.Network.GAME_VERSION

	if not "version" in cache_data:
		cache_data["version"] = "0"


	if not Modules.Network.HUB_ENABLED:
		handle_complete()
		return


	if Modules.Network.BYPASS_UPDATER:
		handle_complete()
		return

	_o328a4da4()



func uncap_frame_rate() -> void :
	if not _ocf993a70:
		return

	_o57b90121 = Engine.max_fps
	_o7347989a = DisplayServer.window_get_vsync_mode()

	Engine.max_fps = 0

	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)


func restore_frame_rate() -> void :
	if not _ocf993a70:
		return

	Engine.max_fps = _o57b90121

	DisplayServer.window_set_vsync_mode(_o7347989a)




func _o328a4da4() -> void :
	retry_generation += 1
	retry_pending = false


	_o97449678.hide()

	var generation: int = retry_generation





	var resolver: int = IP.resolve_hostname_queue_item(Modules.Network.HUB_HOST)
	var elapsed: float = 0.0
	var status: int = IP.RESOLVER_STATUS_WAITING

	while status == IP.RESOLVER_STATUS_WAITING:
		await get_tree().process_frame

		elapsed += get_process_delta_time()
		status = IP.get_resolve_item_status(resolver)

		if elapsed >= _of0358a96:
			break

	var host: String = IP.get_resolve_item_address(resolver) if status == IP.RESOLVER_STATUS_DONE else ""

	IP.erase_resolve_item(resolver)


	if completed or generation != retry_generation:
		return

	if host.is_empty():



		Network.last_failure = "DNS for %s %s after %.1fs" % [Modules.Network.HUB_HOST, _o8f99c60a(status), elapsed]

		handle_connection_failed(false)

		return

	Network.socket_connect(host, Modules.Network.HUB_PORT)




func _o8f99c60a(status: int) -> String:
	if status == IP.RESOLVER_STATUS_WAITING:
		return "timed out"

	if status == IP.RESOLVER_STATUS_ERROR:
		return "failed"

	if status == IP.RESOLVER_STATUS_DONE:
		return "returned no address"

	return "was unavailable"


func _o76b971dd(delay: float) -> void :
	retry_pending = true

	var generation: int = retry_generation

	await get_tree().create_timer(delay).timeout

	if completed or generation != retry_generation:
		return

	_o328a4da4()


func handle_data(packet: IncomingPacket) -> void :
	match packet.id:
		Packets.Connected:
			handle_connected()

		Packets.Update:
			handle_update(packet)

		Packets.Error:
			handle_error(packet)













func _o2bf8357c() -> void :
	if _o6f5bb6be:
		return

	_o6f5bb6be = true

	ResourceLoader.load_threaded_request(_o6113bfc2)


func _o81846494() -> void :

	completed = true




	_o2bf8357c()


	Network.close(false)
	Network.unhandled_queue = []
	Network.unhandled_reason = ""



	set_progress(tr("UPDATER_STARTING_GAME"))
	set_phase_progress(_oe6cb1289, 1.0, 0.0)

	await get_tree().process_frame

	transition.start(true, true, false)


func handle_connected() -> void :
	CrashReporter.set_boot_phase("updater_manifest", true)
	CrashReporter._oee990043({"network_phase": "updater_connected"})
	CrashReporter._od6174743("network", "updater_connected")
	progress.text = tr("UPDATER_CONNECTED")

	set_phase_progress(_o2e9f9104, _oc8d8541e, 1.0)


	retries = 0

	var handshake: Dictionary = _o26e48588()

	Log.info("Sending version: major=" + str(cache_data.major_version) + " version=" + str(cache_data.version) + " lacking=" + str(handshake.lacking_short_array), "Updater")

	Network.send(Packets.Handshake, -1, handshake)



func _o26e48588() -> Dictionary:
	return {
		"major_version_string": cache_data.major_version, 
		"version_string": cache_data.version, 
		"lacking_short_array": get_lacking_updates()
	}



func get_lacking_updates() -> Array[int]:
	var lacking: Array[int] = []


	if ShowcasePack._o322db422(cache_data):
		lacking.append(Opcodes.Update.Showcase)



	if not cache_data.has(_oae1c6475):
		lacking.append(Opcodes.Update.Enchantments)

	return lacking


func handle_update(packet: IncomingPacket) -> void :

	var opcode: int = packet.read_byte()

	match opcode:
		Opcodes.Update.ImageData:
			progress_category = "UPDATER_DOWNLOADING_SPRITES"


			var count: int = packet.read_int()
			Log.info("Image batch received: " + str(count) + " images", "Updater")


			for _i in range(count):
				var path: String = packet.read_big_string()
				var data: String = packet.read_big_string()

				if path != null and data != null and not path.is_empty() and not data.is_empty():
					handle_image_data(path, data)

				received_updates += 1

			_oe7b01a13()


			Network.send(Packets.Update, Opcodes.Update.Complete)
			return


		Opcodes.Update.AnimationData:
			progress_category = "UPDATER_DOWNLOADING_ANIMATIONS"


			_o44408114("animations", _o6888f2f5(packet))

		Opcodes.Update.Items:
			progress_category = "UPDATER_DOWNLOADING_ITEMS"


			_o44408114("item_definitions", _o6888f2f5(packet))

		Opcodes.Update.Sets:
			progress_category = "UPDATER_DOWNLOADING_SETS"


			_o44408114("set_definitions", _o6888f2f5(packet))

		Opcodes.Update.Mobs:
			progress_category = "UPDATER_DOWNLOADING_MOBS"


			_o44408114("mob_definitions", _o6888f2f5(packet))

		Opcodes.Update.Tables:
			progress_category = "Downloading drop tables"


			_o44408114("table_definitions", _o6888f2f5(packet))

		Opcodes.Update.NPCs:
			progress_category = "UPDATER_DOWNLOADING_NPCS"


			_o44408114("npc_definitions", _o6888f2f5(packet))

		Opcodes.Update.Resources:
			progress_category = "UPDATER_DOWNLOADING_RESOURCES"


			_o44408114("resource_definitions", _o6888f2f5(packet))

		Opcodes.Update.Fishing:
			progress_category = "Downloading fishing data"



			_o44408114("fishing_definitions", _o6888f2f5(packet))

		Opcodes.Update.Quests:
			progress_category = "UPDATER_DOWNLOADING_QUESTS"

			_o44408114("quest_definitions", _o6888f2f5(packet))

		Opcodes.Update.Achievements:
			progress_category = "UPDATER_DOWNLOADING_ACHIEVEMENTS"

			_o44408114("achievement_definitions", _o6888f2f5(packet))

		Opcodes.Update.Profile:
			progress_category = "UPDATER_DOWNLOADING_BADGES"


			_o44408114("profile_definitions", _o6888f2f5(packet))

		Opcodes.Update.Pets:
			progress_category = "UPDATER_DOWNLOADING_PETS"


			_o44408114("pet_definitions", _o6888f2f5(packet))

		Opcodes.Update.Enchantments:
			progress_category = "UPDATER_DOWNLOADING_ENCHANTMENTS"


			_o44408114(_oae1c6475, _o6888f2f5(packet))

		Opcodes.Update.Showcase:
			progress_category = "Downloading login showcase"


			ShowcasePack._ofa736899(packet, cache_data)

		Opcodes.Update.Divinity:
			progress_category = "UPDATER_DOWNLOADING_DIVINITY"

			_o44408114("divinity_definitions", _o6888f2f5(packet))

		Opcodes.Update.Spells:
			progress_category = "UPDATER_DOWNLOADING_SPELLS"

			_o44408114("spells_definitions", _o6888f2f5(packet))

		Opcodes.Update.Abilities:
			progress_category = "UPDATER_DOWNLOADING_ABILITIES"

			_o44408114("ability_definitions", _o6888f2f5(packet))

		Opcodes.Update.Guides:
			progress_category = "UPDATER_DOWNLOADING_GUIDES"

			_o44408114("guides_definitions", _o6888f2f5(packet))

		Opcodes.Update.EffectEntities:
			progress_category = "UPDATER_DOWNLOADING_EFFECT_ENTITIES"

			_o44408114("effect_entity_definitions", _o6888f2f5(packet))

		Opcodes.Update.Decoration:
			progress_category = "UPDATER_DOWNLOADING_DECORATIONS"


			_o44408114("decoration_definitions", _o6888f2f5(packet))

		Opcodes.Update.Pieces:
			progress_category = "UPDATER_DOWNLOADING_PIECES"


			_o44408114("piece_definitions", _o6888f2f5(packet))

		Opcodes.Update.Catalogs:
			progress_category = "UPDATER_DOWNLOADING_CATALOGS"


			var catalog_id: String = packet.read_string()
			var catalog_data: Dictionary = _o6888f2f5(packet)


			if not "catalog_definitions" in cache_data:
				cache_data["catalog_definitions"] = {}

			cache_data["catalog_definitions"][catalog_id] = catalog_data

		Opcodes.Update.PackManifest:




			if _oa694e4a4(_o6888f2f5(packet)):
				return

		Opcodes.Update.Unknown:
			Log.info("Received unknown opcode. Probably a backend error.", "Updater")


			_o81846494()

		Opcodes.Update.Complete, Opcodes.Update.Version:

			var server_major_version: String = packet.read_string()
			var server_version: String = packet.read_string()
			Log.info("Received " + ("COMPLETE" if opcode == Opcodes.Update.Complete else "VERSION") + ": server_major=" + server_major_version + " server_version=" + server_version + " cached_version=" + str(cache_data.version), "Updater")


			if opcode == Opcodes.Update.Version:
				total_updates = packet.read_int()

			var current_version_number: float = float(cache_data.version.replace(".", "").replace("-", ".").replace("v", ""))
			var server_version_number: float = float(server_version.replace(".", "").replace("-", ".").replace("v", ""))


			var client_major: String = cache_data.get("major_version", Modules.Network.GAME_VERSION)
			var bypass_logic: bool = _o635c3e71(client_major, server_major_version) > 0


			if cache_data.major_version != server_major_version or current_version_number > server_version_number:
				cache_data = {"major_version": server_major_version, "version": server_version}


			if opcode == Opcodes.Update.Complete or bypass_logic:
				set_progress(tr("UPDATER_STARTING_GAME"))

				completed = true


				cache_data["version"] = server_version

				Log.info("Saving cache with version: " + server_version, "Updater")


				Storage.save(cache_data, false, "cache.dat")

				handle_complete()

				return


	received_updates += 1
	_oe7b01a13()


	Network.send(Packets.Update, Opcodes.Update.Complete)


func handle_image_data(path: String, base64: String) -> void :

	if not "sprites" in cache_data:
		cache_data["sprites"] = {}


	cache_data["sprites"][path] = base64


func _o44408114(type: String, data: Dictionary) -> void :
	Log.info("Received update data for: " + type, "Updater")


	if not type in cache_data:
		cache_data[type] = {}


	cache_data[type] = data


func handle_complete() -> void :


	if _o0ffe94f6:
		return

	_o0ffe94f6 = true

	CrashReporter.set_boot_phase("menu_loading", true)
	CrashReporter._od6174743("updater", "complete")



	if "sprites" in cache_data:
		var paths: Array = cache_data.sprites.keys()
		var parsed: int = 0

		set_progress(tr("UPDATER_PREPARING_SPRITES"))
		set_phase_progress(_o3eb5c4fc, _o17e89814, 0.0)


		await get_tree().process_frame

		for path in paths:
			parse_sprite_data(path, cache_data.sprites[path])

			parsed += 1



			if parsed % _oa10a3446 == 0:
				set_phase_progress(_o3eb5c4fc, _o17e89814, float(parsed) / float(paths.size()))

				await get_tree().process_frame
	else:
		Log.info("No updated sprite data found.", "Updater")

	set_progress(tr("UPDATER_PREPARING_DEFINITIONS"))
	set_phase_progress(_o17e89814, _oe6cb1289, 0.0)

	await get_tree().process_frame


	_oc43e2cca("animations", Utils.animations, "animation")
	_oc43e2cca("item_definitions", Utils.item_definitions, "item")
	_oc43e2cca("set_definitions", Utils.set_definitions, "set")
	_oc43e2cca("mob_definitions", Utils.mob_definitions, "mob")
	_oc43e2cca("table_definitions", Utils.table_definitions, "drop table")
	_oc43e2cca("npc_definitions", Utils.npc_definitions, "NPC")
	_oc43e2cca("resource_definitions", Utils.resource_definitions, "resource")
	_oc43e2cca("quest_definitions", Utils.quest_definitions, "quest")
	_oc43e2cca("achievement_definitions", Utils.achievement_definitions, "achievement")
	_oc43e2cca("profile_definitions", Utils.profile_definitions, "profile")
	_oc43e2cca("pet_definitions", Utils.pet_definitions, "pet")
	_oc43e2cca(_oae1c6475, Utils.enchantment_definitions, "enchantment")
	_oc43e2cca("divinity_definitions", Utils.divinity_definitions, "divinity")
	_oc43e2cca("spells_definitions", Utils.spells_definitions, "spells")
	_oc43e2cca("ability_definitions", Utils.ability_definitions, "ability")
	_oc43e2cca("guides_definitions", Utils.guides_definitions, "guide")
	_oc43e2cca("effect_entity_definitions", Utils.effect_entity_definitions, "effect entity")
	_oc43e2cca("decoration_definitions", Utils._o78099ae8, "decoration")
	_oc43e2cca("piece_definitions", Utils.piece_definitions, "piece")


	ShowcasePack._oe2d220f0(cache_data)



	Utils._o05aad8ca()

	_oc43e2cca("catalog_definitions", Utils.catalog_definitions, "catalog")



	_o81846494()




func _o9da5b122() -> void :
	set_progress(tr("UPDATER_COMPILING_SHADERS"))

	var warmup: ShaderWarmup = ShaderWarmup.new()

	warmup.progressed.connect( func(fraction: float):
		set_phase_progress(_od85a1c84, _o2e9f9104, fraction)
	)

	add_child(warmup)

	await warmup.completed


func handle_error(packet: IncomingPacket) -> void :
	var reason: String = packet.read_string()

	error_reason = reason

	match reason:
		"limit":
			progress.text = tr("UPDATER_ERROR_LIMIT")

		"outdated":
			progress.text = tr("UPDATER_ERROR_OUTDATED")

			cache_data = {}

			Storage.save(cache_data, false, "cache.dat")

		"reloading":
			progress.text = tr("UPDATER_ERROR_RELOADING")
			error_reason = ""



			_o76b971dd(2.0)

		_:
			error_reason = ""


func parse_sprite_data(path: String, data: String) -> void :

	var path_chunks: PackedStringArray = path.split("/")


	match path_chunks[0]:
		"tilesets":
			Log.info("Processing tileset data", "Updater")
			MapParser._oe6adc159(path_chunks[-1], data)

		"interface":


			Resources._oa1313b57(path.trim_prefix("interface/"), Utils._oad8b247f(data))

		"sprites":
			Log.info("Processing character sprite data: " + path, "Updater")


			path = path.replace("sprites/", "")


			if path.begins_with("items/"):
				var item_key: String = path.replace("items/", "").replace(".png", "")

				Resources.Items[item_key] = Utils._oad8b247f(data)

				Log.info("Updated item sprite: " + item_key, "Updater")


			elif path.begins_with("trees/"):
				var tree_key: String = path.replace("trees/", "").replace(".png", "")

				Resources.Trees[tree_key] = Utils._oad8b247f(data)

				Log.info("Updated tree sprite: " + tree_key, "Updater")


			elif path.begins_with("rocks/"):
				var rock_key: String = path.replace("rocks/", "").replace(".png", "")

				Resources.Rocks[rock_key] = Utils._oad8b247f(data)

				Log.info("Updated rock sprite: " + rock_key, "Updater")


			elif path.begins_with("fishspots/"):
				var fishspot_key: String = path.replace("fishspots/", "").replace(".png", "")

				Resources.FishSpots[fishspot_key] = Utils._oad8b247f(data)

				Log.info("Updated fishspot sprite: " + fishspot_key, "Updater")


			elif path.begins_with("bushes/"):
				var bush_key: String = path.replace("bushes/", "").replace(".png", "")

				Resources.Bushes[bush_key] = Utils._oad8b247f(data)

				Log.info("Updated bush sprite: " + bush_key, "Updater")


			elif path.begins_with("projectiles/"):
				var projectile_key: String = path.replace("projectiles/", "").replace(".png", "")

				Resources.Projectiles[projectile_key] = Utils._oad8b247f(data)

				Log.info("Updated projectile sprite: " + projectile_key, "Updater")


			elif path.begins_with("pets/"):
				var pet_key: String = path.replace("pets/", "").replace(".png", "")

				Resources.Pets[pet_key] = Utils._oad8b247f(data)

				Log.info("Updated pet sprite: " + pet_key, "Updater")


			elif path.begins_with("npcs/"):
				var npc_key: String = path.replace("npcs/", "").replace(".png", "")

				Resources.NPCs[npc_key] = Utils._oad8b247f(data)

				Log.info("Updated NPC sprite: " + npc_key, "Updater")


			elif path.begins_with("mobs/"):
				var mob_key: String = path.replace("mobs/", "").replace(".png", "")

				Resources.Mobs[mob_key] = Utils._oad8b247f(data)

				Log.info("Updated mob sprite: " + mob_key, "Updater")


			elif path.begins_with("effects/"):
				var effect_key: String = path.replace("effects/", "").replace(".png", "")

				Resources.StatusEffects[effect_key] = Utils._oad8b247f(data)

				Log.info("Updated effect sprite: " + effect_key, "Updater")


			elif path.begins_with("objects/"):
				var object_key: String = path.replace("objects/", "").replace(".png", "")

				Resources.Objects[object_key] = Utils._oad8b247f(data)

				Log.info("Updated object sprite: " + object_key, "Updater")


			elif path.begins_with("decorations/"):
				var decor_key: String = path.replace("decorations/", "").replace(".png", "")

				Resources.Decorations[decor_key] = Utils._oad8b247f(data)

				Log.info("Updated decoration sprite: " + decor_key, "Updater")


			elif path.begins_with("pieces/"):
				var piece_key: String = path.replace("pieces/", "").replace(".png", "")

				Resources.Pieces[piece_key] = Utils._oad8b247f(data)

				Log.info("Updated piece sprite: " + piece_key, "Updater")


			elif path.begins_with("effectentities/"):
				var effect_entity_key: String = path.replace("effectentities/", "").replace(".png", "")

				Resources.EffectEntities[effect_entity_key] = Utils._oad8b247f(data)

				Log.info("Updated effect entity sprite: " + effect_entity_key, "Updater")


			else:
				Resources._o5d04769d(path, Utils._oad8b247f(data))


func _o6888f2f5(buffer: IncomingPacket) -> Dictionary:

	var json_string: String = buffer.read_long_string()


	if json_string == null or json_string.is_empty():
		return {}


	var json_data: Dictionary = JSON.parse_string(json_string)


	if json_data == null or json_data.size() == 0:
		return {}


	return json_data






func _oa694e4a4(manifest: Dictionary) -> bool:
	CrashReporter.set_boot_phase("updater_manifest", true)




	var patch: Dictionary = PatchManifest.select(manifest, _oa74c896d(), Platform._o410ec2bc)

	if patch.is_empty():
		clear_staged_packs()
		return false

	var file_name: String = patch.get("file", "")
	var url: String = patch.get("url", "")
	var sha256: String = patch.get("sha256", "")


	if file_name.is_empty() or url.is_empty():
		return false




	Modules.Network.PATCH_URL_BASE = url.get_base_dir().get_base_dir()








	var app_build: int = _oa74c896d()

	if not patch.has("baseline_build") or int(patch.get("baseline_build")) <= 0 or int(patch.get("baseline_build")) != app_build:
		Log.info("Content patch targets a different store build; clearing staged packs.", "Updater")
		clear_staged_packs()
		return false










	var patch_version: int = int(patch.get("version", 0))
	CrashReporter._oee990043(
		{
			"patch": {
				"major": Modules.Network.GAME_VERSION, 
				"revision": patch_version, 
				"file": file_name, 
				"sha256": sha256, 
				"baseline_build": int(patch.get("baseline_build", 0)), 
				"mount_source": "runtime", 
				"boot_pending": false
			}
		}, 
		true
	)
	CrashReporter._od6174743(
		"patch", "manifest_accepted", {"revision": patch_version, "baseline_build": app_build}
	)

	Modules.Network.MINOR_VERSION = Modules.Network.MINOR_VERSION_BASE + (("-%d" % patch_version) if patch_version >= 1 else "")


	var dest: String = "user://patches".path_join(file_name)

	if FileAccess.file_exists(dest) and FileAccess.get_sha256(dest) == sha256:



		clear_staged_packs(file_name)

		return false

	set_progress(tr("UPDATER_DOWNLOADING_UPDATE"))
	CrashReporter.set_boot_phase("updater_download", true)
	CrashReporter._od6174743("patch", "download_started", {"revision": patch_version})





	var incoming_dir: String = "user://patches/incoming".path_join(str(OS.get_process_id()))
	DirAccess.make_dir_recursive_absolute(incoming_dir)

	var tmp: String = incoming_dir.path_join(file_name)
	var request: HTTPRequest = HTTPRequest.new()

	request.use_threads = true

	add_child(request)

	request.download_file = tmp
	request.request_completed.connect(_o6ad65810.bind(request, tmp, patch))

	if request.request(url) != OK:
		Log.error("Failed to start content patch download.", "Updater")
		request.queue_free()
		_o26eb8c88()
	else:


		pack_request = request
		_odce71311 = -1

		set_phase_progress(_oc8d8541e, _o3eb5c4fc, 0.0)

	return true





func _o6ad65810(result: int, response_code: int, _headers: PackedStringArray, _body: PackedByteArray, request: HTTPRequest, tmp: String, patch: Dictionary) -> void :
	CrashReporter.set_boot_phase("updater_verify", true)
	CrashReporter._od6174743(
		"patch", "download_finished", {"result": result, "response_code": response_code}
	)


	pack_request = null

	request.queue_free()

	if result != HTTPRequest.RESULT_SUCCESS or response_code != 200:
		Log.error("Content patch download failed (result " + str(result) + ", code " + str(response_code) + ").", "Updater")
		_oc526e9b1(tmp)
		return _o26eb8c88()


	if FileAccess.get_sha256(tmp) != patch.get("sha256", ""):
		Log.error("Content patch hash mismatch; discarding.", "Updater")
		_oc526e9b1(tmp)
		return _o26eb8c88()

	var file_name: String = patch.get("file", "")
	var dest: String = "user://patches".path_join(file_name)










	var lock_held: bool = await _o7dc5a927()
	var staged: bool = _o6dae2e60(tmp, dest, patch)

	if lock_held:
		ProjectSettings.release_patches_lock()

	_oc526e9b1(tmp)

	if not staged:
		return _o26eb8c88()





	var refresh_callback: Callable = _o7204d91b.bind(file_name)

	ProjectSettings.runtime_patch_refreshed.connect(refresh_callback, CONNECT_ONE_SHOT)
	CrashReporter.set_boot_phase("updater_runtime_mount", true)
	CrashReporter._od6174743("patch", "runtime_mount_started")

	if ProjectSettings.mount_runtime_patch(dest):
		mark_patch_pending(file_name)
		Log.info("Mounted content patch " + file_name + "; refreshing loaded resources.", "Updater")
		return



	if ProjectSettings.runtime_patch_refreshed.is_connected(refresh_callback):
		ProjectSettings.runtime_patch_refreshed.disconnect(refresh_callback)

	Log.warning("Content patch " + file_name + " staged; applies on next launch.", "Updater")
	_o26eb8c88()






func _o6dae2e60(tmp: String, dest: String, patch: Dictionary) -> bool:
	var file_name: String = patch.get("file", "")




	var sig: FileAccess = FileAccess.open(dest + ".sig", FileAccess.WRITE)

	if sig == null:
		Log.error("Could not write content patch signature; keeping the current patch.", "Updater")
		return false

	sig.store_buffer(Marshalls.base64_to_raw(patch.get("signature", "")))
	sig.close()




	if DirAccess.rename_absolute(tmp, dest) != OK:
		Log.error("Could not stage content patch pack; keeping the current patch.", "Updater")
		DirAccess.remove_absolute(dest + ".sig")
		return false

	clear_staged_packs(file_name)




	var build_marker: FileAccess = FileAccess.open("user://patches/.staged_build", FileAccess.WRITE)

	if build_marker != null:
		build_marker.store_string(str(_oa74c896d()))
		build_marker.close()

	return true







func _o7dc5a927() -> bool:
	for attempt in range(25):
		if ProjectSettings.try_acquire_patches_lock():
			return true
		await get_tree().create_timer(0.05).timeout

	Log.warning("Could not acquire the user://patches lock (held by another client?); proceeding without it.", "Updater")

	return false





func _oc526e9b1(tmp: String) -> void :
	DirAccess.remove_absolute(tmp)
	DirAccess.remove_absolute(tmp.get_base_dir())













func _o7204d91b(file_name: String) -> void :
	CrashReporter.set_boot_phase("updater_runtime_refresh", true)

	var failed: PackedStringArray = _o70fc25dc()

	if not failed.is_empty():
		CrashReporter._od6174743("patch", "runtime_refresh_failed", {"file": file_name, "scripts": ", ".join(failed)})
		Log.warning("Content patch " + file_name + " could not recompile " + ", ".join(failed) + " live; restarting to apply it.", "Updater")

		_o744864cd()

		return

	CrashReporter._od6174743("patch", "runtime_refresh_completed", {"file": file_name})
	Log.info("Applied content patch " + file_name + " during the loading sequence.", "Updater")
	_o26eb8c88()





func _o70fc25dc(directory: String = _obd12875e) -> PackedStringArray:
	var failed: PackedStringArray = []
	var listing: DirAccess = DirAccess.open(directory)

	if listing == null:
		return failed

	for child in listing.get_directories():
		failed.append_array(_o70fc25dc(directory.path_join(child)))

	var seen: Dictionary = {}

	for entry in listing.get_files():
		var path: String = directory.path_join(entry.trim_suffix(".remap"))

		if path.get_extension() == "gdc":
			path = path.get_basename() + ".gd"

		if path.get_extension() != "gd" or seen.has(path):
			continue

		seen[path] = true

		if not ResourceLoader.has_cached(path):
			continue

		var script: Script = ResourceLoader.load(path) as Script

		if script != null and not script.can_instantiate() and not script.is_abstract():
			failed.append(path)

	return failed






func _o744864cd() -> void :
	DirAccess.remove_absolute("user://patches/.boot_pending." + str(OS.get_process_id()))

	CrashReporter.set_boot_phase("updater_patch_restart", true)

	if OS.has_feature("mobile"):
		completed = true

		set_progress(tr("SETTINGS_RESTART_UPDATE"))

		return

	OS.create_process(OS.get_executable_path(), OS.get_cmdline_args())
	get_tree().quit()












func _o26eb8c88() -> void :
	if not Network._o3d42e547():
		set_progress(tr("UPDATER_RECONNECTING"))
		_o328a4da4()
		return

	Network.send(Packets.Update, Opcodes.Update.Complete)



func clear_staged_packs(keep: String = "") -> void :
	var dir: DirAccess = DirAccess.open("user://patches")

	if dir == null:
		return

	dir.list_dir_begin()

	var entry: String = dir.get_next()

	while not entry.is_empty():
		if not dir.current_is_dir() and (entry.ends_with(".pck") or entry.ends_with(".pck.sig")):
			if entry != keep and entry != keep + ".sig":
				DirAccess.remove_absolute("user://patches".path_join(entry))

		entry = dir.get_next()

	dir.list_dir_end()


	if keep.is_empty():
		DirAccess.remove_absolute("user://patches/.staged_build")









func mark_patch_pending(file_name: String) -> void :
	var marker: FileAccess = FileAccess.open("user://patches/.boot_pending." + str(OS.get_process_id()), FileAccess.WRITE)

	if marker != null:
		marker.store_string(file_name)
		marker.close()




func _oa74c896d() -> int:
	return int(Modules.Network.BUILD_NUMBER)




func _o635c3e71(a: String, b: String) -> int:
	var pa: PackedStringArray = a.trim_prefix("v").split(".")
	var pb: PackedStringArray = b.trim_prefix("v").split(".")
	var n: int = max(pa.size(), pb.size())

	for i in n:
		var ca: int = int(pa[i]) if i < pa.size() else 0
		var cb: int = int(pb[i]) if i < pb.size() else 0

		if ca != cb:
			return -1 if ca < cb else 1

	return 0


func set_progress(text: String = "") -> void :
	progress.text = text






func set_phase_progress(start: float, end: float, fraction: float) -> void :
	var value: float = (start + (end - start) * clampf(fraction, 0.0, 1.0)) * 100.0



	progress_bar.value = maxf(progress_bar.value, value)


func _oe7b01a13() -> void :
	if total_updates > 0:
		received_updates = min(received_updates, total_updates)

		set_phase_progress(_oc8d8541e, _o3eb5c4fc, float(received_updates) / float(total_updates))
	else:
		total_updates = 1

	if progress_category == "UPDATER_CONNECTING":
		progress.text = tr(progress_category)
	else:
		progress.text = tr("UPDATER_CATEGORY_PROGRESS") % [tr(progress_category), received_updates, total_updates]


func _oc43e2cca(cache_key: String, target: Dictionary, label: String) -> void :
	if cache_key in cache_data:
		for key in cache_data[cache_key]:
			target[key] = cache_data[cache_key][key]


		Utils._o778be3cb += 1
	else:
		Log.info("No " + label + " data found.", "Updater")






func _oa0a6389a() -> void :
	if not Modules._o84ccface or Network.last_failure.is_empty():
		return

	_o97449678.text = Network.last_failure

	_o97449678.show()


func handle_connection_failed(_is_clean: bool) -> void :
	CrashReporter._oee990043({"network_phase": "updater_disconnected"}, true)
	CrashReporter._od6174743("network", "updater_disconnected", {"clean": _is_clean, "cause": Network.last_failure})

	if completed:
		return

	Network.unhandled_reason = "error"


	Network.unhandled_queue = []





	if error_reason.is_empty() and not retry_pending:
		Log.error("Update server unreachable: " + Network.last_failure, "Updater")

		_oa0a6389a()

		if retries < _o0dc80715:
			retries += 1

			progress.text = tr("UPDATER_RETRYING") % [retries, _o0dc80715]

			_o76b971dd(min(_oeb75546c * retries, _o0f3070c5))

			return

		progress.text = tr("UPDATER_CONNECTION_FAILED")


	if error_reason != "outdated":
		refresh_button.show()


	error_reason = ""


func handle_refresh_pressed() -> void :
	progress.text = tr("UPDATER_CONNECTING_TO_SERVER")

	refresh_button.hide()

	retries = 0

	_o328a4da4()


func handle_transition_finished() -> void :








	var status: Array = []

	while ResourceLoader.load_threaded_get_status(_o6113bfc2, status) == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		set_phase_progress(_oe6cb1289, 1.0, status[0] if not status.is_empty() else 0.0)

		await get_tree().create_timer(_oc833f28d).timeout

	set_phase_progress(_oe6cb1289, 1.0, 1.0)



	var menu: PackedScene = ResourceLoader.load_threaded_get(_o6113bfc2)

	if menu == null:

		get_tree().change_scene_to_file(_o6113bfc2)

		return

	get_tree().change_scene_to_packed(menu)


func _exit_tree() -> void :
	restore_frame_rate()





func _notification(what: int) -> void :
	if what != NOTIFICATION_APPLICATION_FOCUS_IN or not is_node_ready():
		return



	if completed or Network._o202f864b() or not (retry_pending or refresh_button.visible):
		return

	refresh_button.hide()
	set_progress(tr("UPDATER_CONNECTING_TO_SERVER"))

	retries = 0

	_o328a4da4()









func _process(_delta: float) -> void :
	if pack_request == null or not is_instance_valid(pack_request):
		return

	var downloaded: int = pack_request.get_downloaded_bytes()

	if downloaded == _odce71311:
		return

	_odce71311 = downloaded

	var total: int = pack_request.get_body_size()



	if total <= 0:
		set_progress(tr("UPDATER_DOWNLOADING_UPDATE_SIZE") % [String.humanize_size(downloaded)])
		return

	var fraction: float = clampf(float(downloaded) / float(total), 0.0, 1.0)

	set_phase_progress(_oc8d8541e, _o3eb5c4fc, fraction)

	set_progress(tr("UPDATER_DOWNLOADING_UPDATE_PROGRESS") % [
		String.humanize_size(downloaded), String.humanize_size(total), int(fraction * 100.0)
	])
