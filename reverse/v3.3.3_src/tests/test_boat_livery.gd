extends GutTest


















var saved_paints: Dictionary = {}


var saved_catalogue: Array = []


var saved_owned: Array[String] = []
var _o482b6e0d: Array[String] = []


var saved_slots: Array[Dictionary] = []


var saved_server_time: int = -1
var saved_reduced: bool = false


var saved_packer: RefCounted


var saved_fade_duration: float = 0.0


var paints: Dictionary = {}






const _of3086225: String = "res://tests/fixtures/boat_livery/boat_paints.json"



const _o9115165e: int = 4
const GRID: int = 2


const _odbb3eba5: int = 4


const ZONE_CYCLE: Array[int] = [0, 1, 2, 4, 8, 16, 24, 3]


const _o2f298c29: float = 2.5 / 255.0


const _od0234b9c: String = "res://tests/fixtures/boat_livery/ramp_reference.json"


const TIER: String = "small_boat"


const _o8d45b8f2: int = 1784000000000


const _o50b3b3a1: Array[String] = ["prism_tide", "aurora_veil", "ember_wake", "moonlit_swell", "gilded_glint", 
	"starlit_night", "deepglow", "sunset_drift", "stormcall", "frostbloom"]








func before_all() -> void :
	saved_paints = Utils._o5011fbfe
	paints = JSON.parse_string(FileAccess.get_file_as_string(_of3086225))
	Utils._o5011fbfe = paints.duplicate(true)

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Utils._o5011fbfe = saved_paints
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_catalogue = StateHub.vehicle.catalogue
	saved_owned = StateHub.vehicle.owned_paints.duplicate()
	_o482b6e0d = StateHub.vehicle.sale_paints.duplicate()
	saved_slots = StateHub.inventory.slots.duplicate()
	saved_server_time = Modules._oa0f5cfbb
	saved_reduced = Modules.GameSettings.reduced_effects
	saved_packer = Network.packer


func _o8d502f94() -> void :
	StateHub.vehicle.catalogue = saved_catalogue
	StateHub.vehicle.owned_paints = saved_owned
	StateHub.vehicle.sale_paints = _o482b6e0d
	StateHub.inventory.slots = saved_slots
	Modules._oa0f5cfbb = saved_server_time
	Modules.GameSettings.reduced_effects = saved_reduced
	Network.packer = saved_packer
	Network.send_queue.clear()

	await wait_process_frames(1)




func _o91df344c() -> ImageTexture:
	var image: Image = Image.create_empty(_o9115165e * GRID, _o9115165e * GRID, false, Image.FORMAT_RGBA8)

	for y in range(_o9115165e * GRID):
		for x in range(_o9115165e * GRID):
			image.set_pixel(x, y, Color8(20 + x * 25, 20 + y * 25, 200, 255))

	return ImageTexture.create_from_image(image)





func _o0269bf18(texel: Vector2i) -> Dictionary:
	return {
		"part": (texel.x + texel.y * _o9115165e * GRID) % 5, 
		"step": (texel.x * 3 + texel.y) % 8, 
		"zones": ZONE_CYCLE[(texel.x + 2 * texel.y) % ZONE_CYCLE.size()]
	}


func _o32b7afc5() -> ImageTexture:
	var image: Image = Image.create_empty(_o9115165e * GRID, _o9115165e * GRID, false, Image.FORMAT_RGBA8)

	for y in range(_o9115165e * GRID):
		for x in range(_o9115165e * GRID):
			var entry: Dictionary = _o0269bf18(Vector2i(x, y))

			image.set_pixel(x, y, Color8(entry.part, entry.step * 32 + 16, entry.zones, 255 if entry.part > 0 else 0))

	return ImageTexture.create_from_image(image)


func make_ramps() -> PackedColorArray:
	var ramps: PackedColorArray = PackedColorArray()

	for part in range(4):
		for step in range(8):
			ramps.append(Color8(part * 60 + 10, step * 30 + 5, 100 + part * 40))

	return ramps





func _oae781e37(texel: Vector2i, uniforms: Dictionary) -> Color:
	var art: Color = Color8(20 + texel.x * 25, 20 + texel.y * 25, 200, 255)
	var entry: Dictionary = _o0269bf18(texel)


	if entry.part == 0:
		return art

	var sail_bits: int = [0, 1, 2, 4][uniforms.sail_pattern]
	var hull_bits: int = [0, 8, 24][uniforms.hull_pattern]
	var target: int = entry.part - 1


	if entry.part == 3 and entry.zones & sail_bits:
		target = Modules.BoatPart.Accent
	elif entry.part == 1 and entry.zones & hull_bits:
		target = Modules.BoatPart.Accent


	if not (uniforms.painted >> target) & 1:
		return art

	var paint: Color = uniforms.ramps[target * 8 + entry.step]

	return Color(paint.r, paint.g, paint.b, art.a)


func can_render() -> bool:
	return DisplayServer.get_name() != "headless"






func _oed976b0f(uniforms: Dictionary, label: String) -> void :
	var cells: int = GRID * GRID
	var block: int = _o9115165e * _odbb3eba5
	var viewport: SubViewport = SubViewport.new()
	var sheet: ImageTexture = _o91df344c()
	var material: ShaderMaterial = ShaderMaterial.new()

	viewport.size = Vector2i(block * cells * 2, block * 2)
	viewport.transparent_bg = true
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS

	add_child_autofree(viewport)

	material.shader = BoatLivery._o9cfdc54f
	material.set_shader_parameter("paint_mask", _o32b7afc5())
	material.set_shader_parameter("ramps", uniforms.ramps)
	material.set_shader_parameter("painted", uniforms.painted)
	material.set_shader_parameter("sail_pattern", uniforms.sail_pattern)
	material.set_shader_parameter("hull_pattern", uniforms.hull_pattern)

	for index in range(cells * 2):
		var frame: int = index % cells
		var flipped: bool = index >= cells
		var sprite: Sprite2D = Sprite2D.new()
		var rect: TextureRect = TextureRect.new()
		var atlas: AtlasTexture = AtlasTexture.new()

		sprite.texture = sheet
		sprite.hframes = GRID
		sprite.vframes = GRID
		sprite.frame = frame
		sprite.flip_h = flipped
		sprite.centered = false
		sprite.scale = Vector2(_odbb3eba5, _odbb3eba5)
		sprite.position = Vector2(index * block, 0)
		sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		sprite.material = material

		atlas.atlas = sheet
		atlas.region = Rect2((frame % GRID) * _o9115165e, (frame / GRID) * _o9115165e, _o9115165e, _o9115165e)

		rect.texture = atlas
		rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		rect.stretch_mode = TextureRect.STRETCH_SCALE
		rect.flip_h = flipped
		rect.position = Vector2(index * block, block)
		rect.size = Vector2(block, block)
		rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		rect.material = material

		viewport.add_child(sprite)
		viewport.add_child(rect)


	await wait_process_frames(4)

	var image: Image = viewport.get_texture().get_image()
	var misses: Array[String] = []

	image.convert(Image.FORMAT_RGBA8)

	for index in range(cells * 2):
		var frame: int = index % cells
		var flipped: bool = index >= cells

		for row in range(2):
			for by in range(_o9115165e):
				for bx in range(_o9115165e):

					var tx: int = _o9115165e - 1 - bx if flipped else bx
					var texel: Vector2i = Vector2i((frame % GRID) * _o9115165e + tx, (frame / GRID) * _o9115165e + by)
					var at: Vector2i = Vector2i(index * block + bx * _odbb3eba5 + _odbb3eba5 / 2, row * block + by * _odbb3eba5 + _odbb3eba5 / 2)
					var got: Color = image.get_pixelv(at)
					var want: Color = _oae781e37(texel, uniforms)

					if not _o8ae22115(got, want):
						misses.append("%s %s frame %d%s texel %s: got %s, want %s" % [label, 
							"sprite" if row == 0 else "atlas", frame, " flipped" if flipped else "", texel, 
							got.to_html(), want.to_html()])

	assert_eq(misses.size(), 0, "%s: every texel should follow the rules\n%s" % [label, "\n".join(misses.slice(0, 8))])


func _o8ae22115(first: Color, second: Color) -> bool:
	return absf(first.r - second.r) <= _o2f298c29 and absf(first.g - second.g) <= _o2f298c29\
	and absf(first.b - second.b) <= _o2f298c29 and absf(first.a - second.a) <= _o2f298c29




func _o8a74b5d5() -> void :
	if not can_render():
		pending("needs a renderer to read pixels back; run windowed")

		return

	for sail in range(4):
		for hull in range(3):
			await _oed976b0f({"ramps": make_ramps(), "painted": 15, "sail_pattern": sail, "hull_pattern": hull}, 
				"sail %d hull %d" % [sail, hull])


func _oe5e1e5d6() -> void :
	if not can_render():
		pending("needs a renderer to read pixels back; run windowed")

		return


	await _oed976b0f({"ramps": make_ramps(), "painted": 0, "sail_pattern": 1, "hull_pattern": 2}, "nothing painted")


	await _oed976b0f({"ramps": make_ramps(), "painted": 3, "sail_pattern": 1, "hull_pattern": 1}, "accent unpainted")


	await _oed976b0f({"ramps": make_ramps(), "painted": 8, "sail_pattern": 3, "hull_pattern": 2}, "accent only")




func _o5bdb461d() -> void :
	if not can_render():
		pending("needs a renderer to read pixels back; run windowed")

		return

	var liveries: Array[Dictionary] = [
		{"hull": "navy", "trim": "bone", "sail": "crimson", "accent": "ochre", "sail_pattern": 1, "hull_pattern": 0}, 
		{"hull": "oak_stain", "trim": "", "sail": "white", "accent": "royal_blue", "sail_pattern": 2, "hull_pattern": 1}, 
		{"hull": "walnut", "trim": "tar_black", "sail": "plain_canvas", "accent": "crimson", "sail_pattern": 3, 
			"hull_pattern": 2}, 
		{"hull": "#3a6ea5", "trim": "#c8a878", "sail": "#f0f0f0", "accent": "#b03a3a", "sail_pattern": 1, 
			"hull_pattern": 2}, 
		{"hull": "", "trim": "moss", "sail": "", "accent": "", "sail_pattern": 2, "hull_pattern": 1}
	]
	var checked: int = 0

	for key in ["small_boat", "skiff"]:
		for part in ["hull", "mast"]:
			var mask: Texture2D = BoatLivery.get_mask(key, part)


			if mask == null:
				continue

			checked += 1

			for livery in liveries:
				await _oc7e2028c(key, part, mask, livery)

	assert_gt(checked, 0, "at least one hull has its masks installed")







func _oc7e2028c(key: String, part: String, mask: Texture2D, livery: Dictionary) -> void :
	var sheet: Texture2D = Resources._oc3880461(key, part) as Texture2D
	var viewport: SubViewport = SubViewport.new()
	var sprite: Sprite2D = Sprite2D.new()
	var uniforms: Dictionary = BoatLivery._o51ecef1a(livery)
	var sail_bits: int = [0, 1, 2, 4][livery.sail_pattern]
	var hull_bits: int = [0, 8, 24][livery.hull_pattern]
	var misses: Array[String] = []

	viewport.size = Vector2i(sheet.get_width(), sheet.get_height())
	viewport.transparent_bg = true
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS

	sprite.texture = sheet
	sprite.centered = false
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	add_child_autofree(viewport)
	viewport.add_child(sprite)
	BoatLivery.apply(sprite, mask, livery)


	await wait_process_frames(4)

	var image: Image = viewport.get_texture().get_image()
	var art: Image = sheet.get_image()
	var labels: Image = mask.get_image()

	image.convert(Image.FORMAT_RGBA8)
	art.convert(Image.FORMAT_RGBA8)
	labels.convert(Image.FORMAT_RGBA8)

	for y in range(labels.get_height()):
		for x in range(labels.get_width()):
			var label: Color = labels.get_pixel(x, y)


			if label.a8 == 0:
				continue

			var source: Color = art.get_pixel(x, y)
			var target: int = label.r8 - 1
			var want: Color = source


			if label.r8 == 3 and label.b8 & sail_bits:
				target = Modules.BoatPart.Accent
			elif label.r8 == 1 and label.b8 & hull_bits:
				target = Modules.BoatPart.Accent


			if (uniforms.painted >> target) & 1:
				var paint: Color = uniforms.ramps[target * 8 + label.g8 / 32]

				want = Color(paint.r, paint.g, paint.b, source.a)


			if not _o8ae22115(image.get_pixel(x, y), want) and misses.size() < 8:
				misses.append("(%d, %d) got %s want %s" % [x, y, image.get_pixel(x, y).to_html(), want.to_html()])

	assert_eq(misses.size(), 0, "%s %s in %s\n%s" % [key, part, livery, "\n".join(misses)])


func _o7c6cf840() -> void :
	var panel: BoatCatalogue = _o50e6e6c9(true)
	var sheet: ImageTexture = _o91df344c()
	var mask: ImageTexture = _o32b7afc5()
	var art: Dictionary = {"hull": sheet, "mast": null, "hull_mask": mask, "mast_mask": null, "columns": GRID, "rows": GRID}
	var livery: Dictionary = BoatLivery.create()

	livery.hull = "oak_stain"

	panel._o7afbb845(panel._o425ef3d8, sheet, mask, art, 1, livery)

	var atlas: AtlasTexture = panel._o425ef3d8.texture as AtlasTexture
	var paint: ShaderMaterial = panel._o425ef3d8.material as ShaderMaterial

	assert_eq(atlas.atlas, sheet, "the cell is cut from the whole sheet, so the UV stays the sheet's")
	assert_eq(atlas.region, Rect2(0, _o9115165e, _o9115165e, _o9115165e), "column zero of the asked row")
	assert_eq(paint.shader, BoatLivery._o9cfdc54f, "painted through the livery shader")
	assert_eq(paint.get_shader_parameter("paint_mask"), mask, "with the mask beside that sheet")




func _o7dd0c42c() -> void :
	var livery: Dictionary = BoatLivery.create()

	livery.hull = "oak_stain"
	livery.sail = "#2e86ab"
	livery.accent = "no_such_paint"

	var uniforms: Dictionary = BoatLivery._o51ecef1a(livery)
	var ramps: PackedColorArray = uniforms.ramps

	assert_eq(ramps.size(), 32, "eight colours for each of the four parts")
	assert_eq(uniforms.painted, 5, "the hull and the sails are painted; trim is as drawn, and an unknown key paints nothing")

	for step in range(8):
		assert_eq(ramps[step], Color.html(paints.oak_stain.ramp[step]), "hull step %d is the paint's own" % step)

	assert_eq(ramps.slice(16, 24), Utils._o7d232eee(Color.html("#2e86ab")), "a custom colour is built into a ramp")



func _o127cb425() -> void :
	var sprite: Sprite2D = Sprite2D.new()
	var other: Sprite2D = Sprite2D.new()
	var mask: ImageTexture = _o32b7afc5()
	var livery: Dictionary = BoatLivery.create()

	add_child_autofree(sprite)
	add_child_autofree(other)

	BoatLivery.apply(sprite, mask, livery)

	assert_null(sprite.material, "a livery that paints nothing keeps no material")

	livery.trim = "navy"
	livery.sail_pattern = Modules.SailPattern.Emblem

	BoatLivery.apply(sprite, mask, livery)
	BoatLivery.apply(other, mask, BoatLivery.create())

	var paint: ShaderMaterial = sprite.material as ShaderMaterial

	assert_not_null(paint, "a painted livery takes a material")
	assert_eq(paint.get_shader_parameter("painted"), 2, "the trim is painted")
	assert_eq(paint.get_shader_parameter("sail_pattern"), Modules.SailPattern.Emblem)
	assert_null(other.material, "another hull of the same tier does not share it")

	livery.trim = "oak_stain"

	BoatLivery.apply(sprite, mask, livery)

	assert_same(sprite.material, paint, "a repaint settles onto the material it has")

	BoatLivery.apply(sprite, null, livery)

	assert_null(sprite.material, "a sheet with no mask renders as drawn")


func _o91040b97() -> void :
	var boat: Boat = (load("res://scenes/entities/boats/skiff.tscn") as PackedScene).instantiate() as Boat
	var livery: Dictionary = BoatLivery.create()

	add_child_autofree(boat)

	livery.hull = "walnut"
	livery.sail_pattern = Modules.SailPattern.Stripes

	boat.livery = livery
	boat.apply_paint("no_such_tier")

	assert_null(boat.hull.material, "no hull mask, no paint")
	assert_null(boat.mast.material, "no mast mask, no paint")


func _o85310e7e() -> void :
	assert_true(BoatLivery._ofb041f7a(""), "the art as drawn is free")
	assert_true(BoatLivery._ofb041f7a("oak_stain"), "a free stain is free")
	assert_false(BoatLivery._ofb041f7a("walnut"), "a member paint is not")
	assert_false(BoatLivery._ofb041f7a("#2e86ab"), "a custom colour is not")
	assert_true(BoatLivery.is_free_sail_pattern(Modules.SailPattern.Plain))
	assert_false(BoatLivery.is_free_sail_pattern(Modules.SailPattern.Band))
	assert_true(BoatLivery.is_free_hull_pattern(Modules.HullPattern.None))
	assert_false(BoatLivery.is_free_hull_pattern(Modules.HullPattern.Single))




func _o27f35aed() -> void :
	var cases: Dictionary = _o9c6ecea9()
	var misses: Array[String] = []

	assert_eq(cases.size(), 45, "the reference table holds all 45 inputs")

	for input in cases:
		var built: PackedColorArray = Utils._o7d232eee(Color.html(input))
		var got: Array[String] = []

		for colour in built:
			got.append("#" + colour.to_html(false))

		if got != cases[input]:
			misses.append("%s: got %s, want %s" % [input, got, cases[input]])

	assert_eq(misses.size(), 0, "every reference input should match bit for bit\n%s" % "\n".join(misses.slice(0, 8)))


func _oc73c6198() -> void :
	for input in ["#2e86ab", "#000000", "#ffffff", "#c0392b", "#7f7f7f"]:
		var ramp: PackedColorArray = Utils._o7d232eee(Color.html(input))

		assert_eq(ramp.size(), 8, "%s builds eight steps" % input)

		for step in range(1, ramp.size()):
			assert_true(ramp[step].get_luminance() >= ramp[step - 1].get_luminance(), "%s step %d is no darker than the one before" % [input, step])
			assert_eq(ramp[step].a, 1.0, "opaque")


func _o9c6ecea9() -> Dictionary:
	var parsed: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(_od0234b9c))

	return parsed.get("ramps", {})




func _ofe452643(data: Dictionary) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Vehicle, -1)

	outgoing.write_data(data)

	return IncomingPacket.new(outgoing.buffer)


func _oc0a4d5d3() -> void :
	var packet: IncomingPacket = _ofe452643({
		"hull_string": "oak_stain", 
		"trim_string": "#112233", 
		"sail_string": "", 
		"accent_string": "walnut", 
		"sailPattern_byte": Modules.SailPattern.Emblem, 
		"hullPattern_byte": Modules.HullPattern.Single
	})

	var livery: Dictionary = VehicleHandler._o5507b900(packet)

	assert_eq(livery.hull, "oak_stain")
	assert_eq(livery.trim, "#112233")
	assert_eq(livery.sail, "", "a part as drawn reads as empty")
	assert_eq(livery.accent, "walnut")
	assert_eq(livery.sail_pattern, Modules.SailPattern.Emblem)
	assert_eq(livery.hull_pattern, Modules.HullPattern.Single)
	assert_eq(packet.remaining(), 0, "four strings and two bytes, nothing more")


func _o03733633() -> void :
	var game: Game = Game.new()
	var livery: Dictionary = BoatLivery.create()

	Network.packer = IdentityPacker.new()
	Network.send_queue.clear()

	livery.hull = "navy"
	livery.accent = "#abcdef"
	livery.sail_pattern = Modules.SailPattern.Stripes
	livery.hull_pattern = Modules.HullPattern.Double

	game._oeeb8318b(TIER, livery)


	game.teleport_camera_timer.free()
	game.free()

	assert_eq(Network.send_queue.size(), 1, "one packet for the whole livery")

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])

	assert_eq(packet.id, Packets.Vehicle)
	assert_eq(packet.read_byte(), Opcodes.Vehicle.Livery)
	assert_eq(Opcodes.Vehicle.Livery, 26, "appended after Overboard")
	assert_eq(packet.read_string(), TIER)
	assert_eq([packet.read_string(), packet.read_string(), packet.read_string(), packet.read_string()], 
		["navy", "", "", "#abcdef"])
	assert_eq(packet.read_byte(), Modules.SailPattern.Stripes)
	assert_eq(packet.read_byte(), Modules.HullPattern.Double)
	assert_eq(packet.remaining(), 0)


func _odaf61e03() -> void :
	assert_eq([Modules.BoatPart.Hull, Modules.BoatPart.Trim, Modules.BoatPart.Sail, Modules.BoatPart.Accent], [0, 1, 2, 3])
	assert_eq([Modules.SailPattern.Plain, Modules.SailPattern.Stripes, Modules.SailPattern.Band, Modules.SailPattern.Emblem], [0, 1, 2, 3])
	assert_eq([Modules.HullPattern.None, Modules.HullPattern.Single, Modules.HullPattern.Double], [0, 1, 2])







func _o50e6e6c9(member: bool, state: int = Modules.BoatState.Stowed, worn: Dictionary = {}) -> RecordingCatalogue:
	var panel: BoatCatalogue = (load("res://scenes/gui/elements/boat_catalogue.tscn") as PackedScene).instantiate() as BoatCatalogue
	var host: Control = Control.new()
	var saved: Dictionary = BoatLivery.create()

	panel.set_script(RecordingCatalogue)
	(panel as RecordingCatalogue).member = member

	host.size = Vector2(800, 600)
	add_child_autofree(host)
	host.add_child(panel)

	saved.hull = "oak_stain"
	saved.merge(worn, true)

	StateHub.vehicle.catalogue = [{
		"key": TIER, "name": "Small Boat", "owned": true, "state": state, "selected": true, "livery": saved
	}]


	if StateHub.vehicle.sale_paints.is_empty():
		StateHub.vehicle.sale_paints.assign(_o50b3b3a1)

	panel.viewed_tier = TIER
	panel._oe81fca1c(StateHub.vehicle._odc17a368(TIER))

	return panel as RecordingCatalogue





func _o064b4966(panel: BoatCatalogue, paint: String) -> BoatLiveryOption:
	for option in panel._obe84256b + panel._o7071d2fa:
		if not option._o41b78c7e and str(option.value) == paint:
			return option

	return null


func _oe9b4e0c1() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)
	var values: Array = []

	for option in panel._obe84256b:
		values.append(option.value)

	assert_eq(values.slice(0, 6), ["", "oak_stain", "dark_stain", "weathered_grey", "plain_canvas", "walnut"], "as drawn, then file order")
	assert_true(panel._obe84256b[-1]._o41b78c7e, "the custom cell comes last")


func _of0f5563e() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(false)

	assert_false(_o064b4966(panel, "").locked, "as drawn is free")
	assert_false(_o064b4966(panel, "oak_stain").locked, "a free stain is open")
	assert_true(_o064b4966(panel, "walnut").locked, "a member paint is locked")
	assert_true(panel._obe84256b[-1].locked, "the custom colour is locked")
	assert_false(panel.sail_pattern_options[0].locked, "plain sails are free")
	assert_true(panel.sail_pattern_options[1].locked, "stripes are locked")
	assert_false(panel.hull_pattern_options[0].locked, "bare sides are free")
	assert_true(panel.hull_pattern_options[2].locked, "a double stripe is locked")
	assert_true(panel._ob0a03847.visible, "the note says what membership adds")



func _o7f943662() -> void :
	var worn: Dictionary = {"sail": "walnut", "trim": "#2e86ab", "sail_pattern": Modules.SailPattern.Band}
	var panel: RecordingCatalogue = _o50e6e6c9(false, Modules.BoatState.Stowed, worn)

	panel.part_tabs[Modules.BoatPart.Sail].pressed.emit()

	assert_false(_o064b4966(panel, "walnut").locked, "the sail paint it wears stays open")
	assert_true(_o064b4966(panel, "navy").locked, "another member paint is still locked")
	assert_true(panel._obe84256b[-1].locked, "no custom colour on the sail, so mixing stays locked")
	assert_false(panel.sail_pattern_options[Modules.SailPattern.Band].locked, "the band it wears stays open")
	assert_true(panel.sail_pattern_options[Modules.SailPattern.Emblem].locked, "other patterns are still locked")


	_o064b4966(panel, "oak_stain").pressed.emit()
	_o064b4966(panel, "walnut").pressed.emit()

	assert_false(panel.picker_popup.visible, "nothing to explain")
	assert_eq(panel.edit_livery.sail, "walnut", "the kept paint goes back on")


	panel.part_tabs[Modules.BoatPart.Trim].pressed.emit()
	_o064b4966(panel, "dark_stain").pressed.emit()

	assert_false(panel._obe84256b[-1].locked, "the trim wears a custom colour, so its cell is open")

	panel._obe84256b[-1].pressed.emit()

	assert_false(panel.picker_popup.visible, "no mixer for a non-member")
	assert_eq(panel.edit_livery.trim, "#2e86ab", "the custom colour goes back on")


	panel.sail_pattern_options[Modules.SailPattern.Plain].pressed.emit()
	panel.sail_pattern_options[Modules.SailPattern.Band].pressed.emit()

	assert_eq(panel.edit_livery.sail_pattern, Modules.SailPattern.Band, "the band goes back on")
	assert_eq(panel.edit_livery.accent, "oak_stain", "the first free paint, which the server accepts")


func _o7cdca964() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(false)

	_o064b4966(panel, "walnut").pressed.emit()

	assert_true(panel.picker_popup.visible, "the locked state opens")
	assert_false(panel.picker_popup.custom_allowed, "locked, with the membership route")
	assert_true(panel.picker_popup._o06bf0ddf.is_visible_in_tree(), "the store is one press away")
	assert_eq(panel.edit_livery.hull, "oak_stain", "the edit keeps what it had")
	assert_eq(panel._od71f266d().hull, "walnut", "the rig shows what the paint would look like")

	panel.picker_popup.close()

	assert_eq(panel._od71f266d().hull, "oak_stain", "and goes back to the edit once it closes")


func _o4902ca18() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(false)

	panel.part_tabs[Modules.BoatPart.Sail].pressed.emit()
	_o064b4966(panel, "dark_stain").pressed.emit()

	assert_false(panel.picker_popup.visible, "nothing to explain")
	assert_eq(panel.edit_livery.sail, "dark_stain", "the sails take the stain")
	assert_eq(panel._ofafe1d94.text, tr("boatpaint:DARK_STAIN"), "the readout names the paint")


func _o1bd8e30e() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)

	panel.sail_pattern_options[Modules.SailPattern.Stripes].pressed.emit()

	assert_eq(panel.edit_livery.sail_pattern, Modules.SailPattern.Stripes)
	assert_eq(panel.edit_livery.accent, "walnut", "the first member paint, so the stripes show")


	panel.part_tabs[Modules.BoatPart.Accent].pressed.emit()
	_o064b4966(panel, "navy").pressed.emit()
	panel.hull_pattern_options[Modules.HullPattern.Single].pressed.emit()

	assert_eq(panel.edit_livery.accent, "navy", "a chosen accent is kept")


func _o0e2da3d1() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)

	assert_true(panel.apply_button.disabled, "nothing to apply before a change")
	assert_true(panel._oc7725eca.disabled, "nothing to reset before a change")

	_o064b4966(panel, "navy").pressed.emit()
	panel.part_tabs[Modules.BoatPart.Trim].pressed.emit()
	_o064b4966(panel, "walnut").pressed.emit()

	assert_false(panel.apply_button.disabled, "a change can be applied")

	panel.apply_button.pressed.emit()

	assert_eq(panel.sent.size(), 1, "one packet for the whole livery")
	assert_eq(panel.sent[0].tier, TIER)
	assert_eq(panel.sent[0].livery.hull, "navy")
	assert_eq(panel.sent[0].livery.trim, "walnut")

	panel._oc7725eca.pressed.emit()

	assert_true(BoatLivery.matches(panel.edit_livery, panel.saved_livery), "Reset puts the saved livery back")
	assert_true(panel.apply_button.disabled, "and leaves nothing to apply")


func _od768472f() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)

	panel._obe84256b[-1].pressed.emit()

	assert_true(panel.picker_popup.visible, "the mixer opens")
	assert_true(panel.picker_popup.custom_allowed, "unlocked for a member")

	panel._o19693b8a(Color.html("#3366cc"))

	assert_eq(panel._od71f266d().hull, "#3366cc", "the rig follows the sliders")
	assert_eq(panel.edit_livery.hull, "oak_stain", "nothing is on the edit until it is accepted")

	panel._o7eee6cb2()

	assert_eq(panel.edit_livery.hull, "#3366cc", "accepted onto the edit")
	assert_true(panel._obe84256b[-1].button_pressed, "the custom cell is the choice on show")


func _ob444d939() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true, Modules.BoatState.Deployed)

	assert_true(_o064b4966(panel, "oak_stain").disabled, "paints are dead while the hull is out")
	assert_true(panel.sail_pattern_options[1].disabled, "and so are patterns")
	assert_true(panel.apply_button.disabled, "and Apply")


func _od7837d83() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)

	_o064b4966(panel, "navy").pressed.emit()
	panel._oe81fca1c(StateHub.vehicle._odc17a368(TIER))

	assert_eq(panel.edit_livery.hull, "navy", "an unrelated refresh keeps the edit")

	var applied: Dictionary = panel.edit_livery.duplicate()

	StateHub.vehicle.catalogue[0].livery = applied
	panel._oe81fca1c(StateHub.vehicle._odc17a368(TIER))

	assert_true(BoatLivery.matches(panel.saved_livery, applied), "the applied livery is now the saved one")
	assert_true(panel.apply_button.disabled, "with nothing left to apply")






func set_server_now(server_ms: int) -> void :
	Modules._oa0f5cfbb = Time.get_ticks_msec() - server_ms




func _od4a1751a(count: int) -> void :
	StateHub.inventory.slots = [{"index": 0, "key": "token", "count": count, "locked": false}]


func _ob2ca9468() -> void :
	assert_true(BoatLivery._o3c124147("aurora_veil"), "a priced paint is a token paint")
	assert_false(BoatLivery._o3c124147("walnut"), "a member paint is not")
	assert_false(BoatLivery._o3c124147("#2e86ab"), "nor is a custom colour")
	assert_false(BoatLivery._o3c124147(""), "nor the art as drawn")
	assert_eq(BoatLivery._o3a76dd40("aurora_veil"), 315)
	assert_eq(BoatLivery._o3a76dd40("walnut"), 0, "nothing else has a price")
	assert_false(BoatLivery._ofb041f7a("aurora_veil"), "not a free paint either")


func _of634a045() -> void :
	assert_eq(BoatLivery.get_motion("aurora_veil"), Enums.PaintMotion.Aurora)
	assert_eq(BoatLivery.get_motion("prism_tide"), Enums.PaintMotion.Hue, "a hue turn needs no shifts")
	assert_eq(BoatLivery.get_motion("walnut"), Enums.PaintMotion.None, "a still paint")
	assert_eq(BoatLivery._o2096dbba("aurora_veil").size(), 2)

	var broken: Dictionary = paints.aurora_veil.duplicate(true)

	broken.shifts = [broken.shifts[0]]
	Utils._o5011fbfe["broken_veil"] = broken

	assert_eq(BoatLivery.get_motion("broken_veil"), Enums.PaintMotion.None, "one shift is too few for curtains")

	broken.motion = "no_such_motion"
	broken.shifts = paints.aurora_veil.shifts

	assert_eq(BoatLivery.get_motion("broken_veil"), Enums.PaintMotion.None, "an unknown motion is still")

	Utils._o5011fbfe.erase("broken_veil")


func _ofa3a8203() -> void :
	assert_eq(Enums.PaintMotion.keys(), ["None", "Hue", "Flow", "Aurora", "Waves", "Shimmer", "Sparkle", "Pulse", "Lava", "Storm"])
	assert_eq(BoatLivery._o1e648d88.size(), Enums.PaintMotion.size(), "a shift count for every motion")
	assert_eq(Enums.UnlockKind.BoatPaint, 4, "appended after Formation")
	assert_eq(Opcodes.Vehicle.UnlockPaint, 27, "appended after Livery")


func _o26f7ea8a() -> void :
	var livery: Dictionary = BoatLivery.create()

	Modules.GameSettings.reduced_effects = false

	livery.hull = "aurora_veil"
	livery.trim = "walnut"
	livery.accent = "deepglow"

	var uniforms: Dictionary = BoatLivery._o51ecef1a(livery)
	var shifts: PackedColorArray = uniforms.shifts

	assert_true(BoatLivery._ocf4db252(livery))
	assert_eq(uniforms.painted, 11)
	assert_eq(uniforms.motions, Vector4i(Enums.PaintMotion.Aurora, 0, 0, Enums.PaintMotion.Pulse))
	assert_eq(uniforms.periods.x, 10.0, "the hull loops every ten seconds")
	assert_eq(uniforms.periods.w, 4.0, "the accent every four")
	assert_eq(shifts.size(), 64, "two shifts of eight for each of the four parts")

	for step in range(8):
		assert_eq(shifts[step], Color.html(paints.aurora_veil.shifts[0][step]), "hull shift one, step %d" % step)
		assert_eq(shifts[8 + step], Color.html(paints.aurora_veil.shifts[1][step]), "hull shift two, step %d" % step)
		assert_eq(shifts[48 + step], Color.html(paints.deepglow.shifts[0][step]), "accent shift one, step %d" % step)
		assert_eq(shifts[16 + step], Color(), "a still trim leaves its shifts unset")

	assert_eq(uniforms.ramps.slice(0, 8), BoatLivery._o65d3e2af("aurora_veil"), "the ramp is the still look the motion starts from")


func _o24f368db() -> void :
	var livery: Dictionary = BoatLivery.create()

	livery.hull = "stormcall"
	livery.sail = "starlit_night"

	Modules.GameSettings.reduced_effects = true

	var uniforms: Dictionary = BoatLivery._o51ecef1a(livery)

	assert_eq(uniforms.motions, Vector4i.ZERO, "nothing moves")
	assert_eq(uniforms.painted, 5, "but both parts still wear their paint")
	assert_eq(uniforms.ramps.slice(0, 8), BoatLivery._o65d3e2af("stormcall"))



func _o74985f3c() -> void :
	set_server_now(_o8d45b8f2 + 7349)

	var clock: float = BoatLivery._oe9db5163()
	var expected: float = (posmod(_o8d45b8f2 + 7349, 60000) - posmod(_o8d45b8f2 + 7349, 100) + 50) / 1000.0

	assert_almost_eq(clock, expected, 0.2, "seconds into the shared loop, from the server clock")
	assert_almost_eq(fposmod(clock * 10.0, 1.0), 0.5, 0.001, "the middle of a tenth of a second")
	assert_eq(floori(clock * 10.0), floori(expected * 10.0), "so the shader floors it onto the right step")

	Modules._oa0f5cfbb = -1

	var local: float = BoatLivery._oe9db5163()

	assert_true(local >= 0.0 and local < 60.0, "the local clock stands in before the first sync")



func _o801029c6() -> void :
	var sprite: Sprite2D = Sprite2D.new()
	var rect: TextureRect = TextureRect.new()
	var atlas: AtlasTexture = AtlasTexture.new()
	var livery: Dictionary = BoatLivery.create()

	add_child_autofree(sprite)
	add_child_autofree(rect)

	sprite.texture = _o91df344c()
	sprite.hframes = GRID
	sprite.vframes = GRID
	atlas.atlas = _o91df344c()
	atlas.region = Rect2(_o9115165e, 0, _o9115165e, _o9115165e)
	rect.texture = atlas

	livery.hull = "ember_wake"

	BoatLivery.apply(sprite, _o32b7afc5(), livery)
	BoatLivery.apply(rect, _o32b7afc5(), livery)

	var paint: ShaderMaterial = sprite.material as ShaderMaterial

	assert_eq(paint.get_shader_parameter("frame_size"), Vector2(_o9115165e, _o9115165e), "a sprite frame is the sheet over its grid")
	assert_eq((rect.material as ShaderMaterial).get_shader_parameter("frame_size"), Vector2(_o9115165e, _o9115165e), "a preview cell is its region")
	assert_eq(paint.get_shader_parameter("motions"), Vector4i(Enums.PaintMotion.Lava, 0, 0, 0))


	sprite.frame = 3

	BoatLivery.apply(sprite, _o32b7afc5(), livery)

	assert_eq(paint.get_shader_parameter("frame_size"), Vector2(_o9115165e, _o9115165e), "the frame shown does not change the frame size")

	BoatLivery.tick(sprite, 12.3)

	assert_almost_eq(float(paint.get_shader_parameter("paint_clock")), 12.3, 0.0001, "the clock reaches the material")

	var other: Sprite2D = Sprite2D.new()

	add_child_autofree(other)

	other.material = CanvasItemMaterial.new()

	BoatLivery.tick(other, 5.0)

	assert_true(other.material is CanvasItemMaterial, "a material that is not a livery is left alone")


func _od92d9473() -> void :
	var boat: Boat = (load("res://scenes/entities/boats/skiff.tscn") as PackedScene).instantiate() as Boat
	var livery: Dictionary = BoatLivery.create()

	add_child_autofree(boat)

	livery.hull = "walnut"
	boat.livery = livery
	boat.apply_paint("no_such_tier")

	assert_false(boat._o33b62572, "a still livery stays off the clock")

	livery.hull = "gilded_glint"
	boat.apply_paint("no_such_tier")

	assert_true(boat._o33b62572, "a moving one follows it")

	boat._oae48dbd7()

	assert_true(boat.paint_clock >= 0.0, "and reads the shared clock")


func _off2109be() -> void :
	assert_eq(BoatLivery.get_season("frostbloom"), Vector2i(12, 2))
	assert_eq(BoatLivery.get_season("sunset_drift"), Vector2i(6, 8))
	assert_eq(BoatLivery.get_season("aurora_veil"), Vector2i.ZERO, "on sale all year")





func _ofeb13a7c(owned: Variant, sale: Array = []) -> IncomingPacket:
	var data: Dictionary = {"opcode_byte": Opcodes.Vehicle.Catalogue, "tiers_byte": 0}

	if owned is Array:
		data["owned_byte"] = owned.size()

		for index in range(owned.size()):
			data["owned%d_string" % index] = owned[index]

		data["sale_byte"] = sale.size()

		for index in range(sale.size()):
			data["sale%d_string" % index] = sale[index]

	return _ofe452643(data)


func _o94b3f9ff() -> void :
	var info: Dictionary = VehicleHandler.read(_ofeb13a7c(["aurora_veil", "frostbloom"], ["aurora_veil", "deepglow"]))

	assert_eq(info.owned_paints, ["aurora_veil", "frostbloom"] as Array[String])
	assert_eq(info.sale_paints, ["aurora_veil", "deepglow"] as Array[String])

	StateHub.vehicle.apply(info)

	assert_true(StateHub.vehicle._od2d36744("frostbloom"))
	assert_false(StateHub.vehicle._od2d36744("deepglow"))
	assert_true(StateHub.vehicle._o2bb1b6d4("deepglow"))
	assert_false(StateHub.vehicle._o2bb1b6d4("frostbloom"), "out of season, though owned")

	var old: Dictionary = VehicleHandler.read(_ofeb13a7c(null))

	assert_eq(old.owned_paints.size(), 0, "nothing trailing, nothing owned")
	assert_eq(old.sale_paints.size(), 0, "and nothing on sale")

	StateHub.vehicle.apply(old)

	assert_false(StateHub.vehicle._od2d36744("aurora_veil"), "the newest catalogue is the truth")


func _o45e3d9d0() -> void :
	var panel: BoatCatalogue = BoatCatalogue.new()

	Network.packer = IdentityPacker.new()
	Network.send_queue.clear()

	panel._o7d7989de("aurora_veil", 315)
	panel.free()

	assert_eq(Network.send_queue.size(), 1)

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])

	assert_eq(packet.id, Packets.Vehicle)
	assert_eq(packet.read_byte(), Opcodes.Vehicle.UnlockPaint)
	assert_eq(packet.read_string(), "aurora_veil")
	assert_eq(packet.read_int(), 315)
	assert_eq(packet.remaining(), 0)



func _o4e970807() -> void :
	StateHub.vehicle.owned_paints.assign(["ember_wake"])

	var panel: RecordingCatalogue = _o50e6e6c9(false)
	var values: Array = []

	for option in panel._o7071d2fa:
		values.append(option.value)

	assert_eq(values, ["prism_tide", "aurora_veil", "ember_wake", "moonlit_swell", "gilded_glint", "starlit_night", 
		"deepglow", "sunset_drift", "stormcall", "frostbloom"], "file order")
	assert_true(panel._o844115bc.visible and panel._oebd2773a.visible, "the group shows")
	assert_true(panel._obe84256b[-1]._o41b78c7e, "the paint grid still ends at the custom cell")
	assert_false(panel._obe84256b.any( func(option: BoatLiveryOption) -> bool: return option.value == "aurora_veil"), 
		"token paints are not in the paint grid")

	for option in panel._o7071d2fa:
		assert_false(option.locked, "%s takes no membership" % option.value)

	assert_true(_o064b4966(panel, "aurora_veil").token_badge.visible, "an unowned paint shows the token")
	assert_false(_o064b4966(panel, "ember_wake").token_badge.visible, "an owned one shows nothing extra")


func _o76c52063() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(false)

	_o064b4966(panel, "aurora_veil").pressed.emit()

	assert_false(panel.picker_popup.visible, "no lock to explain")
	assert_eq(panel.edit_livery.hull, "aurora_veil", "on the edit")
	assert_eq(panel._od71f266d().hull, "aurora_veil", "and on the rig")
	assert_eq(panel._ofafe1d94.text, tr("SHIPYARD_PAINT_PRICE") % [tr("boatpaint:AURORA_VEIL"), "315"])
	assert_eq(panel.apply_button.text, tr("SHIPYARD_PAINT_BUY") % "315", "Apply becomes a buy")
	assert_eq(panel.apply_button.icon, BoatCatalogue._of3fdb585, "with the token on it")
	assert_false(panel.apply_button.disabled)


func _o8e356d03() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)
	var question: MenuNotification = panel.notification_popup

	_od4a1751a(400)

	_o064b4966(panel, "aurora_veil").pressed.emit()
	panel.apply_button.pressed.emit()

	assert_true(question.visible, "the question is up")
	assert_eq(panel.unlocks.size(), 0, "nothing is sent before the answer")

	question.buttons.accept_button.pressed.emit()

	assert_eq(panel.unlocks, [{"paint": "aurora_veil", "price": 315}], "the paint and the price the player saw")
	assert_eq(panel.sent.size(), 0, "buying never paints")
	assert_true(panel.apply_button.disabled, "held while the buy is in flight")


	StateHub.vehicle.owned_paints.assign(["aurora_veil"])
	panel._obe9a1c0e({"tiers": StateHub.vehicle.catalogue})

	assert_eq(panel.edit_livery.hull, "aurora_veil", "the edit still holds it")
	assert_eq(panel.apply_button.text, tr("SHIPYARD_LIVERY_APPLY"), "Apply again")
	assert_null(panel.apply_button.icon)
	assert_false(panel.apply_button.disabled)
	assert_eq(panel._ofafe1d94.text, tr("SHIPYARD_PAINT_OWNED") % tr("boatpaint:AURORA_VEIL"))

	panel.apply_button.pressed.emit()

	assert_eq(panel.sent.size(), 1, "one press paints the hull")
	assert_eq(panel.sent[0].livery.hull, "aurora_veil")


func _o65881d12() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(false)
	var question: MenuNotification = panel.notification_popup

	_od4a1751a(120)

	_o064b4966(panel, "deepglow").pressed.emit()
	panel.apply_button.pressed.emit()

	assert_true(question.visible)
	assert_string_contains(question.message_label.text, "120", "the bag is counted")

	question.buttons.accept_button.pressed.emit()

	assert_eq(panel.unlocks.size(), 0, "nothing bought")
	assert_eq(panel.tokens_opened, 1, "Get tokens opens the store on Tokens")
	assert_eq(panel.store_opened, 0, "not on membership")


func _odc67a922() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)

	_od4a1751a(1000)

	_o064b4966(panel, "stormcall").pressed.emit()
	panel._o5fea6de9("stormcall", 315)

	assert_true(panel.apply_button.disabled)

	panel.show_notification("misc:BOAT_PAINT_PRICE_CHANGED", "crimson")

	assert_false(panel.apply_button.disabled, "a refusal answers the buy")

	panel.notification_popup.dismiss()
	panel._o5fea6de9("stormcall", 315)
	panel._oab60445f(panel._o63ffae5f - 1)

	assert_true(panel.apply_button.disabled, "an older buy's timer changes nothing")

	panel._oab60445f(panel._o63ffae5f)

	assert_false(panel.apply_button.disabled, "the timeout opens it again")


func _ocd8d4991() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)

	_o064b4966(panel, "aurora_veil").pressed.emit()
	panel.part_tabs[Modules.BoatPart.Sail].pressed.emit()
	_o064b4966(panel, "deepglow").pressed.emit()

	assert_eq(panel._odccd0a89(), "deepglow", "the sails are on show")

	panel.part_tabs[Modules.BoatPart.Trim].pressed.emit()

	assert_eq(panel._odccd0a89(), "aurora_veil", "then part order")



func _o6b9e71f7() -> void :
	var panel: RecordingCatalogue = _o50e6e6c9(true)
	var season: String = tr("SHIPYARD_PAINT_SEASON") % [tr("DECEMBER"), tr("FEBRUARY")]

	StateHub.vehicle.sale_paints.erase("frostbloom")

	_o064b4966(panel, "frostbloom").pressed.emit()

	assert_eq(panel._ofafe1d94.text, tr("boatpaint:FROSTBLOOM") + ". " + season, "no price, and when it sells")
	assert_eq(panel.apply_button.text, tr("SHIPYARD_PAINT_NOT_ON_SALE"))
	assert_true(panel.apply_button.disabled, "nothing to buy")
	assert_eq(_o064b4966(panel, "frostbloom").token_badge.self_modulate, BoatLiveryOption._o36ab8845, "the token greys")

	StateHub.vehicle.sale_paints.append("frostbloom")
	panel._o6756e601()

	assert_eq(panel._ofafe1d94.text, tr("SHIPYARD_PAINT_PRICE") % [tr("boatpaint:FROSTBLOOM"), "315"] + ". " + season, "in season, the price and the window")
	assert_false(panel.apply_button.disabled, "on sale now")

	StateHub.vehicle.sale_paints.erase("frostbloom")
	StateHub.vehicle.owned_paints.assign(["frostbloom"])
	panel._o6756e601()

	assert_eq(panel._ofafe1d94.text, tr("SHIPYARD_PAINT_OWNED") % tr("boatpaint:FROSTBLOOM"), "an owner wears it all year")
	assert_eq(panel.apply_button.text, tr("SHIPYARD_LIVERY_APPLY"))
	assert_false(panel.apply_button.disabled)






class RecordingCatalogue extends BoatCatalogue:

	var member: bool = false


	var sent: Array[Dictionary] = []


	func _o7cca90d3() -> bool:
		return member


	var unlocks: Array[Dictionary] = []


	var store_opened: int = 0


	var tokens_opened: int = 0





	func send_livery(tier: String, livery: Dictionary) -> void :
		sent.append({"tier": tier, "livery": livery.duplicate()})





	func _o7d7989de(paint: String, price: int) -> void :
		unlocks.append({"paint": paint, "price": price})


	func _oc1b00fa0() -> void :
		store_opened += 1


	func _obacbfb82() -> void :
		tokens_opened += 1


	func _o37bfe348() -> bool:
		return true


class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
