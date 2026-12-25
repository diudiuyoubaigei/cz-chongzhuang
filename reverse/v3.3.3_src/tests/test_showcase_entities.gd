extends GutTest













const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _oe40487b3: String = "res://scenes/showcase/showcase_entities.tscn"


const APPEARANCE: Array = [1, 0, 2, 1, 3, 2, 1, 2, 3]


const _oc15f174b: Dictionary = {"position": Vector2(40.5, 60.5), "moving": false, "orientation": 1}


const _oe2029843: int = 120








func _od62bfa1d() -> EntityController:
	var controller: EntityController = EntityController.new()
	var pool: Pool = Pool.new()

	pool.name = "Player Pool"
	pool.entity_count = 0
	pool.child_object = load(_ofcd39658) as PackedScene

	controller.add_child(pool)

	return controller


func _oa744a64b(instance: String) -> Dictionary:
	return {
		"type": Modules.EntityType.Player, 
		"instance": instance, 
		"x": 12.5, 
		"y": 14.5, 
		"movement_speed": 250, 
		"orientation": 1, 
		"level": 3, 
		"health": 10, 
		"max_health": 10, 
		"path": {"timestamp": -1, "path": []}, 
		"status_effects": [], 
		"element_statuses": [], 
		"name": "Remote", 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": 0, 
		"name_icons": [], 
		"guild": {}, 
		"appearance": {}, 
		"equipments": {}
	}


func _occ6212fc() -> ShowcaseCrowd:
	var host: Node2D = Node2D.new()
	var controller: EntityController = (load(_oe40487b3) as PackedScene).instantiate() as EntityController

	host.add_child(controller)
	add_child_autofree(host)

	return ShowcaseCrowd.new(controller)


func _ob90f4513(gear: Array, pet: String, mounted: bool = false) -> Dictionary:
	return ShowcaseParser._oe0122711(_o9f00d4d3._ob90f4513(APPEARANCE, gear, pet, mounted))


func _o3c1aabf7(kind: String, key: String, count: int) -> Array[Dictionary]:
	var listed: Array = []

	for index in count:
		listed.append({"kind": kind, "key": key, "x": index, "y": 12})

	return ShowcasePack._o252d0905({"fixtures": listed})


func _o47373b17(entity: Entity) -> bool:
	return not entity._o70ed819d().visible





func _oae55ba2e() -> void :
	var game: FakeGame = FakeGame.new()
	var controller: EntityController = _od62bfa1d()
	var map: Map = autofree(Map.new())

	game.add_child(controller)
	add_child_autofree(game)

	assert_eq(controller.game, game, "the parent is the game")
	assert_not_null(controller._o767f9fe2, "the press router is built in game")
	assert_null(controller.map, "the game has no map yet")

	game.map = map

	assert_eq(controller.map, map, "read through the game, so a late map is seen")
	assert_not_null(controller._oe8335dae, "the pool is found by name")
	assert_null(controller._o540e73f3, "an absent pool is null, not an error")



func _oeb612635() -> void :
	var game: FakeGame = FakeGame.new()
	var controller: EntityController = _od62bfa1d()

	game.add_child(controller)
	add_child_autofree(game)

	controller.handle_spawn(_oa744a64b("7-remote"))

	var player: Player = controller.find("7-remote") as Player

	assert_not_null(player, "spawned")
	assert_eq(player.get_parent(), controller._oe8335dae, "from the pool")
	assert_eq(player.display_name, "Remote")
	assert_true(player.animation.animation_sound.is_connected(controller._o0a126872.bind(player)), "footsteps in game")

	game.target = player
	game.player.tab_selected_node = player

	controller._oe7a50971({"instance": "7-remote", "instant": false})

	assert_false(controller.has("7-remote"), "removed")
	assert_true(game.cleared, "the target was cleared")
	assert_true(game.player._o302efb2e, "the tab selection was cleared")




func _oc237c91f() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	assert_null(crowd.controller.game)
	assert_null(crowd.controller._o767f9fe2, "nothing is pressed behind the login form")
	assert_not_null(crowd.controller._oe8335dae)

	crowd._ob4f52c02()

	assert_eq(crowd.controller._oe8335dae.free.size(), 1, "a hidden player waits in the pool")



func _o1c2467c6() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()
	var look: Dictionary = _ob90f4513([[Modules.Equipment.Helmet, "wolfhelmet"], [Modules.Equipment.Weapon, "firesword"]], "carnivorousflower")

	crowd.spawn(4, look, 0, _oc15f174b, 0)

	var player: Player = crowd.controller.find("showcase-4") as Player

	assert_not_null(player, "a remote player")
	assert_false(player.main_player)
	assert_eq(player.display_name, "", "no name")
	assert_true(_o47373b17(player), "no nameplate")
	assert_eq(player.position, Vector2(40.5, 60.5) * MapParser.tile_size, "where the stream puts it")
	assert_eq(player.animation.skin_type, 1)
	assert_eq(player.animation.eyes_type, 2, "the third short is the eyes")
	assert_eq(player.animation.hair_type, 3, "the fifth is the hair")
	assert_eq(player.animation.equipments[Modules.Equipment.Helmet].key, "wolfhelmet")
	assert_eq(player.animation.equipments[Modules.Equipment.Weapon].key, "firesword")
	assert_eq(player.animation.equipments[Modules.Equipment.Chestplate].key, "", "nothing else worn")
	assert_eq(player.modulate.a, 0.0, "it fades in from nothing")
	assert_eq(crowd.controller.entities.size(), 1, "no pet from the lead key")


func _o49865003() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(4, _ob90f4513([[Modules.Equipment.Mount, "horse"]], "", true), 0, _oc15f174b, 0)

	var player: Player = crowd.controller.find("showcase-4") as Player

	assert_true(player.animation.equipments[Modules.Equipment.Mount]._o911ab359(), "riding")

	crowd.apply_look(4, _ob90f4513([[Modules.Equipment.Mount, "horse"]], "", false), 1, _oc15f174b, 0)

	assert_false(player.animation.equipments[Modules.Equipment.Mount]._o911ab359(), "off again, the mount still worn")



func _oe895f9b8() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(4, _ob90f4513([], "carnivorousflower"), 0, _oc15f174b, 0)
	crowd.spawn(6, ShowcaseParser._oe0122711(_o9f00d4d3._o915f244f("carnivorousflower", 4, "trail", 1)), 0, _oc15f174b, 0)

	var pet: Pet = crowd.controller.find("showcase-6") as Pet

	assert_not_null(pet, "a pet")
	assert_eq(pet.owner_instance, "showcase-4", "owned by the player")
	assert_eq(pet.formation_slot, 1)
	assert_true(_o47373b17(pet), "no label on the pet")

	crowd.apply_look(6, ShowcaseParser._oe0122711(_o9f00d4d3._o915f244f("carnivorousflower", 4, "orbit", 2)), 1, _oc15f174b, 0)

	assert_eq(crowd.controller.find("showcase-6"), pet, "the same pet")
	assert_eq(pet.formation, "orbit")
	assert_eq(pet.formation_slot, 2)


func _o2d95741f() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(9, ShowcaseParser._oe0122711(_o9f00d4d3._o6772d459("sorcerer")), 0, _oc15f174b, 0)

	var npc: NPC = crowd.controller.find("showcase-9") as NPC

	assert_not_null(npc)
	assert_eq(npc.key, "sorcerer")
	assert_true(npc.visible, "drawn")
	assert_true(_o47373b17(npc), "no nameplate")



func _o90e522ca() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()
	var keys: Array = ["bloodwood", "peachbush", "marblerock", "polespot"]

	for index in keys.size():
		crowd.spawn(20 + index, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900(keys[index], Modules.ResourceState.Default)), 0, _oc15f174b, 0)

	var tree: TreeObject = crowd.controller.find("showcase-20") as TreeObject

	assert_not_null(tree, "a tree")
	assert_eq(tree.get_parent(), crowd.controller._o89fc0285, "from the tree pool")
	assert_eq(crowd.controller.find("showcase-21").get_parent(), crowd.controller._o539e3e77, "a bush from its pool")
	assert_true(crowd.controller.find("showcase-22") is Rock, "a rock")
	assert_true(crowd.controller.find("showcase-23") is FishSpot, "a fishing spot")
	assert_eq(tree.grid_position, Vector2i(40, 60), "on its tile")
	assert_false(tree.depleted)
	assert_false(tree.static_collision_active, "walk-through")

	for index in keys.size():
		assert_true(_o47373b17(crowd.controller.find("showcase-%d" % (20 + index)) as Entity), "%s unlabelled" % keys[index])


func _o052b6a66() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(3, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("marblerock", Modules.ResourceState.Default)), 0, _oc15f174b, 0)

	var rock: Rock = crowd.controller.find("showcase-3") as Rock

	crowd.apply_look(3, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("marblerock", Modules.ResourceState.Depleted)), 1, _oc15f174b, 0)

	assert_eq(crowd.controller.find("showcase-3"), rock, "the same rock")
	assert_true(rock.depleted, "mined out")
	assert_eq(crowd.spawned[3].revision, 1)

	crowd.apply_look(3, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("marblerock", Modules.ResourceState.Default)), 2, _oc15f174b, 0)

	assert_false(rock.depleted, "grown back")


func _oc8992f11() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var spawn: PackedByteArray = _o9f00d4d3.spawn(0, 6, _o9f00d4d3._o39e2e900("marblerock", Modules.ResourceState.Default, 1))
	var snapshot: PackedByteArray = _o9f00d4d3._od0b2d633(1000, 200, [spawn], [[_o9f00d4d3.entry(6, 0, 1000, 2000, false, 1)]])
	var moved: PackedByteArray = _o9f00d4d3._od0b2d633(1200, 200, [], [[], [], [], [], [_o9f00d4d3.entry(6, 0, 1400, 2000, false, 1)]])

	playback._o64c5e30a(ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Snapshot, snapshot)), 0)
	playback._o413cde4b(ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Chunk, moved)), 0)

	playback._o0b54c371 = 1500.0
	crowd.sync(playback, 0, 1.0)

	var rock: Rock = crowd.controller.find("showcase-6") as Rock

	assert_not_null(rock, "spawned")
	assert_eq(rock.position, Vector2(10.5, 20.5) * MapParser.tile_size, "on its first tile while the move is still to come")

	playback._o0b54c371 = 2100.0
	crowd.sync(playback, 0, 1.0)

	assert_eq(rock.position, Vector2(14.5, 20.5) * MapParser.tile_size, "on the new tile at once")


func _oec483725() -> void :
	var info: Dictionary = ShowcaseCrowd._o56a2c39c("showcase-1", "bloodwood", Modules.ResourceState.Default, 3, Vector2(4, 5))

	assert_eq(info.type, Modules.EntityType.Tree)
	assert_eq(info.variety_index, 3)
	assert_false(info.colliding)
	assert_eq(ShowcaseCrowd._o56a2c39c("showcase-2", "no_such_resource", 0, 0, Vector2.ZERO), {}, "an unknown key spawns nothing")


func _o338cadb4() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(5, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("bloodwood", Modules.ResourceState.Depleted)), 0, _oc15f174b, 0)

	assert_true((crowd.controller.find("showcase-5") as TreeObject).depleted)



func _obeec790f() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd._of9e25785(ShowcasePack._o252d0905({"fixtures": [
		{"kind": "resource", "key": "bloodwood", "x": 10, "y": 12}, 
		{"kind": "npc", "key": "sorcerer", "x": 14, "y": 12}
	]}))

	crowd._odb5d4f12(true)

	var tree: TreeObject = crowd.controller.find("showcase-fixture-0") as TreeObject
	var npc: NPC = crowd.controller.find("showcase-fixture-1") as NPC

	assert_not_null(tree, "the tree stands")
	assert_eq(tree.grid_position, Vector2i(10, 12), "on its tile")
	assert_not_null(npc, "the NPC stands")
	assert_eq(npc.position, Vector2(14.5, 12.5) * MapParser.tile_size, "on its tile centre")
	assert_true(_o47373b17(tree) and _o47373b17(npc), "no labels")

	crowd._odb5d4f12(true)

	assert_eq(crowd.controller.entities.size(), 2, "asking twice stands them once")



func _o4a37bfcc() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd._of9e25785(_o3c1aabf7(ShowcasePack._o788ea8c0, "bloodwood", _oe2029843))
	crowd._odb5d4f12(true)

	var first: int = crowd.controller.entities.size()

	assert_between(first, EntityController._o43316b4e, _oe2029843 - 1, "the first frame stands only some")

	var frames: int = 1


	while crowd.next_fixture < _oe2029843 and frames < _oe2029843:
		crowd._odb5d4f12(true)
		frames += 1

	assert_eq(crowd.controller.entities.size(), _oe2029843, "all of them stand in the end")
	assert_gt(frames, 1, "over more than one frame")

	var last: TreeObject = crowd.controller.find(ShowcaseCrowd._of9f48598 + str(_oe2029843 - 1)) as TreeObject

	assert_eq(last.grid_position, Vector2i(_oe2029843 - 1, 12), "the last one on its tile")
	assert_true(_o47373b17(last), "unlabelled")

	crowd._odb5d4f12(true)

	assert_eq(crowd.controller.entities.size(), _oe2029843, "asking again adds none")



func _o325fd868() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd._of9e25785(_o3c1aabf7(ShowcasePack._oaa3200a3, "sorcerer", _oe2029843))
	crowd._odb5d4f12(true)

	var stood: int = crowd.controller.entities.size()

	crowd._odb5d4f12(false)
	crowd._odb5d4f12(false)

	assert_eq(crowd.controller.entities.size(), stood, "nothing more stands")
	assert_null(crowd.controller.find(ShowcaseCrowd._of9f48598 + "0"), "those that stood are leaving")

	await wait_seconds(ShowcaseCrowd._oaa6ee312 + 0.2)

	assert_eq(crowd.controller.entities.size(), 0, "and gone after their fade")


func _o43db35df() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd._of9e25785(ShowcasePack._o252d0905({"fixtures": [
		{"kind": "resource", "key": "bloodwood", "x": 10, "y": 12}, 
		{"kind": "npc", "key": "sorcerer", "x": 14, "y": 12}
	]}))
	crowd._odb5d4f12(true)

	var tree: Node2D = crowd.controller.find("showcase-fixture-0")

	crowd._odb5d4f12(false)

	assert_eq(crowd.controller.find("showcase-fixture-0"), tree, "the tree stays")
	assert_null(crowd.controller.find("showcase-fixture-1"), "the NPC is leaving")

	crowd._odb5d4f12(true)

	assert_eq(crowd.controller.find("showcase-fixture-0"), tree, "the same tree, never stood twice")
	assert_not_null(crowd.controller.find("showcase-fixture-1"), "the NPC is back")




func _o8610d22c() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()
	var tile: Dictionary = {"position": Vector2(10, 12)}

	crowd._of9e25785(_o3c1aabf7(ShowcasePack._o788ea8c0, "bloodwood", 11))


	for frame in 11:
		crowd._odb5d4f12(true)

	var fixture: TreeObject = crowd.controller.find(ShowcaseCrowd._of9f48598 + "10") as TreeObject

	crowd.spawn(5, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("bloodwood", Modules.ResourceState.Depleted)), 0, tile, 0)

	assert_eq(crowd.controller.entities.size(), 11, "no second tree")
	assert_true(crowd.spawned[5].adopted, "the fixture taken over")
	assert_true(fixture.depleted, "a stump")
	assert_false(fixture.is_falling, "without a fall")

	crowd.spawn(6, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("bloodwood", Modules.ResourceState.Default)), 0, tile, 0)

	assert_false(crowd.spawned[6].adopted, "one fixture, one handle")

	crowd.depart(5, true)

	assert_eq(crowd.controller.find(ShowcaseCrowd._of9f48598 + "10"), fixture, "the fixture stays")
	assert_false(fixture.depleted, "grown back")
	assert_false(crowd.spawned.has(5), "the handle is gone")


func _o06c9c751() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()
	var last: Vector2 = Vector2(_oe2029843 - 1, 12)

	crowd._of9e25785(_o3c1aabf7(ShowcasePack._o788ea8c0, "bloodwood", _oe2029843))
	crowd._odb5d4f12(true)

	assert_true(crowd._o535bc31c(last), "the last one has not stood yet")
	assert_false(crowd._o535bc31c(Vector2(0, 40)), "a tile with no fixture never waits")

	var frames: int = 1


	while not crowd._oec1065e4 and frames < _oe2029843:
		crowd._odb5d4f12(true)
		frames += 1

	assert_false(crowd._o535bc31c(last), "stood")

	crowd.spawn(7, ShowcaseParser._oe0122711(_o9f00d4d3._o39e2e900("oak", Modules.ResourceState.Default)), 0, {"position": last}, 0)

	assert_false(crowd.spawned.get(7, {"adopted": true}).adopted, "another key is its own entity")


func _o480ef4fc() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(4, _ob90f4513([[Modules.Equipment.Helmet, "wolfhelmet"]], ""), 0, _oc15f174b, 0)

	var player: Player = crowd.controller.find("showcase-4") as Player

	crowd.apply_look(4, _ob90f4513([[Modules.Equipment.Weapon, "firesword"]], "carnivorousflower"), 1, _oc15f174b, 0)

	assert_eq(crowd.controller.find("showcase-4"), player, "the same entity")
	assert_eq(player.animation.equipments[Modules.Equipment.Helmet].key, "", "the helmet came off")
	assert_eq(player.animation.equipments[Modules.Equipment.Weapon].key, "firesword")
	assert_eq(crowd.spawned[4].revision, 1)


func _ob416390e() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()

	crowd.spawn(1, _ob90f4513([], ""), 0, _oc15f174b, 0)
	crowd.spawn(2, _ob90f4513([], ""), 0, _oc15f174b, 0)

	crowd.depart(1, false)

	assert_false(crowd.controller.has("showcase-1"), "gone at once")
	assert_eq(crowd.controller._oe8335dae.free.size(), 1, "back in the pool")

	crowd.depart(2, true)

	assert_false(crowd.controller.has("showcase-2"), "its name is free for a new spawn at once")
	assert_eq(crowd.controller.entities.size(), 1, "the player still fading")

	await wait_seconds(ShowcaseCrowd._oaa6ee312 + 0.2)

	assert_eq(crowd.controller.entities.size(), 0, "removed after the fade")
	assert_eq(crowd.controller._oe8335dae.free.size(), 2, "both players pooled")


func _obbb24101() -> void :
	var crowd: ShowcaseCrowd = _occ6212fc()
	var playback: ShowcasePlayback = ShowcasePlayback.new()
	var body: PackedByteArray = _o9f00d4d3._od0b2d633(1000, 200, [_o9f00d4d3.spawn(0, 5, _o9f00d4d3._ob90f4513(APPEARANCE, [], ""))], [[_o9f00d4d3.entry(5, 0, 1050, 2050, true, 3)]])

	playback._o64c5e30a(ShowcaseParser._o83784717(_o9f00d4d3.packet(Opcodes.Showcase.Snapshot, body)), 0)
	crowd.sync(playback, 0, 1.0)

	var player: Player = crowd.controller.find("showcase-5") as Player

	assert_not_null(player, "spawned from the snapshot")
	assert_eq(player.position, Vector2(10.5, 20.5) * MapParser.tile_size)
	assert_eq(player.modulate.a, 0.0, "just arrived")

	crowd.sync(playback, int(ShowcaseCrowd._oaa6ee312 * 1000.0), 0.5)

	assert_almost_eq(player.modulate.a, 0.5, 0.001, "arrived, and as faded in as the stream")

	playback._o082f991b({"state": Enums.ShowcaseSourceState.Changed, "reason": Enums.ShowcaseEndReason.None, "world": ""})
	crowd.sync(playback, 0, 1.0)

	assert_true(crowd.spawned.is_empty(), "a new source sends everyone away")






class FakeGame extends GameBase:

	var map: Map = null


	var player: FakePlayer = FakePlayer.new()


	var interface: FakeInterface = FakeInterface.new()


	var audio: FakeAudio = FakeAudio.new()


	var transition: Node = null
	var handler: Node = null


	var target: Node = null
	var last_selected_entity: Node = null


	var cleared: bool = false


	func _exit_tree() -> void :
		player.free()


	func clear_target() -> void :
		target = null
		cleared = true


class FakePlayer extends Node2D:

	var tab_selected_node: Node = null


	var pet: String = ""


	var _o302efb2e: bool = false


	func clear_tab_selection() -> void :
		tab_selected_node = null
		_o302efb2e = true


	func hide_interact_prompt(_node: Node) -> void :
		pass


class FakeInterface extends RefCounted:

	var hover_info: FakeHoverInfo = FakeHoverInfo.new()


	func _ob37cbd93(_summoned: bool) -> void :
		pass


class FakeHoverInfo extends RefCounted:

	var active_instance: String = ""


	func _off93953d(_name: String, _health: int, _max_health: int, _instance: String) -> void :
		pass


class FakeAudio extends RefCounted:

	func _o7c8d7735(_position: Vector2) -> void :
		pass


	func _o85f5117c(_key: String, _position: Vector2) -> void :
		pass
