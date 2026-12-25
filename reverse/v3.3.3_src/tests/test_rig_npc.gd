extends GutTest










var game: GameBase
var stages: QuestStageData
var guide: StageGuide






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")


const APPEARANCE: Dictionary = {
	"skin_type": 0, "skin_colour": 0, "hair_type": 1, "hair_colour": 0, "eyes_type": 0, "eyes_colour": 0, 
	"chest_type": 0, "chest_colour": 0, "legs_type": 0, 
	"equipment": [{"type": "weapon", "key": "coppersword"}, {"type": "weapon_skin", "key": ""}]
}


const _od5601986: Vector2i = Vector2i(1590, 97)


const _od05e4cd0: Vector2i = Vector2i(1584, 104)


const _oec7bd7ea: int = 61


const COOK_MSEC: int = 495






func _o7594f807() -> void :
	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)


func _o8d502f94() -> void :
	guide.free()
	game.free()


func _oe0b3b416() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	var rig: PlayerAnimation = npc.animation as PlayerAnimation

	assert_true(npc._o1834e8d7(), "the NPC is on the rig")
	assert_not_null(rig, "its animation is the paper doll")
	assert_eq((rig.equipments[Modules.Equipment.Weapon] as Equipment).key, "coppersword", "the sword is worn")
	assert_true(rig.equipments[Modules.Equipment.Weapon].sprite.visible, "and drawn")
	assert_eq(rig.hair_type, 1, "the hair came from the appearance")
	assert_false(npc.get_node("Animation").visible, "the sheet node stays hidden")



func _o61151662() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	var info: Dictionary = npc._o1767e437()
	var weapon: Dictionary = info.equipments.filter( func(slot: Dictionary) -> bool: return slot.type == Modules.Equipment.Weapon)[0]

	assert_eq(info.appearance, APPEARANCE, "the appearance it wears")
	assert_eq(weapon.key, "coppersword", "its weapon")
	assert_eq(weapon.path_type, "weapon", "serialized as a player's")
	assert_false(add_npc("npc", Fixture._o519b2ccd, _od05e4cd0)._o1767e437().has("appearance"), "a sheet NPC has none")


func _o4469767b() -> void :
	assert_eq(Utils._o234cf237("weapon"), Modules.Equipment.Weapon, "weapon")
	assert_eq(Utils._o234cf237("Weapon_Skin"), Modules.Equipment.WeaponSkin, "weapon_skin")
	assert_eq(Utils._o234cf237("chestplate"), Modules.Equipment.Chestplate, "chestplate")
	assert_eq(Utils._o234cf237("wings"), -1, "an unknown slot is none")


func _o79b712e8() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)
	var home: Vector2 = npc.position

	npc.apply_appearance(APPEARANCE)

	stages.apply(Fixture.progress(1))

	assert_true(guide.demos.has(Fixture._o519b2ccd), "the demo started")

	var demo: NpcDemo = guide.demos[Fixture._o519b2ccd]

	assert_true(demo.running, "and is running")

	await wait_seconds(0.3)

	assert_ne(npc.position, home, "the NPC walks its path")

	stages.apply(Fixture.progress(2))

	assert_false(guide.demos.has(Fixture._o519b2ccd), "the next stage has no demo, so it stopped")
	assert_eq(npc.position, home, "the NPC is back where the server has it")



func _obd2ef093() -> void :
	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)
	var smith: Dictionary = {"npc": Fixture._o519b2ccd, "play": "attack", "facing": "right", "path": [[1591, 97]], "loop": true}

	definitions.tutorial.stages[2]["demos"] = [smith]
	definitions.tutorial.stages[3]["demos"] = [smith.duplicate()]
	stages.definitions = definitions

	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	stages.apply(Fixture.progress(1))

	var first: NpcDemo = guide.demos[Fixture._o519b2ccd]

	stages.apply(Fixture.progress(2))

	var second: NpcDemo = guide.demos.get(Fixture._o519b2ccd)

	assert_ne(second, first, "the stage's new demo took the old one's place")
	assert_eq(str(second.demo.get("play", "")), "attack", "and plays what the new stage asks for")

	stages.apply(Fixture.progress(3))

	assert_eq(guide.demos.get(Fixture._o519b2ccd), second, "the same demo on the next stage plays on")



func _o23197851() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)
	var camera_path: CameraPathPlayer = CameraPathPlayer.new()

	npc.apply_appearance(APPEARANCE)

	game.add_child(camera_path)
	game.camera_path = camera_path


	camera_path.set_process(false)
	camera_path.set_process_input(false)
	camera_path._odaffe3b4 = "gullhaven_arrival"

	stages.apply(Fixture.progress(1))

	assert_false(guide.demos.has(Fixture._o519b2ccd), "held while the path plays")

	camera_path._odaffe3b4 = ""

	StateHub.camera_path_ended.emit("gullhaven_arrival")

	assert_true(guide.demos.has(Fixture._o519b2ccd), "started when it ends")


func _of458681a() -> void :
	add_npc("npc", Fixture._o519b2ccd)

	stages.apply(Fixture.progress(1))

	assert_false(guide.demos.has(Fixture._o519b2ccd), "no rig, no demo")


func _ocd8693e1() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	var demo: NpcDemo = NpcDemo.new()

	npc.add_child(demo)
	demo.start(npc, {"npc": Fixture._o519b2ccd, "play": "attack", "facing": "right", "loop": false})

	await wait_frames(2)

	assert_eq(npc.animation.orientation, Orientation.Points.Right, "it faces right")
	assert_eq(npc.animation.current_animation, "attack", "and swings")

	demo.replay()

	assert_true(demo.running, "a replay runs again")

	demo.stop()

	assert_false(demo.running, "and stops")



func _o6c468474() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	var path: Array = [[_od5601986.x, _od5601986.y - 5, "dash"], [_od5601986.x, _od5601986.y - 7]]
	var demo: NpcDemo = NpcDemo.new()

	assert_eq(demo._o0167be3b(path), [true, false] as Array[bool], "only the marked step dashes")

	npc.add_child(demo)
	demo.start(npc, {"npc": Fixture._o519b2ccd, "play": "walk", "path": path, "loop": false})

	await wait_frames(2)

	assert_not_null(_oa1860a40(npc), "the dash streak plays on the NPC")

	await wait_seconds(NpcDemo._oca97dd18 + 0.1)

	var landed: Vector2 = Vector2(MapParser._o66ae2dbe(Vector2i(_od5601986.x, _od5601986.y - 5)))

	assert_almost_eq(npc.position, landed, Vector2(0.5, 0.5), "five tiles crossed inside the dash")

	await wait_seconds(NpcDemo._od1549bd5 * 0.5)

	assert_almost_eq(npc.position, landed, Vector2(0.5, 0.5), "and it rests there, the cooldown")

	demo.stop()



func _o36f20098() -> void :
	var demo: NpcDemo = NpcDemo.new()
	var path: Array = [[_od5601986.x, _od5601986.y - 1], [_od5601986.x, _od5601986.y - 6, "dash"], [_od5601986.x, _od5601986.y - 8]]

	demo.home = Vector2(MapParser._o66ae2dbe(_od5601986))

	var route: Array[Vector2] = demo.get_route(path)
	var back: Array[Vector2] = demo._o38ecad4c(route)
	var back_dashes: Array[bool] = demo._o0167be3b(path)

	back_dashes.reverse()

	var out_legs: Array = []
	var back_legs: Array = []
	var from: Vector2 = demo.home

	for index in route.size():
		out_legs.append([from, route[index], demo._o0167be3b(path)[index]])
		from = route[index]

	for index in back.size():
		back_legs.append([back[index], from, back_dashes[index]])
		from = back[index]

	back_legs.reverse()

	assert_eq(back_legs, out_legs, "every leg back is a leg out reversed, dashed where that one was")

	demo.free()



func _ob1f6b875() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	stages.apply(Fixture.progress(1))

	assert_true(guide.demos.has(Fixture._o519b2ccd), "the demo started")

	game.entities.entities.erase(npc.instance)
	npc.free()

	guide.refresh()

	assert_false(guide.demos.has(Fixture._o519b2ccd), "the freed demo is dropped")

	guide.demos[Fixture._o519b2ccd] = null
	guide.stop_demo(Fixture._o519b2ccd)

	assert_false(guide.demos.has(Fixture._o519b2ccd), "and stopping a gone one is quiet")



func _o99d8b7cc() -> void :
	var stray: NPC = add_npc("rig_npc", Fixture._o519b2ccd, _od05e4cd0)

	stray.apply_appearance(APPEARANCE)

	stages.apply(Fixture.progress(1))

	assert_false(guide.demos.has(Fixture._o519b2ccd), "no demo on an NPC off its route")
	assert_eq(stray.position, Vector2(MapParser._o66ae2dbe(_od05e4cd0)), "which stays where it stands")

	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	guide.refresh()

	assert_true(guide.demos.has(Fixture._o519b2ccd), "the demo started once the one on the route came into view")
	assert_eq((guide.demos[Fixture._o519b2ccd] as NpcDemo).npc, npc, "on that one")



func _oad29be6f() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)
	var place: Vector2i = _od5601986 + Vector2i.RIGHT

	npc.apply_appearance(APPEARANCE)

	var demo: NpcDemo = NpcDemo.new()

	npc.add_child(demo)
	demo.start(npc, {"npc": Fixture._o519b2ccd, "play": "attack", "facing": "up", "path": [[place.x, place.y]]})

	await wait_seconds(NpcDemo._ob22da92e + NpcDemo._o5b3e0ab4 + 0.2)

	assert_eq(npc.position, Vector2(MapParser._o66ae2dbe(place)), "it walked to its place")
	assert_eq(npc.animation.orientation, Orientation.Points.Up, "faces the way the demo says")
	assert_eq(npc.animation.current_animation, "attack", "and swings")
	assert_true(demo.running, "on a loop")

	await wait_seconds(NpcDemo._o03b68c02 + NpcDemo._oca4df19f)

	assert_eq(npc.position, Vector2(MapParser._o66ae2dbe(place)), "staying there")
	assert_eq(npc.animation.current_animation, "attack", "swinging again")

	demo.stop()

	assert_eq(npc.position, Vector2(MapParser._o66ae2dbe(_od5601986)), "and goes home when it stops")





func _oa586a059() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)
	var spot: Entity = (load("res://scenes/entities/fish_spot.tscn") as PackedScene).instantiate() as Entity

	npc.apply_appearance(APPEARANCE)

	game.entities.add_child(spot)

	spot.type = Modules.EntityType.FishSpot
	spot.instance = "fishspot-1"
	spot.grid_position = _od5601986 + Vector2i(-3, -1)

	game.entities.entities[spot.instance] = spot

	var demo: NpcDemo = NpcDemo.new()
	var rig: PlayerAnimation = npc.animation as PlayerAnimation

	npc.add_child(demo)
	demo.start(npc, {"npc": Fixture._o519b2ccd, "play": "fish", "facing": "up"})

	await wait_frames(2)

	assert_eq(rig.orientation, Orientation.Points.Left, "it turns to the spot")
	assert_eq(rig.current_animation, "attack", "and swings the rod to cast")
	assert_true(npc.fishing, "fishing from the swing's start")
	assert_eq(npc.fishing_spot, spot.instance, "at the spot, for the line and float")
	assert_true(rig._oc2500a43(FishingCast._o97cf214d), "the swing is still coming forward: no throw yet")

	await wait_seconds(rig.animation.get_animation(rig.animation.current_animation).track_get_key_time(0, 
		FishingCast._o97cf214d) + 0.05)

	assert_eq(rig.current_animation, "attack", "mid swing")
	assert_false(rig._oc2500a43(FishingCast._o97cf214d), "past the release frame, the float goes")

	await wait_seconds(NpcDemo._o03b68c02)

	assert_true(npc.fishing, "the rod is held in the water")
	assert_eq(rig.current_animation, "idle", "on the rod-in-water hold")

	demo.stop()

	assert_false(npc.fishing, "stopping reels it in")
	assert_eq(npc.fishing_spot, "", "off the spot")




func _o67e8ac2e() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)
	var demo: NpcDemo = NpcDemo.new()
	var rig: PlayerAnimation = npc.animation as PlayerAnimation
	var info: EntityInfo = npc.entity_info
	var piece: float = COOK_MSEC / 1000.0

	npc.apply_appearance(APPEARANCE)
	npc.add_child(demo)


	var draws: RandomNumberGenerator = RandomNumberGenerator.new()

	draws.seed = _oec7bd7ea

	var wait: float = draws.randf_range(NpcDemo._o65666cb6, NpcDemo._o177b0ca4)
	var next_wait: float = draws.randf_range(NpcDemo._o65666cb6, NpcDemo._o177b0ca4)

	demo.rng.seed = _oec7bd7ea
	demo.start(npc, {"npc": Fixture._o519b2ccd, "play": "cook", "facing": "left", "item": "cookedbeef", "ms": COOK_MSEC})

	await wait_frames(2)


	demo.tween.pause()

	var ran: float = demo.tween.get_total_elapsed_time()

	assert_eq(rig.current_animation, "idle", "she stands, no swing")
	assert_eq(rig.orientation, Orientation.Points.Left)
	assert_false(info.progress_frame.visible, "no bar during the wait")

	demo.tween.custom_step(wait - ran - 0.05)

	assert_false(info.progress_frame.visible, "still waiting")

	demo.tween.custom_step(0.1)

	assert_true(info.progress_frame.visible, "the cooking bar is up")
	assert_eq(info._o6afcbde5.text, Utils._oc5cdc485(Modules.Skills.Cooking))
	assert_eq(info._oc33440cf.text, "0/%d" % NpcDemo._o86e92089)
	assert_eq(rig.current_animation, "idle", "and she still stands")

	demo.tween.custom_step(piece)

	assert_eq(info._oc33440cf.text, "1/%d" % NpcDemo._o86e92089, "one piece done")

	demo.tween.custom_step(piece * (NpcDemo._o86e92089 - 1))

	assert_false(info.progress_frame.visible, "the batch done, the bar goes")
	assert_true(demo.tween != null and demo.tween.is_running(), "and the next batch waits")

	demo.tween.custom_step(next_wait + 0.05)

	assert_true(info.progress_frame.visible, "up again after a wait of its own")
	assert_true(next_wait >= NpcDemo._o65666cb6 and next_wait <= NpcDemo._o177b0ca4)

	demo.stop()

	assert_false(info.progress_frame.visible, "stopping takes it down")



func _ofe8e740d() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)
	var demo: NpcDemo = NpcDemo.new()
	var info: EntityInfo = npc.entity_info
	var watcher: Node2D = game.get("player") as Node2D
	var tile: float = float(MapParser.tile_size)

	npc.apply_appearance(APPEARANCE)
	npc.add_child(demo)

	demo._o29d9d8f6 = watcher
	demo.start(npc, {"npc": Fixture._o519b2ccd, "play": "cook", "facing": "left", "item": "cookedbeef", "ms": COOK_MSEC})
	demo.stop_tween()
	demo.show_batch(NpcDemo._o86e92089)

	watcher.position = npc.position + Vector2(0, - tile * 2.0)
	demo.refresh_plate()

	await wait_process_frames(2)

	var head: float = info.progress_frame.get_global_rect().end.y

	assert_lt(head, npc.global_position.y, "two tiles away, the bar stands over the head")

	watcher.position = npc.position + Vector2(0, - tile)
	demo.refresh_plate()

	await wait_process_frames(2)

	var sprite: Sprite2D = npc.animation.base_sprite
	var feet: float = sprite.to_global(sprite.offset + Vector2(0.0, npc.measure_artwork_bounds().end.y)).y

	assert_gt(info._o09fabfc1.get_global_rect().position.y, feet, "a tile north, the bar hangs below the NPC's feet")
	assert_gt(info.name_label.get_global_rect().position.y, feet, "and its name with it")
	assert_true(info.progress_frame.visible, "still up")

	watcher.position = npc.position
	demo.refresh_plate()

	assert_gt(info.hang_depth, 0.0, "on the NPC itself, it still hangs")

	watcher.position = npc.position + Vector2(0, tile)
	demo.refresh_plate()

	await wait_process_frames(2)

	assert_eq(info.hang_depth, 0.0, "south of the NPC, it goes back over the head")
	assert_lt(info.progress_frame.get_global_rect().end.y, npc.global_position.y, "with the bar")

	demo.stop()


func _oe1dc7a23() -> void :
	var npc: NPC = add_npc("rig_npc", Fixture._o519b2ccd)

	npc.apply_appearance(APPEARANCE)

	npc.animation.play("attack")
	npc.animation._o2b1066c5(FishingCast._obe7e024b)

	assert_false(npc.animation._oc2500a43(FishingCast._o97cf214d), "held at the wind up")

	npc.animation._ob35c11f2()

	assert_true(npc.animation._oc2500a43(FishingCast._o97cf214d), "let go, it swings on to the release")






func add_npc(scene: String, npc_key: String, tile: Vector2i = _od5601986) -> NPC:
	var npc: NPC = (load("res://scenes/entities/%s.tscn" % scene) as PackedScene).instantiate() as NPC

	game.entities.add_child(npc)

	npc.key = npc_key
	npc.instance = "%s-%d" % [npc_key, game.entities.entities.size() + 1]
	npc.set_entity_position(tile.x + 0.5, tile.y + 0.5)

	game.entities.entities[npc.instance] = npc

	return npc




func _oa1860a40(npc: NPC) -> Node:
	return StateHub._o23d8ff80(npc, StateHub._ob2e5d8e1)
