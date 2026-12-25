class_name GooglePlayBilling

extends Node












var _oc742cd79 = [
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
	"k.membership.tier.1.onetime", 
	"k.membership.tier.2.onetime", 
	"k.membership.tier.3.onetime"
]



var _oa65c34d8 = [
	"k.membership.tier.1", 
	"k.membership.tier.2", 
	"k.membership.tier.3"
]


var billing




var launched_base_plans: Dictionary = {}



var _o2260e8cc: Dictionary = {}



var awaiting_flow: bool = false







const _o135140fd: float = 0.4



const _o1256f135: Dictionary = {
	"-monthly": ".monthly", 
	"-yearly": ".yearly"
}






func _ready() -> void :
	billing = Engine.get_singleton("AndroidIAPP")


	billing.helloResponse.connect(_oaecfa6d3)
	billing.startConnection.connect(_o6652a810)
	billing.connected.connect(handle_connected)
	billing.disconnected.connect(_ocf02c9f2)


	billing.query_purchases.connect(_oaa90fa7c)
	billing.query_purchases_error.connect(_obc3a409d)


	billing.query_product_details.connect(_odfc33692)
	billing.query_product_details_error.connect(_oa3e90d07)


	billing.purchase.connect(_o74f0729a)
	billing.purchase_error.connect(_od120fa0f)


	billing.purchase_updated.connect(_o3115331e)
	billing.purchase_cancelled.connect(_o13e1a56e)
	billing.purchase_update_error.connect(_o18562f6b)


	billing.purchase_consumed.connect(_ofe7e0701)
	billing.purchase_consumed_error.connect(_o71e6745c)


	billing.purchase_acknowledged.connect(_o9e8bf0ef)
	billing.purchase_acknowledged_error.connect(_oc09d2c16)

	billing.startConnection()


func _o3980d765(_0: String, _1: bool = false) -> void :
	awaiting_flow = true

	billing.purchase([_0], _1)





func subscribe_item(_2: String, _3: String, _4: bool = false) -> void :
	launched_base_plans[_2] = _3
	awaiting_flow = true

	billing._o190bef9a([_2], [_3], _4)





func _o3a76dd40(_5: String, _6: String = "") -> String:
	return _o2260e8cc.get(get_price_key(_5, _6), "")


func _o6652a810() -> void :
	Log.info("Billing: start connection", "Payment")


func handle_connected() -> void :
	Log.info("Billing successfully connected", "Payment")

	await get_tree().create_timer(_o135140fd).timeout

	if billing.isReady():


		billing.queryProductDetails(_oc742cd79, "inapp")
		billing.queryProductDetails(_oa65c34d8, "subs")

		billing.queryPurchases("inapp")
		billing.queryPurchases("subs")


func _ocf02c9f2() -> void :
	Log.info("Billing disconnected", "Payment")


func _oaecfa6d3(_7) -> void :
	Log.info("Hello signal response: " + _7, "Payment")


func _odfc33692(_8: Dictionary) -> void :
	for _9 in _8["product_details_list"]:
		Log.debug(JSON.stringify(_9["product_id"], " "), "Payment")


		if _9["product_type"] == "subs":
			store_subscription_prices(_9)
		else:
			store_one_time_price(_9)

	Payment.prices_changed.emit()


func store_one_time_price(_10: Dictionary) -> void :
	var _11: Dictionary = _10.get("one_time_purchase_offer_details", {})


	if not _11.has("formatted_price"):
		return

	_o2260e8cc[get_price_key(_10["product_id"], "")] = _11["formatted_price"]




func store_subscription_prices(_12: Dictionary) -> void :
	var _13: Variant = _12.get("subscription_offer_details")


	if not _13 is Array:
		return

	for _14 in _13:
		var _15: Variant = _14.get("pricing_phases")


		if not _15 is Array or _15.is_empty():
			continue

		_o2260e8cc[get_price_key(_12["product_id"], _14["base_plan_id"])] = _15.back()["formatted_price"]



func get_price_key(_16: String, _17: String) -> String:

	if _17.is_empty():
		return _16

	return _16 + "/" + _17


func _oaa90fa7c(_18) -> void :
	Log.debug("on_query_Purchases_response: ", "Payment")

	for _19 in _18["purchases_list"]:
		process_purchase(_19)




func answer_purchase(_20: bool) -> void :

	if not awaiting_flow:
		return

	awaiting_flow = false

	Payment.purchase_answered.emit(_20)


func _o3115331e(_21: Dictionary) -> void :
	restore_orientation()
	answer_purchase(false)

	var _22: bool = false

	for _23 in _21["purchases_list"]:

		if process_purchase(_23):
			_22 = true


	if _22:
		Payment.purchase_submitted.emit()








func process_purchase(_24: Dictionary) -> bool:
	var _25: bool = false

	for _26 in _24["products"]:
		if not (_26 in _oc742cd79 or _26 in _oa65c34d8):
			Log.notice("Product not found: " + str(_26), "Payment")
			continue

		var _27: String = ""

		if _24.get("is_auto_renewing", false):
			_27 = launched_base_plans.get(_26, "")

			if _27.is_empty():
				Log.notice("Subscription restored with no known base plan: " + str(_26), "Payment")

		Log.info("Validating: " + _24["purchase_token"], "Payment")


		Network.send(Packets.Payment, Opcodes.Payment.Validate, {
			"platform_byte" = Modules.PurchasePlatform.Google, 
			"productId_string" = _oca12ae4a(_26, _27), 
			"purchaseToken_string" = _24["purchase_token"], 
		})

		_25 = true

	return _25






func _oca12ae4a(_28: String, _29: String) -> String:
	if _29.is_empty():
		return _28

	for _30 in _o1256f135:
		if _29.ends_with(_30):
			return _28 + _o1256f135[_30]

	Log.error("Unrecognized base plan: " + _29, "Payment")

	return _28


func _o1215b6a6(_31) -> void :
	for _32 in _31:
		Log.debug(JSON.stringify(_32, " "), "Payment")


func _o74f0729a(_33) -> void :
	Log.info("Purchase started:", "Payment")
	Log.debug(JSON.stringify(_33, " "), "Payment")


func _o13e1a56e(_34) -> void :
	restore_orientation()
	answer_purchase(false)
	Log.info("Purchase_cancelled:", "Payment")
	Log.debug(JSON.stringify(_34, " "), "Payment")


func _ofe7e0701(_35) -> void :
	Log.info("Purchase_consumed:", "Payment")
	Log.debug(JSON.stringify(_35, " "), "Payment")


func _o9e8bf0ef(_36) -> void :
	Log.info("Purchase_acknowledged:", "Payment")
	Log.debug(JSON.stringify(_36, " "), "Payment")


func _o18562f6b(_37) -> void :
	restore_orientation()
	answer_purchase(true)
	Log.error(JSON.stringify(_37, " "), "Payment")


func _od120fa0f(_38) -> void :
	restore_orientation()
	answer_purchase(true)
	Log.error(JSON.stringify(_38, " "), "Payment")


func _o71e6745c(_39) -> void :
	Log.error(JSON.stringify(_39, " "), "Payment")


func _oc09d2c16(_40) -> void :
	Log.error(JSON.stringify(_40, " "), "Payment")


func _obc3a409d(_41) -> void :
	Log.error(JSON.stringify(_41, " "), "Payment")



func _oa3e90d07(_42) -> void :
	answer_purchase(true)
	Log.error(JSON.stringify(_42, " "), "Payment")



func restore_orientation() -> void :
	DisplayServer.screen_set_orientation(DisplayServer.SCREEN_SENSOR_LANDSCAPE)
	await get_tree().process_frame


	get_tree().root.content_scale_size = get_tree().root.content_scale_size


	UIEvents.relayout_requested.emit()
