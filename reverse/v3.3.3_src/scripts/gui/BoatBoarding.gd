class_name BoatBoarding

extends Menu





















@onready var list: VBoxContainer = $"Frame/Container/Content/Panel/Scroll/List"


@onready var empty_label: Label = $"Frame/Container/Content/Panel/Empty"






var row_scene: PackedScene = preload("res://resources/boats/boat_boarding_element.tscn")






func _ready() -> void :
	NetEvents.vehicle_received.connect(_o4f7dd8c3)





func _o4f7dd8c3(_0: Dictionary) -> void :
	match _0.opcode:


		Opcodes.Vehicle.Nearby:
			populate(_0.hulls)



		Opcodes.Vehicle.Boarded:
			if visible:
				close()





func populate(_1: Array) -> void :
	clear_rows()

	for _2 in _1:
		var _3: BoatBoardingElement = row_scene.instantiate() as BoatBoardingElement

		list.add_child(_3)

		_3.populate(_2)
		_3.board_requested.connect(_o4f7ee144)

	empty_label.visible = _1.is_empty()



	UIManager._ocede837d(self)


func clear_rows() -> void :
	for _4 in list.get_children():
		list.remove_child(_4)
		_4.queue_free()







func _o4f7ee144(_5: String) -> void :
	var _6: Game = get_tree().current_scene as Game

	if _6 == null:
		return

	_6._o6cc9e080(_5)


func _exit_tree() -> void :
	if NetEvents.vehicle_received.is_connected(_o4f7dd8c3):
		NetEvents.vehicle_received.disconnect(_o4f7dd8c3)
