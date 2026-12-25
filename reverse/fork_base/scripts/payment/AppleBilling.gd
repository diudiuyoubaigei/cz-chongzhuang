class_name AppleBilling

extends Node









const _oa15af934: int = 6


const _ocbea1bd4: int = 9






var in_app_purchase


var products: Array[String] = [
	"k.tokens.15", 
	"k.tokens.45", 
	"k.tokens.135", 
	"k.tokens.315", 
	"k.tokens.715", 
	"k.tokens.1550", 
	"k.lootbox.weapons", 
	"k.lootbox.pets", 
	"k.lootbox.outfits", 
	"k.lootbox.backslot", 
	"k.membership.tier.1", 
	"k.membership.tier.2", 
	"k.membership.tier.3", 
	"k.membership.tier.1.monthly", 
	"k.membership.tier.2.monthly", 
	"k.membership.tier.3.monthly", 
	"k.membership.tier.1.yearly", 
	"k.membership.tier.2.yearly", 
	"k.membership.tier.3.yearly"
]


var _o2260e8cc: Dictionary = {}






func _ready() -> void :
	in_app_purchase = Utils.get_plugin("InAppPurchase")


	if in_app_purchase == null:
		Log.error("InAppPurchase plugin not available.", "Payment")
		return

	in_app_purchase.in_app_purchase_fetch_success.connect(_o339160f7)
	in_app_purchase.in_app_purchase_fetch_error.connect(_o408851ea)
	in_app_purchase.in_app_purchase_success_with_transaction.connect(_o59be59c2)
	in_app_purchase.in_app_purchase_error.connect(_od120fa0f)
	in_app_purchase.in_app_purchase_restore_success.connect(_o2a804e75)
	in_app_purchase.in_app_purchase_restore_error.connect(_o4cfdf1f4)

	in_app_purchase.fetchProducts(products)


func _o339160f7(_0: Array) -> void :
	Log.info("Fetched %d products." % _0.size(), "Payment")
	for _1 in _0:

		if not _1 is Object:
			continue

		var _2: String = _oe35ae73e(_1, "identifier")
		var _3: String = _oe35ae73e(_1, "display_name", "displayName")
		var _4: String = _oe35ae73e(_1, "display_price", "displayPrice")

		Log.info("  %s - %s (%s)" % [_2, _3, _4], "Payment")


		if _2.is_empty() or _4.is_empty():
			continue

		_o2260e8cc[_2] = _4

	Payment.prices_changed.emit()







func _oe35ae73e(_5: Object, _6: String, _7: String = "") -> String:
	var _8: Variant = _5.get(_6)


	if _8 == null and not _7.is_empty():
		_8 = _5.get(_7)


	if _8 == null:
		return ""

	return str(_8)


func _o408851ea(_9: int, _10: String) -> void :
	Log.error("Fetch error (%d): %s" % [_9, _10], "Payment")


func _o59be59c2(_11: Dictionary) -> void :
	Network.send(Packets.Network, Opcodes.Network.Pause, {
		"state_boolean" = false, 
		"timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb
	})

	Payment.purchase_answered.emit(false)

	var _12: String = _11.get("product_id", "")
	var _13: String = _11.get("transaction_id", "")

	if _12.is_empty() or _13.is_empty():
		return

	Network.send(Packets.Payment, Opcodes.Payment.Validate, {
		"platform_byte" = Modules.PurchasePlatform.Apple, 
		"productId_string" = _12, 
		"purchaseToken_string" = _13
	})


	Payment.purchase_submitted.emit()


func _od120fa0f(_14: int, _15: String) -> void :
	Log.error("Purchase error (%d): %s" % [_14, _15], "Payment")

	Network.send(Packets.Network, Opcodes.Network.Pause, {
		"state_boolean" = false, 
		"timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb
	})


	Payment.purchase_answered.emit(_14 != _oa15af934 and _14 != _ocbea1bd4)


func _o2a804e75(_16: Array[Variant]) -> void :
	Log.info("Restored %d purchases." % _16.size(), "Payment")


func _o4cfdf1f4(_17: int, _18: String) -> void :
	Log.error("Restore error (%d): %s" % [_17, _18], "Payment")




func _o3980d765(_19: String) -> bool:

	if in_app_purchase == null:
		return false

	Network.send(Packets.Network, Opcodes.Network.Pause, {
		"state_boolean" = true, 
		"timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb
	})

	in_app_purchase.purchaseProduct(_19)

	return true



func _o3a76dd40(_20: String) -> String:
	return _o2260e8cc.get(_20, "")
