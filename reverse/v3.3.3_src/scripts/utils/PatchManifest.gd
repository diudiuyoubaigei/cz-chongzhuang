class_name PatchManifest

























static func select(_0: Dictionary, _1: int, _2: String) -> Dictionary:
	var _3 = _0.get("patches")


	if typeof(_3) != TYPE_ARRAY:
		var _4 = _0.get("patch")

		return _4 if typeof(_4) == TYPE_DICTIONARY else {}

	for _5 in _3:
		if typeof(_5) != TYPE_DICTIONARY:
			continue




		if int(_5.get("baseline_build", 0)) != _1:
			continue

		if not _o4139a81e(_5, _2):
			continue

		return _5

	return {}










static func _o4139a81e(_6: Dictionary, _7: String) -> bool:
	var _8 = _6.get("platforms")

	if typeof(_8) != TYPE_ARRAY or _8.is_empty():
		return true

	return _7 in _8
