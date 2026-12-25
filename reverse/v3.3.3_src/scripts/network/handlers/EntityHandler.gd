class_name EntityHandler

extends RefCounted














static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"spawns": [], 
		"despawns": [], 
		"interact_enters": [], 
		"interact_exits": []
	}


	var _2: int = _0.read_byte()


	for _3 in range(_2):

		var _4: int = _0.read_byte()


		var _5: int = _0.read_short()

		for _6 in range(_5):
			match _4:
				Modules.UpdateFlag.Spawn:
					_1["spawns"].append(_0._oc57aaf64())

				Modules.UpdateFlag.Despawn:
					_1["despawns"].append(_0._ofc594955())

				Modules.UpdateFlag.InteractEnter:
					_1["interact_enters"].append({
						"id": _0.read_int(), 
						"x": _0.read_short(), 
						"y": _0.read_short(), 
						"width": _0.read_short(), 
						"height": _0.read_short(), 
						"type": _0.read_byte()
					})

				Modules.UpdateFlag.InteractExit:
					_1["interact_exits"].append({
						"id": _0.read_int()
					})

	return _1
