extends GutTest










const _ofcd39658: String = "res://scenes/entities/player.tscn"
const _o89ca83f6: String = "Player Animation"


const _o784326fc: int = 60000









func make_player() -> Player:
	var _0: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var _1: PlayerAnimation = _0.get_node(_o89ca83f6) as PlayerAnimation


	for _2 in [_1.shadow_sprite, _1.base_sprite, _1.mask_sprite]:
		autofree(_2)

	add_child_autofree(_0)


	for _3 in _1.equipments.values():
		autofree(_3)

	for _4 in _1.shadow_caster.layers:
		autofree(_4)

	return _0




func _obf671b84(_5: Array) -> Dictionary:
	return {
		"instance": "1-element", 
		"x": 10.0, 
		"y": 12.0, 
		"name": "Thessaly", 
		"movement_speed": 250, 
		"level": 3, 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": Modules.AccountType.Normal, 
		"name_icons": [], 
		"equipments": {}, 
		"appearance": {}, 
		"guild": {}, 
		"element_statuses": _5
	}






func _oa6d42d4b(_6: int, _7: int, _8: int = _o784326fc) -> Dictionary:
	return {"element": _6, "stacks": _7, "remaining_time": _8}





func _o11cef153(_9: Array) -> IncomingPacket:
	var _10: OutgoingPacket = OutgoingPacket.new(Packets.Entity)

	_10.write_byte(Modules.UpdateFlag.ElementStatus)
	_10.write_byte(_9.size())

	for _11 in _9:
		_10.write_byte(_11.element)
		_10.write_byte(_11.stacks)
		_10.write_int(_11.remaining_time)

	return IncomingPacket.new(_10.buffer)





func _od6701b60(_12: EntityInfo, _13: int) -> String:
	var _14: Control = _12.element_statuses.get_entry(_13)


	if not _14.visible:
		return ""

	return (_14.get_node("Count") as Label).text




func _ob9f5cdf1() -> void :
	var _15: IncomingPacket = _o11cef153([_oa6d42d4b(Enums.Element.Water, 3, 5200), _oa6d42d4b(Enums.Element.Air, 1, 900)])

	assert_eq(_15.read_byte(), Modules.UpdateFlag.ElementStatus)
	assert_eq_deep(_15._o4804e7d4(), [_oa6d42d4b(Enums.Element.Water, 3, 5200), _oa6d42d4b(Enums.Element.Air, 1, 900)])
	assert_eq(_15.remaining(), 0, "every byte of the flag is read")


func _ofba9d4c4() -> void :
	var _16: EntityController = autofree(EntityController.new())
	var _17: IncomingPacket = _o11cef153([_oa6d42d4b(Enums.Element.Fire, 5)])

	_16.handle_entity_flags(null, 1, _17)

	assert_eq(_17.remaining(), 0, "the whole flag is read")




func _o2c7949f6() -> void :
	var _18: Player = make_player()

	_18._o97410544(_obf671b84([_oa6d42d4b(Enums.Element.Water, 3), _oa6d42d4b(Enums.Element.Earth, 1)]))

	assert_true(_18.entity_info.element_statuses.visible, "the row shows")
	assert_eq(_od6701b60(_18.entity_info, Enums.Element.Water), "3", "Moist at three")
	assert_eq(_od6701b60(_18.entity_info, Enums.Element.Earth), "1", "Hardened at one")
	assert_eq(_od6701b60(_18.entity_info, Enums.Element.Air), "", "no Winded")
	assert_eq(_od6701b60(_18.entity_info, Enums.Element.Fire), "", "no In Heat")


func _o391f9690() -> void :
	var _19: Player = make_player()
	var _20: EntityController = autofree(EntityController.new())

	_19._o97410544(_obf671b84([]))

	assert_false(_19.entity_info.element_statuses.visible, "no stacks take no room")

	_20.handle_entity_flags(_19, 1, _o11cef153([_oa6d42d4b(Enums.Element.Water, 2), _oa6d42d4b(Enums.Element.Fire, 4)]))

	assert_eq(_od6701b60(_19.entity_info, Enums.Element.Water), "2")
	assert_eq(_od6701b60(_19.entity_info, Enums.Element.Fire), "4")

	_20.handle_entity_flags(_19, 1, _o11cef153([_oa6d42d4b(Enums.Element.Water, 3)]))

	assert_eq(_od6701b60(_19.entity_info, Enums.Element.Water), "3", "the count follows the flag")
	assert_eq(_od6701b60(_19.entity_info, Enums.Element.Fire), "", "a consumed status goes")

	_20.handle_entity_flags(_19, 1, _o11cef153([]))

	assert_false(_19.entity_info.element_statuses.visible, "an empty snapshot clears the row")


func _o08ddad15() -> void :
	var _21: Player = make_player()

	_21.entity_info._o3a058654([_oa6d42d4b(Enums.Element.Lightning, 2), _oa6d42d4b(Enums.Element.Air, 1, 0)])

	assert_false(_21.entity_info.element_statuses.visible, "nothing to show")


func _o6e778622() -> void :
	var _22: Player = make_player()
	var _23: Control = _22.entity_info.element_statuses.get_entry(Enums.Element.Earth)

	_22.entity_info._o3a058654([_oa6d42d4b(Enums.Element.Earth, 2, 300)])

	assert_true(_23.visible, "up while it lasts")

	await wait_seconds(0.15)

	assert_lt(_23.modulate.a, 1.0, "fading over its last stretch")

	await wait_seconds(0.3)

	assert_false(_23.visible, "gone once its time ran out")
	assert_false(_22.entity_info.element_statuses.visible, "and the empty row with it")


func _o669121eb() -> void :
	var _24: Player = make_player()
	var _25: Control = _24.entity_info.element_statuses.get_entry(Enums.Element.Fire)

	_24.entity_info._o3a058654([_oa6d42d4b(Enums.Element.Fire, 1, 300)])

	await wait_seconds(0.15)

	_24.entity_info._o3a058654([_oa6d42d4b(Enums.Element.Fire, 2)])

	await wait_seconds(0.3)

	assert_true(_25.visible, "still up after the old time ran out")
	assert_eq(_25.modulate.a, 1.0, "at full strength")


func _o444c933d() -> void :
	var _26: Player = make_player()

	_26._o97410544(_obf671b84([_oa6d42d4b(Enums.Element.Water, 5)]))
	_26.destroy()

	assert_false(_26.entity_info.element_statuses.visible, "cleared on the way back to the pool")
	assert_eq(_od6701b60(_26.entity_info, Enums.Element.Water), "")
