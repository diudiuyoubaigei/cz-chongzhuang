extends GutTest










var saved_server_time: int = -1
var _od6ab1592: String = ""
var saved_reduced_effects: bool = false






const _oa178590e: String = "res://scenes/entities/item.tscn"


const _oa07efba3: String = "res://scenes/entities/mob.tscn"


const _od5c77c70: String = "orange"
const _of2a51e89: String = "ironroundshield"


const COW_KEY: String = "cow"


const ITEM_INSTANCE: String = "3-gift"
const COW_INSTANCE: String = "1-cow"
const _o6496500d: String = "1-unspawned"


const OWNER: String = "Flavius"
const _o5f2bba75: String = "Somebody"


const TOSS_AT: int = 1759000000123


const TOSS_TILE: Vector2i = Vector2i(120, 340)


const LANDING: Vector2 = Vector2(124.5, 342.5)


const _oc41c9102: int = 6
const _o0c131fd7: int = 2
const _ofea30728: int = 3


const _ofc1f62e7: float = 0.05






func _o7594f807() -> void :
	saved_server_time = Modules._oa0f5cfbb
	_od6ab1592 = Modules.DISPLAY_NAME
	saved_reduced_effects = Modules.GameSettings.reduced_effects

	Modules.DISPLAY_NAME = _o5f2bba75
	Modules.GameSettings.reduced_effects = false


func _o8d502f94() -> void :
	Modules._oa0f5cfbb = saved_server_time
	Modules.DISPLAY_NAME = _od6ab1592
	Modules.GameSettings.reduced_effects = saved_reduced_effects







func put_short(bytes: PackedByteArray, value: int) -> void :
	bytes.append((value >> 8) & 255)
	bytes.append(value & 255)





func put_int(bytes: PackedByteArray, value: int) -> void :
	for shift in [24, 16, 8, 0]:
		bytes.append((value >> shift) & 255)





func put_string(bytes: PackedByteArray, value: String) -> void :

	if value.is_empty():
		put_short(bytes, -1)
		return

	var utf8: PackedByteArray = value.to_utf8_buffer()

	put_short(bytes, utf8.size())
	bytes.append_array(utf8)






func _o02ccf54e(bytes: PackedByteArray, instance: String, item_count: int) -> void :
	bytes.append(Modules.EntityType.Item)
	put_string(bytes, instance)
	put_string(bytes, _od5c77c70)
	put_int(bytes, int(LANDING.x * 100))
	put_int(bytes, int(LANDING.y * 100))
	bytes.append(1)
	bytes.append(1)
	bytes.append(0)
	put_int(bytes, item_count)


func _o077ac100() -> PackedByteArray:
	return PackedByteArray([
		0, 120, 1, 84, 
		0, 0, 1, 153, 140, 145, 246, 123, 
		0, 7, 70, 108, 97, 118, 105, 117, 115
	])


func _oe434f31c() -> PackedByteArray:
	return PackedByteArray([
		255, 255, 255, 255, 
		0, 0, 0, 0, 0, 0, 0, 0, 
		255, 255
	])




func _o49c9639f(spawns: Array) -> IncomingPacket:
	var bytes: PackedByteArray = PackedByteArray([Packets.Entity, 1, Modules.UpdateFlag.Spawn])

	put_short(bytes, spawns.size())

	for spawn in spawns:
		bytes.append_array(spawn)

	return IncomingPacket.new(bytes)





func _of0684102(instance: String, tail: PackedByteArray) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray()

	_o02ccf54e(bytes, instance, 1)
	bytes.append_array(tail)

	return bytes




func _o37114667(entries: Array) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Update)

	outgoing.write_short(entries.size())

	for entry in entries:
		outgoing.write_string(entry[0])
		outgoing.write_byte(1)
		outgoing.write_byte(_oc41c9102)
		outgoing.write_byte(entry[1])

	return IncomingPacket.new(outgoing.buffer)





func read_update(controller: EntityController, packet: IncomingPacket) -> void :
	var count: int = packet.read_short()

	for i in range(count):
		controller._o2869cf70(packet.read_string(), packet)


func _oeed8de9c() -> Mob:
	var mob: Mob = (load(_oa07efba3) as PackedScene).instantiate() as Mob

	add_child_autofree(mob)

	mob._o97410544({
		"instance": COW_INSTANCE, 
		"key": COW_KEY, 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": 200, 
		"variety_index": 1
	})

	mob.spawn()

	return mob


func _od62bfa1d() -> EntityController:
	var controller: EntityController = autofree(EntityController.new())
	var pool: Pool = Pool.new()

	pool.child_object = load(_oa178590e) as PackedScene
	pool.entity_count = 0

	add_child_autofree(pool)

	controller._obc01c8e4 = pool

	return controller






func _of9e19d63(key: String, toss_at: int, owner_name: String) -> Dictionary:
	return {
		"type": Modules.EntityType.Item, 
		"instance": ITEM_INSTANCE, 
		"key": key, 
		"x": LANDING.x, 
		"y": LANDING.y, 
		"blinking": false, 
		"count": 1, 
		"toss_x": TOSS_TILE.x if toss_at > 0 else -1, 
		"toss_y": TOSS_TILE.y if toss_at > 0 else -1, 
		"toss_at": toss_at, 
		"owner": owner_name
	}





func _of1e3b922(key: String, owner_name: String) -> ItemObject:
	var item: ItemObject = (load(_oa178590e) as PackedScene).instantiate() as ItemObject

	add_child_autofree(item)

	item.reset()
	item._o97410544(_of9e19d63(key, 0, owner_name))
	item.spawn()

	return item




func set_toss_from_now(seconds_from_now: float) -> void :
	Modules._oa0f5cfbb = Time.get_ticks_msec() - TOSS_AT + int(seconds_from_now * 1000.0)


func get_origin() -> Vector2:
	return (Vector2(TOSS_TILE) + Vector2(0.5, 0.5)) * MapParser.tile_size - Vector2(0.0, EntityController._o01771750)




func _oed1e0a01() -> void :
	var packet: IncomingPacket = _o49c9639f([_of0684102(ITEM_INSTANCE, _o077ac100())])
	var spawn: Dictionary = EntityHandler.read(packet).spawns[0]

	assert_eq(spawn.count, 1, "the count still comes first")
	assert_eq(spawn.toss_x, TOSS_TILE.x, "thrown from the tile at x 120")
	assert_eq(spawn.toss_y, TOSS_TILE.y, "and y 340")
	assert_eq(spawn.toss_at, TOSS_AT, "the throw starts at all eight bytes of the stamp")
	assert_eq(spawn.owner, OWNER, "owned by Flavius")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _o8a23de8f() -> void :
	var packet: IncomingPacket = _o49c9639f([_of0684102(ITEM_INSTANCE, _oe434f31c())])
	var spawn: Dictionary = EntityHandler.read(packet).spawns[0]

	assert_eq(spawn.toss_x, -1, "never thrown on x")
	assert_eq(spawn.toss_y, -1, "or on y")
	assert_eq(spawn.toss_at, 0, "no throw time")
	assert_eq(spawn.owner, "", "no owner, written as a length of -1")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _o018ec044() -> void :
	var public_tail: PackedByteArray = _o077ac100().slice(0, 12)

	put_string(public_tail, "")

	var packet: IncomingPacket = _o49c9639f([
		_of0684102("3-first", _o077ac100()), 
		_of0684102("3-second", _oe434f31c()), 
		_of0684102("3-third", public_tail)
	])

	var spawns: Array = EntityHandler.read(packet).spawns

	assert_eq(spawns.size(), 3, "three spawns")
	assert_eq(spawns[1].instance, "3-second", "the second starts where the first ended")
	assert_eq(spawns[2].instance, "3-third", "and so does the third")
	assert_eq(spawns[2].toss_at, TOSS_AT, "a shower gift is thrown")
	assert_eq(spawns[2].owner, "", "but belongs to nobody")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")





func _o211cb316() -> void :
	var controller: EntityController = autofree(EntityController.new())
	var packet: IncomingPacket = _o37114667([[_o6496500d, _o0c131fd7], [COW_INSTANCE, _ofea30728]])

	read_update(controller, packet)

	assert_eq(packet.remaining(), 0, "every byte of the packet is read")
	assert_true(controller.update_flag_queue.has(_o6496500d), "the first waits for its entity")
	assert_true(controller.update_flag_queue.has(COW_INSTANCE), "the second is read as its own entry")


func _o1839d9ba() -> void :
	var cow: Mob = _oeed8de9c()
	var controller: EntityController = autofree(EntityController.new())

	controller.track_entity(COW_INSTANCE, cow)

	read_update(controller, _o37114667([[_o6496500d, _o0c131fd7], [COW_INSTANCE, _ofea30728]]))

	assert_eq(cow.animation.orientation, Orientation.Points.Right, "the cow faces right")


func _o9bd86493() -> void :
	var controller: EntityController = autofree(EntityController.new())

	read_update(controller, _o37114667([[COW_INSTANCE, _o0c131fd7]]))

	var cow: Mob = _oeed8de9c()

	controller.track_entity(COW_INSTANCE, cow)
	controller._o34bffe5b(cow)

	assert_eq(cow.animation.orientation, Orientation.Points.Left, "the queued byte lands on the spawned cow")
	assert_false(controller.update_flag_queue.has(COW_INSTANCE), "and the queue lets it go")




func _o24d6d28a() -> void :
	set_toss_from_now(0.0)

	assert_eq(EntityController._ofd791ee3(0, 10.0), EntityController._od3417f56, "no stamp, no toss")


func _o9795980d() -> void :
	Modules._oa0f5cfbb = -1

	assert_eq(EntityController._ofd791ee3(TOSS_AT, 10.0), EntityController._od3417f56, "no offset, no toss")


func _oc2e87928() -> void :

	Modules._oa0f5cfbb = 10000 - TOSS_AT

	assert_almost_eq(EntityController._ofd791ee3(TOSS_AT, 10.2), 0.2, 0.001, "under way, partway along")
	assert_almost_eq(EntityController._ofd791ee3(TOSS_AT, 9.7), -0.3, 0.001, "still to come, it waits")
	assert_gt(EntityController._ofd791ee3(TOSS_AT, 13.0), EntityController._od3417f56, "landed long ago")


func _oe80ed3cd() -> void :
	Modules._oa0f5cfbb = 10000 - TOSS_AT

	assert_eq(EntityController._ofd791ee3(TOSS_AT, 5.0), - EntityController._o0cbeff14, "held no longer than the cap")




func _o690d19dc() -> void :
	var controller: EntityController = _od62bfa1d()

	set_toss_from_now(-0.2)

	var item: ItemObject = controller._o5d2ce9cd(_of9e19d63(_od5c77c70, TOSS_AT, ""))

	assert_not_null(item.toss_tween, "the toss is kept on the item")
	assert_true(item.visible, "it shows at once")
	assert_false(item.shadow_sprite.visible, "no shadow in the air")
	assert_false(item._oc14f0a69.visible, "no glints in the air")
	assert_almost_eq(item.scale.x, lerpf(EntityController._o3109d2b7, 1.0, 0.4), _ofc1f62e7, "partway grown")
	assert_eq(item.grid_position, Vector2i(LANDING), "standing on its landing tile all the while")


func _o45193b28() -> void :
	var controller: EntityController = _od62bfa1d()

	set_toss_from_now(0.3)

	var item: ItemObject = controller._o5d2ce9cd(_of9e19d63(_od5c77c70, TOSS_AT, ""))
	var origin: Vector2 = get_origin()

	assert_not_null(item.toss_tween, "the toss waits on the item")
	assert_false(item.visible, "hidden until its wave")
	assert_almost_eq(item.position.x, origin.x, 0.01, "at the thrower on x")
	assert_almost_eq(item.position.y, origin.y, 0.01, "and raised to its body")
	assert_almost_eq(item.scale.x, EntityController._o3109d2b7, 0.001, "at its smallest")


func _oceac17b3() -> void :
	var controller: EntityController = _od62bfa1d()

	set_toss_from_now(-3.0)

	var item: ItemObject = controller._o5d2ce9cd(_of9e19d63(_od5c77c70, TOSS_AT, ""))

	assert_null(item.toss_tween, "nothing thrown")
	assert_eq(item.position, LANDING * MapParser.tile_size, "on its landing")
	assert_true(item._oc14f0a69.visible, "glinting")


func _oa7476a33() -> void :
	var controller: EntityController = _od62bfa1d()

	Modules.GameSettings.reduced_effects = true
	set_toss_from_now(-0.2)

	var item: ItemObject = controller._o5d2ce9cd(_of9e19d63(_od5c77c70, TOSS_AT, ""))

	assert_null(item.toss_tween, "nothing thrown")
	assert_eq(item.position, LANDING * MapParser.tile_size, "on its landing")


func _off27b673() -> void :
	var controller: EntityController = _od62bfa1d()
	var item: ItemObject = _of1e3b922(_od5c77c70, "")
	var landing: Vector2 = item.position

	controller._o71892784(item, TOSS_TILE, EntityController._od3417f56 * 0.5)

	var middle: Vector2 = get_origin().lerp(landing, 0.5) - Vector2(0.0, EntityController._o8badd56c)

	assert_almost_eq(item.position.x, middle.x, 0.01, "halfway along")
	assert_almost_eq(item.position.y, middle.y, 0.01, "at the top of the arc")
	assert_almost_eq(item.scale.x, lerpf(EntityController._o3109d2b7, 1.0, 0.5), 0.001, "half grown")




func _o72624e6f() -> void :
	var controller: EntityController = _od62bfa1d()
	var item: ItemObject = _of1e3b922(_od5c77c70, "")

	controller._o71892784(item, TOSS_TILE, 0.1)

	var tween: Tween = item.toss_tween

	item.reset()

	assert_false(tween.is_valid(), "the toss is killed")
	assert_null(item.toss_tween, "and let go")
	assert_true(item.shadow_sprite.visible, "the shadow is back")
	assert_eq(item.z_index, item._o8f16904a, "drawn at its own layer")


func _off5de3c6() -> void :
	var controller: EntityController = _od62bfa1d()
	var item: ItemObject = _of1e3b922(_od5c77c70, "")

	controller._o71892784(item, TOSS_TILE, -0.1)

	var tween: Tween = item.toss_tween

	item.destroy()

	assert_false(tween.is_valid(), "the toss is killed")

	await wait_seconds(0.3)

	assert_false(item.visible, "and its wave never shows it")


func _o5e10d889() -> void :
	var controller: EntityController = _od62bfa1d()
	var item: ItemObject = _of1e3b922(_od5c77c70, "")
	var landing: Vector2 = item.position

	controller._o71892784(item, TOSS_TILE, EntityController._od3417f56 - 0.1)

	await wait_seconds(0.1 + EntityController._o5e31a21e * 2.0 + 0.2)

	assert_null(item.toss_tween, "no toss left")
	assert_almost_eq(item.position.x, landing.x, 0.01, "on its landing")
	assert_almost_eq(item.position.y, landing.y, 0.01, "the bounce spent")
	assert_almost_eq(item.scale.x, 1.0, 0.001, "full size")
	assert_true(item.shadow_sprite.visible, "its shadow under it")
	assert_true(item._oc14f0a69.visible, "glinting")
	assert_eq(item.z_index, item._o8f16904a, "at its own layer")




func _o468ec48c() -> void :
	var item: ItemObject = _of1e3b922(_od5c77c70, OWNER)

	assert_almost_eq(item.modulate.a, ItemObject._oba0e209d, 0.001, "faded")
	assert_false(item._oc14f0a69.visible, "no glints")

	item.blink()

	assert_almost_eq(item.modulate.a, 1.0, 0.001, "anyone may take it once it blinks")
	assert_true(item._oc14f0a69.visible, "glinting")


func _o8d0c9f83() -> void :
	var item: ItemObject = _of1e3b922(_of2a51e89, OWNER)

	item.blink()

	assert_almost_eq(item.modulate.a, ItemObject._oba0e209d, 0.001, "still faded while it blinks")
	assert_false(item._oc14f0a69.visible, "still no glints")


func _ode67b133() -> void :
	var yours: ItemObject = _of1e3b922(_od5c77c70, _o5f2bba75.to_upper())
	var ownerless: ItemObject = _of1e3b922(_od5c77c70, "")

	assert_almost_eq(yours.modulate.a, 1.0, 0.001, "yours, named in another case")
	assert_true(yours._oc14f0a69.visible, "glinting")
	assert_almost_eq(ownerless.modulate.a, 1.0, 0.001, "nobody's")
	assert_true(ownerless._oc14f0a69.visible, "glinting")


func _o1283410e() -> void :
	var item: ItemObject = _of1e3b922(_od5c77c70, OWNER)

	item.reset()
	item._o97410544(_of9e19d63(_od5c77c70, 0, ""))

	assert_almost_eq(item.modulate.a, 1.0, 0.001, "not faded")
	assert_true(item._oc14f0a69.visible, "glinting")


func _oc1712ef4() -> void :
	var owned: ItemObject = _of1e3b922(_od5c77c70, OWNER)
	var plain: ItemObject = _of1e3b922(_od5c77c70, "")
	var hover_name: String = owned._o7a8d971b()

	assert_true(hover_name.contains(OWNER), "names the owner")
	assert_true(hover_name.contains(owned.display_name), "and the item")
	assert_eq(plain._o7a8d971b(), "", "a plain drop names nothing")
