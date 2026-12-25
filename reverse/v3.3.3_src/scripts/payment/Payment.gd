extends Node









var google_play_billing: GooglePlayBilling


var apple_billing: AppleBilling


var _o8efd1663


var _o6e1b07d2






@warning_ignore("unused_signal")
signal prices_changed



@warning_ignore("unused_signal")
signal purchase_submitted






@warning_ignore("unused_signal")
signal purchase_answered(failed: bool)






func _ready() -> void :
	if Utils.get_plugin("AndroidIAPP") != null:
		google_play_billing = GooglePlayBilling.new()
		add_child(google_play_billing)
	elif Modules._o239d60dc:
		apple_billing = AppleBilling.new()
		add_child(apple_billing)
	elif Modules._o0f1d47ce:

		Log.error("No payment processor could be initialized.", "Payment")
	else:

		Log.info("No platform payment processor on this platform.", "Payment")








func purchase(_0: String, _1: String = "") -> bool:
	if google_play_billing:
		if _1.is_empty():
			google_play_billing._o3980d765(_0)
		else:
			google_play_billing.subscribe_item(_0, _1)

		return true
	elif apple_billing:
		return apple_billing._o3980d765(_0)
	else:
		Log.error("No handler for in app purchase: " + _0, "Payment")

		return false





func _o3a76dd40(_2: String, _3: String = "") -> String:
	if google_play_billing:
		return google_play_billing._o3a76dd40(_2, _3)
	elif apple_billing:

		return apple_billing._o3a76dd40(_2)


	return ""



func query_purchases() -> void :
	if not Modules._o0f1d47ce:
		return

	if google_play_billing:
		google_play_billing.billing.queryPurchases("inapp")
		google_play_billing.billing.queryPurchases("subs")
