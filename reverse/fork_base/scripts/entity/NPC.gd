class_name NPC

extends Character









var tile_width: int = 1
var _o44aa9df8: int = 1


var _oc740b328: Array[Vector2i] = []


var appearance: Dictionary = {}



var level_store: String = ""


var prop: bool = false






const _o93690ecd: String = "Player Animation"






func _ready() -> void :
	var rig: PlayerAnimation = get_node_or_null(_o93690ecd) as PlayerAnimation


	if rig != null:

		animation.set_process(false)

		animation = rig

	super._ready()


func _o97410544(info: Dictionary, sync: bool = false) -> void :
	var definition: Dictionary = Utils._o1538c7b6(info.key)

	key = info.key
	display_name = definition.get("name", "")
	name = display_name + ";" + info.instance
	tile_width = info.get("width", 1)
	_o44aa9df8 = info.get("height", 1)
	entity_info._oe61b0ca8 = "hiddenName" in definition
	prop = definition.get("prop", false)


	level_store = ""


	if _o1834e8d7():
		apply_appearance(definition.get("appearance", {}))
	else:
		set_sprite("npcs", info.key, definition.get("animation", ""))
		_o471b0fdc(str(definition.get("levelStore", "")))


	_odb64b5b7(definition.get("collision", {}))


	super._o97410544(info, sync)





func _o471b0fdc(store_key: String) -> void :
	level_store = store_key


	if level_store.is_empty():
		return


	if not StateHub.store.level_changed.is_connected(_oabe09eb8):
		StateHub.store.level_changed.connect(_oabe09eb8)

	_o86590841(StateHub.store._oc54556d5(level_store))




func _o86590841(level: int) -> void :
	(animation as NPCAnimation).set_row(_o80f6589c(level))





func _o80f6589c(level: int) -> int:
	return clampi(level - 1, 0, maxi(animation.base_sprite.vframes - 1, 0))





func _oabe09eb8(store_key: String, level: int) -> void :

	if store_key != level_store or level_store.is_empty():
		return

	_o86590841(level)


func _o1834e8d7() -> bool:
	return animation is PlayerAnimation





func apply_appearance(look: Dictionary) -> void :
	var rig: PlayerAnimation = animation as PlayerAnimation

	appearance = look

	rig.update_appearance(look)

	for piece in look.get("equipment", []):
		var type: int = Utils._o234cf237(str(piece.get("type", "")))


		if type >= 0:
			rig.equip(type, {"key": str(piece.get("key", ""))})


	if not rig.animation.animation_finished.is_connected(handle_animation_finished):
		rig.animation.animation_finished.connect(handle_animation_finished)

	_o094b5ca0()




func _o1767e437() -> Dictionary:
	var info: Dictionary = {
		"key" = key, 
		"hframes" = animation.base_sprite.hframes, 
		"vframes" = animation.base_sprite.vframes
	}


	if _o1834e8d7():
		var equipments: Array[Dictionary] = []

		for equipment in (animation as PlayerAnimation).equipments.values():
			equipments.append((equipment as Equipment)._of7e17d14())

		info["appearance"] = appearance
		info["equipments"] = equipments

	return info


func get_footprint() -> Rect2i:
	var anchor: Vector2i = super.get_footprint().position


	var width: int = maxi(tile_width, 1)
	var height: int = maxi(_o44aa9df8, 1)

	return Rect2i(anchor.x, anchor.y - (height - 1), width, height)



func _o74f51e63() -> Array[Vector2i]:
	var cells: Array[Vector2i] = []


	if static_collision_shape == null or not static_collision_active:
		return cells

	var rect: Rect2 = static_collision_shape.global_transform * static_collision_shape.shape.get_rect()


	var start: Vector2i = MapParser._o459270e2(Vector2i(rect.position.round()))
	var end: Vector2i = MapParser._o459270e2(Vector2i(rect.end.round()) - Vector2i.ONE)

	for x in range(start.x, end.x + 1):
		for y in range(start.y, end.y + 1):
			cells.append(Vector2i(x, y))

	return cells


func _o094b5ca0(_offset: int = 0) -> void :
	super._o094b5ca0(_offset)

	entity_info._o48c699f4()


func handle_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void :
	super.handle_input_event(viewport, event, shape_idx)


func handle_hover_entered() -> void :

	if prop:
		return

	Cursor.update("talk", instance, display_name)
	Cursor._o32cb5c09("talk", instance, display_name)

	show_outline()


func handle_hover_exited() -> void :

	if prop:
		return

	Cursor.update()
	Cursor.mouse_left(instance)

	hide_outline()


func is_interactable() -> bool:
	return not prop and super.is_interactable()




func _of6648fe9() -> bool:
	return prop or super._of6648fe9()



func _o6deaed6e() -> bool:
	return true
