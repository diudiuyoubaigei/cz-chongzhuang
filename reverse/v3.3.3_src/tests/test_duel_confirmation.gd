extends GutTest






















var duel: Duel


var saved_fade_duration: float = 0.0






const ITEM_KEY: String = "daggerlight"


const _o82a4e587: String = "opp-instance"


const _o82c7c017: String = "Opponent"





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0



	Resources.get_item_icon(ITEM_KEY)

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/elements/duel.tscn") as PackedScene
	duel = scene.instantiate() as Duel


	add_child_autofree(duel)

func _o8d502f94() -> void :

	duel.close(false)






func _o2c103af6(instance: String, index: int) -> Dictionary:
	return {
		"instance": instance, 
		"index": index, 
		"key": ITEM_KEY, 
		"count": 1, 
		"enchantments": {}, 
		"trophy": {}
	}





func negotiate_with_changes() -> void :
	duel.display(_o82a4e587, _o82c7c017)

	duel._o5c8d8ee2(1 << Modules.DuelRestriction.NoFood)

	duel.add_item(_o2c103af6(Modules.INSTANCE, 0))
	duel.add_item(_o2c103af6(_o82a4e587, 0))

	duel._oca2c9af9(Modules.INSTANCE)

	duel._o5c8d8ee2((1 << Modules.DuelRestriction.NoFood) | (1 << Modules.DuelRestriction.NoWeapon))

	duel.remove_item(_o82a4e587, 0)

	duel._o5ee0127f(Modules.DuelStage.SecondScreen)





func _o2c90ecd2(label: Label) -> Color:
	return label.get_theme_color("font_color")








func filled_slots(container: ContainerNode) -> int:
	var filled: int = 0

	for child in container.grid.get_children():
		if not child.key.is_empty():
			filled += 1

	return filled



func _o72563445() -> void :
	negotiate_with_changes()

	assert_true(duel.confirmation.visible, "both accepts should raise the confirmation")
	assert_eq(duel.frame.modulate, Menu._o8efdd8d0, "the stake screen behind it should be dimmed")

	assert_eq(duel._od08edb39.text, Utils._o0ebc417a(_o82c7c017), 
		"the caption over their stakes should name who the fight is against")


	assert_eq(filled_slots(duel.confirmation_stakes), 1, "our own stake should be drawn")
	assert_eq(filled_slots(duel._o6add109c), 0, "a withdrawn stake should not be drawn")

	var own_slot: SlotElement = duel.confirmation_stakes._o7d86b3e3(duel.confirmation_stakes.container_type, 0)

	assert_not_null(own_slot, "the stake should have a slot node of its own")
	assert_eq(own_slot.key, ITEM_KEY, "and it should carry the item the server staked")


	assert_true(duel._ob1d810d6[Modules.DuelRestriction.NoFood].button_pressed, 
		"a rule agreed before the accept is still in force")
	assert_true(duel._ob1d810d6[Modules.DuelRestriction.NoWeapon].button_pressed, 
		"and so is the one added after it")
	assert_false(duel._ob1d810d6[Modules.DuelRestriction.NoShield].button_pressed, 
		"a rule nobody switched on stays unticked")


	assert_eq(_o2c90ecd2(duel._oec4de120[Modules.DuelRestriction.NoWeapon]), Duel._o1cd51f87, 
		"the rule added after the accept should be marked")
	assert_ne(_o2c90ecd2(duel._oec4de120[Modules.DuelRestriction.NoFood]), Duel._o1cd51f87, 
		"the rule that stood before the accept should not be")

	assert_eq(_o2c90ecd2(duel._od08edb39), Duel._o1cd51f87, 
		"the side whose stake was withdrawn should be marked")
	assert_ne(_o2c90ecd2(duel.confirmation_stakes_caption), Duel._o1cd51f87, 
		"our own side did not move, so it should not be")


	duel._o5ee0127f(Modules.DuelStage.FirstScreen)

	assert_false(duel.confirmation.visible, "the first screen takes the confirmation down")
	assert_eq(duel.frame.modulate, Menu._o6a98f8eb, "and gives the stake screen its brightness back")

	assert_true(duel.accepted_once, "the accept still stands, so the record survives the fall back")
	assert_true(Modules.DuelRestriction.NoWeapon in duel.changed_rules, "the rule that moved is still marked")
	assert_true(duel.other_stakes_changed, "and so is the side whose stake moved")


	duel.close(false)

	assert_false(duel.accepted_once, "a closed negotiation forgets the accept")
	assert_true(duel.changed_rules.is_empty(), "and every rule it had marked")
	assert_false(duel.other_stakes_changed, "and both sides of the table")
	assert_false(duel.own_stakes_changed, "so nothing is left to report")



func _o226976e1() -> void :
	duel.display(_o82a4e587, _o82c7c017)

	duel._o5c8d8ee2(1 << Modules.DuelRestriction.NoFood)

	duel.add_item(_o2c103af6(Modules.INSTANCE, 0))
	duel.add_item(_o2c103af6(_o82a4e587, 0))

	duel._oca2c9af9(Modules.INSTANCE)
	duel._oca2c9af9(_o82a4e587)

	duel._o5ee0127f(Modules.DuelStage.SecondScreen)

	assert_true(duel.confirmation.visible, "the confirmation should still be raised")
	assert_true(duel.changed_rules.is_empty(), "with nothing having moved, no rule is recorded")
	assert_false(duel.own_stakes_changed, "nor our own stakes")
	assert_false(duel.other_stakes_changed, "nor theirs")


	assert_eq(filled_slots(duel.confirmation_stakes), 1, "our own stake should be drawn")
	assert_eq(filled_slots(duel._o6add109c), 1, "and so should theirs")

	for restriction in duel._oec4de120:
		assert_ne(_o2c90ecd2(duel._oec4de120[restriction]), Duel._o1cd51f87, 
			"no rule moved, so rule %d should be unmarked" % restriction)

	assert_ne(_o2c90ecd2(duel.confirmation_stakes_caption), Duel._o1cd51f87, "our caption should be unmarked")
	assert_ne(_o2c90ecd2(duel._od08edb39), Duel._o1cd51f87, "and so should theirs")



func _o108b93e9() -> void :
	negotiate_with_changes()

	var changed: Label = duel._oec4de120[Modules.DuelRestriction.NoWeapon]
	var unchanged: Label = duel._oec4de120[Modules.DuelRestriction.NoFood]

	assert_eq(_o2c90ecd2(changed), Duel._o1cd51f87, "the rule that moved after the accept is drawn marked")
	assert_eq(_o2c90ecd2(unchanged), Duel._of22667a0, "a rule that held is drawn as before")
	assert_true(changed.has_theme_color_override("font_color"), "each row writes its mark onto itself")


	for row in duel._o2b755fbe.get_children() + duel._ob944195b.get_children():
		var rail_label: Label = row.get_node("Label") as Label

		assert_ne(_o2c90ecd2(rail_label), Duel._o1cd51f87, "the rail row %s should not be marked" % row.name)


	duel.close(false)
	duel.display(_o82a4e587, _o82c7c017)
	duel._o5ee0127f(Modules.DuelStage.SecondScreen)

	assert_eq(_o2c90ecd2(changed), Duel._of22667a0, "the mark should not leak into the next negotiation")



func _o9e8bf850() -> void :
	duel.display(_o82a4e587, _o82c7c017)
	duel._o5ee0127f(Modules.DuelStage.InProgress)

	assert_false(duel.visible, "the fight starting closes the panel")
	assert_eq(duel._o09ce09c7, "", "and the negotiation forgets its opponent with it")
	assert_eq(duel.fight_opponent_instance, _o82a4e587, "but the fight still knows who it is against")
	assert_true(Modules._oa9bec664, "the fight is under way")


	duel._o5ee0127f(Modules.DuelStage.None)

	assert_false(Modules._oa9bec664, "a cancelled fight is no longer in progress")
	assert_eq(duel.fight_opponent_instance, _o82a4e587, "the opponent is kept until the appearance is redrawn")

	duel._o6feb1c42()

	assert_eq(duel.fight_opponent_instance, "", "and forgotten once the fight is over")



func _oc5abf622() -> void :
	duel.display(_o82a4e587, _o82c7c017)
	duel._o5ee0127f(Modules.DuelStage.SecondScreen)

	duel._oca2c9af9(_o82a4e587)

	assert_eq(duel.confirmation_status_message.text, tr("misc:CONFIRMED_DUEL_OTHER"), 
		"the opponent confirming should be reported on the overlay")
	assert_eq(duel.status_message.text, duel.confirmation_status_message.text, 
		"and on the stake screen underneath it")



func _o4422154d() -> void :
	duel.display(_o82a4e587, _o82c7c017)
	duel._o5ee0127f(Modules.DuelStage.SecondScreen)

	assert_true(duel._o18ba81da(), "the press should be consumed")
	assert_false(duel.confirmation.visible, "the confirmation goes down with the negotiation")
	assert_false(duel.visible, "and so does the stake screen")



func _o5c9fe588() -> void :
	var previous: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.PAD

	duel.display(_o82a4e587, _o82c7c017)
	duel._o5ee0127f(Modules.DuelStage.SecondScreen)


	await get_tree().process_frame
	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), duel._o443824b1, 
		"the pad should land on the overlay answer rather than on a stake slot")

	InputDeviceManager.device = previous
