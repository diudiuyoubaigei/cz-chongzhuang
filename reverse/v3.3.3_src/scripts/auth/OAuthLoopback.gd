class_name OAuthLoopback

extends RefCounted










var server: TCPServer = null


var port: int = 0


var redirect_uri: String = ""


var elapsed: float = 0.0


var active: bool = false


var pending_client: StreamPeerTCP = null


var pending_buffer: String = ""






const _o00c2cf5f: float = 120.0


const _obbe8d211: String = "/callback"



const _oa8b76097: String = "<!DOCTYPE html>\n<html>\n<head>\n<meta charset=\"utf-8\">\n<title>%s</title>\n<style>\n\tbody {\n\t\tfont-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n\t\tdisplay: flex;\n\t\tjustify-content: center;\n\t\talign-items: center;\n\t\tmin-height: 100vh;\n\t\tmargin: 0;\n\t\tbackground: #1a1a2e;\n\t\tcolor: #eee;\n\t}\n\t.container {\n\t\ttext-align: center;\n\t\tpadding: 2rem;\n\t}\n\th1 { color: #4ecca3; margin-bottom: 0.5rem; }\n\tp { color: #aaa; font-size: 1.1rem; }\n</style>\n</head>\n<body>\n<div class=\"container\">\n\t<h1>%s</h1>\n\t<p>%s</p>\n</div>\n</body>\n</html>"

































const _o1cdc6cd8: String = "<!DOCTYPE html>\n<html>\n<head>\n<meta charset=\"utf-8\">\n<title>%s</title>\n<style>\n\tbody {\n\t\tfont-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n\t\tdisplay: flex;\n\t\tjustify-content: center;\n\t\talign-items: center;\n\t\tmin-height: 100vh;\n\t\tmargin: 0;\n\t\tbackground: #1a1a2e;\n\t\tcolor: #eee;\n\t}\n\t.container {\n\t\ttext-align: center;\n\t\tpadding: 2rem;\n\t}\n\th1 { color: #e74c3c; margin-bottom: 0.5rem; }\n\tp { color: #aaa; font-size: 1.1rem; }\n</style>\n</head>\n<body>\n<div class=\"container\">\n\t<h1>%s</h1>\n\t<p>%s</p>\n</div>\n</body>\n</html>"




































signal auth_completed(params: Dictionary)


signal auth_failed(error: String)








func start(_0: Callable) -> void :
	if active:
		stop()

	server = TCPServer.new()


	var _1: int = server.listen(0, "127.0.0.1")

	if _1 != OK:
		auth_failed.emit(tr("OAUTH_LOOPBACK_START_FAILED") % [_1])
		_o3d177df6()
		return

	port = server.get_local_port()
	redirect_uri = "http://127.0.0.1:" + str(port) + _obbe8d211
	elapsed = 0.0
	active = true
	pending_client = null
	pending_buffer = ""


	var _2: String = _0.call(redirect_uri)

	OS.shell_open(_2)



func poll(_3: float) -> void :
	if not active:
		return

	elapsed += _3

	if elapsed >= _o00c2cf5f:
		auth_failed.emit(tr("OAUTH_TIMED_OUT"))
		stop()
		return


	if pending_client == null and server.is_connection_available():
		pending_client = server.take_connection()
		pending_buffer = ""

	if pending_client == null:
		return


	pending_client.poll()

	var _4: int = pending_client.get_status()

	if _4 == StreamPeerTCP.STATUS_ERROR:

		pending_client = null
		pending_buffer = ""
		return

	if _4 != StreamPeerTCP.STATUS_CONNECTED:
		return


	var _5: int = pending_client.get_available_bytes()

	if _5 > 0:
		var _6: Array = pending_client.get_data(_5)


		if _6[0] == OK:
			pending_buffer += (_6[1] as PackedByteArray).get_string_from_utf8()


	if not "\r\n\r\n" in pending_buffer:
		return

	_od80a45ca(pending_buffer)


func stop() -> void :
	active = false
	_o3d177df6()


func is_active() -> bool:
	return active


func _o96a37312() -> String:
	return redirect_uri


func _od80a45ca(_7: String) -> void :

	var _8: String = _7.substr(0, _7.find("\r\n"))
	var _9: PackedStringArray = _8.split(" ")

	if _9.size() < 2:
		send_response(_o3fc27c89(), 400)
		auth_failed.emit(tr("OAUTH_MALFORMED_REQUEST"))
		stop()
		return

	var _10: String = _9[1]


	if not _10.begins_with(_obbe8d211):
		send_response(_o3fc27c89(), 404)

		pending_client = null
		pending_buffer = ""
		return


	var _11: Dictionary = _od91ec639(_10)


	if "error" in _11:
		send_response(_o3fc27c89(), 400)
		auth_failed.emit(_11.get("error_description", _11["error"]))
		stop()
		return


	send_response(_oc0209aee(), 200)
	auth_completed.emit(_11)
	stop()


func _oc0209aee() -> String:
	return _oa8b76097 % [tr("OAUTH_SUCCESS_TITLE"), tr("OAUTH_SUCCESS_TITLE"), tr("OAUTH_SUCCESS_MESSAGE")]


func _o3fc27c89() -> String:
	return _o1cdc6cd8 % [tr("OAUTH_FAILED_TITLE"), tr("OAUTH_FAILED_TITLE"), tr("OAUTH_FAILED_MESSAGE")]


func send_response(_12: String, _13: int) -> void :
	if pending_client == null:
		return

	var _14: String = "200 OK" if _13 == 200 else str(_13) + " Error"
	var _15: String = "HTTP/1.1 " + _14 + "\r\n"
	_15 += "Content-Type: text/html; charset=utf-8\r\n"
	_15 += "Content-Length: " + str(_12.to_utf8_buffer().size()) + "\r\n"
	_15 += "Connection: close\r\n"
	_15 += "\r\n"
	_15 += _12

	pending_client.put_data(_15.to_utf8_buffer())


func _od91ec639(_16: String) -> Dictionary:
	var _17: Dictionary = {}
	var _18: int = _16.find("?")

	if _18 == -1:
		return _17

	var _19: String = _16.substr(_18 + 1)
	var _20: PackedStringArray = _19.split("&")

	for _21 in _20:
		var _22: PackedStringArray = _21.split("=", true, 1)

		if _22.size() == 2:
			_17[_22[0]] = _22[1].uri_decode()
		elif _22.size() == 1:
			_17[_22[0]] = ""

	return _17


func _o3d177df6() -> void :
	if pending_client != null:
		pending_client.disconnect_from_host()
		pending_client = null

	pending_buffer = ""

	if server != null:
		server.stop()
		server = null

	port = 0
