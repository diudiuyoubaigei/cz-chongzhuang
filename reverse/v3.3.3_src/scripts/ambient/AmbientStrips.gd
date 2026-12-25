class_name AmbientStrips

extends Node2D












var controller: AmbientController



var strips: Array[Dictionary] = []


var account_type: int = -1


var _oc5e0fc65: PlayerState






const _o175e1030: String = "res://images/sprites/"
const _ofb580a65: String = ".png"




const _o2c438fd9: String = "tilesheet-3.png"
const _o18a1028f: Rect2i = Rect2i(40, 29, 11, 5)






func _ready() -> void :
	controller.quest_stages.stage_changed.connect(handle_stage_changed)
	controller.demo_struck.connect(_odce0bbf3)
	_oc5e0fc65.changed.connect(_of0d4bb4b)

	NetEvents.npc_received.connect(_o78a25992)
	StateHub.camera_path_requested.connect(_o2a581ad5)





func initialize(owner_controller: AmbientController, state: PlayerState) -> void :
	controller = owner_controller
	_oc5e0fc65 = state

	y_sort_enabled = true

	for entry in controller.data.emitters:
		if entry.kind != AmbientData._o809affab:
			continue

		var trigger: PackedStringArray = AmbientData._o4ffbefa9(entry)

		strips.append({
			"entry": entry, 
			"kind": trigger[0], 
			"argument": trigger[1], 
			"ended": false, 
			"node": null, 
			"cover": null
		})

	account_type = _oc5e0fc65.account_type

	settle()


func settle() -> void :
	for strip in strips:
		if _o8de8b9b3(strip):
			strip.ended = true




func _o8de8b9b3(strip: Dictionary) -> bool:
	match strip.kind:
		AmbientData._o1267096b:
			return controller._oc6b31bf6(str(strip.entry.get("quest", "")), strip.argument)

		AmbientData._odfd1c9f2:
			return _ob6a5cf7e(_oc5e0fc65.account_type) == strip.argument

	return false




func reconcile(active: Rect2) -> void :
	for strip in strips:
		var inside: bool = active.has_point(get_anchor(strip.entry))
		var drawn: bool = is_instance_valid(strip.node)

		if drawn and not inside:
			remove(strip)
		elif strip.ended and inside and not drawn and _o4a7b0a45(strip.entry):
			draw(strip, false)





func trigger(kind: String, argument: String) -> void :
	for strip in strips:
		if strip.kind != kind or not _o05ca2d20(kind, argument, strip.argument):
			continue

		strip.ended = true

		if not controller._o1960ad80().has_point(get_anchor(strip.entry)):
			continue

		draw(strip, true)






static func _o05ca2d20(kind: String, said: String, wanted: String) -> bool:

	if kind == AmbientData._o48aaee62:
		wanted = wanted.trim_suffix(AmbientData._ocdbe9c51)


	if said == wanted:
		return true

	return (kind == AmbientData._o48aaee62 or kind == AmbientData._oa3c539bb) and not wanted.is_empty() and said.ends_with(wanted)





func draw(strip: Dictionary, play: bool) -> void :
	var entry: Dictionary = strip.entry
	var texture: Texture2D = Resources._o122c3a96(_o175e1030 + str(entry.get("sprite", "")) + _ofb580a65)

	if texture == null:
		return

	if is_instance_valid(strip.node):
		remove(strip)

	var frames: int = int(entry.get("frames", PropStrip._obb3934f7(texture)))
	var node: PropStrip = PropStrip.create(texture, frames, int(entry.get("ms", PropStrip._of740f33a)))

	node.position = get_anchor(entry) + Vector2(float(entry.get("dx", 0)), float(entry.get("dy", 0)))
	node.hold = bool(entry.get("hold", false))
	node.looping = bool(entry.get("loop", false))
	node._o110842f1 = maxi(int(entry.get("repeat", 1)), 1)

	strip.node = node
	strip.cover = _o728ed895(entry)

	add_child(node)

	node.ended.connect(_o102f8903.bind(strip))


	if not play and not node.looping:
		node._o8390d8b1()




func _o102f8903(strip: Dictionary) -> void :
	if not (strip.node as PropStrip).hold:
		give_back(strip)

		strip.node = null




func remove(strip: Dictionary) -> void :
	if is_instance_valid(strip.node):
		(strip.node as PropStrip).queue_free()

	strip.node = null

	give_back(strip)




func _o728ed895(entry: Dictionary) -> CellCover:
	var size: Vector2i = Vector2i(int(entry.get("cover_w", 0)), int(entry.get("cover_h", 0)))

	if size.x <= 0 or size.y <= 0:
		return null

	var cover: CellCover = CellCover.new()
	var tile: Vector2i = entry.tile


	cover.take(controller.get_map(), Rect2i(Vector2i(tile.x, tile.y - size.y + 1), size), false, _o2c438fd9, _o18a1028f)

	return cover





func _o3884f75a(cell: Vector2i) -> bool:
	return strips.any( func(strip: Dictionary) -> bool: return strip.cover != null and (strip.cover as CellCover).has_cell(cell))




func _of1513f10() -> void :
	for strip in strips:

		if strip.cover != null:
			(strip.cover as CellCover)._ofa7a9a58()




func give_back(strip: Dictionary) -> void :
	if strip.cover != null:
		(strip.cover as CellCover).give_back()

	strip.cover = null




static func _o4a7b0a45(entry: Dictionary) -> bool:
	return bool(entry.get("hold", false)) or bool(entry.get("loop", false))




static func get_anchor(entry: Dictionary) -> Vector2:
	var tile: Vector2i = entry.tile

	return Vector2(tile.x * MapParser.tile_size, (tile.y + 1) * MapParser.tile_size)




static func _ob6a5cf7e(type: int) -> String:
	var keys: Array = Modules.AccountType.keys()

	return str(keys[type]).to_snake_case() if type >= 0 and type < keys.size() else ""


func _of0d4bb4b() -> void :
	if _oc5e0fc65.account_type == account_type:
		return

	account_type = _oc5e0fc65.account_type

	trigger(AmbientData._odfd1c9f2, _ob6a5cf7e(account_type))





func handle_stage_changed(quest_key: String, stage_id: String) -> void :
	for strip in strips:

		if strip.kind == AmbientData._o1267096b and str(strip.entry.get("quest", "")) == quest_key and strip.argument == stage_id and not strip.ended:
			strip.ended = true

			if controller._o1960ad80().has_point(get_anchor(strip.entry)):
				draw(strip, true)




func _odce0bbf3(npc_key: String) -> void :
	trigger(AmbientData._o48aaee62, npc_key)




func _o2a581ad5(key: String) -> void :
	trigger(AmbientData._oc37af756, key)




func _o78a25992(info: Dictionary) -> void :
	if str(info.get("text", "")).is_empty():
		return

	var npc: Node = controller._oadefd269(str(info.get("instance", "")))

	if npc != null and "key" in npc:
		trigger(AmbientData._oa3c539bb, str(npc.key))


func _exit_tree() -> void :
	if NetEvents.npc_received.is_connected(_o78a25992):
		NetEvents.npc_received.disconnect(_o78a25992)

	if StateHub.camera_path_requested.is_connected(_o2a581ad5):
		StateHub.camera_path_requested.disconnect(_o2a581ad5)
