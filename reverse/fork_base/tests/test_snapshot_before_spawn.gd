extends GutTest













var handler: Handler
var game: Game
var controller: EntityController






const INSTANCE: String = "3-snapshot"


const _o7b6e7db4: Vector2 = Vector2(12.5, 20.0)






func _o7594f807() -> void :
	game = Game.new()
	controller = EntityController.new()

	game.entities = controller
	controller.game = game

	handler = Handler.new(game)
	game.handler = handler


func _o8d502f94() -> void :
	Network._on_data.disconnect(handler._o1e4cd740)

	handler.free()
	controller.free()
	game.free()


func _o20780439() -> IncomingPacket:
	var _0: OutgoingPacket = OutgoingPacket.new(Packets.Movement, Opcodes.Movement.Position)

	_0.write_data({
		"instance_string": INSTANCE, 
		"x_int": roundi(_o7b6e7db4.x * 100.0), 
		"y_int": roundi(_o7b6e7db4.y * 100.0), 
		"timestamp_long": 0, 
		"sequence_short": 7, 
		"acknowledged_short": -1, 
		"velocity_x_short": 0, 
		"velocity_y_short": 0, 
		"moving_u8": 0, 
		"orientation_s8": 0
	})

	return IncomingPacket.new(_0.buffer)


func _o6fa2c752() -> void :
	handler.handle_movement(_o20780439())

	assert_true(controller.pathing_queue.has(INSTANCE), "the snapshot is kept for the mob")

	var _1: Character = autofree(Character.new()) as Character

	_1.instance = INSTANCE
	_1._o6271739c(Modules.MovementMode.Grid, null)

	controller.track_entity(INSTANCE, _1)
	controller._o26a4d90e(_1, {"timestamp": -1, "path": []})

	var _2: Array = _1.movement_controller.movement_queue

	assert_false(controller.pathing_queue.has(INSTANCE), "the kept snapshot is spent")
	assert_false(_2.is_empty(), "the snapshot is on the mob's timeline")

	if not _2.is_empty():
		assert_eq(_2[-1].position, _o7b6e7db4 * MapParser.tile_size, "at the server's position")
