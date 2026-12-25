extends GutTest




















var saved_reduced: bool = false





func _o7594f807() -> void :
	saved_reduced = Modules.GameSettings.reduced_effects

	Modules.GameSettings.reduced_effects = false

func _o8d502f94() -> void :
	Modules.GameSettings.reduced_effects = saved_reduced



func _o0bdf2770() -> void :
	assert_eq(HousingRevealLayer.get_delay(0, 5), 0.0)
	assert_almost_eq(HousingRevealLayer.get_delay(4, 5), 4 * HousingRevealLayer._od9069fa8, 0.0001)

func _oe58171cf() -> void :
	var last: float = HousingRevealLayer.get_delay(224, 225)

	assert_true(last <= HousingRevealLayer._o5428fbce + 0.0001, "a 225-tile box spreads over at most the cap")
	assert_true(last + HousingRevealLayer._oa1e935ad <= 0.4 + 0.0001, "the whole batch is down inside 0.4 s")
	assert_true(HousingRevealLayer.get_delay(100, 225) < HousingRevealLayer.get_delay(101, 225), "later tiles start later")

func _oaff22780() -> void :
	assert_eq(HousingRevealLayer.get_delay(0, 1), 0.0)

func _oc263b07f() -> void :
	var layer: HousingRevealLayer = _o57cdab87(HousingRevealLayer.new()) as HousingRevealLayer
	var landing: Array[Dictionary] = []

	layer._o0ceb27f8([Vector2i(3, 0), Vector2i(1, 0), Vector2i(2, 0)])

	for x in [1, 2, 3]:
		landing.append({"cell": Vector2i(x, 0), "tile": {}, "layers": []})

	layer.play(landing, [{"cell": Vector2i(0, 0), "tile": {}, "layers": []}], [], [])

	assert_eq(layer.drops[0].cell, Vector2i(3, 0), "the stroke starts where the builder did")
	assert_eq(layer.drops[2].cell, Vector2i(2, 0))
	assert_true(float(layer.drops[1].starts) > float(layer.drops[0].starts))
	assert_eq(float(layer.drops[3].starts), float(layer.drops[2].starts), "the reshape forms as the last tile lands")
	assert_eq(float(layer.drops[3].drops), 0.0, "a reshape crossfades in place")

	layer.flush()

	assert_true(layer.drops.is_empty(), "a flush lands everything")
	assert_false(layer.is_processing())

func _oe7ffe270() -> void :
	var layer: HousingRevealLayer = _o57cdab87(HousingRevealLayer.new()) as HousingRevealLayer

	layer.stage([{"cell": Vector2i(0, 0), "tile": {}, "layers": []}], [], [], [])
	layer.stage([{"cell": Vector2i(1, 0), "tile": {}, "layers": []}], [], [], [])
	layer._o13cce96b()

	assert_eq(layer.drops.size(), 2)
	assert_true(float(layer.drops[1].starts) > float(layer.drops[0].starts), "the second region carries on the stroke")
	assert_true(layer.staged.is_empty())

	layer.flush()

func _ob01d7b0b() -> void :
	var layer: HousingRevealLayer = _o57cdab87(HousingRevealLayer.new()) as HousingRevealLayer

	layer.play([{"cell": Vector2i(0, 0), "tile": {}, "layers": []}, {"cell": Vector2i(1, 0), "tile": {}, "layers": []}], [], [], [])
	layer._o0aba55a5([{"x": 1, "y": 0}])

	assert_eq(layer.drops.size(), 1, "only the shared cell lands early")
	assert_eq(layer.drops[0].cell, Vector2i(0, 0))

	layer.flush()



func _od35c7bd6() -> void :
	var grass: Array = [1, Vector2i(0, 0), 0]
	var wall: Array = [2, Vector2i(1, 0), 0]
	var corner: Array = [2, Vector2i(2, 0), 0]

	assert_eq(HousingRevealLayer._o4ea3eae8([grass], [grass, wall]), HousingRevealLayer._o29a64d02)
	assert_eq(HousingRevealLayer._o4ea3eae8([grass, wall], [grass]), HousingRevealLayer._o1cb496bb)
	assert_eq(HousingRevealLayer._o4ea3eae8([grass, wall], [grass, corner]), HousingRevealLayer._o2284328b)
	assert_eq(HousingRevealLayer._o4ea3eae8([grass, wall], [grass, wall]), HousingRevealLayer._o784327e9)
	assert_eq(HousingRevealLayer._o4ea3eae8([null, wall], [grass, wall]), HousingRevealLayer._o29a64d02, "an empty layer filling counts")
	assert_eq(HousingRevealLayer._o67b2ab8f([grass, wall], [grass, corner]), 1, "only the changed layer is drawn")

func _o7c524ddb() -> void :
	var north: int = Autotile._oe73f7011
	var east: int = Autotile._o96a4514f
	var south: int = Autotile._o2836cacb
	var west: int = Autotile._o7c512845

	assert_true(HousingRevealLayer._o94a3d284(south | east), "a corner")
	assert_true(HousingRevealLayer._o94a3d284(west | east | south), "a T")
	assert_true(HousingRevealLayer._o94a3d284(north | east | south | west), "a cross")
	assert_false(HousingRevealLayer._o94a3d284(west | east), "a straight run")
	assert_false(HousingRevealLayer._o94a3d284(north | south), "a straight run")
	assert_false(HousingRevealLayer._o94a3d284(east), "an end")
	assert_false(HousingRevealLayer._o94a3d284(0), "a lone post")



func _o7682b580() -> void :
	var layer: HousingRevealLayer = _o57cdab87(HousingRevealLayer.new()) as HousingRevealLayer
	var removed: Array[Dictionary] = []
	var junctions: Array[Vector2] = []

	for x in 30:
		removed.append({"cell": Vector2i(x, 0), "layers": []})
		junctions.append(Vector2(x, 0))

	layer.play([], [], removed, junctions)

	assert_eq(layer.glints.size(), HousingRevealLayer._o23943374)
	assert_eq(layer.puffs.size(), HousingRevealLayer._odd43a16b)
	assert_eq(layer.fades.size(), 30, "every removed tile still shrinks away")
	assert_eq(HousingRevealLayer._o5889d553([1, 2, 3], 8), [1, 2, 3], "under the cap keeps all")
	assert_eq(HousingRevealLayer._o5889d553(range(10), 2), [0, 5], "over it spreads them out")

	layer.flush()

func _o6050f131() -> void :
	var grace: int = HousingRevealLayer._o60a633ea

	assert_true(HousingRevealLayer._ob5067cc9(false, true, 225, grace))
	assert_false(HousingRevealLayer._ob5067cc9(true, true, 225, grace), "Reduce Visual Effects")
	assert_false(HousingRevealLayer._ob5067cc9(false, false, 225, grace), "an unfocused window")
	assert_false(HousingRevealLayer._ob5067cc9(false, true, HousingRevealLayer._o9614f376 + 1, grace), "a whole house streaming")
	assert_false(HousingRevealLayer._ob5067cc9(false, true, 225, grace - 1), "just walked in")

func _o5d751da9() -> void :
	var layer: HousingRevealLayer = _o57cdab87(HousingRevealLayer.new()) as HousingRevealLayer
	var tiles: Array = [{"x": 1, "y": 1, "data": 5}]

	assert_eq(layer.take(tiles), tiles)
	assert_true(layer.drops.is_empty())



func _o00357a1f() -> void :
	var ghosts: HousingGhostLayer = _o57cdab87(HousingGhostLayer.new()) as HousingGhostLayer
	var footprints: Array = []

	for x in 3:
		for y in 3:
			footprints.append(Rect2i(x, y, 1, 1))


	assert_eq(ghosts.get_outline(footprints).size(), 24)

	ghosts._ocf0b3394(footprints)

	assert_true(ghosts._o0c8795b3() < 1.0, "a new box ghosts in")

	ghosts._ocf0b3394([])

func _o1b160ee4() -> void :
	var ghosts: HousingGhostLayer = _o57cdab87(HousingGhostLayer.new()) as HousingGhostLayer

	Modules.GameSettings.reduced_effects = true

	ghosts._ocf0b3394([Rect2i(0, 0, 1, 1)])

	assert_eq(ghosts._o0c8795b3(), 1.0)



func _o583ad4b6() -> void :
	var hud: HousingHUD = _o2c5b16c2()

	hud._obb288dc1({"total": 2, "cap": 40, "categories": []})

	assert_eq(hud.comfort_shown, 2.0, "the first total shows at once")

	hud._obb288dc1({"total": 5, "cap": 40, "categories": []})

	assert_true(hud.comfort_tween.is_running(), "a new total counts up")
	assert_eq(hud.comfort_label.modulate, HousingHUD._oa7a8b0cb, "in gold while it counts")
	assert_true(hud.comfort_shown < 5.0)

func _ofceb587b() -> void :
	var hud: HousingHUD = _o2c5b16c2()

	hud._obb288dc1({"total": 2, "cap": 40, "categories": []})

	Modules.GameSettings.reduced_effects = true

	hud._obb288dc1({"total": 7, "cap": 40, "categories": []})

	assert_eq(hud.comfort_shown, 7.0)
	assert_eq(hud.comfort_label.modulate, Color.WHITE)



func _obe13477b() -> void :
	var button: Button = _o57cdab87(Button.new()) as Button

	ControlFlash.press(button)

	assert_true(button.has_meta(ControlFlash._ob99b4f47), "the press pulses")

	await wait_seconds(ControlFlash._o4aa4d482 * 2.0 + 0.1)

	assert_false(button.has_meta(ControlFlash._ob99b4f47), "and lets go")
	assert_eq(button.modulate, Color.WHITE)

func _o35497fb4() -> void :
	var button: Button = _o57cdab87(Button.new()) as Button

	ControlFlash.apply(button)

	var tutorial: Tween = button.get_meta(ControlFlash._ob99b4f47)

	ControlFlash.press(button)

	assert_eq(button.get_meta(ControlFlash._ob99b4f47), tutorial)

	ControlFlash.stop(button)

func _o3c0a2781() -> void :
	var button: Button = _o57cdab87(Button.new()) as Button

	Modules.GameSettings.reduced_effects = true

	ControlFlash.press(button)

	assert_false(button.has_meta(ControlFlash._ob99b4f47))



func _ofeb09497() -> void :
	var decoration: Decoration = _of4afbd27()

	decoration._o53977297(0.0, Vector2.ZERO, false)

	assert_eq(decoration.base_sprite.position, Vector2.UP * Decoration._oa839fe25, "it starts a few pixels up")

	decoration._o53977297(1.0, Vector2.ZERO, false)

	assert_almost_eq(decoration.base_sprite.position, Vector2.ZERO, Vector2.ONE * 0.001)
	assert_almost_eq(decoration.base_sprite.scale, Vector2.ONE, Vector2.ONE * 0.001)

func _o178eb0c9() -> void :
	var decoration: Decoration = _of4afbd27()
	var peak: float = Decoration._ode385f9c + (1.0 - Decoration._ode385f9c) * 0.5
	var feet: Vector2 = Vector2(0.0, MapParser._o9a6d76b2)

	decoration._o53977297(peak, Vector2.ZERO, false)

	var sprite: Sprite2D = decoration.base_sprite

	assert_almost_eq(sprite.scale, Vector2(1.0 + Decoration._o35ff2659, 1.0 - Decoration._o35ff2659), Vector2.ONE * 0.001)
	assert_almost_eq(sprite.position + sprite.scale * feet, feet, Vector2.ONE * 0.001, "the bottom edge stays put")

func _o5849f167() -> void :
	var holder: Node2D = _o57cdab87(Node2D.new()) as Node2D
	var old: Decoration = _of4afbd27(holder)

	old.key = "flower_1"
	old.position = Vector2(32, 0)
	holder.remove_child(old)
	old.free()

	var moved: Decoration = _of4afbd27(holder)

	moved.key = "flower_1"

	var departure: Dictionary = moved._oe81b4dc6()

	assert_eq(departure.get("position"), Vector2(32, 0), "the one that just left is its old self")
	assert_true(moved._oe81b4dc6().is_empty(), "a departure is used once")

	moved._o53977297(0.0, departure.position - moved.position, true)

	assert_eq(moved.base_sprite.position, Vector2(32, 0), "lifted from where it stood")

func _o182f5188() -> void :
	var layer: HousingRevealLayer = _o57cdab87(HousingRevealLayer.new()) as HousingRevealLayer

	Modules.GameSettings.reduced_effects = true

	assert_false(layer._o2440669d(Rect2(0, 0, 16, 16)))




func _o2c5b16c2() -> HousingHUD:
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	var hud: HousingHUD = gui.housing_hud

	hud.show()

	return hud


func _of4afbd27(holder: Node = self) -> Decoration:
	var decoration: Decoration = (load("res://scenes/entities/decoration.tscn") as PackedScene).instantiate() as Decoration

	holder.add_child(decoration)

	if holder == self:
		autoqfree(decoration)

	return decoration
