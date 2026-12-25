class_name PetHandler

extends RefCounted















static var level_up_announcer: Callable = _o5541da5c






const _o5eccee40: int = 6



const _o45c397c3: int = 65535


const _o5159a128: String = "#33cc33"
const _o7d813f19: int = 5


const _obb5f3048: String = "jingles/levelup_adventuring"



















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:

		Opcodes.Pet.State:
			_1["summon_cap"] = _0.read_unsigned_byte()
			_1["formation"] = _0.read_string()
			_1["formations"] = _o7bdae43b(_0)
			_1["formation_random"] = _0.read_boolean()
			_1["pets"] = _o6f115eda(_0)


		Opcodes.Pet.Update:
			_1["pet"] = _o8f9c542d(_0)


		Opcodes.Pet.Info:
			_1["instance"] = _0.read_string()
			_1["name"] = _0.read_string()
			_1["level"] = _0.read_unsigned_byte()
			_1["slot"] = _0.read_unsigned_byte()
			_1["formation"] = _0.read_string()


		Opcodes.Pet.Keeper:
			_1["view"] = _0.read_unsigned_byte()


		Opcodes.Pet.Definitions:
			_1["definitions"] = _o6e87e5c7(_0)

	return _1





static func handle(_2: Dictionary) -> void :
	match _2.opcode:

		Opcodes.Pet.State:
			NetEvents.pet_state_received.emit(_2)


		Opcodes.Pet.Update:
			var _3: Dictionary = _2.get("pet", {})
			var _4: Dictionary = StateHub.pets.get(int(_3.get("id", _o45c397c3)), {})


			if not _4.is_empty() and int(_3.get("level", 0)) > int(_4.get("level", 0)):
				level_up_announcer.call(Utils._o96694261(str(_3.key), str(_3.get("name", ""))), int(_3.level))

			NetEvents.pet_updated.emit(_2)


		Opcodes.Pet.Info:
			NetEvents.pet_info_received.emit(_2)


		Opcodes.Pet.Keeper:
			NetEvents.pet_keeper_received.emit(_2)


		Opcodes.Pet.Definitions:

			if not _2.definitions.is_empty():
				Utils.pet_definitions = _2.definitions
				StateHub.pets_changed.emit()





static func _o6e87e5c7(_5: IncomingPacket) -> Dictionary:
	var _6: Variant = JSON.parse_string(_5.read_long_string())


	if not _6 is Dictionary:
		return {}

	return _6




static func _o7bdae43b(_7: IncomingPacket) -> Array[String]:
	var _8: Array[String] = []
	var _9: int = _7.read_unsigned_byte()

	for _10 in range(_9):
		_8.append(_7.read_string())

	return _8




static func _o6f115eda(_11: IncomingPacket) -> Array[Dictionary]:
	var _12: Array[Dictionary] = []
	var _13: int = _11.read_unsigned_byte()

	for _14 in range(_13):
		_12.append(_o8f9c542d(_11))

	return _12



















static func _o8f9c542d(_15: IncomingPacket) -> Dictionary:
	var _16: Dictionary = {}
	var _17: Array[String] = []

	_16["id"] = _15.read_unsigned_short()
	_16["key"] = _15.read_string()
	_16["name"] = _15.read_string()
	_16["level"] = _15.read_unsigned_byte()
	_16["experience"] = _15.read_int()
	_16["level_start"] = _15.read_int()
	_16["level_next"] = _15.read_int()
	_16["satiety"] = _15.read_int()
	_16["satiety_max"] = _15.read_int()
	_16["well_fed_until"] = _15.read_long()
	_16["summon_index"] = _15.read_byte()
	_16["perks_active"] = _15.read_boolean()
	_16["slots_open"] = _15.read_unsigned_byte()
	_16["slots_max"] = _15.read_unsigned_byte()

	for _18 in range(_o5eccee40):
		_17.append(_15.read_string())

	_16["perks"] = _17
	_16["pack_size"] = _15.read_unsigned_byte()
	_16["pack_used"] = _15.read_unsigned_byte()
	_16["registered"] = _15.read_boolean()
	_16["built_in"] = _15.read_unsigned_byte()
	_16["formation_spot"] = _15.read_byte()

	return _16






static func _o5541da5c(_19: String, _20: int) -> void :
	var _21: GameBase = (Engine.get_main_loop() as SceneTree).current_scene as GameBase


	if _21 == null:
		return

	var _22: String = TranslationServer.translate("misc:PET_LEVEL_UP").format({"name": _19, "level": _20}, "{{_}}")

	_21.audio.play_ui_sfx(_obb5f3048)
	_21.interface.handle_banner(_22, _o5159a128, _o7d813f19)
