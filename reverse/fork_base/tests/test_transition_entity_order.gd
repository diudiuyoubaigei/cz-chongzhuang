extends GutTest









var controller: EntityController = null
var game: FakeGame = null






const PARTNER: String = "1-partner"
const _o3b973c94: String = "1-stranger"






func _o7594f807() -> void :
	game = FakeGame.new()
	controller = EntityController.new()
	controller.game = game


func _o8d502f94() -> void :
	controller.free()
	game.free()





func _ocdcce22e(_0: String) -> Dictionary:
	return {"instance": _0, "type": Modules.EntityType.Player, "x": 10, "y": 10}



func _ofe9f0e8b(_1: Dictionary) -> String:
	return _1.info.instance if _1.type == Opcodes.EntityOpcode.Spawn else _1.instance

func _o9d2c7cc4() -> void :
	controller._o414cf57c({"instance": PARTNER})
	controller._od375ac2d(_ocdcce22e(PARTNER))

	assert_eq(controller.entity_queue.size(), 0, "The respawn ran ahead of the despawn it follows.")
	assert_eq(controller.transition_queue.size(), 2)

	game.transition._o498b59b1 = false
	controller._o3a4bd31c()

	assert_eq(controller.transition_queue.size(), 0)
	assert_eq(controller.entity_queue.size(), 2)
	assert_eq(controller.entity_queue[0].type, Opcodes.EntityOpcode.Despawn, "The despawn must land first.")
	assert_eq(controller.entity_queue[1].type, Opcodes.EntityOpcode.Spawn, "The respawn must land last, so the partner stays drawn.")
	assert_eq(_ofe9f0e8b(controller.entity_queue[1]), PARTNER)

func _o4f4a1903() -> void :
	controller._o414cf57c({"instance": PARTNER})
	controller._od375ac2d(_ocdcce22e(PARTNER))
	controller._o414cf57c({"instance": PARTNER})

	controller._o3a4bd31c()

	assert_eq(controller.entity_queue.size(), 3)
	assert_eq(controller.entity_queue[2].type, Opcodes.EntityOpcode.Despawn, "A partner who left again must end up gone.")

func _o736bcc40() -> void :
	controller._o414cf57c({"instance": PARTNER})
	controller._od375ac2d(_ocdcce22e(_o3b973c94))

	assert_eq(controller.entity_queue.size(), 1, "A spawn with nothing held for it draws behind black as before.")
	assert_eq(_ofe9f0e8b(controller.entity_queue[0]), _o3b973c94)
	assert_eq(controller.transition_queue.size(), 1)

func _odffc2f69() -> void :
	game.teleport_reveal_pending = true

	controller._o414cf57c({"instance": PARTNER})

	assert_eq(controller.transition_queue.size(), 0, "The landing's black outlives the reveal that drains this queue.")
	assert_eq(controller.entity_queue.size(), 1)






class FakeTransition:
	extends RefCounted

	var _o498b59b1: bool = true


	func _offc6b028() -> bool:
		return _o498b59b1


class FakeGame:
	extends Node2D

	var transition: FakeTransition = FakeTransition.new()

	var teleport_reveal_pending: bool = false


	func _o4610398e() -> bool:
		return transition._offc6b028() and not teleport_reveal_pending
