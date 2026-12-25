class_name AbilityTierContainer

extends BoxContainer















@onready var tier_label: Label = %"Tier Label"






var _o0b30c82d: PackedScene = preload("res://resources/ability_wheel_node.tscn")



var node_instances: Dictionary = {}







const _o06c5a28e: Vector2 = Vector2(56, 48)



const _o3ea0b484: Vector2 = Vector2(24, 16)






signal ability_pressed(key: String)


















func populate(branch: int, tier_idx: int, depth: int, branch_is_vertical: bool, orthogonal_count: int, cell_separation: int, single_ability: bool = false) -> void :



	vertical = not branch_is_vertical

	tier_label.text = tr("abilities:TIER_SHORT") % (depth + 1)

	add_theme_constant_override("separation", max(0, cell_separation))



	if single_ability:
		tier_label.visible = false
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		size_flags_vertical = Control.SIZE_EXPAND_FILL
		alignment = BoxContainer.ALIGNMENT_CENTER

	for cell_idx in orthogonal_count:
		var key: String = AbilityCatalog._oa5fe3b43(branch, tier_idx, cell_idx)

		if key.is_empty():
			add_child(_o45617fe4())
		else:
			var instance: Control = _obc1fdadc(key)

			add_child(instance)
			node_instances[key] = instance




	if not single_ability:
		add_child(_o8370533d())



	if not branch_is_vertical:
		move_child(tier_label, -1)




func _oac815f20() -> Dictionary:
	return node_instances





func _o45617fe4() -> Control:
	var spacer: Control = Control.new()

	spacer.custom_minimum_size = _o06c5a28e
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE

	return spacer





func _o8370533d() -> Control:
	var spacer: Control = Control.new()

	spacer.custom_minimum_size = _o3ea0b484
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE

	return spacer








func _obc1fdadc(key: String) -> Control:
	var instance: Control = _o0b30c82d.instantiate()

	instance.name = key
	instance.ready.connect(_o006b8c6b.bind(instance, key), CONNECT_ONE_SHOT)

	return instance






func _o006b8c6b(instance: Control, key: String) -> void :
	var slot: AbilitySlotElement = instance.get_child(0) as AbilitySlotElement

	slot.set_slot(Modules.AbilityCategory.Ability, {
		"key": key, 
		"name": AbilityCatalog.get_display_name(key)
	})



	slot.draggable = false

	slot.pressed.connect(_o2b7f872d.bind(key))



	_o409dd258(slot, key)





func _o2b7f872d(key: String) -> void :
	ability_pressed.emit(key)








func _o409dd258(slot: AbilitySlotElement, key: String) -> void :
	var icon_node: TextureRect = slot.get_node("Container/Icon") as TextureRect

	if icon_node == null:
		return

	if icon_node.texture != null:
		return

	icon_node.texture = Resources._ofda864d3(key)
