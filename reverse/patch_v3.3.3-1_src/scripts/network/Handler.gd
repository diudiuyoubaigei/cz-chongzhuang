class_name Handler

extends Node2D











var game: Game


var _ob2707b37: int = Time.get_ticks_msec() + _oecba277f


var parser: NetworkParser = NetworkParser.new()





var welcoming: bool = false



var _o69a31565: PacketRegistry = PacketRegistry.new()






const _o50bf5e51: float = 5.0


const _oecba277f: int = 10000


const _o7a44db97: float = 0.6






func _init(game_instance: Game) -> void :
	name = "Network Handler"
	game = game_instance


	_o69a31565._o49b9d163()


	Network._on_data.connect(_o1e4cd740)



func _o1e4cd740(packet: IncomingPacket) -> void :

	if packet.id != Packets.Welcome and packet.id != Packets.Error and not Network.unhandled_queue.is_empty():
		packet.live = true

		Network.unhandled_queue.append(packet)

		return

	handle_data(packet)




func handle_data(packet: IncomingPacket) -> void :

	if welcoming and packet.id != Packets.Welcome:
		Network.unhandled_queue.append(packet)

		return



	if _o69a31565._o4a24df70(packet):
		return









	match packet.id:
		Packets.Movement:
			handle_movement(packet)

		Packets.Update:
			handle_update(packet)

		Packets.Map:
			handle_map(packet)

		Packets.Error:
			handle_error(parser._o1a051dca(packet))

		Packets.Connected:
			handle_connected()

		Packets.Handshake:
			handle_handshake(parser._o1a051dca(packet), packet._o9046cb65)

		Packets.Welcome:
			handle_welcome(parser._o1a051dca(packet))

		Packets.Network:
			handle_network(parser._o1a051dca(packet), packet._o9046cb65)

		Packets.DisplayNamePrompt:
			handle_display_name_prompt(parser._o1a051dca(packet))

		Packets.InfoDisclaimer:
			game.interface.disclaimer_prompt._ob43a8916()

		Packets.BugReport:
			handle_bug_report(packet)


func handle_error(info: Dictionary) -> void :
	Network.close()
	Network.unhandled_reason = info.error_code



func handle_connected() -> void :
	game.interface._oa83e2b69.hide()


	Network.send(Packets.Handshake, -1, {
		"gVer_string" = Modules.Network.GAME_VERSION, 
		"userAgent_string" = OS.get_unique_id() + "_" + OS.get_name()
	})




func handle_handshake(info: Dictionary, receive_time: int = -1) -> void :

	game.entities.entities.erase(Modules.INSTANCE)

	Log.info("Received handshake packet: " + str(info.instance) + " " + str(info.server_id) + " " + str(info.server_time), "Network")


	Modules.INSTANCE = info.instance
	Modules._o883cb6b7 = info.server_id
	Network._oa50f2291(int(info.server_time), receive_time)


	game.player.instance = Modules.INSTANCE
	game.interface._oa83e2b69.hide()


	game.entities.entities[Modules.INSTANCE] = game.player


	game.interface.hide_all()


	game.diurnal_cycle = Modules.DiurnalCycles.Day
	game._od4abb02e = Modules.DiurnalCycles.Unset


	Network._o39fd4773()



	if Network._od2c4a290():
		Network.close()
		Network.unhandled_reason = "tokenmissing" if Network.game_access_token.is_empty() else "sessionexpired"
		return


	StateHub._o21be16e8()



	Network.send(Packets.Login, Opcodes.Login.Token, {
		"access_token_string" = Network.game_access_token, 
		"username_string" = Modules.USERNAME, 
		"timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb
	})




func handle_welcome(info: Dictionary) -> void :

	welcoming = true




	if not game.map._o4d0eeb1d:
		var cache_timeout: SceneTreeTimer = game.get_tree().create_timer(_o50bf5e51)
		while not game.map._o4d0eeb1d and cache_timeout.time_left > 0.0:
			await game.get_tree().process_frame

		if not game.map._o4d0eeb1d:
			Log.warning("Map cache load did not complete in time; sending READY without it.", "Network")



			game.map._o36c6119e = true


	game.map._o07a4511a(info.username)


	game.map._o975aac7e(info.map_version)

	Network.send(Packets.Ready, -1, {
		"userAgent_string" = OS.get_unique_id() + "_" + OS.get_name(), 
		"mapVersion_long" = game.map.cache_data.version, 
		"regionsCached_short_array" = game.map._ofefdfcfe, 
		"movementMode_byte" = Modules.GameSettings.movement_mode
	})


	game.entities.clean()


	if game.fishing_cast != null:
		game.fishing_cast.clear()



	StateHub._ocb1277de()


	Modules.USERNAME = info.username
	Modules.DISPLAY_NAME = info.name
	Modules.PVP = info.pvp
	Modules._o5e6ea8bc = false
	Modules._o3921a4bc = {}


	Modules.ADMIN = info.rank == Modules.Ranks.Admin or info.rank == Modules.Ranks.HollowAdmin
	Modules.RANK = info.rank
	Modules.ACCOUNT_TYPE = info.account_type


	Modules._o7f1a07bb = info.email_verified


	Modules.BUG_POINTS = info.bug_points
	Modules._o10b95f47 = info.bug_report_unread
	Modules._o12b35149 = info.bug_report_ban_expiry


	StateHub.player.apply(info)



	game.player._o97410544(info)






	game.camera.reset_smoothing()


	game.player._o70ed819d()._obf551629()


	game.map.cache_data.version = info.map_version


	game.interface.chatbox._o41d01876(game.player._o7cca90d3())


	game.interface.settings._o94594aaf()
	game.interface.settings._o0358a003()


	game.interface.character_customization.sync(info.appearance)


	game.interface.world_map.set_map_position(game.player.grid_position)


	game.interface.housing._o7bdd5628()



	var equipments: Array[Dictionary] = game.player._o6787fa8e()

	StateHub.equipment.apply({"equipments": equipments})


	game.interface._o672a5163(equipments, game.player._oa562541a())


	game._o99b8dd69()

	Log.info(Modules.DISPLAY_NAME + " has successfully logged in.", "Network")


	Payment.query_purchases()


	if Modules.DISPLAY_NAME.strip_edges().is_empty() or Utils._oc51bb254(Modules.DISPLAY_NAME):
		game.interface.display_name_prompt._ob43a8916()

	game.is_ready = true


	welcoming = false


	game.interface._of709ac1c()




func handle_map(packet: IncomingPacket) -> void :
	game.map._oa7fd49e2(packet)


func handle_display_name_prompt(info: Dictionary) -> void :
	match info.opcode:
		Opcodes.DisplayName.Accepted:
			game.interface.display_name_prompt.handle_accepted(info.name)
		Opcodes.DisplayName.Rejected:
			game.interface.display_name_prompt._oc78d1579(info.message)



func handle_bug_report(packet: IncomingPacket) -> void :
	packet.mark()

	match packet.read_byte():
		Opcodes.BugReport.List:
			handle_bug_report_list(packet)
		Opcodes.BugReport.Detail:
			handle_bug_report_detail(packet)
		Opcodes.BugReport.Intake:
			handle_bug_report_intake(packet)


func handle_bug_report_intake(packet: IncomingPacket) -> void :
	var paused: bool = packet.read_boolean()
	var platforms: Dictionary = {}
	var blocks: Array = []
	var platform_count: int = packet.read_unsigned_byte()

	for i in range(platform_count):
		var platform: String = packet.read_string()
		var platform_paused: bool = packet.read_boolean()

		platforms[platform] = {"paused": platform_paused, "min_version": packet.read_string()}

	var block_count: int = packet.read_unsigned_short()

	for i in range(block_count):
		var version: String = packet.read_string()

		blocks.append({"version": version, "platform": packet.read_string()})

	Modules._o75319dec = {"paused": paused, "platforms": platforms, "blocks": blocks}

	if game.interface != null and is_instance_valid(game.interface.settings):
		game.interface.settings._o33a47715()


func handle_bug_report_list(packet: IncomingPacket) -> void :
	var balance: int = packet.read_int()
	var ban_expiry: int = packet.read_long()


	var offset: int = packet.read_unsigned_short()
	var total: int = packet.read_unsigned_short()
	var unread: int = packet.read_unsigned_short()

	var reports: Array = []
	var count: int = packet.read_short()

	for i in range(count):
		reports.append({
			"id": packet.read_string(), 
			"type": packet.read_string(), 
			"status": packet.read_string(), 
			"created_at": packet.read_long(), 
			"description": packet.read_string(), 
			"severity": packet.read_string(), 
			"points": packet.read_unsigned_short(), 
			"unread": packet.read_boolean()
		})

	game.interface.settings._o07eb76cd(reports, balance, ban_expiry, offset, total, unread)


func handle_bug_report_detail(packet: IncomingPacket) -> void :
	var detail: Dictionary = {
		"id": packet.read_string(), 
		"type": packet.read_string(), 
		"status": packet.read_string(), 
		"created_at": packet.read_long(), 
		"description": packet.read_string(), 
		"severity": packet.read_string(), 
		"points": packet.read_unsigned_short()
	}

	var messages: Array = []
	var count: int = packet.read_short()

	for i in range(count):
		messages.append({
			"sender": packet.read_byte(), 
			"body": packet.read_string(), 
			"created_at": packet.read_long()
		})

	detail["messages"] = messages

	game.interface.settings.handle_bug_report_detail(detail)




func handle_movement(packet: IncomingPacket) -> void :

	packet.mark()


	var opcode: int = packet.read_byte()


	if opcode == Opcodes.Movement.Orientation:
		var facing: int = packet.read_byte()




		if not game.player.movement_controller.is_moving():
			game.player.set_orientation(Orientation._o124704dc(facing))

		return

	var instance: String = packet.read_string()

	_o66070ef7(opcode, instance, packet)


func _o66070ef7(opcode: int, instance: String, packet: IncomingPacket) -> void :
	match opcode:
		Opcodes.Movement.Speed:
			var movement_speed: int = packet.read_short()
			var entity = game.entities.find(instance)


			if not entity:
				return game.entities._o425756b5(instance, packet)

			entity._o77d44b6a(movement_speed)

		Opcodes.Movement.Stop:
			var entity = game.entities.find(instance)


			if not entity:
				return game.entities._o425756b5(instance, packet)


			var x: int = packet.read_short()
			var y: int = packet.read_short()


			var control_sequence: int = packet.read_short() if packet.remaining() >= 2 else -1


			if instance == Modules.INSTANCE and entity.movement_controller:
				entity.movement_controller._o6fcc39d4(control_sequence)


			if entity.dead:
				return



			if instance == Modules.INSTANCE:





				if x != -1 and y != -1 and not StateHub.vehicle._oc2444c2a():
					var landing: Vector2i = Vector2i(x, y)

					if entity.grid_position.distance_to(landing) > 1.0:
						entity.set_grid_position(landing)
						entity._o9205be2e(landing)



				entity.movement_controller.stop(true, true)


				if not entity._obfc5c6d1():
					entity.animation.play("idle")


				entity.movement_controller.send_position_immediately()
			elif entity.movement_controller and entity.movement_controller._o8efbbaba:


				return
			elif x != -1 and y != -1:
				var path: Array[Vector2i] = game.map._o787554f5(entity.grid_position, Vector2i(x, y))

				entity.move(path)
			else:
				entity.movement_controller.stop_gracefully()

		Opcodes.Movement.Teleport:
			var with_animation: bool = packet.read_boolean()
			var fast: bool = packet.read_boolean()
			var reset_region: bool = packet.read_boolean()
			var style: int = packet.read_byte() if packet.remaining() >= 1 else Enums.TeleportStyle.Plain

			game._oe10d4152 = reset_region


			game.teleport_camera_timer.stop()


			game.player._o4d215524()


			game.clear_target()


			game.player.movement_controller.stop(false)





			if with_animation and style != Enums.TeleportStyle.Plain:

				game.region_gated_transition = reset_region
				game._o8d7a3298 = true
				game.get_tree().create_timer(_o7a44db97).timeout.connect(_o7b1a2380.bind(fast, 2 if reset_region else 1))
			elif with_animation:
				game.region_gated_transition = reset_region
				game.transition.start(true, fast, true, 2 if reset_region else 1)
			else:

				game.player._o8c27f448()


			game.interface.hide_all()


			Cursor.update()


		Opcodes.Movement.Move:
			var entity = game.entities.find(instance)
			var x: int = packet.read_short()
			var y: int = packet.read_short()

			if not entity or entity.dead:
				return

			entity.set_grid_position_internal(Vector2i(x, y))

		Opcodes.Movement.Position:
			var entity = game.entities.find(instance)
			var pos_x: float = packet.read_int() / 100.0
			var pos_y: float = packet.read_int() / 100.0
			var server_timestamp: int = packet.read_long()
			var snapshot_sequence: int = -1
			var acknowledged_input_sequence: int = -1
			var snapshot_velocity: Vector2 = Vector2.ZERO
			var snapshot_moving: bool = true
			var snapshot_orientation: int = -1
			var has_snapshot_state: bool = packet.remaining() >= 10


			if has_snapshot_state:
				snapshot_sequence = packet.read_short()
				acknowledged_input_sequence = packet.read_short()
				snapshot_velocity = Vector2(packet.read_short(), packet.read_short()) / 100.0
				snapshot_moving = (packet.read_unsigned_byte() & 1) != 0
				snapshot_orientation = packet.read_byte()


			if not entity:
				return game.entities._o425756b5(instance, packet)


			if entity.dead:
				return

			var world_position: Vector2 = Vector2(pos_x * MapParser.tile_size, pos_y * MapParser.tile_size)

			if not entity.movement_controller:
				return


			if instance == Modules.INSTANCE:


				if StateHub.vehicle._oc2444c2a():
					return

				if has_snapshot_state:
					entity.movement_controller._od9b7c0cd(
						acknowledged_input_sequence, 
						world_position, 
						snapshot_moving
					)
				return

			var local_timestamp: float = Network._o8b3f8ebb(server_timestamp)

			if has_snapshot_state:
				entity.movement_controller.enqueue_snapshot(
					world_position, 
					local_timestamp, 
					snapshot_sequence, 
					snapshot_velocity * MapParser.tile_size, 
					snapshot_moving, 
					snapshot_orientation
				)
			else:
				entity.movement_controller._oc0c2930a(world_position, local_timestamp)

			entity.set_grid_position_internal(Vector2i(int(pos_x), int(pos_y)))

		Opcodes.Movement.Interpolate:

			var corr_x: int = packet.read_short()
			var corr_y: int = packet.read_short()
			var corrected_position: Vector2 = MapParser._o66ae2dbe(Vector2i(corr_x, corr_y))
			var correction_seq: int = -1
			var error_magnitude: float = 0.0
			var has_correction_metadata: bool = packet.remaining() >= 3


			if has_correction_metadata:
				correction_seq = packet.read_short()
				var error_byte: int = packet.read_unsigned_byte()
				error_magnitude = error_byte / 10.0


			if has_correction_metadata and packet.remaining() >= 8:
				var exact_x: float = packet.read_int() / 100.0
				var exact_y: float = packet.read_int() / 100.0
				corrected_position = Vector2(exact_x, exact_y) * MapParser.tile_size

			var controller = game.player.movement_controller


			if StateHub.vehicle._oc2444c2a():
				return

			if has_correction_metadata and controller:

				if MovementController.is_sequence_newer(correction_seq, controller.last_correction_seq):
					controller.last_correction_seq = correction_seq
					controller._ob1a46589(corrected_position, error_magnitude)
			else:

				game.player.position = game.player.position.lerp(corrected_position, 0.5)

		Opcodes.Movement.Path:
			var entity = game.entities.find(instance)
			var timestamp: int = packet.read_long()
			var raw_path: Array = packet._oc59a9964()


			if raw_path.size() < 1:
				return


			if not entity:
				return game.entities._o0a9c3e69(instance, timestamp, packet)


			if entity.dead:
				return

			var path: Array[Vector2i] = Utils._o7c75ddb5(raw_path)


			if instance == Modules.INSTANCE:
				game.player._o9d747ab6(path)
				return


			var path_data: Dictionary = {
				"timestamp": timestamp, 
				"path": path, 
				"speed_per_tile": entity.speed_per_tile
			}

			entity.move_synced(path_data)





func _o7b1a2380(fast: bool, elements: int) -> void :
	game._o8d7a3298 = false
	game.transition.start(true, fast, true, elements)






func handle_network(info: Dictionary, receive_time: int = -1) -> void :
	match info.opcode:
		Opcodes.Network.Ping:
			game.interface.settings._o92581623(int(info.value))



			Network._o26ab98a5(int(info.value))


			if info.has("server_time"):
				Network._oa50f2291(int(info.server_time), receive_time)

			Network.send(Packets.Network, Opcodes.Network.Pong)

		Opcodes.Network.Sync:
			var sequence: int = int(info.value)


			var server_time: int = int(info.server_time)

			Network._oa50f2291(server_time, receive_time)


			Network.send(Packets.Network, Opcodes.Network.Sync, {
				"value_short": sequence, 
				"timestamp_long": Time.get_ticks_msec()
			})



func handle_update(packet: IncomingPacket) -> void :

	var update_count: int = packet.read_short()


	for i in range(update_count):

		var instance: String = packet.read_string()


		game.entities._o2869cf70(instance, packet)
