class_name DisconnectedMessage

extends Label













func _ready() -> void :


	auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED



	Network.reconnect_status_changed.connect(refresh.unbind(3))

	refresh()


func refresh() -> void :
	var _0: Array[String] = [tr("CONNECTION_LOST")]

	if Network._of2cb3f42 > 0:
		var _1: Array = [Network._of2cb3f42, Modules._o0dc80715]

		if Network.reconnect_countdown > 0:
			_0.append(tr("RECONNECT_COUNTDOWN").format(_1 + [Network.reconnect_countdown]))
		else:
			_0.append(tr("RECONNECT_ATTEMPT").format(_1))




	text = "\n".join(_0)


func _notification(_2: int) -> void :
	if _2 == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		refresh()
