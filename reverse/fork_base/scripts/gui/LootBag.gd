class_name LootBag

extends Menu








@onready var loot_bag_grid: GridContainer = $"Frame/Container/Content/Container/Left/Bag Frame/Scroll/Grid"


@onready var take_all_button: Button = $"Frame/Container/Content/Container/Left/Take All"






var inventory: ContainerNode


var slot_element: PackedScene = preload("res://resources/slot_element.tscn")






func _ready() -> void :
	take_all_button.text = tr("TAKE_ALL")




func display(_0: Array) -> void :



	for _1 in loot_bag_grid.get_children():
		loot_bag_grid.remove_child(_1)
		_1.queue_free()


	for _2 in _0:

		var _3: SlotElement = slot_element.instantiate() as SlotElement

		loot_bag_grid.add_child(_3)

		var _4 = _2.key.contains("_noted")

		if _4:
			_2.key = _2.key.replace("_noted", "")


		_3.index = _2.index


		_3._o68835b94(_2.key, _2.count, _2.enchantments, _4)


		_3.pressed.connect(_of3cff5f3.bind(_2.index))


	var _5: bool = visible and not fading_out


	super.open()


	if not _5:
		AudioController.play_sfx_requested.emit("misc/inventory_open", Vector2.ZERO)




func close(_6 = null) -> void :
	if visible and not fading_out:
		AudioController.play_sfx_requested.emit("misc/inventory_close", Vector2.ZERO)

	super.close()



func _o3be3e8a5(_7: int) -> void :
	var _8: SlotElement = _o43968dbb(_7)



	if _8:
		loot_bag_grid.remove_child(_8)
		_8.queue_free()



	if loot_bag_grid.get_child_count() == 0:
		close()



func _o43968dbb(_9: int) -> SlotElement:
	for _10 in loot_bag_grid.get_children():
		var _11: SlotElement = _10 as SlotElement

		if _11.index == _9:
			return _11

	return null


func _oce8466ad(_12: ContainerNode) -> void :
	inventory = _12



func _of3cff5f3(_13: int) -> void :
	Network.send(Packets.LootBag, Opcodes.LootBag.Take, {
		"index_short" = _13
	})


func handle_take_all() -> void :
	Network.send(Packets.LootBag, Opcodes.LootBag.TakeAll)


func _input(_14: InputEvent) -> void :

	if not visible:
		return

	if _14.is_action_pressed("loot_all"):
		handle_take_all()
