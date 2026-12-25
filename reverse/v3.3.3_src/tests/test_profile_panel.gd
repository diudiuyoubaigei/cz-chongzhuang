extends GutTest























var profile: Profile


var saved_fade_duration: float = 0.0


var saved_definitions: Dictionary = {}






const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"


const _o7ec70748: Dictionary = {
	"name": "profile:FRAME_TEST", 
	"source": "default", 
	"texture": "slices/dialog_bright.png", 
	"header": "slices/inner-container.png", 
	"patchMargin": [26, 25, 24, 23], 
	"inset": [7, 11, 8, 9], 
	"stretch": "stretch", 
	"tint": "banner"
}


const _o752d8205: Dictionary = {
	"name": "profile:BANNER_TEST", 
	"source": "default", 
	"texture": "slices/text-container-special.png", 
	"tint": "none"
}


const PRIMARY: int = 2155880240
const ACCENT: int = 4279351468








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_definitions = Utils.profile_definitions.duplicate(true)

	var host: Control = Control.new()

	host.size = Vector2(800, 450)

	add_child_autofree(host)

	profile = (load(_o11c8df74) as PackedScene).instantiate() as Profile

	host.add_child(profile)


func _o8d502f94() -> void :
	Utils.profile_definitions.clear()
	Utils.profile_definitions.merge(saved_definitions)

	StateHub.profile.clear()


	await wait_process_frames(1)





func _o88f5aacd(type: int, strength: int) -> Dictionary:
	var slot_bonuses: Dictionary = Utils._o1851f924()

	slot_bonuses.strength = strength

	return {
		"type": type, "key": "", "count": 1, "enchantments": {}, "durability": 0, "charges": 0, 
		"attack_stats": Utils._o59605080(), "defense_stats": Utils._o59605080(), "bonuses": slot_bonuses, 
		"transparent": false, "show_hair": false, "override_base": false, "foreground": false, 
		"background": false, "path_type": Utils._o143660f5(type)
	}




func _of75ec340(page: int) -> Dictionary:
	return {
		"badges": [], "progress": {}, "frames": ["default"], "banners": ["default"], "tier": 0, 
		"caps": {"icons": 0, "storedIcons": 0, "featured": 3, "board": 6}, 
		"loadout": {
			"icons": [], "accountIcon": false, "featured": [], "frame": "default", "banner": "default", "primary": PRIMARY, 
			"accent": ACCENT, "board": [Enums.ProfileBlock.TotalLevel], "privacy": 0, "askedIcons": false, "page": page
		}
	}


func _o4b29a7b8() -> Texture2D:
	var image: Image = Image.create(4, 4, false, Image.FORMAT_RGBA8)

	image.fill(Color(1, 0, 0, 1))

	return ImageTexture.create_from_image(image)





func _of2bf46c6() -> void :
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Equipment, "your own card opens on Equipment by default")

	profile.select_page(Enums.ProfilePage.Overview)

	assert_eq(profile.title_label.text, "PROFILE_PAGE_OVERVIEW", "the title names the Overview")
	assert_true(profile.overview_page.visible, "the Overview shows")
	assert_false(profile.badges_page.visible, "the Badges page waits")
	assert_false(profile.equipment_page.visible, "the Equipment page waits")

	profile.handle_section_right()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Badges, "right steps to Badges")
	assert_eq(profile.title_label.text, "PROFILE_PAGE_BADGES", "and the title follows")
	assert_false(profile.overview_page.visible, "one page at a time")
	assert_true(profile.badges_page.visible, "the Badges page shows")

	profile.handle_section_right()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Equipment, "right again steps to Equipment")
	assert_true(profile.equipment_page.visible, "the Equipment page shows")
	assert_false(profile.badges_page.visible, "and the Badges page goes")

	profile.handle_section_right()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Pets, "right from Equipment steps to Pets, passing Customise by")
	assert_false(profile.customise_page.visible, "which stays shut")

	profile.handle_section_right()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "right from Pets wraps to the Overview")

	profile.handle_section_left()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Pets, "left from the Overview wraps to Pets")
	assert_eq(profile._of6b86fa1().size(), 4, "the stepper turns through four pages")



func _o60f0b200() -> void :
	StateHub.profile.apply_state(_of75ec340(Enums.ProfilePage.Badges))
	profile.close()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Badges, "a shut card turns to the page your loadout names")

	profile.open()
	profile.select_page(Enums.ProfilePage.Customise)
	profile.close()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Badges, "and back to it as it closes")

	StateHub.profile.apply_state(_of75ec340(Enums.ProfilePage.Overview))

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "following your loadout while it is shut")

	StateHub.profile.apply_state(_of75ec340(Enums.ProfilePage.Customise))

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Equipment, "never Customise, which falls back to Equipment")

	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "someone else's card opens on its Overview")



func _o8f086655() -> void :
	assert_false(profile.edit_button.visible, "your own Equipment page offers no Edit")

	profile.select_page(Enums.ProfilePage.Badges)

	assert_false(profile.edit_button.visible, "nor does the Badges page")

	profile.select_page(Enums.ProfilePage.Overview)

	assert_true(profile.edit_button.visible, "your own Overview does")
	assert_eq(profile.edit_button.text, "EDIT", "reading Edit")

	profile.edit_button.pressed.emit()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Customise, "Edit opens Customise")
	assert_true(profile.edit_button.visible, "and stays up there")
	assert_eq(profile.edit_button.text, "BACK", "reading Back")
	assert_false(profile._o3e185900.visible, "with the stepper away")
	assert_false(profile.page_right_button.visible, "both its arrows")

	profile.edit_button.pressed.emit()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "Back goes back to the Overview")
	assert_eq(profile.edit_button.text, "EDIT", "where it reads Edit again")
	assert_true(profile.page_right_button.visible, "and the stepper is back")

	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])

	assert_false(profile.edit_button.visible, "someone else's card is not yours to edit")



func _o6013edb1() -> void :
	profile.select_page(Enums.ProfilePage.Overview)

	assert_true(profile._o1b80f41c(1), "a shoulder turns the page")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Badges, "the next page is Badges")

	assert_true(profile._o1b80f41c(-1), "the other shoulder turns it back")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "back on the Overview")

	profile.select_page(Enums.ProfilePage.Equipment)

	assert_true(profile._o1b80f41c(1), "a shoulder turns on from Equipment")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Pets, "onto Pets, never Customise")

	assert_true(profile._o1b80f41c(1), "and on from Pets")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "round to the Overview")

	profile.select_page(Enums.ProfilePage.Customise)

	assert_false(profile._o1b80f41c(1), "on Customise the shoulders turn nothing")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Customise, "and the page stays")


func _o6414f188() -> void :
	profile.select_page(Enums.ProfilePage.Customise)

	assert_true(profile._o18ba81da(), "Back is spent on the Customise page")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "turning it back to the Overview")
	assert_false(profile._o18ba81da(), "and on the Overview it lets the card close")



func _oc0824b74() -> void :
	StateHub.pets = {0: {"id": 0, "key": "rat", "name": "", "level": 1, "summon_index": -1, "perks": []}}

	profile.select_page(Enums.ProfilePage.Pets)

	assert_true(profile._o27631c1e.visible and profile._o5d07ff91.visible, "your own Pets page offers both")
	assert_true(profile._o5d07ff91.disabled, "with nothing out, Rest all waits")
	assert_false(profile._o27631c1e.disabled, "and the den opens on the pet registered")

	StateHub.pets[0].summon_index = 0
	profile._od03d5cb7()

	assert_false(profile._o5d07ff91.disabled, "a pet out can be rested")

	for page in [Enums.ProfilePage.Overview, Enums.ProfilePage.Badges, Enums.ProfilePage.Equipment, Enums.ProfilePage.Customise]:
		profile.select_page(page)

		assert_false(profile._o5d07ff91.visible or profile._o27631c1e.visible, "page %d has neither" % page)

	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])
	profile.select_page(Enums.ProfilePage.Pets)

	assert_false(profile._o5d07ff91.visible or profile._o27631c1e.visible, "someone else's Pets page has neither")

	StateHub.pets = {}



func _odc73a23f() -> void :
	profile.select_page(Enums.ProfilePage.Overview)

	assert_eq(profile.focus_entry, profile.page_right_button, "the Overview lands on the stepper")

	profile.select_page(Enums.ProfilePage.Equipment)

	assert_eq(profile.focus_entry, profile.equipment_page._o568fbe61, "the Equipment page lands on its first slot")



func _o973786f3() -> void :
	profile.select_page(Enums.ProfilePage.Equipment)

	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.TierTwo, 41, [])

	assert_true(profile.displaying_others, "the sheet is someone else's")
	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "their card opens on the Overview")
	assert_eq(profile._ob2b12a56().size(), 4, "their card carries the Overview, Badges, Equipment and Pets, not Customise")
	assert_true(profile.equipment_page.skills.visible, "their skills stand in for the stats")
	assert_false(profile.equipment_page.stats.visible, "the stats wait")
	assert_eq(profile.equipment_page.membership_label.text, Utils._oa255453f(Modules.Ranks.TierTwo), 
		"their title shows, never when it runs out")

	profile.handle_section_right()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Badges, "their badges are a page away")

	profile.handle_section_right()

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Equipment, "and their gear the page after")




func _oc6e51237() -> void :
	Utils.profile_definitions.frames["test"] = _o7ec70748

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	assert_eq(profile.frame.texture, load("res://images/interface/slices/dialog_bright.png"), "the frame wears its art")
	assert_eq([profile.frame.patch_margin_left, profile.frame.patch_margin_top, profile.frame.patch_margin_right, 
		profile.frame.patch_margin_bottom], [26, 25, 24, 23], "sliced as the definition says")
	assert_eq(profile.frame.axis_stretch_horizontal, NinePatchRect.AXIS_STRETCH_MODE_STRETCH, "stretched across")
	assert_eq(profile.frame.axis_stretch_vertical, NinePatchRect.AXIS_STRETCH_MODE_STRETCH, "and down")
	assert_eq([profile._oe811f60f.offset_left, profile._oe811f60f.offset_top, 
		profile._oe811f60f.offset_right, profile._oe811f60f.offset_bottom], [7.0, 11.0, -8.0, -9.0], 
		"the card sits inside the art's measured border")

	var tint: ShaderMaterial = profile.frame.material as ShaderMaterial

	assert_not_null(tint, "a banner-tinted frame carries a material")
	assert_eq(tint.shader, Resources._o3ef4f22c.shader, "through the shared banner tint")
	assert_eq(tint.get_shader_parameter("tint_colour"), Utils._o422308ac(PRIMARY), "in the primary colour")

	var strip: StyleBoxTexture = profile.header.get_theme_stylebox("panel") as StyleBoxTexture

	assert_eq(strip.texture, load("res://images/interface/slices/inner-container.png"), "the header wears the frame's art")
	assert_eq(strip.get_content_margin(SIDE_TOP), ProfileLook._o476888dd.get_content_margin(SIDE_TOP), 
		"with the standard strip's padding")
	assert_not_null(profile.header.material, "and the frame's tint")


	profile.look.apply("default", "default", PRIMARY, ACCENT)

	assert_eq(profile.header.get_theme_stylebox("panel"), ProfileLook._o476888dd, "the default frame keeps the standard strip")
	assert_null(profile.header.material, "untinted")
	assert_null(profile.frame.material, "and the default frame is left as drawn")
	assert_eq(profile.frame.axis_stretch_horizontal, NinePatchRect.AXIS_STRETCH_MODE_TILE, "the default frame tiles")
	assert_eq(profile._oe811f60f.offset_left, 6.0, "inset by the default border")


func _o6c6828bc() -> void :
	var definition: Dictionary = _o7ec70748.duplicate()

	definition.tint = "palette"
	Utils.profile_definitions.frames["test"] = definition

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	var tint: ShaderMaterial = profile.frame.material as ShaderMaterial

	assert_eq(tint.shader, Resources._o951f8d99.shader, "through the shared palette tint")
	assert_almost_eq(float(tint.get_shader_parameter("strength")), 128 / 255.0, 0.001, "carried as far as its intensity")
	assert_almost_eq(float(tint.get_shader_parameter("material_hue")), ProfileLook._ocee80c92.x, 0.001, 
		"aimed at the frame's trim")
	assert_almost_eq(float(tint.get_shader_parameter("material_hue_range")), ProfileLook._ocee80c92.y, 0.001, 
		"and no further round the wheel")



func _o2786012f() -> void :
	var definition: Dictionary = _o7ec70748.duplicate()

	definition["grey"] = true
	Utils.profile_definitions.frames["test"] = definition

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	var frame_tint: ShaderMaterial = profile.frame.material as ShaderMaterial
	var header_tint: ShaderMaterial = profile.header.material as ShaderMaterial
	var colour: Color = Utils._o422308ac(PRIMARY)

	assert_almost_eq(float(frame_tint.get_shader_parameter("grey_reference")), ProfileLook._o2c1962dd, 0.001, 
		"the frame is greyed first")
	assert_almost_eq(float(header_tint.get_shader_parameter("grey_reference")), ProfileLook._o3ecef005, 0.001, 
		"and its header strip")
	assert_almost_eq((header_tint.get_shader_parameter("tint_colour") as Color).a, colour.a * ProfileLook._od47f035f, 
		0.001, "which takes the tint softer")
	assert_ne(frame_tint.get_shader_parameter("run_down"), true, "and a frame holds one colour")

	Utils.profile_definitions.frames["test"] = _o7ec70748

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	assert_eq(float((profile.frame.material as ShaderMaterial).get_shader_parameter("grey_reference")), 0.0, 
		"a frame that does not ask is tinted as drawn")




func _o32b04067() -> void :
	var strip: ProfileBanner = profile.overview_page.banner
	var inset_frame: Dictionary = _o7ec70748.duplicate()

	Utils.profile_definitions.banners["test_cut"] = {
		"name": "profile:BANNER_TEST", "source": "default", "texture": "../background_2.png", "tint": "banner", 
		"grey": true, "focus": [954, 152]
	}
	Utils.profile_definitions.banners["test_sliced"] = _o752d8205.merged({"patchMargin": [4, 4, 4, 4]})
	Utils.profile_definitions.frames["test"] = inset_frame

	profile.select_page(Enums.ProfilePage.Overview)
	profile.look.apply("default", "test_cut", PRIMARY, ACCENT)

	await wait_process_frames(2)

	var cut: StyleBoxTexture = strip.get_theme_stylebox("panel") as StyleBoxTexture
	var tint: ShaderMaterial = strip.material as ShaderMaterial

	assert_eq(cut.texture, load("res://images/background_2.png"), "the picture beside the interface art")
	assert_eq(cut.region_rect.size, strip.size.floor(), "cut at the strip's own size")
	assert_true(cut.region_rect.get_center().distance_to(Vector2(954, 152)) <= 1.0, "around the focus point")
	assert_eq(tint.shader, Resources._o3ef4f22c.shader, "through the banner tint")
	assert_almost_eq(float(tint.get_shader_parameter("grey_reference")), ProfileLook._o9a6dae4e, 0.001, 
		"greyed first")
	assert_true(bool(tint.get_shader_parameter("run_down")), "running down the banner")
	assert_eq(tint.get_shader_parameter("tint_colour"), Utils._o422308ac(PRIMARY), "from the primary colour")
	assert_eq(tint.get_shader_parameter("run_colour"), Utils._o422308ac(ACCENT), "to the accent")
	assert_almost_eq((tint.get_shader_parameter("run_rows") as Vector2).x, cut.region_rect.position.y / 720.0, 0.001, 
		"across the rows the cut spans")

	var wide: Vector2 = strip.size

	profile.look.apply("test", "test_cut", PRIMARY, ACCENT)

	await wait_process_frames(2)

	cut = strip.get_theme_stylebox("panel") as StyleBoxTexture

	assert_ne(strip.size, wide, "a thicker frame narrows the strip")
	assert_eq(cut.region_rect.size, strip.size.floor(), "and the cut follows it")

	profile.look.apply("default", "test_sliced", PRIMARY, ACCENT)

	var sliced: StyleBoxTexture = strip.get_theme_stylebox("panel") as StyleBoxTexture

	assert_eq([sliced.texture_margin_left, sliced.texture_margin_top, sliced.texture_margin_right, sliced.texture_margin_bottom], 
		[4.0, 4.0, 4.0, 4.0], "a sliced banner keeps its corners")
	assert_eq(sliced.region_rect, Rect2(), "laid whole")



func _o643a81d0() -> void :
	Utils.profile_definitions.frames["test"] = _o7ec70748

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	var tint: ShaderMaterial = profile.frame.material as ShaderMaterial

	profile.look.apply("test", "default", ACCENT, PRIMARY)

	assert_same(profile.frame.material, tint, "the same material, dressed again")
	assert_eq(tint.get_shader_parameter("tint_colour"), Utils._o422308ac(ACCENT), "in the new colour")

	var definition: Dictionary = _o7ec70748.duplicate()

	definition.tint = "palette"
	Utils.profile_definitions.frames["test"] = definition

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	assert_ne(profile.frame.material, tint, "a palette frame takes a material of its own")
	assert_eq((profile.frame.material as ShaderMaterial).shader, Resources._o951f8d99.shader, "through the palette tint")


func _o4ba12e88() -> void :
	var sent: Texture2D = _o4b29a7b8()

	Utils.profile_definitions.frames["test"] = _o7ec70748
	Resources._oa1313b57("slices/dialog_bright.png", sent)

	profile.look.apply("test", "default", PRIMARY, ACCENT)

	assert_eq(profile.frame.texture, sent, "the sent art is the one drawn")

	Resources.InterfaceOverrides["slices"].erase("dialog_bright.png")


func _oe1e0ee3e() -> void :
	profile.look.apply("no_such_frame", "no_such_banner", PRIMARY, ACCENT)

	assert_eq(profile.frame.texture, load("res://images/interface/slices/dialog_normal.png"), "the default frame")
	assert_eq(profile.overview_page.banner.get_theme_stylebox("panel"), profile.overview_page.banner.plain_style, "and the plain banner")



func _o8df780ff() -> void :
	profile.look.apply("default", "default", PRIMARY, ACCENT)

	var gradient: ShaderMaterial = profile.overview_page.banner.material as ShaderMaterial
	var primary: Color = Utils._o422308ac(PRIMARY)
	var top: Color = Modules._oe86a8e83.lerp(primary, primary.a)

	top.a = 1.0

	assert_eq(gradient.shader, ProfileLook._o0e7fb7f2, "the plain banner runs through the gradient tint")
	assert_eq(gradient.get_shader_parameter("axis"), ProfileLook._o19462393, "top to bottom")
	assert_true((gradient.get_shader_parameter("color_left") as Color).is_equal_approx(top), 
		"from the primary, paled by its intensity")
	assert_true((gradient.get_shader_parameter("color_right") as Color).is_equal_approx(Utils._o422308ac(ACCENT)), 
		"to the accent, which at full intensity is the colour itself")

	Utils.profile_definitions.banners["test"] = _o752d8205

	profile.look.apply("default", "test", PRIMARY, ACCENT)

	var art: StyleBoxTexture = profile.overview_page.banner.get_theme_stylebox("panel") as StyleBoxTexture

	assert_eq(art.texture, load("res://images/interface/slices/text-container-special.png"), "a banner with art draws it")
	assert_eq(art.get_content_margin(SIDE_LEFT), ProfileLook._od9a5796d, "the row inset as the plain banner insets it")
	assert_null(profile.overview_page.banner.material, "left as drawn")





func _o5c00c3b6() -> void :
	var updater: Node = (load("res://scripts/Updater.gd") as GDScript).new()
	var image: Image = Image.create(2, 2, false, Image.FORMAT_RGBA8)
	var data: String = Marshalls.raw_to_base64(image.save_png_to_buffer())

	updater.parse_sprite_data("interface/profile/frames/test_a.png", data)
	updater.parse_sprite_data("interface/profile/banners/test_a.png", data)
	updater.parse_sprite_data("interface/test_top.png", data)
	updater.free()

	var folder: Dictionary = Resources.InterfaceOverrides.get("profile", {})

	assert_true(folder.has("frames/test_a.png"), "a frame is filed by its path below the folder")
	assert_true(folder.has("banners/test_a.png"), "and a banner of the same name beside it")
	assert_ne(folder.get("frames/test_a.png"), folder.get("banners/test_a.png"), "without one replacing the other")
	assert_eq(Resources._o005afcda("profile/frames/test_a.png"), folder.get("frames/test_a.png"), 
		"and read back by the same path")
	assert_true(Resources.InterfaceOverrides.get("", {}).has("test_top.png"), "a top-level file has no folder")

	folder.erase("frames/test_a.png")
	folder.erase("banners/test_a.png")
	Resources.InterfaceOverrides.get("", {}).erase("test_top.png")





func _o93ab8d28() -> void :
	profile.display_view({
		"own": true, "display_name": "Rowan", "account_type": Modules.AccountType.Normal, 
		"values": {Enums.ProfileBlock.TotalLevel: 23}
	})

	assert_eq(profile.overview_page.name_label.text, "Rowan", "the name")
	assert_eq(profile.overview_page.featured_count_label.text, tr("PROFILE_FEATURED_EMPTY"), "no badges yet")
	assert_true(profile.overview_page._obb0fc639.visible, "your own card says where the first one shows")
	assert_eq(profile.overview_page._obb0fc639.text, tr("PROFILE_FEATURED_EMPTY_OWN"), "in those words")
	assert_eq(profile.overview_page.status_label.text, tr("PROFILE_VISIBLE_EVERYONE"), "your own card says who can see it")
	assert_eq(profile.overview_page.guild_label.text, tr("PROFILE_NO_GUILD"), "no guild reads as such")

	var tiles: Array[Node] = profile.overview_page.board.get_children()

	assert_eq(tiles[0].get_node("Content/Lines/Value").text, "23", "a known number shows")
	assert_eq(tiles[0].get_node("Content/Lines/Caption").text, tr("PROFILE_BLOCK_TOTAL_LEVEL"), "under its caption")

	for index in range(1, tiles.size()):
		var value_label: Label = tiles[index].get_node("Content/Lines/Value") as Label

		assert_eq(value_label.text, tr("PROFILE_BLOCK_UNKNOWN"), "an unheld number says so, tile %d" % index)
		var caption_label: Label = tiles[index].get_node("Content/Lines/Caption") as Label

		assert_eq(value_label.theme_type_variation, caption_label.theme_type_variation, 
			"in the caption's quiet style, tile %d" % index)
		assert_eq(value_label.get_theme_color("font_color"), caption_label.get_theme_color("font_color"), 
			"and its colour, tile %d" % index)

	assert_ne(tr("PROFILE_BLOCK_UNKNOWN"), "PROFILE_BLOCK_UNKNOWN", "the empty state is real copy")



func _od5c53fe7() -> void :
	profile.display_view({
		"display_name": "Thessaly", "online": true, "world": 2, "guild": {"name": "Ashen Vow"}, 
		"values": {Enums.ProfileBlock.TotalLevel: 1604}
	})

	assert_false(profile.overview_page._obb0fc639.visible, "their empty row says only that there are no badges")
	assert_eq(profile.overview_page.status_label.text, tr("PROFILE_ONLINE") % 2, "the world they are on")
	assert_eq(profile.overview_page.status_label.get_theme_color("font_color"), profile.overview_page._oeea02d0a, 
		"in green")
	assert_eq(profile.overview_page.guild_label.text, "Ashen Vow", "their guild, without a rank the client does not know")
	assert_eq(profile.overview_page.board.get_child(0).get_node("Content/Lines/Value").text, "1,604", "a count is grouped")



func _o07628b33() -> void :
	var sentinel: Texture2D = _o4b29a7b8()
	var dressed: Array[Dictionary] = profile.overview_page.avatar.loadout

	profile.frame.texture = sentinel
	profile.overview_page.featured_slots[0].family = "sentinel"

	StateHub.equipment.emit_changed()

	_o924530dd(profile.overview_page.avatar.loadout, dressed, "your gear dresses the avatar again")
	assert_eq(profile.frame.texture, sentinel, "and leaves the look")
	assert_eq(profile.overview_page.featured_slots[0].family, "sentinel", "and the featured row")

	dressed = profile.overview_page.avatar.loadout

	StateHub.profile.apply_state({
		"badges": [{"family": "test_family", "tier": 0, "completed": 0}], "progress": {}, "frames": ["default"], 
		"banners": ["default"], "tier": 0, "caps": {"icons": 0, "storedIcons": 0, "featured": 3, "board": 4}, 
		"loadout": {
			"icons": [], "accountIcon": false, "featured": ["test_family"], "frame": "default", "banner": "default", 
			"primary": PRIMARY, "accent": ACCENT, "board": [Enums.ProfileBlock.TotalLevel], "privacy": 0, "askedIcons": false
		}
	})

	assert_same(profile.overview_page.avatar.loadout, dressed, "your state leaves the avatar")
	assert_eq(profile.overview_page.featured_slots[0].family, "test_family", "and draws the featured row")


func _o00f633f5() -> void :
	assert_eq(profile.overview_page._od4648365(Enums.ProfileBlock.Playtime, 7200), tr("PROFILE_HOURS") % 2, "hours played")
	assert_eq(profile.overview_page._od4648365(Enums.ProfileBlock.PvpRecord, [1402, 988]), tr("PROFILE_PVP_VALUE") % ["1,402", "988"], 
		"kills over deaths")
	assert_eq(profile.overview_page._od4648365(Enums.ProfileBlock.Guild, ""), tr("PROFILE_NO_GUILD"), "no guild")
	assert_eq(profile.overview_page._od4648365(Enums.ProfileBlock.MemberSince, 0), profile._o5283490a(0), "a date")


func _o18da836d() -> void :
	profile.display_view({"own": true, "badges": [{"family": "supporter", "tier": 0}]})

	assert_eq(profile.overview_page.featured_count_label.text, tr("PROFILE_BADGES_ONE"), "one badge")

	profile.display_view({"own": true, "badges": [{}, {}, {}]})

	assert_eq(profile.overview_page.featured_count_label.text, tr("PROFILE_BADGES_TOTAL") % 3, "three badges")
	assert_eq(profile.overview_page._obb0fc639.text, tr("PROFILE_BADGES_OPEN"), "and where the rest are")




func _o694f777c() -> void :
	var slots: Array[Dictionary] = [_o88f5aacd(Modules.Equipment.Chestplate, 5), _o88f5aacd(Modules.Equipment.Legplates, 7)]

	profile.equipment_page.update(slots, {})

	assert_eq(profile.equipment_page.bonuses.strength, 12, "the worn pieces' strength adds up")



func _ob85aa88a() -> void :
	var saved: Dictionary = {
		"account_type": StateHub.player.account_type, "rank": StateHub.player.rank, 
		"membership_expiration": StateHub.player.membership_expiration
	}
	var ironman: String = Utils._o601f60d6(Modules.AccountType.Ironman, true)

	StateHub.player.apply({
		"account_type": Modules.AccountType.Ironman, "rank": Modules.Ranks.TierOne, "membership_expiration": 1900000000
	})

	assert_eq(profile.equipment_page._o73d6eebf.text, ironman, "the sheet names your account type")
	assert_eq(profile.equipment_page.membership_label.text, Utils._oa255453f(Modules.Ranks.TierOne) + " until "
		+ profile.equipment_page._o3e7fea95(1900000000), "and your membership, with when it runs out")
	assert_eq(profile.overview_page._oa66f5445.text, ironman, "as does your card")

	StateHub.player.apply(saved)


func _oca94aadc() -> void :
	watch_signals(profile)

	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])

	assert_signal_not_emitted(profile, "request_update", "nothing is asked while their sheet is up")

	profile.close()

	assert_signal_emit_count(profile, "request_update", 1, "closing asks for your own gear once")
	assert_false(profile.displaying_others, "the sheet is yours again")
	assert_true(profile.equipment_page.stats.visible, "with your stats")
	assert_false(profile.equipment_page.skills.visible, "and not their skills")
	assert_true(profile.pending_refresh, "rebuilt from state as it next opens, set bonus and all")


func _oec1f16d1() -> void :
	watch_signals(profile)

	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])
	profile.toggle()

	assert_false(profile.visible, "the sheet closes")
	assert_signal_emit_count(profile, "request_update", 1, "and asks for your own gear once")










class TestInventoryDock:
	extends GutTest


	var gui: GUI


	var saved_fade_duration: float = 0.0


	func before_all() -> void :
		saved_fade_duration = Modules.GameSettings.fade_duration
		Modules.GameSettings.fade_duration = 0.0


	func after_all() -> void :
		Modules.GameSettings.fade_duration = saved_fade_duration


	func _o7594f807() -> void :
		gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI


		_o57cdab87(gui)




	func _of993c34f() -> void :
		var card: Profile = gui.profile

		card.select_page(Enums.ProfilePage.Overview)

		assert_true(card._oc92617fd, "the profile is on the docking list")
		assert_false(card._o67871f8a(), "the Overview has nothing to equip")

		card.select_page(Enums.ProfilePage.Equipment)

		assert_true(card._o67871f8a(), "your own Equipment page wants it")

		card._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])
		card.select_page(Enums.ProfilePage.Equipment)

		assert_false(card._o67871f8a(), "someone else's gear is nothing to equip into")


		for key in gui.interfaces:
			var interface: Variant = gui.interfaces[key]


			if key in ["profile", "token_store", "gift_exchange"] or not interface is Menu:
				continue

			assert_eq(interface._o67871f8a(), key in gui._o517d93ef, 
				"\"%s\" wants the inventory exactly when the list says so" % key)

		card.close()


	func _ocf267cd7() -> void :
		var card: Profile = gui.profile

		card.select_page(Enums.ProfilePage.Overview)
		card.open()

		assert_eq(card._o52b97ed1(), 0.0, "the Overview stays centred")

		card.close()



	func _o5edcd955() -> void :
		var card: Profile = gui.profile

		gui.inventory.hide()

		card.select_page(Enums.ProfilePage.Overview)
		card.open()

		assert_false(gui.inventory.visible, "the Overview opens without the inventory")

		card.select_page(Enums.ProfilePage.Equipment)

		assert_true(gui.inventory.visible, "stepping onto Equipment docks it")
		assert_eq(gui.inventory.active_context, card, "and hands it the profile as its context")

		card.select_page(Enums.ProfilePage.Overview)

		assert_false(gui.inventory.visible, "stepping off takes it away again")
		assert_null(gui.inventory.active_context, "and clears its context")

		card.close()



	func _od9612353() -> void :
		var card: Profile = gui.profile

		gui.open_profile(Enums.ProfilePage.Equipment)

		assert_true(card.visible, "the equipment-screen key opens the profile")
		assert_eq(card._o9370fe2b, Enums.ProfilePage.Equipment, "straight onto its Equipment page")
		assert_true(gui.inventory.visible, "with the inventory docked beside it")

		gui.toggle("profile")

		assert_false(card.visible, "the profile key closes it again")
		assert_false(gui.inventory.visible, "and the inventory goes with it")

		card.select_page(Enums.ProfilePage.Overview)
		gui.inventory.show()
		gui.toggle("profile")

		assert_true(card.visible, "the profile key opens it on the page picked for it")
		assert_false(gui.inventory.visible, "and the Overview puts the inventory away")

		gui.toggle("profile")
