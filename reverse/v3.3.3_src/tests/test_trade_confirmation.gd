extends GutTest





















var trade: Trade


var saved_fade_duration: float = 0.0






const ITEM_KEY: String = "daggerlight"


const _oa16f4316: String = "gold"


const _o8687f8ca: String = "partner-instance"


const PARTNER_NAME: String = "Partner"


const _oe115da41: int = Modules.Enchantments.LifeSteal
const ENCHANTMENT_LEVEL: int = 3





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0



	Resources.get_item_icon(ITEM_KEY)
	Resources.get_item_icon(_oa16f4316)

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/elements/trade.tscn") as PackedScene
	trade = scene.instantiate() as Trade


	_o57cdab87(trade)

func _o8d502f94() -> void :

	trade.close(false)









func _o2c103af6(instance: String, index: int, key: String = ITEM_KEY, count: int = 1, 
		enchantments: Dictionary = {}) -> Dictionary:
	return {
		"instance": instance, 
		"index": index, 
		"key": key, 
		"count": count, 
		"enchantments": enchantments, 
		"trophy": {}
	}





func _o7d23253d(list: VBoxContainer) -> Array[TradeItemElement]:
	var rows: Array[TradeItemElement] = []

	for child in list.get_children():
		rows.append(child as TradeItemElement)

	return rows





func _o2c90ecd2(label: Label) -> Color:
	return label.get_theme_color("font_color")





func negotiate_with_changes() -> void :
	trade.display(PARTNER_NAME)

	trade.add_item(_o2c103af6(Modules.INSTANCE, 0))
	trade.add_item(_o2c103af6(_o8687f8ca, 0))

	trade._oca2c9af9("misc:ACCEPTED_TRADE")

	trade.remove_item(_o8687f8ca, 0)
	trade.add_item(_o2c103af6(_o8687f8ca, 1, _oa16f4316, 250))

	trade._o5ee0127f(Modules.TradeStage.SecondScreen)



func _odb80b3cc() -> void :
	negotiate_with_changes()

	assert_true(trade.confirmation.visible, "both accepts should raise the confirmation")
	assert_eq(trade.frame.modulate, Menu._o8efdd8d0, "the offer screen behind it should be dimmed")

	assert_eq(trade._o9cf577c5.text, Utils._o0ebc417a(PARTNER_NAME), 
		"the caption over their offer should name who the trade is with")


	var own_rows: Array[TradeItemElement] = _o7d23253d(trade._off4917b0)

	assert_eq(own_rows.size(), 1, "our own offer should be drawn as one row")
	assert_eq(own_rows[0].name_label.text, Utils._o18db31c8(ITEM_KEY).name, 
		"and the row should name the item rather than only draw it")
	assert_eq(own_rows[0].count_label.text, "1", "with the count beside the name")


	var other_rows: Array[TradeItemElement] = _o7d23253d(trade._o5bc40661)

	assert_eq(other_rows.size(), 1, "the withdrawn entry should not be drawn")
	assert_eq(other_rows[0].name_label.text, Utils._o18db31c8(_oa16f4316).name, 
		"the row should name what they swapped in")
	assert_eq(other_rows[0].count_label.text, "250", "the count is read off the payload, not the sprite")


	assert_eq(_o2c90ecd2(other_rows[0].name_label), TradeItemElement._o1cd51f87, 
		"the entry that landed after the accept should be marked")
	assert_ne(_o2c90ecd2(own_rows[0].name_label), TradeItemElement._o1cd51f87, 
		"the entry that stood before the accept should not be")

	assert_eq(_o2c90ecd2(trade._o9cf577c5), TradeItemElement._o1cd51f87, 
		"the side whose offer moved should be marked")
	assert_ne(_o2c90ecd2(trade.confirmation_offers_caption), TradeItemElement._o1cd51f87, 
		"our own side did not move, so it should not be")


	trade._o5ee0127f(Modules.TradeStage.FirstScreen)

	assert_false(trade.confirmation.visible, "the offer screen takes the confirmation down")
	assert_eq(trade.frame.modulate, Menu._o6a98f8eb, "and gives the offer screen its brightness back")

	assert_true(trade.accepted_once, "the accept still stands, so the record survives the fall back")
	assert_true(trade.other_offers_changed, "and so does the side whose offer moved")


	trade.close(false)

	assert_false(trade.accepted_once, "a closed negotiation forgets the accept")
	assert_true(trade.changed_offers.is_empty(), "and every entry it had marked")
	assert_false(trade.other_offers_changed, "and both sides of the table")
	assert_false(trade.own_offers_changed, "so nothing is left to report")



func _oda07e0ed() -> void :
	trade.display(PARTNER_NAME)

	trade.add_item(_o2c103af6(Modules.INSTANCE, 0))
	trade.add_item(_o2c103af6(_o8687f8ca, 0))

	trade._oca2c9af9("misc:ACCEPTED_TRADE")
	trade._oca2c9af9("misc:ACCEPTED_TRADE_OTHER")

	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	assert_true(trade.confirmation.visible, "the confirmation should still be raised")
	assert_true(trade.changed_offers.is_empty(), "with nothing having moved, no entry is recorded")
	assert_false(trade.own_offers_changed, "nor our own side")
	assert_false(trade.other_offers_changed, "nor theirs")

	assert_eq(_o7d23253d(trade._off4917b0).size(), 1, "our own offer should be drawn")
	assert_eq(_o7d23253d(trade._o5bc40661).size(), 1, "and so should theirs")

	for row in _o7d23253d(trade._off4917b0) + _o7d23253d(trade._o5bc40661):
		assert_ne(_o2c90ecd2(row.name_label), TradeItemElement._o1cd51f87, 
			"nothing moved, so no row should be marked")

	assert_ne(_o2c90ecd2(trade.confirmation_offers_caption), TradeItemElement._o1cd51f87, 
		"our caption should be unmarked")
	assert_ne(_o2c90ecd2(trade._o9cf577c5), TradeItemElement._o1cd51f87, 
		"and so should theirs")


func _o57fc7b59() -> void :
	trade.display(PARTNER_NAME)

	trade.add_item(_o2c103af6(Modules.INSTANCE, 0, ITEM_KEY, 1, {
		_oe115da41: {"level": ENCHANTMENT_LEVEL}
	}))

	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	var row: TradeItemElement = _o7d23253d(trade._off4917b0)[0]

	assert_true(row._o8f61da7d.visible, "an enchanted item should show its enchantments")
	assert_eq(row._o8f61da7d.text, 
		Utils._o4c60e245(_oe115da41, ENCHANTMENT_LEVEL), 
		"named and levelled the way every other surface names them")


	assert_true(trade._o6856834e.visible, 
		"a side offering nothing should say so rather than show an empty box")
	assert_false(trade._o0845d689.visible, 
		"and a side that offered something should not")


func _o74b2ba6f() -> void :
	trade.display(PARTNER_NAME)

	trade.add_item(_o2c103af6(Modules.INSTANCE, 0))
	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	var row: TradeItemElement = _o7d23253d(trade._off4917b0)[0]

	assert_false(row._o8f61da7d.visible, "a plain item has no enchantments to name")
	assert_eq(row._o8f61da7d.text, "", "and nothing left over from a previous row")



func _o76bd3634() -> void :
	trade.display(PARTNER_NAME)
	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	trade._oca2c9af9("misc:CONFIRMED_TRADE_OTHER")

	assert_eq(trade.confirmation_status_message.text, tr("misc:CONFIRMED_TRADE_OTHER"), 
		"the other player confirming should be reported on the overlay")
	assert_eq(trade.status_message.text, trade.confirmation_status_message.text, 
		"and on the offer screen underneath it")
	assert_false(trade.accepted_once, "the other side answering is not this player accepting")

	trade._oca2c9af9("misc:CONFIRMED_TRADE")

	assert_true(trade.accepted_once, "our own key is what starts the record")



func _oc32f1b5e() -> void :
	trade.display(PARTNER_NAME)

	assert_eq(trade.accept_button.text, tr("ACCEPT"), "the offer screen asks for an accept")

	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	assert_eq(trade.accept_button.text, tr("misc:TRADE_CONFIRM"), "the confirmation asks for a confirm")

	trade._o5ee0127f(Modules.TradeStage.FirstScreen)

	assert_eq(trade.accept_button.text, tr("ACCEPT"), "and the fall back asks for an accept again")



func _oa1b9133c() -> void :
	trade.display(PARTNER_NAME)
	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	trade.add_item(_o2c103af6(_o8687f8ca, 0))

	assert_false(trade.confirmation.visible, "an entry that lands closes the screen it invalidated")
	assert_eq(trade.frame.modulate, Menu._o6a98f8eb, "and the offer screen comes back bright")



func _o4422154d() -> void :
	trade.display(PARTNER_NAME)
	trade._o5ee0127f(Modules.TradeStage.SecondScreen)

	assert_true(trade._o18ba81da(), "the press should be consumed")
	assert_false(trade.confirmation.visible, "the confirmation goes down with the negotiation")
	assert_false(trade.visible, "and so does the offer screen")



func _oaf66dd53() -> void :
	for key in ["misc:TRADE_CONFIRM", "misc:TRADE_YOU_OFFER_NOTHING", "misc:TRADE_THEY_OFFER_NOTHING", 
			"misc:TRADE_LOCKED_CONFIRMATION", "misc:TRADE_ACCEPT_DELAY", "misc:CONFIRMED_TRADE", 
			"misc:CONFIRMED_TRADE_OTHER", Trade._oa16888ee, Trade._o10774c05]:
		assert_ne(tr(key), key, "%s should resolve to real copy" % key)


	for key in [Trade._oa16888ee, Trade._o10774c05]:
		assert_true(tr(key).contains("%s"), "%s should carry its placeholder" % key)



func _o5c9fe588() -> void :
	var previous: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.PAD

	trade.display(PARTNER_NAME)
	trade._o5ee0127f(Modules.TradeStage.SecondScreen)


	await get_tree().process_frame
	await get_tree().process_frame

	assert_eq(get_viewport().gui_get_focus_owner(), trade._o443824b1, 
		"the pad should land on the overlay answer rather than on an offer slot")

	InputDeviceManager.device = previous
