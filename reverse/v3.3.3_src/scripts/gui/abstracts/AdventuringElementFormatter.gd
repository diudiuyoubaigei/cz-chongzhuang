class_name AdventuringElementFormatter

extends RefCounted












const _o2a86d060: Color = Color(0.7, 1.0, 0.7)


const _o74f42669: Color = Color(1.0, 0.95, 0.7)


const _oa9729f76: Color = Color(0.9, 0.8, 1.0)









static func _odd1b320c(_0: String, _1: bool = false) -> String:
	if _0 in Utils.mob_definitions and "name" in Utils.mob_definitions[_0]:
		return Utils.mob_definitions[_0].name

	if _0 in Utils.item_definitions and "name" in Utils.item_definitions[_0]:
		return Utils.item_definitions[_0].name

	if _0 in Utils.resource_definitions and "name" in Utils.resource_definitions[_0]:
		return Utils.resource_definitions[_0].name

	var _2: String = _0.capitalize()

	return _2.replace("_", " ") if _1 else _2


static func _o36322f67(_3: int) -> String:
	match _3:
		Modules.AdventuringTaskCategory.Killing:
			return TranslationServer.translate("ADVENTURING_KILLING")

		Modules.AdventuringTaskCategory.Gathering:
			return TranslationServer.translate("GATHERING")

		Modules.AdventuringTaskCategory.Processing:
			return TranslationServer.translate("ADVENTURING_PROCESSING")

		Modules.AdventuringTaskCategory.Fetch:
			return TranslationServer.translate("ADVENTURING_FETCH")

		Modules.AdventuringTaskCategory.Retrieval:
			return TranslationServer.translate("ADVENTURING_RETRIEVAL")

		_:
			return TranslationServer.translate("ADVENTURING_TASK")


static func _oe1be21de(_4: bool, _5: bool, _6: bool) -> Color:
	if _4:
		return _o2a86d060

	if _5:
		return _o74f42669

	if _6:
		return _oa9729f76

	return Color.WHITE
