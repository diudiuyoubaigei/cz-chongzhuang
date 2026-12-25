extends GutTest















var saved_catalogue: Array = []


var saved_packer: RefCounted


var saved_fade_duration: float = 0.0






const PRE_SALE_TIER: String = "supply_ship"
const RELEASED_TIER: String = "ferry"


const FULL_PRICE: int = 6000000
const PRICE: int = 4500000
const DISCOUNT: int = 25


const MEMBERSHIP: int = Enums.SubscriptionTier.TierThree


const LADDER: Array = [
	{"discount": 10, "price": 5400000}, 
	{"discount": 15, "price": 5100000}, 
	{"discount": 15, "price": 5100000}, 
	{"discount": DISCOUNT, "price": PRICE}
]








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_catalogue = StateHub.vehicle.catalogue
	saved_packer = Network.packer


func _o8d502f94() -> void :
	StateHub.vehicle.catalogue = saved_catalogue
	Network.packer = saved_packer
	Network.send_queue.clear()

	await wait_process_frames(1)




func _ofe452643(data: Dictionary) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Vehicle, -1)

	outgoing.write_data(data)

	return IncomingPacket.new(outgoing.buffer)


func _o4de6c02a() -> Array:
	return [
		{"key": RELEASED_TIER, "price": 2500000}, 
		{"key": PRE_SALE_TIER, "price": FULL_PRICE}
	]


func _o9b99ac27() -> Dictionary:
	return {
		"count_byte": 1, 
		"key_string": PRE_SALE_TIER, 
		"discount_byte": DISCOUNT, 
		"full_int": FULL_PRICE, 
		"price_int": PRICE
	}



func _of3fec984() -> void :
	var tiers: Array = _o4de6c02a()
	var data: Dictionary = _o9b99ac27()

	data["rungs_byte"] = LADDER.size()
	data["membership_byte"] = MEMBERSHIP


	for index in range(LADDER.size()):
		data["discount_%d_byte" % index] = LADDER[index].discount
		data["price_%d_int" % index] = LADDER[index].price

	var packet: IncomingPacket = _ofe452643(data)

	VehicleHandler._o9b760723(packet, tiers)

	assert_true(tiers[1].pre_sale, "the supply ship is on pre-sale")
	assert_eq(tiers[1].discount, DISCOUNT)
	assert_eq(tiers[1].full_price, FULL_PRICE, "the listed price")
	assert_eq(tiers[1].price, PRICE, "the price the server charges")
	assert_eq(tiers[1].membership, MEMBERSHIP, "your own tier")
	assert_eq(tiers[1].ladder.size(), LADDER.size(), "a price for every tier")

	for index in range(LADDER.size()):
		assert_eq(tiers[1].ladder[index].discount, LADDER[index].discount)
		assert_eq(tiers[1].ladder[index].price, LADDER[index].price)

	assert_false(tiers[0].pre_sale, "the ferry is released")
	assert_eq(tiers[0].price, 2500000, "and keeps its own price")
	assert_eq(packet.remaining(), 0)


func _o43fde883() -> void :
	var tiers: Array = _o4de6c02a()

	VehicleHandler._o9b760723(_ofe452643(_o9b99ac27()), tiers)

	assert_true(tiers[1].pre_sale)
	assert_eq(tiers[1].price, PRICE)
	assert_true(tiers[1].ladder.is_empty(), "no ladder")
	assert_eq(tiers[1].membership, Enums.SubscriptionTier.None)


func _oaa240b86() -> void :
	var tiers: Array = _o4de6c02a()

	VehicleHandler._o9b760723(_ofe452643({}), tiers)

	assert_false(tiers[0].pre_sale)
	assert_false(tiers[1].pre_sale)
	assert_eq(tiers[1].price, FULL_PRICE, "the listed price stands")


func _oa4c04263() -> void :
	var game: Game = Game.new()

	Network.packer = IdentityPacker.new()
	Network.send_queue.clear()

	game._oa7afd5fb(PRE_SALE_TIER, PRICE)


	game.teleport_camera_timer.free()
	game.free()

	assert_eq(Network.send_queue.size(), 1)

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])

	assert_eq(packet.id, Packets.Vehicle)
	assert_eq(packet.read_byte(), Opcodes.Vehicle.Purchase)
	assert_eq(packet.read_string(), PRE_SALE_TIER)
	assert_eq(packet.read_int(), PRICE)
	assert_eq(packet.remaining(), 0)






func _o50e6e6c9(entry: Dictionary) -> RecordingCatalogue:
	var panel: BoatCatalogue = (load("res://scenes/gui/elements/boat_catalogue.tscn") as PackedScene).instantiate() as BoatCatalogue
	var host: Control = Control.new()
	var tier: Dictionary = {
		"key": PRE_SALE_TIER, "name": "Supply Ship", "owned": false, "state": Modules.BoatState.Stowed, 
		"selected": false, "livery": BoatLivery.create(), "recovery_fee": 900000, "price": FULL_PRICE
	}

	panel.set_script(RecordingCatalogue)

	host.size = Vector2(800, 600)
	add_child_autofree(host)
	host.add_child(panel)

	tier.merge(entry, true)

	StateHub.vehicle.catalogue = [tier]

	panel.select_tier(tier.key)

	return panel as RecordingCatalogue




func _o6ef3c0b0(owned: bool) -> Dictionary:
	return {
		"owned": owned, "pre_sale": true, "discount": DISCOUNT, "full_price": FULL_PRICE, "price": PRICE, 
		"membership": MEMBERSHIP, "ladder": LADDER.duplicate(true)
	}



func _oaef770d3() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(_o6ef3c0b0(false))

	assert_true(panel._oa6ed5f08.visible, "the pre-sale note shows")
	assert_eq(panel._o9892b4f7.text, tr("SHIPYARD_PRE_SALE_OFF") % DISCOUNT, "the badge names the discount")
	assert_eq(panel._ob861c57b.text, tr("SHIPYARD_PRE_SALE_BUY"), "buy now, sail once released")
	assert_true(panel._oc517e7db.visible)
	assert_true(panel._oec951923.visible, "the price per membership tier")
	assert_false(panel._oe6ba739c.visible, "in place of the single price line")
	assert_eq(panel.action_button.text, tr("BUY") + " " + Utils._odaa9ab7d(PRICE) + "g")
	assert_false(panel.action_button.disabled)

	panel.action_button.pressed.emit()

	assert_eq(panel.purchases.size(), 1, "one purchase")
	assert_eq(panel.purchases[0], {"tier": PRE_SALE_TIER, "price": PRICE}, "at the price shown")



func _o06889938() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(_o6ef3c0b0(false))

	for index in range(LADDER.size()):
		var row: HBoxContainer = panel._o43e4ba80[index]
		var value: Label = row.get_node("Value")

		assert_true(row.visible)
		assert_eq((row.get_node("Discount") as Label).text, tr("SHIPYARD_DISCOUNT_OFF") % LADDER[index].discount)
		assert_eq(value.text, Utils._odaa9ab7d(LADDER[index].price) + "g")
		assert_eq(value.has_theme_color_override("font_color"), index == MEMBERSHIP, "only your own tier is yellow")


		var icon: TextureRect = row.get_node("Icon")

		assert_eq(icon.texture != null, index != Enums.SubscriptionTier.None, "each membership tier wears its icon")

	var none: Label = panel._o43e4ba80[Enums.SubscriptionTier.None].get_node("Key")
	var top: Label = panel._o43e4ba80[MEMBERSHIP].get_node("Key")

	assert_eq(top.text, tr("SHIPYARD_YOUR_PRICE") % tr("SHIPYARD_MEMBERS_TIER_3"), "your own tier says so")
	assert_eq(none.text, "SHIPYARD_MEMBERS_NONE", "the others keep their title")

	StateHub.vehicle.catalogue[0].membership = Enums.SubscriptionTier.None
	panel.select_tier(PRE_SALE_TIER)

	assert_eq(none.text, tr("SHIPYARD_YOUR_PRICE") % tr("SHIPYARD_MEMBERS_NONE"), "the mark moves to your new tier")
	assert_true(none.has_theme_color_override("font_color"))
	assert_eq(top.text, "SHIPYARD_MEMBERS_TIER_3", "and leaves the old one")
	assert_false(top.has_theme_color_override("font_color"))



func _oa2bc88e2() -> void :
	var entry: Dictionary = _o6ef3c0b0(false)

	entry.ladder = []

	var panel: RecordingCatalogue = _o50e6e6c9(entry)

	assert_false(panel._oec951923.visible)
	assert_true(panel._oe6ba739c.visible)
	assert_eq(panel._oc3c011a7.text, tr("Supply Ship"), "named for the hull")
	assert_true(panel._o7141855d.visible, "the listed price shows")
	assert_eq(panel._o7141855d.text, "[s]%sg[/s]" % Utils._odaa9ab7d(FULL_PRICE), "struck through")
	assert_eq(panel._o6cc54289.text, Utils._odaa9ab7d(PRICE) + "g", "beside the price charged")



func _o9b383d68() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(_o6ef3c0b0(true))

	assert_true(panel.action_button.disabled, "no set active")
	assert_eq(panel.action_button.text, tr("SHIPYARD_PRE_SALE_LOCKED"), "the button says why")
	assert_eq(panel._ob861c57b.text, tr("SHIPYARD_PRE_SALE_OWNED"))
	assert_true(panel._oa6ed5f08.visible, "the badge stays for its refits")
	assert_false(panel._oc517e7db.visible, "nothing left to buy it for")
	assert_true(panel.upgrades_group.visible, "it can still be refitted")

	panel._o6cfc36be()

	assert_eq(panel.purchases.size(), 0, "a stale press buys nothing")


func _o14b1cc43() -> void :
	var entry: Dictionary = _o6ef3c0b0(true)

	entry.state = Modules.BoatState.Adrift

	var panel: RecordingCatalogue = _o50e6e6c9(entry)

	assert_eq(panel.action_button.text, tr("SHIPYARD_RECOVER") % (Utils._odaa9ab7d(900000) + "g"))
	assert_false(panel.action_button.disabled)


func _o9986e53d() -> void :
	var entry: Dictionary = _o6ef3c0b0(false)

	entry.discount = 0
	entry.price = FULL_PRICE

	var panel: RecordingCatalogue = _o50e6e6c9(entry)

	assert_eq(panel._o9892b4f7.text, tr("SHIPYARD_PRE_SALE"))
	assert_false(panel._o7141855d.visible, "no listed price to strike")
	assert_eq(panel._o6cc54289.text, Utils._odaa9ab7d(FULL_PRICE) + "g")


func _oa899b359() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9({"pre_sale": false})

	assert_true(panel._oe6ba739c.visible)
	assert_false(panel._oec951923.visible, "no tier prices")
	assert_false(panel._o7141855d.visible)
	assert_eq(panel._oc3c011a7.text, tr("Supply Ship"))
	assert_eq(panel._o6cc54289.text, Utils._odaa9ab7d(FULL_PRICE) + "g")


func _o0bcba154() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9({"owned": true, "pre_sale": false})

	assert_false(panel._oa6ed5f08.visible)
	assert_false(panel._o7141855d.visible)
	assert_false(panel._oec951923.visible, "no tier prices")
	assert_eq(panel.action_button.text, tr("SHIPYARD_SELECT"))
	assert_false(panel.action_button.disabled)





func _o6efb0c98() -> void :
	var row: BoatElement = (load("res://resources/boats/boat_element.tscn") as PackedScene).instantiate() as BoatElement

	add_child_autofree(row)

	row.populate({"key": PRE_SALE_TIER, "name": "Supply Ship", "owned": false, "selected": false, 
		"state": Modules.BoatState.Stowed, "pre_sale": true, "price": PRICE})

	assert_eq(row.state_label.text, tr("SHIPYARD_PRE_SALE"))
	assert_true(row.state_label.has_theme_color_override("font_color"), "drawn in gold")

	row.populate({"key": RELEASED_TIER, "name": "Ferry", "owned": false, "selected": false, 
		"state": Modules.BoatState.Stowed, "pre_sale": false, "price": 2500000})

	assert_eq(row.state_label.text, Utils._odaa9ab7d(2500000) + "g")
	assert_false(row.state_label.has_theme_color_override("font_color"), "the gold goes with it")

	row.populate({"key": PRE_SALE_TIER, "name": "Supply Ship", "owned": true, "selected": false, 
		"state": Modules.BoatState.Stowed, "pre_sale": true, "price": PRICE})

	assert_eq(row.state_label.text, tr("SHIPYARD_OWNED"), "bought, it reads as owned")








class RecordingCatalogue extends BoatCatalogue:

	var purchases: Array[Dictionary] = []





	func send_purchase(tier: String, price: int) -> void :
		purchases.append({"tier": tier, "price": price})


	func _o7cca90d3() -> bool:
		return true


class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
