class_name VehicleState

extends GameState













var boarded: String = ""



var _o5f540c13: bool = false


var deployed: String = ""



var moored: bool = false














var catalogue: Array = []



var owned_paints: Array[String] = []



var sale_paints: Array[String] = []



var permissions: Dictionary = {}


var _oee6f3083: String = ""


var steer_sequence: int = 0


var _o6f05b6ac: float = 0.0


var hulls: Dictionary = {}


var rosters: Dictionary = {}





var _ob05aa1ec: bool = false















func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Vehicle.State:
			hulls[_0.instance] = {
				"position": Vector2(_0.x, _0.y), 
				"heading": _0.heading, 
				"driver": _0.driver, 
				"sequence": _0.sequence
			}

		Opcodes.Vehicle.Correction:

			if not hulls.has(_0.instance):
				return

			hulls[_0.instance].position = Vector2(_0.x, _0.y)
			hulls[_0.instance].sequence = _0.sequence
			hulls[_0.instance].correction_error = _0.error

		Opcodes.Vehicle.Riders:
			rosters[_0.instance] = _0.riders
		Opcodes.Vehicle.Boarded:
			boarded = _0.instance
		Opcodes.Vehicle.Ashore:
			boarded = ""
		Opcodes.Vehicle.Owned:
			deployed = _0.instance
			moored = _0.moored
		Opcodes.Vehicle.Catalogue:
			catalogue = _0.tiers

			owned_paints.assign(_0.get("owned_paints", []))
			sale_paints.assign(_0.get("sale_paints", []))
		Opcodes.Vehicle.Settings:
			permissions = _0.axes
			_oee6f3083 = _0.tier
		_:

			return

	emit_changed()







func _o54048e7c(_1: bool) -> void :
	if _o5f540c13 == _1:
		return

	_o5f540c13 = _1

	emit_changed()


func _o0e277177() -> int:
	steer_sequence += 1

	return steer_sequence



func _o4c47dd50(_2: String) -> void :
	if not hulls.has(_2) and not rosters.has(_2) and boarded != _2:
		return

	hulls.erase(_2)
	rosters.erase(_2)

	if boarded == _2:
		boarded = ""

	emit_changed()


func _oc2444c2a() -> bool:
	return not boarded.is_empty()


func _o8cbb4d11() -> bool:
	return not deployed.is_empty()





func _of5aa1897() -> bool:
	return _oc2444c2a() and boarded == deployed and not moored


func _obe7937f9() -> bool:
	if not hulls.has(boarded):
		return false

	return not String(hulls[boarded].driver).is_empty()




func _o77d30a25(_3: String) -> bool:
	if not hulls.has(boarded):
		return false

	return hulls[boarded].driver == _3









func _o4ece8aea(_4: String) -> bool:
	return _o77d30a25(_4) or _ob05aa1ec


func _o02cb9b7c(_5: String) -> Array:
	return rosters.get(_5, [])







func _odc17a368(_6: String) -> Dictionary:
	for _7 in catalogue:
		if _7.key == _6:
			return _7

	return {}




func _od2d36744(_8: String) -> bool:
	return owned_paints.has(_8)




func _o2bb1b6d4(_9: String) -> bool:
	return sale_paints.has(_9)





func _o54e255f8() -> String:
	for _10 in catalogue:
		if _10.selected:
			return _10.key

	return catalogue[0].key if not catalogue.is_empty() else ""



func clear() -> void :
	boarded = ""
	deployed = ""
	moored = false
	_o5f540c13 = false
	_ob05aa1ec = false
	steer_sequence = 0
	_o6f05b6ac = 0.0

	hulls.clear()
	rosters.clear()
	catalogue.clear()
	owned_paints.clear()
	sale_paints.clear()
	permissions.clear()

	_oee6f3083 = ""

	emit_changed()
