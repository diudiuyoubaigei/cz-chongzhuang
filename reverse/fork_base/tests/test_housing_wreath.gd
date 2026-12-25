extends GutTest











const TILE: Vector2i = Vector2i(1580, 520)


const _o3d256e84: Dictionary = {
	"kit_wall": {"material": "oak_wall"}, 
	"kit_door": {"material": "oak_door"}, 
	"classic_door": {"type": "doorway"}, 
	"classic_wall": {"type": "wall"}, 
	"kit_floor": {"material": "oak_floor"}
}






func piece(key: String, tile: Vector2i) -> Dictionary:
	return {"key": key, "x": tile.x, "y": tile.y, "layer": 1}


func _o364edc17(_key: String) -> Vector2i:
	return Vector2i.ONE


func _o88cfd3f8() -> void :
	var pieces: Array = [
		piece("kit_wall", TILE + Vector2i.LEFT), 
		piece("kit_door", TILE), 
		piece("kit_wall", TILE + Vector2i.RIGHT)
	]

	assert_eq(HousingWreathLayer._o05dfd90a(pieces, _o3d256e84, _o364edc17), [TILE])


func _o760b81e4() -> void :
	var pieces: Array = [
		piece("kit_wall", TILE + Vector2i.UP), 
		piece("kit_door", TILE), 
		piece("kit_wall", TILE + Vector2i.DOWN)
	]

	assert_eq(HousingWreathLayer._o05dfd90a(pieces, _o3d256e84, _o364edc17), [])


func _o9b8d2d88() -> void :
	var pieces: Array = [
		piece("classic_wall", TILE + Vector2i.LEFT), 
		piece("classic_door", TILE), 
		piece("kit_floor", TILE + Vector2i.UP), 
		piece("kit_floor", TILE + Vector2i.DOWN)
	]

	assert_eq(HousingWreathLayer._o05dfd90a(pieces, _o3d256e84, _o364edc17), [TILE])


func _of330d97a() -> void :
	assert_eq(HousingWreathLayer._o05dfd90a([piece("kit_door", TILE)], _o3d256e84, _o364edc17), [TILE])


func _oae2310f6() -> void :
	var layer: HousingWreathLayer = autofree(HousingWreathLayer.new())

	layer._oe521e059 = _o364edc17
	layer.doorways = [TILE]
	layer._o17d1c1ec(true)

	assert_true(layer.decorated)

	layer.clear()

	assert_false(layer.decorated)
	assert_eq(layer.doorways, [])


func _o93b54929() -> void :
	var bytes: PackedByteArray = PackedByteArray()

	bytes.append_array(_od530ce23("owner"))
	bytes.append_array(_od530ce23("Owner"))
	bytes.append_array(PackedByteArray([1]))
	bytes.append_array(PackedByteArray([0, 4, 0, 6]))
	bytes.append_array(PackedByteArray([0, 0, 0, 9]))
	bytes.append_array(PackedByteArray([0, 2]))
	bytes.append_array(_od530ce23(""))
	bytes.append_array(PackedByteArray([0, 0, 0, 0, 0, 0, 0, 0]))
	bytes.append_array(PackedByteArray([0, 0, 0, 0]))
	bytes.append_array(PackedByteArray([0]))
	bytes.append_array(_od530ce23("World 1"))
	bytes.append_array(PackedByteArray([0, 1, 1]))

	var summary: Dictionary = HousingHandler._o1d911632(IncomingPacket._odde04dd3(bytes))

	assert_true(summary.ownerHome)
	assert_true(summary.decorated)


func _o4cc90123() -> void :
	var data: Dictionary = Utils._oeca0ba78("mobs", "mob_animation_winterlight_reindeer")
	var player: AnimationPlayer = autofree(Utils._o6b65d908(data))

	for facing in ["down", "right", "up"]:
		assert_true(player.has_animation("hit_" + facing), "hit_" + facing)
		assert_true(player.has_animation("attack_" + facing), "attack_" + facing)

	assert_true(player.has_animation("death"))


func _od530ce23(value: String) -> PackedByteArray:
	var utf8: PackedByteArray = value.to_utf8_buffer()
	var bytes: PackedByteArray = PackedByteArray([(utf8.size() >> 8) & 255, utf8.size() & 255])

	bytes.append_array(utf8)

	return bytes
