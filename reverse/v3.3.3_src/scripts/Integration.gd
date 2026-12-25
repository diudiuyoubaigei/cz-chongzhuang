extends Node











const _ofe119be5: Array[String] = [
	"http://127.0.0.1*callback*", 
	"*/api/v1/auth/platform/*/callback*", 
	"*/google/callback*code=*", 
	"*/apple/callback*code=*", 
	"*/steam/callback*code=*", 
]






var steam_retry_timer: float = 0.0




var steam: Variant = null


var _o86e21978: String = ""


var _o46571fb7: bool = false


var steam_init_failed: bool = false


var _o4048012d: Callable = Callable()




var _o9e0975f0: bool = false


var google_signin = null




var _od949d78d: bool = false


var apple_signin = null




var _oa6043663: bool = false


var web_auth = null




var _o3cd920f8: bool = false


var embedded_webview = null






const _o9f72c386: int = 2716120






signal google_sign_in_completed(id_token: String)


signal google_sign_in_error(error: String)


signal apple_sign_in_completed(id_token: String)


signal apple_sign_in_error(error: String)


signal web_auth_completed(callback_url: String)


signal web_auth_failed(error: String)


signal web_auth_cancelled






func _ready() -> void :
	Log.info("Initializing plugins...", "Integration")
	Log.info("Platform: " + str(OS.get_name()), "Integration")
	_o5fc4a857()
	_o87f0ac75()
	_o5fdbd6b6()
	_obdde77dc()
	_o45420b13()
	Log.info("Steam: " + str(_o46571fb7) + " | Google: " + str(_o9e0975f0) + " | Apple: " + str(_od949d78d) + " | WebAuth: " + str(_oa6043663) + " | WebView: " + str(_o3cd920f8), "Integration")


func _o5fc4a857() -> void :
	if _o46571fb7 or steam_init_failed:
		return



	if not Engine.has_singleton("Steam"):
		Log.info("Steam singleton not found.", "Integration")
		return

	steam = Engine.get_singleton("Steam")

	if not steam.isSteamRunning():
		steam_init_failed = true
		return

	_o86e21978 = str(steam.getSteamID())

	if _o86e21978.is_empty() or _o86e21978 == "0":
		steam = null
		return

	_o46571fb7 = true
	Log.info("Steam initialized. User ID: " + str(_o86e21978), "Integration")

	steam.inventory_result_ready.connect(_o55e691b1)
	steam.inventory_start_purchase_result.connect(_o3a8a9d5a)
	steam.microtransaction_auth_response.connect(_od543a49a)
	steam.get_ticket_for_web_api.connect(_o07eaee3a)


func _o87f0ac75() -> void :
	var _0: Object = Utils.get_plugin("GoogleSignInIOS")
	var _1: Object = Utils.get_plugin("GoogleSignIn")

	Log.info("Google: iOS=" + str(_0 != null) + " Android=" + str(_1 != null), "Integration")


	if _0 != null:
		google_signin = _0

		google_signin.sign_in_success.connect(_o6a485aa8)
		google_signin.sign_in_failed.connect(_oc4fcdadc)

		var _2: String = Modules._o0118f11d
		var _3: String = Modules._odc042c66

		if _2.is_empty():
			return

		google_signin.initialize(_2, _3)
		_o9e0975f0 = true
		return


	if _1 == null:
		return

	google_signin = _1

	google_signin.sign_in_success.connect(_o6a485aa8)
	google_signin.sign_in_failed.connect(_oc4fcdadc)

	var _4: String = Modules._odc042c66

	if _4.is_empty():
		return

	google_signin.initialize(_4)
	_o9e0975f0 = true


func _o5fdbd6b6() -> void :
	apple_signin = Utils.get_plugin("AppleSignIn")

	Log.info("Apple: " + str(apple_signin != null), "Integration")


	if apple_signin == null:
		return

	apple_signin.sign_in_success.connect(_o72784711)
	apple_signin.sign_in_failed.connect(_o3da06f07)

	_od949d78d = true


func _obdde77dc() -> void :
	web_auth = Utils.get_plugin("WebAuthSession")


	if web_auth == null:
		web_auth = Utils.get_plugin("WebAuthBrowser")

	Log.info("WebAuth: " + str(web_auth != null), "Integration")


	if web_auth == null:
		return

	web_auth.auth_completed.connect(_of8873e82)
	web_auth.auth_failed.connect(_oc7d9c784)
	web_auth.auth_cancelled.connect(_o0837488c)

	_oa6043663 = true


func _of8873e82(_5: String) -> void :
	web_auth_completed.emit(_5)


func _oc7d9c784(_6: String) -> void :
	web_auth_failed.emit(_6)


func _o0837488c() -> void :
	web_auth_cancelled.emit()


func _o45420b13() -> void :
	embedded_webview = Utils.get_plugin("EmbeddedWebView")


	if embedded_webview != null:
		embedded_webview.callback_patterns = PackedStringArray(_ofe119be5)

	Log.info("EmbeddedWebView: " + str(embedded_webview != null), "Integration")


	if embedded_webview == null:
		return

	_o3cd920f8 = true
	Log.info("EmbeddedWebView initialized.", "Integration")


func _o55e691b1(_7: int, _8: int) -> void :
	Log.debug("Inventory result ready!", "Integration")
	Log.debug(_7, "Integration")
	Log.debug(_8, "Integration")


func _o3a8a9d5a(_9: int, _10: int, _11: int) -> void :
	Log.debug("Inventory start purchase result!", "Integration")
	Log.debug(_9, "Integration")
	Log.debug(_10, "Integration")
	Log.debug(_11, "Integration")


func _od543a49a(_12: int, _13: int, _14: bool) -> void :
	Log.info("Microtransaction auth response!", "Integration")

	if not _14:
		Log.info("Microtransaction not authorized.", "Integration")
		Network.send(Packets.Payment, Opcodes.Payment.Cancel, {
			"platform_byte" = Modules.PurchasePlatform.Steam
		})
		return

	Log.debug(_13, "Integration")

	Network.send(Packets.Payment, Opcodes.Payment.Validate, {
		"platform_byte" = Modules.PurchasePlatform.Steam, 
		"productId_string" = "STEAM_PURCHASE", 
		"purchaseToken_string" = str(_13)
	})


	Payment.purchase_submitted.emit()


func _o1182280f(_15: Callable) -> void :
	if not _o46571fb7:
		_15.call("")
		return

	_o4048012d = _15

	if steam != null:
		steam.getAuthTicketForWebApi("kaetram")


func _o07eaee3a(_16: int, _17: int, _18: int, _19: Array) -> void :
	if _o4048012d.is_null():
		return

	var _20: String = ""

	for _21 in _19:
		_20 += "%02x" % _21

	var _22 = _o4048012d
	_o4048012d = Callable()
	_22.call(_20)


func _o6a485aa8(_23: String) -> void :
	google_sign_in_completed.emit(_23)


func _oc4fcdadc(_24: String) -> void :
	google_sign_in_error.emit(_24)


func _o72784711(_25: String) -> void :
	apple_sign_in_completed.emit(_25)


func _o3da06f07(_26: int, _27: String) -> void :
	apple_sign_in_error.emit(_27)


func _process(_28: float) -> void :

	if steam_init_failed:
		set_process(false)
		return

	if steam == null:
		if not Engine.has_singleton("Steam"):
			set_process(false)
			return


	if steam != null:
		steam.run_callbacks()

	if _o46571fb7:
		return

	steam_retry_timer += _28

	if steam_retry_timer >= 1.0:
		steam_retry_timer = 0.0
		_o5fc4a857()
