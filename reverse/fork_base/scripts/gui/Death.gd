class_name Death

extends Menu




func handle_respawn_pressed() -> void :
	Network.send(Packets.Respawn)
	hide()
