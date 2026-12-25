class_name AbilityBranchTree

extends BoxContainer





















var node_instances: Dictionary = {}




var _o228303f1: PackedScene = preload("res://resources/abilities/ability_tier_container.tscn")





var _oab7b817a: PackedScene = preload("res://resources/abilities/ability_delimiter_horizontal.tscn")
var _o50b29efc: PackedScene = preload("res://resources/abilities/ability_delimiter_vertical.tscn")








signal ability_pressed(key: String)











func build(branch: int) -> void :
	var branch_is_vertical: bool = AbilityCatalog._o54d26612(branch)



	vertical = branch_is_vertical

	var depths: Array = AbilityCatalog._o119712dd(branch)
	var cell_size: Vector2 = AbilityCatalog._o7c1055f7(branch)
	var orthogonal_count: int = AbilityCatalog._o7f7cc0d2(branch)
	var cell_separation: int

	if branch_is_vertical:
		cell_separation = int(cell_size.x - AbilityTierContainer._o06c5a28e.x)
	else:
		cell_separation = int(cell_size.y - AbilityTierContainer._o06c5a28e.y)




	var single_ability: bool = AbilityCatalog._oc711282b(branch).size() == 1

	if single_ability:
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		size_flags_vertical = Control.SIZE_EXPAND_FILL
		alignment = BoxContainer.ALIGNMENT_CENTER




	for tier_idx in depths.size():
		var tier: AbilityTierContainer = _o228303f1.instantiate()

		add_child(tier)

		tier.populate(branch, tier_idx, depths[tier_idx], branch_is_vertical, orthogonal_count, cell_separation, single_ability)
		tier.ability_pressed.connect(_o88ab30e8)

		for key in tier._oac815f20():
			node_instances[key] = tier._oac815f20()[key]

		if tier_idx < depths.size() - 1:
			add_child(_o80b1525d(branch_is_vertical))






func get_node_instance(key: String) -> Control:
	return node_instances.get(key)







func _o80b1525d(branch_is_vertical: bool) -> NinePatchRect:
	var delimiter: NinePatchRect

	if branch_is_vertical:
		delimiter = _oab7b817a.instantiate()
		delimiter.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	else:
		delimiter = _o50b29efc.instantiate()
		delimiter.size_flags_vertical = Control.SIZE_EXPAND_FILL

	return delimiter





func _o88ab30e8(key: String) -> void :
	ability_pressed.emit(key)
