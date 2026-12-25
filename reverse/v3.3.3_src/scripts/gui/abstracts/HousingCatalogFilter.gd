class_name HousingCatalogFilter

extends RefCounted











const _o0c971fbd: String = "decoration"


const _oebfcc44b: String = "ground"


const _o1c964c0f: String = "misc"




const _oa08b4ca6: String = "build"


const _o0732aae4: String = "furniture"


const _o9f1b7cd2: Array[String] = [_oa08b4ca6, _o0732aae4]










static func _o017c525a(definition: Dictionary, is_decoration: bool) -> String:
	if is_decoration:
		return _o0c971fbd

	var kind: String = HousingBuildTools._o0164c0e4(definition)


	if not kind.is_empty():
		return kind

	return definition.get("type", _oebfcc44b)







static func _o94f65bce(definition: Dictionary, is_decoration: bool) -> String:
	if is_decoration:
		return _o0732aae4

	return "" if HousingBuildTools._o0164c0e4(definition).is_empty() else _oa08b4ca6





static func get_category(definition: Dictionary) -> String:
	return str(definition.get("category", _o1c964c0f))





static func get_kind(definition: Dictionary) -> String:
	return str(definition.get("kind", _o1c964c0f))





static func _oc643b371(definition: Dictionary) -> String:
	var building_materials: Array = definition.get("materials", [])

	return str(building_materials[0].get("key", "")) if not building_materials.is_empty() else ""







static func _oe579c1e4(entry_name: String, query: String) -> bool:
	for word in query.split(" ", false):
		if not entry_name.containsn(word.strip_edges()):
			return false

	return true








static func _ocb879cf0(definition: Dictionary, is_decoration: bool, type_filter: String) -> bool:
	if type_filter.is_empty() or type_filter == _o017c525a(definition, is_decoration):
		return true

	return is_decoration and type_filter == get_category(definition)






static func _o8d325662(definition: Dictionary, material_key: String) -> bool:
	if material_key.is_empty():
		return true

	for building_material in definition.get("materials", []):
		if building_material.get("key", "") == material_key:
			return true

	return false





static func _of1afa915(definitions: Array) -> Array:
	var keys: Array = []

	for definition in definitions:
		for building_material in definition.get("materials", []):
			var key: String = building_material.get("key", "")

			if not key.is_empty() and not key in keys:
				keys.append(key)

	return keys





static func _o4690868d(definitions: Array) -> Array:
	var categories: Array = []

	for definition in definitions:
		var category: String = get_category(definition)

		if not category in categories:
			categories.append(category)

	return categories





static func _o3c101c30(definitions: Array) -> Array:
	var kinds: Array = []

	for definition in definitions:
		var kind: String = get_kind(definition)

		if not kind in kinds:
			kinds.append(kind)

	return kinds







static func _o50b2d773(groups: Array, names: Dictionary) -> Array:
	var sorted: Array = groups.duplicate()
	var comes_before: Callable = func(first: String, second: String) -> bool:
		if (first == _o1c964c0f) != (second == _o1c964c0f):
			return second == _o1c964c0f

		return str(names.get(first, first)).naturalnocasecmp_to(str(names.get(second, second))) < 0

	sorted.sort_custom(comes_before)

	return sorted






static func _of0483c79(definitions: Array) -> Array:
	var material_levels: Dictionary = {}

	for definition in definitions:
		var material_key: String = _oc643b371(definition)
		var level: int = int(definition.get("level", 1))

		material_levels[material_key] = mini(level, material_levels.get(material_key, level))

	var sorted: Array = definitions.duplicate()
	var comes_before: Callable = func(first: Dictionary, second: Dictionary) -> bool:
		var first_material: String = _oc643b371(first)
		var second_material: String = _oc643b371(second)

		if material_levels[first_material] != material_levels[second_material]:
			return material_levels[first_material] < material_levels[second_material]

		if first_material != second_material:
			return first_material < second_material

		var by_name: int = str(first.get("name", "")).naturalnocasecmp_to(str(second.get("name", "")))

		if by_name != 0:
			return by_name < 0

		return str(first.get("key", "")).naturalnocasecmp_to(str(second.get("key", ""))) < 0

	sorted.sort_custom(comes_before)

	return sorted







static func _occ40b2e0(recent: Array, key: String, limit: int) -> Array:
	var updated: Array = recent.duplicate()

	updated.erase(key)
	updated.push_front(key)

	return updated.slice(0, limit)






static func _o4866b646(favourites: Array, key: String) -> Array:
	var updated: Array = favourites.duplicate()

	if key in updated:
		updated.erase(key)
	else:
		updated.append(key)

	return updated






static func _oc8efbb6c(keys: Array) -> Array:
	return keys.filter( func(key: Variant) -> bool: return not HousingBuildTools._o0f7fb0b1(Utils.piece_definitions.get(str(key), {})))
