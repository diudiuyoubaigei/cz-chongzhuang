extends SceneTree











































var failures: int = 0


var capture_dir: String = ""






const _oac6a8570: Vector2 = Vector2(800, 450)


const _of5459185: int = 2


const _o29dd7014: Vector2 = Vector2(520, 330)



const _o5490519c: Vector2 = Vector2(520, 396)
const _o8c26da8c: float = 160.0
const _o67ea3af3: float = 29.0


const _o4961adc6: float = 96.0
const _o336aaa17: Vector2 = Vector2(88, 88)
const _o20b7962b: float = 240.0


const _o85382ace: float = 189.0
const _of61a48df: float = 144.0


const _o98c85a6d: float = 12.0


const _o7da68c22: Vector2 = Vector2(32, 32)


const LONGEST_BOARD: Array[int] = [8, 10, 11, 4, 3, 6]


const _o342f7d0e: float = 3.0


const _o264d47e2: int = 3
const _o51c595a9: int = 1


const _o67831618: float = 0.5


const EARNED_AT: int = 1790000000000
const _o1d8d1f45: int = 86400000




const _oe3d3cf0a: Dictionary = {
	"pets": {
		"levels": [0, 15, 60, 135, 240, 375, 540, 735, 960, 1215, 1500, 1815, 2160, 2535, 2940, 3375, 3840, 4335, 4860, 5415], 
		"slotLevels": [1, 5, 10, 15, 20], "summonCaps": [1, 2, 3, 5], "satiety": 1000, "hungerNotice": 200
	}, 
	"perks": {
		"perk_saddlebag_gold": {"name": "Saddlebag III", "line": "saddlebag", "tier": 3, "rarity": 2, "effect": Enums.PetPerkEffect.BagSlots, "value": 24}, 
		"perk_long_feast_gold": {"name": "Long Feast III", "line": "longfeast", "tier": 3, "rarity": 2, "effect": Enums.PetPerkEffect.WellFedDuration, "value": 200}, 
		"perk_gatherer_tutor_gold": {"name": "Gatherer Tutor III", "line": "gatherertutor", "tier": 3, "rarity": 2, "effect": Enums.PetPerkEffect.GatheringExperience, "value": 9}, 
		"perk_lucky_paw_silver": {"name": "Lucky Paw II", "line": "luckypaw", "tier": 2, "rarity": 1, "effect": Enums.PetPerkEffect.DropChance, "value": 4}, 
		"perk_kindred_spirit_gold": {"name": "Kindred Spirit III", "line": "kindred_spirit", "tier": 3, "rarity": 2, "effect": Enums.PetPerkEffect.SkillingPetChance, "value": 20}, 
		"perk_taskmaster_silver": {"name": "Taskmaster II", "line": "taskmaster", "tier": 2, "rarity": 1, "effect": Enums.PetPerkEffect.AdventuringTokens, "value": 5}, 
		"perk_light_load_silver": {"name": "Light Load II", "line": "light_load", "tier": 2, "rarity": 1, "effect": Enums.PetPerkEffect.WeightRelief, "value": 20}, 
		"perk_everlasting_bowl_gold": {"name": "Everlasting Bowl III", "line": "everlasting_bowl", "tier": 3, "rarity": 2, "effect": Enums.PetPerkEffect.HungerRate, "value": 100}
	}
}


const _obfa5ed21: Dictionary = {
	"pet_food_kibble": {"name": "Pet Kibble", "petFood": 150}, 
	"pet_food_stew": {"name": "Hearty Stew", "petFood": 400}, 
	"pet_food_feast": {"name": "Royal Feast", "petFood": 1000, "wellFed": 7200}
}


const _o4773dc0a: Array[String] = ["rat", "cat", "frostwolf", "fox", "wrinkles", "bunny", "mousecheese", "axolotl"]
const LONGEST_PET_NAME: String = "Sir Wrinkleworth"


const _o3c040f07: int = 3600000



const DEFAULT_PET: String = "axolotl"
const _o52fbc06f: Array = [
	["bunnypet", 1, {"perks": ["perk_lucky_paw_silver"], "built_in": "perk_kindred_spirit_gold"}], 
	["mousecheesepet", 1, {"perks": [], "built_in": ""}]
]


const _of3b416ae: Array = [
	["bronzeaxe", 1], ["bronzepickaxe", 1], ["bronzesword", 1], ["bronzehelmet", 1], ["logs", 28], ["copperore", 14], 
	["tinore", 9], ["ironore", 5], ["cookedshrimp", 12], ["burger", 3], ["apple", 7], ["strawberry", 18], ["tomato", 4], 
	["bluelily", 2], ["feather", 250], ["arrow", 120], ["knife", 1], ["gold", 18250], ["potion_mana", 2], 
	["cookedherring", 6]
]


const _o817b87a6: Array[int] = [8, 24]


const _o89d1fa81: Array = [
	["logs", 120], ["copperore", 64], ["tinore", 48], ["ironore", 30], ["coal", 52], ["cookedshrimp", 1], ["feather", 500], 
	["arrow", 300], ["bronzebar", 15], ["ironbar", 8]
]






func run_check() -> void :
	var _0: Node = root.get_node("Modules")

	for _1 in OS.get_cmdline_user_args():

		if _1.begins_with("--capture="):
			capture_dir = _1.trim_prefix("--capture=")


	if not capture_dir.is_empty():
		root.size = Vector2i(_oac6a8570) * _of5459185

		await settle()

	var _2: float = _0.GameSettings.fade_duration

	_0.GameSettings.fade_duration = 0.0

	var _3: Control = Control.new()

	_3.size = _oac6a8570
	root.add_child(_3)

	var _4: Node = load("res://scenes/gui/elements/profile.tscn").instantiate()

	_3.add_child(_4)

	await settle()

	_o7f806bad(_4)


	check(_4._o9370fe2b == Enums.ProfilePage.Equipment, "your own card opens on Equipment by default")

	_4.select_page(Enums.ProfilePage.Overview)

	await settle()

	print("")
	print("== Overview, your own card, nothing held yet")
	_o0413aad4(_4)


	_4.display_view({
		"display_name": "Ravenshollowmere", "online": true, "world": 2, 
		"account_type": Enums.AccountType.HardcoreUltimatePacifistIronman, 
		"guild": {"name": "Knights of the Eastern Watch", "rank": "Quartermaster"}, 
		"board": [
			Enums.ProfileBlock.Guild, Enums.ProfileBlock.PvpRecord, Enums.ProfileBlock.MemberSince, 
			Enums.ProfileBlock.TotalLevel, Enums.ProfileBlock.ColosseumBestWave, Enums.ProfileBlock.Adventuring
		], 
		"values": {
			Enums.ProfileBlock.TotalLevel: 2277, 
			Enums.ProfileBlock.Guild: "Knights of the Eastern Watch", 
			Enums.ProfileBlock.PvpRecord: [1402, 988], 
			Enums.ProfileBlock.MemberSince: 1727308800, 
			Enums.ProfileBlock.ColosseumBestWave: 12345678, 
			Enums.ProfileBlock.Adventuring: 9876543
		}
	})

	await settle()

	print("")
	print("== Overview, someone else's card with long lines")
	_o0413aad4(_4)

	_4.select_page(Enums.ProfilePage.Equipment)

	await settle()

	print("")
	print("== Equipment")
	_od9ac5e65(_4)

	await _o17748ae6(_4)


	_4._o36e19c63("Thessaly", Enums.AccountType.Normal, Enums.Ranks.None, 41, [])
	_4.select_page(Enums.ProfilePage.Equipment)

	await settle()

	print("")
	print("== Equipment, someone else's")
	_od9ac5e65(_4)
	_o65f51091(_4)


	if capture_dir.is_empty():
		await _oc417b0b5(_4)
		await _o25640c62(_4)
		await _oad458a9d(_4)

	await _o8c8c947b(_4)
	await _o55c16e68(_4)

	_0.GameSettings.fade_duration = _2

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)



func _oc417b0b5(_5: Node) -> void :
	var _6: Node = root.get_node("Modules")
	var _7: Node = root.get_node("Utils")
	var _8: Dictionary = _7.profile_definitions.get("badges", {})
	var _9: Array = []
	var _10: Array = _8.keys()

	for _11 in _10.size():
		var _12: String = _10[_11]


		_9.append({"family": _12, "tier": get_longest_tier(_8[_12]), "completed": EARNED_AT + _11 * _o1d8d1f45})



	var _13: Dictionary = {
		"own": true, "display_name": "Ravenshollowmere", "online": true, "world": 2, 
		"account_type": Enums.AccountType.HardcoreUltimatePacifistIronman, 
		"guild": {"name": "Knights of the Eastern Watch", "rank": "Quartermaster"}, 
		"icons": ["staff", "account_type", "wild_fishing_quantity", "account_online", "whales_website"], 
		"badges": _9, 
		"progress": {"wild_fish_caught": 50000, "total_time_played": 25088400}
	}

	_5.restore_own_view()
	_5.display_view(_13)
	_5.select_page(Enums.ProfilePage.Overview)

	await settle()

	print("")
	print("== Overview, every badge held, five name icons")
	_o0413aad4(_5)
	_oecc1c555(_5)

	_5.select_page(Enums.ProfilePage.Badges)

	await settle()

	print("")
	print("== Badges, your own card, every family at its top tier (%d)" % _10.size())
	await _of7509bcb(_5, true)

	_6._o702d64c5("de")
	_5.display_view(_13)

	await settle()

	print("")
	print("== Badges, the same card in German")
	await _of7509bcb(_5, true)

	_5.select_page(Enums.ProfilePage.Overview)

	await settle()

	print("")
	print("== Overview, the same card in German")
	_o0413aad4(_5)

	_5.select_page(Enums.ProfilePage.Badges)

	_6._o702d64c5("en")
	_7.apply_font_size(_o264d47e2)
	_5.display_view(_13)

	await settle()

	print("")
	print("== Badges, the same card at the largest font setting")
	await _of7509bcb(_5, true)

	_7.apply_font_size(_o51c595a9)


	var _14: Dictionary = _oe9fda2b8(_8)

	_5.display_view(_14)

	await settle()

	print("")
	print("== Badges, your own card, every family on its first tier with the bar to the next")
	await _of7509bcb(_5, true)

	_6._o702d64c5("de")
	_5.display_view(_14)

	await settle()

	print("")
	print("== Badges, the same bars in German")
	await _of7509bcb(_5, false)

	_6._o702d64c5("en")
	_7.apply_font_size(_o264d47e2)
	_5.display_view(_14)

	await settle()

	print("")
	print("== Badges, the same bars at the largest font setting")
	await _of7509bcb(_5, false)

	_7.apply_font_size(_o51c595a9)


	_5.display_view({"badges": _9.slice(0, 3)})

	await settle()

	print("")
	print("== Badges, someone else's card, three families")
	await _of7509bcb(_5, false)


	_5.display_view({"badges": _9.slice(5, 6)})

	await settle()

	print("")
	print("== Badges, someone else's card, one family")
	await _of7509bcb(_5, false)

	_5.display_view({"own": true, "badges": []})

	await settle()

	print("")
	print("== Badges, your own card, nothing held yet")
	await _of7509bcb(_5, false)

	_5.display_view({"badges": []})

	await settle()

	print("")
	print("== Badges, someone else's card, nothing held")
	await _of7509bcb(_5, false)



func _o25640c62(_15: Node) -> void :
	var _16: Node = root.get_node("Modules")
	var _17: Node = root.get_node("Utils")
	var _18: Resource = root.get_node("StateHub").profile
	var _19: String = _16.DISPLAY_NAME
	var _20: Dictionary = _o5744a408(_17, 3)

	_16.DISPLAY_NAME = "Ravenshollowmere"
	_15.restore_own_view()
	_18.apply_state(_20)
	_15.select_page(Enums.ProfilePage.Customise)

	await settle()

	print("")
	print("== Customise, every family held")
	_ofc5be05f(_15)
	await _o1f5a09c0(_15)

	_16._o702d64c5("de")
	_18.apply_state(_20)

	await settle()

	print("")
	print("== Customise in German")
	_ofc5be05f(_15)
	await _o1f5a09c0(_15)

	_16._o702d64c5("en")
	_17.apply_font_size(_o264d47e2)
	_18.apply_state(_20)

	await settle()

	print("")
	print("== Customise at the largest font setting")
	_ofc5be05f(_15)
	await _o1f5a09c0(_15)

	_17.apply_font_size(_o51c595a9)
	_16._o702d64c5("de")
	_18.apply_state(_o5744a408(_17, 0))

	await settle()

	print("")
	print("== Customise without membership, in German")
	_ofc5be05f(_15)
	await _o1f5a09c0(_15)

	_16._o702d64c5("en")
	_16.DISPLAY_NAME = _19




func _oad458a9d(_21: Node) -> void :
	var _22: Node = root.get_node("Utils")
	var _23: Dictionary = _22.profile_definitions.get("frames", {})
	var _24: Dictionary = _22.profile_definitions.get("banners", {})
	var _25: Control = _21.get_node("Frame/Container/Content/Overview/Banner")

	_21.restore_own_view()
	_21.display_view({"own": true})
	_21.select_page(Enums.ProfilePage.Overview)

	print("")
	print("== Looks")

	for _26 in _23:
		var _27: Dictionary = _23[_26]
		var _28: Array = _27.get("inset", [])

		_21.look.apply(_26, "default", 4279351468, 2155704433)

		await settle()

		print("  -- frame " + _26)
		check(_21.frame.texture == root.get_node("Resources")._o005afcda(str(_27.texture)), "%s wears its art" % _26)
		check(_21._oe811f60f.offset_left == float(_28[0]) and _21._oe811f60f.offset_top == float(_28[1]), 
			"%s sets its inset" % _26)
		check_no_overlap(_21.get_node("Frame/Container/Header/Elements"))


		if _27.has("header"):
			var _29: StyleBoxTexture = _21.header.get_theme_stylebox("panel") as StyleBoxTexture

			check(_29 != null and _29.texture != null, "%s puts its art on the header" % _26)

	for _30 in _24:
		var _31: Dictionary = _24[_30]

		_21.look.apply("default", _30, 4279351468, 2155704433)

		await settle()

		var _32: StyleBox = _25.get_theme_stylebox("panel")

		print("  -- banner " + _30)
		report("strip", _25)


		if _31.has("focus"):
			var _33: Rect2 = (_32 as StyleBoxTexture).region_rect
			var _34: Rect2 = Rect2(Vector2.ZERO, (_32 as StyleBoxTexture).texture.get_size())

			check(_33.size == _25.size.floor(), "%s is cut at the strip's size (%s for %s)" % [_30, _33.size, _25.size])
			check(_34.encloses(_33), "%s is cut inside its picture" % _30)


		if _31.has("patchMargin"):
			check((_32 as StyleBoxTexture).texture_margin_left == float(_31.patchMargin[0]), "%s is sliced" % _30)


		if str(_31.get("tint", "")) == "banner":
			var _35: ShaderMaterial = _25.material as ShaderMaterial

			check(_35 != null and bool(_35.get_shader_parameter("run_down")), "%s runs from the primary to the accent" % _30)

		check_contents_fit(_25.get_node("Row"), _25)

	_21.look.apply("default", "default", 4279351468, 2155704433)





func _oe9fda2b8(_36: Dictionary) -> Dictionary:
	var _37: Array = []
	var _38: Dictionary = {}

	for _39 in _36:
		var _40: Array = _36[_39].get("tiers", [])
		var _41: Dictionary = _40[1].get("milestone", {}) if _40.size() > 1 else {}

		_37.append({"family": _39, "tier": 0, "completed": EARNED_AT})


		if not str(_41.get("stat", "")).is_empty():
			_38[str(_41.stat)] = maxi(int(_41.get("minimum", 0)) - 1, 0) * 1000 + 999

	return {"own": true, "display_name": "Ravenshollowmere", "badges": _37, "progress": _38}






func _o5744a408(_42: Node, _43: int) -> Dictionary:
	var _44: Dictionary = _42.profile_definitions
	var _45: Array = []
	var _46: Array = []

	for _47 in _44.get("badges", {}):
		var _48: Dictionary = _44.badges[_47]

		_45.append({"family": _47, "tier": get_longest_tier(_48), "completed": 0})


		if str(_48.get("slot", "chosen")) == "chosen" and _48.get("chat", true):
			_46.append(_47)

	return {
		"badges": _45, 
		"progress": {}, 
		"frames": _44.get("frames", {}).keys().slice(0, -1), 
		"banners": _44.get("banners", {}).keys().slice(0, -1), 
		"loadout": {
			"icons": _46.slice(0, 3), "accountIcon": true, "featured": _46.slice(-3), "frame": get_thickest_frame(_44), 
			"banner": "default", "primary": 4279351468, "accent": 2155704433, "board": LONGEST_BOARD, "privacy": 1, 
			"askedIcons": false, "page": Enums.ProfilePage.Badges
		}, 
		"caps": {"icons": _43, "storedIcons": 3, "featured": 3, "board": 6}, 
		"tier": _43
	}




func get_thickest_frame(_49: Dictionary) -> String:
	var _50: String = "default"
	var _51: int = 0

	for _52 in _49.get("frames", {}):
		var _53: Array = _49.frames[_52].get("inset", [0, 0, 0, 0])


		if int(_53[1]) + int(_53[3]) > _51:
			_51 = int(_53[1]) + int(_53[3])
			_50 = _52

	return _50



func _ofc5be05f(_54: Node) -> void :
	check_fits_card(_54)

	var _55: Control = _54.get_node("Frame/Container/Content/Customise")
	var _56: ScrollContainer = _55.get_node("Scroll") as ScrollContainer
	var _57: Control = _56.get_node("List")

	report("page", _55)
	report("scroll", _56)
	report("list", _57)

	check(_55.visible and _56.visible, "the page shows its rows")
	check( not _54._o3e185900.visible and not _54.page_right_button.visible, "the stepper is away on Customise")
	check(_54.edit_button.visible and _54.edit_button.text == "BACK", "Edit reads Back on Customise")
	check(_54.edit_button.get_minimum_size().x <= _54.edit_button.size.x + _o67831618, "Back fits its button")
	check(_57.get_combined_minimum_size().x <= _56.size.x + _o67831618, "the groups fit the pane across (%.1f of %.1f)"
		%[_57.get_combined_minimum_size().x, _56.size.x])
	check(_57.size.y >= _56.size.y - _o67831618, "the groups fill the pane down, or scroll (%.1f of %.1f)" % [_57.size.y, _56.size.y])
	check_no_overlap(_57)
	check_no_overlap(_54.get_node("Frame/Container/Header/Elements"))

	for _58 in _57.get_children():
		var _59: Label = _58.get_node("Header/Label") as Label
		var _60: Control = _58.get_node("Body/List")

		check_no_overlap(_58)
		check_label_fits(_59)
		check_contents_fit(_60, _58.get_node("Body"))
		check_no_overlap(_60)

		for _61 in _60.get_children():
			check_customise_row(_61)




func check_customise_row(_62: Control) -> void :
	check_no_overlap(_62)

	for _63 in _62.get_children():
		var _64: Control = _63 as Control


		if _64 == null or not _64.visible:
			continue

		check(inside(_64.get_global_rect(), _62.get_global_rect()), "%s/%s stays inside its row" % [_62.name, _64.name])


		if _64 is Label or _64 is Button:
			var _65: Vector2 = _64.get_minimum_size()

			check(_65.x <= _64.size.x + _o67831618 and _65.y <= _64.size.y + _o67831618, 
				"%s/%s fits (%s in %s)" % [_62.name, _64.name, _65, _64.size])



func _o1f5a09c0(_66: Node) -> void :
	var _67: Node = _66.get_node("Frame/Container/Content/Customise")

	_67.frame_requested.emit()
	await _o69b6baff(_66._o5dc4e4aa, "frame picker")

	_67.banner_requested.emit()
	await _o69b6baff(_66._o05c8a833, "banner picker")

	_67.icons_requested.emit()
	await _o5f3e39e5(_66.badge_picker, "name icon picker")

	_67.featured_requested.emit()
	await _o5f3e39e5(_66.badge_picker, "featured picker")

	_67.board_requested.emit()
	await _o9de1fed8(_66.board_picker)

	_67.colour_requested.emit("primary")
	await _o2ad86066(_66.colour_picker)






func _o55a59fe1(_68: Control, _69: String) -> void :
	var _70: Control = _68.get_node("Frame")
	var _71: Control = _68.body

	print("  -- " + _69)
	report("frame", _70)
	report("body", _71)

	check(_68.visible, "%s opens" % _69)
	check(inside(_70.get_global_rect(), Rect2(Vector2.ZERO, _oac6a8570)), "%s sits on screen (%s)" % [_69, _70.get_global_rect()])
	check(_71.get_combined_minimum_size().y <= _71.size.y + _o67831618 and _71.get_combined_minimum_size().x <= _71.size.x + _o67831618, 
		"%s holds its rows without overflow (%s in %s)" % [_69, _71.get_combined_minimum_size(), _71.size])
	check_contents_fit(_71, _68.get_node("Frame/Container/Content"))
	check_no_overlap(_71)
	check_no_overlap(_68.get_node("Frame/Container/Header/Elements"))



func _o69b6baff(_72: Control, _73: String) -> void :
	await settle()

	_o55a59fe1(_72, _73)

	var _74: Control = _72.list
	var _75: Control = _72.get_node("Frame/Container/Content/Body/Columns/Preview")
	var _76: Control = _75.get_node("Detail")
	var _77: Control = _72.mini_card

	check_no_overlap(_72.get_node("Frame/Container/Content/Body/Columns"))
	check_no_overlap(_74)
	check_no_overlap(_75)
	check_contents_fit(_77, _75)
	check_contents_fit(_76.get_node("Lines"), _76)
	check(absf(_76.get_global_rect().end.y - _75.get_global_rect().end.y) <= _o67831618, "the detail plate fills the column")
	_o9cb3374b(_77)

	for _78 in _74.get_children():
		var _79: Control = _78.get_node("Container")

		check(inside(_78.get_global_rect(), _72.get_node("Frame/Container/Content/Body/Columns/Scroll").get_global_rect())
			or _74.size.y > _72.get_node("Frame/Container/Content/Body/Columns/Scroll").size.y, "%s sits in the column" % _78.key)
		check(_79.get_combined_minimum_size().y <= _79.size.y + _o67831618, "%s's row holds its thumbnail and lines" % _78.key)
		check_no_overlap(_79)

		for _80 in [_78._o5cfe2838 if _78._o5cfe2838.visible else _78._o8577f53f, _78.name_label, _78.status_label]:
			check(inside((_80 as Control).get_global_rect(), _78.get_global_rect()), "%s's %s stays inside its row" % [_78.key, _80.name])


	for _81 in _74.get_children():
		if _81.lock_icon.visible:
			_72._o4a538ec2(_81.key)

			await settle()

			check_contents_fit(_76.get_node("Lines"), _76)
			check_label_fits(_72.detail_status)

			break

	_72.close()


func _o9cb3374b(_82: Control) -> void :
	var _83: Control = _82.container

	check(inside(_83.get_global_rect(), _82.get_global_rect()), "the miniature's content sits inside its frame")
	check(_83.get_combined_minimum_size().y <= _83.size.y + _o67831618, 
		"the miniature holds its strip, banner and board (%.1f in %.1f)" % [_83.get_combined_minimum_size().y, _83.size.y])
	check_no_overlap(_83)
	check_label_fits(_82.name_label)




func _o5f3e39e5(_84: Control, _85: String) -> void :
	await settle()

	_o55a59fe1(_84, _85)

	var _86: Control = _84.get_node("Frame/Container/Content/Body/Readout")
	var _87: Control = _84.get_node("Frame/Container/Content/Body/Badges")
	var _88: Control = _84.get_node("Frame/Container/Content/Body/Order")
	var _89: Control = _84.get_node("Frame/Container/Content/Body/Preview")

	check_contents_fit(_86.get_node("Row"), _86)
	check_no_overlap(_86.get_node("Row"))
	check_label_fits(_84.readout_title)
	check_label_fits(_84._o64db50d4)
	check_contents_fit(_88.get_node("Row"), _88)
	check_no_overlap(_88.get_node("Row"))
	check_no_overlap(_84._o44aa75a4)
	check_label_fits(_84.order_caption)
	check(_84._o44aa75a4.get_child_count() > 0, "the row has its slots (%d)" % _84._o44aa75a4.get_child_count())


	if _84._o0453a402.visible:
		check_label_fits(_84._o0453a402)

	for _90 in _84._o44aa75a4.get_children():
		check(inside((_90 as Control).get_global_rect(), _88.get_global_rect()), "a row slot sits on the row's plate")


	if _89.visible:
		check_contents_fit(_89.get_node("Row"), _89)
		check_no_overlap(_89.get_node("Row"))

	check(_87.size.y >= _87.get_combined_minimum_size().y - _o67831618, "the grid's plate takes what is left")

	for _91 in _84.grid.get_children():
		var _92: Rect2 = (_91 as Control).get_global_rect()

		check(inside(_92, _87.get_global_rect()) or _84._o5858e937.get_v_scroll_bar().visible, "%s sits on the grid's plate" % _91.family)


	if _84.notes_label.visible:
		check_label_fits(_84.notes_label)

	_84.close()



func _o9de1fed8(_93: Control) -> void :
	await settle()

	_o55a59fe1(_93, "board picker")
	check_label_fits(_93.readout.label)
	check_label_fits(_93.help.label)

	for _94 in _93.list.get_children():
		check_no_overlap(_94.get_node("Row"))
		check_contents_fit(_94.get_node("Row"), _94)

	_93.close()



func _o2ad86066(_95: Control) -> void :
	await settle()

	_o55a59fe1(_95, "colour picker")
	_o9cb3374b(_95.get_node("Frame/Container/Content/Body/Preview/Mini Card"))


	if _95._o02407d6b.visible:
		check_label_fits(_95._o02407d6b.label)

	_95.close()





func get_longest_tier(_96: Dictionary) -> int:
	var _97: Array = _96.get("tiers", [])
	var _98: int = _97.size() - 1


	if str(_96.get("slot", "chosen")) == "chosen":
		return _98

	for _99 in _97.size():
		var _100: int = TranslationServer.translate(str(_97[_99].get("name", ""))).length()


		if _100 > TranslationServer.translate(str(_97[_98].get("name", ""))).length():
			_98 = _99

	return _98



func _o8c8c947b(_101: Node) -> void :
	var _102: Node = root.get_node("Modules")
	var _103: Node = root.get_node("Utils")
	var _104: Node = root.get_node("StateHub")
	var _105: Dictionary = _103.pet_definitions

	_103.pet_definitions = _oe3d3cf0a.duplicate(true)

	for _106 in _obfa5ed21:
		_103.item_definitions[_106] = _obfa5ed21[_106]

	var _107: Node = _o6da210b1()

	_101.restore_own_view()
	_101._oce8466ad(_107)



	_101._oc92617fd = true
	_101._oa735fdcd = _107.get_node("Frame")
	_101._o1a5b85ac()

	await settle()

	_oce94e30c(_101, _107)

	var _108: Array[Dictionary] = [
		{"label": "an empty den", "den": {}, "cap": 1}, 
		{"label": "pets resting, none out", "den": get_pet_den(0, 2), "cap": 2}, 
		{"label": "five out, the longest names and perks", "den": get_pet_den(5, 8), "cap": 5}, 
		{"label": "a hungry pet with locked slots, tier 1", "den": get_hungry_den(), "cap": 2}, 
		{"label": "a default pet out beside the lead", "den": get_default_den(), "cap": 2, "select": DEFAULT_PET}
	]

	for _109 in ["en", "de", "largest"]:
		_102._o702d64c5("de" if _109 == "de" else "en")
		_103.apply_font_size(_o264d47e2 if _109 == "largest" else _o51c595a9)

		for _110 in _108:
			_104.pets = _110.den.duplicate(true)
			_104._o1b5342b0 = _110.cap

			_101._o6724214b(str(_110.get("select", "")))
			_101.pets_page.refresh()
			_101._o1a5b85ac()

			await settle()

			print("")
			print("== Pets, %s (%s)" % [_110.label, _109])
			_o6ccbb431(_101)

			await capture("pets_%s_%s" % [str(_110.label).get_slice(",", 0).replace(" ", "_"), _109])


		_104.pets = get_pet_den(5, 8)
		_104._o1b5342b0 = 5

		_101._o6724214b("")
		_101.pets_page.refresh()

		_101._o1a5b85ac()

		await settle()
		await _od677f2aa(_101, _109)
		await _o03829b7d(_101, _109)
		await _o7634595d(_101, _109)

		for _111 in _o817b87a6:
			await _o7564dca0(_101, _109, _111)

		await _of861ce7e(_101, _109)

	_102._o702d64c5("en")
	_103.apply_font_size(_o51c595a9)

	_101._oc92617fd = false
	_101._o1a5b85ac()

	_104.pets = {}
	_104._o1b5342b0 = 1
	_103.pet_definitions = _105
	_101.restore_own_view()



func _o6ccbb431(_112: Node) -> void :
	check_fits_card(_112)

	var _113: Control = _112.pets_page
	var _114: Control = _113.get_node("Body")
	var _115: Control = _114.get_node("Summons")
	var _116: Control = _114.get_node("Pane")
	var _117: Control = _115.get_node("Tiles")

	report("pets body", _114)
	report("rail", _115)
	report("pane", _116)

	check(absf(_112.get_node("Frame").size.x - _o29dd7014.x) <= _o67831618, "the card keeps its width (%s)" % _112.get_node("Frame").size.x)

	check(inside(_114.get_global_rect(), _113.get_global_rect()), "the body sits inside the page's art")
	check(absf(_115.get_global_rect().end.y - _114.get_global_rect().end.y) <= _o67831618, "the rail fills the page down")
	check(absf(_116.get_global_rect().end.y - _114.get_global_rect().end.y) <= _o67831618, "and so does the pane")
	check_no_overlap(_114)
	check_no_overlap(_117)
	check_no_overlap(_112.get_node("Frame/Container/Header/Elements"))

	for _118 in _117.get_children():

		if not (_118 as Control).visible:
			continue

		check(inside(_118.get_global_rect(), _115.get_global_rect()), "%s sits inside the rail" % _118.name)
		check_contents_fit(_118.get_node("Container"), _118)
		check_label_fits(_118.name_label)
		check_label_fits(_118.detail_label)

	_o2bccc778(_116)


	if _113._o21087048.visible:
		check_contents_fit(_113._o21087048.get_node("Content"), _113._o21087048)

		for _119 in [_113._o57a5e03a, _113._o5a1292df, _113._o7daa3bbe]:

			if _119.visible:
				check_label_fits(_119)

		return

	var _120: Control = _113.identity
	var _121: Control = _120.get_node("Row/Lines")

	check_contents_fit(_120.get_node("Row"), _120)
	check_no_overlap(_120.get_node("Row"))
	check_no_overlap(_121)

	for _122 in _121.get_children():

		if (_122 as Control).visible:
			check_no_overlap(_122)
			check(inside(_122.get_global_rect(), _121.get_global_rect()), "%s sits inside the lines" % _122.name)

	var _123: Control = _121.get_node("Name Plate/Row")

	check_no_overlap(_123)


	if _113.rename_button.visible:
		check(inside(_113.rename_button.get_global_rect(), _123.get_global_rect()), "the rename pencil sits on the name plate")

	for _124 in [
		_113.name_label, _113._o6cedb931, _113.level_label, _113.experience_label, _113._o25fadf9e, 
		_113._oc0db9ec0
	]:

		if _124.is_visible_in_tree():
			check_label_fits(_124)


	if _113._o62d223b5.visible:
		var _125: Control = _113._o62d223b5.get_node("Content")

		check_contents_fit(_125, _113._o62d223b5)
		check_no_overlap(_125)

		for _126 in _125.get_children():
			check_label_fits(_126)

		_o1736fa3e(_113)

		return

	var _127: Control = _113._o84010ab5.get_node("Content/Scroll/Rows")

	check_contents_fit(_113._o84010ab5.get_node("Content"), _113._o84010ab5)
	check_no_overlap(_127)
	check(_127.size.y >= _127.get_combined_minimum_size().y - _o67831618, "the perk rows hold their height")
	check_label_fits(_113.perks_readout)
	check(absf(_127.get_children()[4].get_global_rect().end.y - _127.get_global_rect().end.y) <= _127.size.y / 10.0, 
		"the perk rows spread down the block")

	for _128 in _127.get_children():
		check(inside(_128.get_global_rect(), _127.get_global_rect()), "%s sits inside the perk list" % _128.name)
		check_no_overlap(_128)
		check_contents_fit(_128.get_node("Plate/Row"), _128.get_node("Plate"))
		check_no_overlap(_128.get_node("Plate/Row"))
		check_label_fits(_128.name_label)


		for _129 in [_128._ocd95bb9a, _128._oe4c71be5]:
			if _129.visible:
				check_label_fits(_129)

	_o1736fa3e(_113)



func _o17748ae6(_130: Node) -> void :
	var _131: Control = _130.get_node("Frame/Container/Header/Elements")

	print("")
	print("== Equipment, the pet buttons moved to Pets")
	check( not _130._o5d07ff91.visible and not _130._o27631c1e.visible and not _130._o0ab7b966.visible, 
		"the Equipment page has no pet buttons")

	_130.select_page(Enums.ProfilePage.Pets)

	await settle()

	check(_130._o5d07ff91.visible and _130._o27631c1e.visible, "your own Pets page has the den and Rest all")
	check(_130._o0ab7b966.visible, "and the formation picker")
	check(_130._o34758ae6.visible, "beside the count of pets out")
	check_no_overlap(_131)

	_130.select_page(Enums.ProfilePage.Equipment)

	await settle()




func _o1736fa3e(_132: Control) -> void :

	if not _132.actions.visible:
		return

	check_no_overlap(_132.actions)

	for _133 in _132.actions.get_children():

		if _133.visible:
			check(_133.get_combined_minimum_size().x <= _133.size.x + _o67831618, "%s holds its caption" % _133.name)
			check(_133.get_combined_minimum_size().y <= _133.size.y + _o67831618, "%s holds its height" % _133.name)




func _o2bccc778(_134: Control) -> void :
	var _135: Array[Control] = []

	for _136 in _134.get_children():

		if (_136 as Control).visible:
			_135.append(_136)

	check( not _135.is_empty(), "the pane shows something")


	if _135.is_empty():
		return

	check(absf(_135[0].get_global_rect().position.y - _134.get_global_rect().position.y) <= _o67831618, "the pane starts at its top")
	check(absf(_135[_135.size() - 1].get_global_rect().end.y - _134.get_global_rect().end.y) <= _o67831618, 
		"and its last block reaches its bottom (%s)" % _135[_135.size() - 1].name)





func _od677f2aa(_137: Node, _138: String) -> void :
	var _139: Node = _137.pets_page

	_139.open_den()

	await settle()

	print("")
	print("== Pets, the den (%s)" % _138)
	_o55a59fe1(_139.den_popup, "den")

	for _140 in _139.den_popup.list.get_children():
		check_contents_fit(_140.get_node("Container"), _140)
		check_no_overlap(_140.get_node("Container"))
		check_label_fits(_140.name_label)
		check_label_fits(_140.detail_label)
		check_label_fits(_140.status_label)

		_o44aa3897(_140)

	await capture("pets_den_%s" % _138)

	_139.den_popup.close()
	_139._ocfbad5e7()

	await settle()

	print("")
	print("== Pets, feeding (%s)" % _138)
	_o55a59fe1(_139.feed_popup, "feeding")

	for _141 in _139.feed_popup.list.get_children():
		check_contents_fit(_141.get_node("Container"), _141)
		check_no_overlap(_141.get_node("Container"))
		check_label_fits(_141.name_label)
		check_label_fits(_141._ocd95bb9a)

	await capture("pets_feed_%s" % _138)

	_139.feed_popup.close()
	_139._o5f108791()

	await settle()

	print("")
	print("== Pets, renaming (%s)" % _138)
	_o55a59fe1(_139.rename_popup, "renaming")

	await capture("pets_rename_%s" % _138)

	_139.rename_popup.close()
	_139.membership_popup.open()

	await settle()

	print("")
	print("== Pets, a locked tile's membership (%s)" % _138)
	_o55a59fe1(_139.membership_popup, "membership")

	await capture("pets_membership_%s" % _138)

	_139.membership_popup.close()




func _o44aa3897(_142: Node) -> void :
	for _143 in [_142._o588ff071, _142._o25f72630, _142.keeper_button]:

		if _143.visible:
			check(_143.get_combined_minimum_size().x <= _143.size.x + _o67831618, "%s holds its caption" % _143.name)







func _o7634595d(_144: Node, _145: String) -> void :
	var _146: Node = root.get_node("StateHub")
	var _147: Node = _144.pets_page

	_146.pets = get_default_den()
	_146._o1b5342b0 = 2

	_144._o6724214b("")
	_147._oc33320fb()

	await settle()

	print("")
	print("== Pets, the Pet Keeper's view (%s)" % _145)
	_o55a59fe1(_147.den_popup, "keeper")
	check(_147.den_popup._o95d2cc79.get_child_count() == 3, "the bag lists its three pet items")

	for _148 in _147.den_popup.list.get_children() + _147.den_popup._o95d2cc79.get_children():
		check_contents_fit(_148.get_node("Container"), _148)
		check_no_overlap(_148.get_node("Container"))
		check_label_fits(_148.name_label)
		check_label_fits(_148.detail_label)


		if _148.status_label.visible:
			check_label_fits(_148.status_label)

		_o44aa3897(_148)

	check_label_fits(_147.den_popup._o0faed388.get_node("Caption"))

	await capture("pets_keeper_den_%s" % _145)

	_147.den_popup.close()

	await settle()

	print("")
	print("== Pets, the keeper's pane on a registered pet (%s)" % _145)
	check(_147.keeper_button.visible, "Adopt joins the actions")
	_o6ccbb431(_144)

	await capture("pets_keeper_registered_%s" % _145)

	_147.handle_adopt_requested(_147.selected_key)

	await _o9ba1413f(_144, "the Adopt question")
	await capture("pets_keeper_adopt_%s" % _145)

	_144.notification_popup.handle_declined()
	_147.select_pet(DEFAULT_PET)

	await settle()

	print("")
	print("== Pets, the keeper's pane on a default pet (%s)" % _145)
	check(_147.keeper_button.visible, "Register joins the actions")
	_o6ccbb431(_144)

	await capture("pets_keeper_default_%s" % _145)

	_147.handle_register_requested(DEFAULT_PET)

	await _o9ba1413f(_144, "the Register question")
	await capture("pets_keeper_register_%s" % _145)

	_144.notification_popup.handle_declined()
	_147.select_pet(str(_147._o4f66a68c(root.get_node("StateHub").pets)[0].key))

	await settle()

	var _149: String = str(_146.pets[_147.selected_key].perks[1])

	_144.ask_confirmation(_147._o2a7b7b3a("perk_taskmaster_silver", 1, LONGEST_PET_NAME, _149), Callable(), "PETS_APPLY", "CANCEL")

	await _o9ba1413f(_144, "the apply question over a held perk")
	await capture("pets_apply_%s" % _145)

	_144.notification_popup.handle_declined()
	_147.leave_keeper_mode()

	await settle()





func _o9ba1413f(_150: Node, _151: String) -> void :
	var _152: Control = _150.notification_popup

	await settle()

	var _153: Control = _152.get_node("Frame")
	var _154: RichTextLabel = _152.message_label

	print("  -- " + _151)
	report("frame", _153)

	check(_152.visible, "%s opens" % _151)
	check(inside(_153.get_global_rect(), Rect2(Vector2.ZERO, _oac6a8570)), "%s sits on screen (%s)" % [_151, _153.get_global_rect()])
	check(inside(_154.get_global_rect(), _153.get_global_rect()), "%s keeps its words in its frame" % _151)
	check(_154.get_content_height() <= _154.size.y + _o67831618, "%s holds its words (%s in %s)" % [_151, _154.get_content_height(), _154.size.y])







func _o03829b7d(_155: Node, _156: String) -> void :
	var _157: Node = root.get_node("StateHub")
	var _158: Node = _155.pets_page
	var _159: Control = _158.formation_popup

	_157._o76d6ef83 = "orbit"
	_157._od650a7c6.assign(["orbit", "conga"])

	_158._o3bb83833()

	await settle()

	print("")
	print("== Pets, the formation picker (%s)" % _156)
	_o55a59fe1(_159, "formation picker")
	check(_155.popups.has(_159), "the card dims behind the formation picker")
	check(_159.list.get_child_count() == root.get_node("Utils")._ob74447c1().size(), "every formation is listed")

	var _160: Control = _159.get_node("Frame/Container/Content/Body/Columns")
	var _161: Control = _160.get_node("Preview")

	check_no_overlap(_160)
	check_no_overlap(_161)

	for _162 in _159.list.get_children():
		check_contents_fit(_162.get_node("Container"), _162)
		check_no_overlap(_162.get_node("Container"))
		check_label_fits(_162.name_label)
		check_label_fits(_162.status_label)
		check(_162.name_label.label_settings.font_size >= 16 and _162.status_label.label_settings.font_size >= 16, "%s text is 16 px or more" % _162.key)

	for _163 in ["orbit", "conga", "v_flight", "heart"]:
		_159._o4ad0108a(_163)

		await settle()

		check(inside(_159.preview.get_global_rect(), _161.get_global_rect()), "the preview sits in its column (%s)" % _163)
		check(_159.preview.size.y >= 120.0 - _o67831618, "the preview bed keeps its height (%s)" % _163)
		check(_159.preview.zoom >= 1.0, "and draws at a whole zoom (%s)" % _163)
		check_contents_fit(_159.detail_name.get_parent(), _159.detail_name.get_parent().get_parent())

		for _164 in [_159.detail_name, _159._od59b217b, _159.detail_status]:
			check_label_fits(_164)

	await _o93ea1c3a(_159, _161, _156)
	await capture("pets_formation_%s" % _156)


	if _156 == "en":
		for _165 in ["orbit", "v_flight", "conga", "honor_guard", "frolic", "pinwheel", "heart", "snowflake"]:
			_159._o4ad0108a(_165)


			for _166 in 150:
				_159.preview.step(1.0 / 60.0)

			_159.preview.queue_redraw()

			await capture("pets_formation_pattern_%s" % _165)

	_159.close()

	_157._o76d6ef83 = "trail"
	_157._od650a7c6.clear()









func _o93ea1c3a(_167: Control, _168: Control, _169: String) -> void :
	var _170: Control = _168.get_node("Arrange")
	var _171: Control = _170.get_node("Lines/Row")

	check(_167.get_node("Frame").size.is_equal_approx(_o5490519c), "the formation picker is 520 x 396 (%s)" % _167.get_node("Frame").size)
	check(inside(_170.get_global_rect(), _168.get_global_rect()), "the arrange plate sits in its column")
	check(_167.arrange_slots.get_child_count() == 5, "the strip holds the five pets out")
	check(_167.preview.size.y >= _o8c26da8c - _o67831618, "the bed is tall enough for 2x (%s)" % _167.preview.size.y)
	check_contents_fit(_170.get_node("Lines"), _170)
	check_no_overlap(_171)
	check_no_overlap(_167._o41673e67)
	check_label_fits(_167._o1da32940)
	check(_167._o1da32940.label_settings.font_size >= 16 and _167._o838c9fd4.label_settings.font_size >= 16, "the plate text is 16 px or more")

	for _172 in _167.arrange_slots.get_children():
		check(inside(_172.get_global_rect(), _171.get_global_rect()), "slot %s sits in the strip" % _172.number_label.text)
		check(inside(_172.number_label.get_global_rect(), _172.get_global_rect()), "and its number in the slot")
		check(_172.number_label.get_theme_font_size("font_size") >= 16, "at 16 px or more")


	for _173 in ["help", "picked", "random"]:
		_167.random = _173 == "random"
		_167.picked = _167._o0b7e2532[0].key if _173 == "picked" else ""
		_167._o5613c172()

		await settle()

		check_label_fits(_167._o838c9fd4)
		check_contents_fit(_170.get_node("Lines"), _170)


		if _173 != "help":
			await capture("pets_formation_arrange_%s_%s" % [_173, _169])

	_167.random = false
	_167.picked = ""
	_167._o5613c172()





func _of861ce7e(_174: Node, _175: String) -> void :
	var _176: Array = []

	for _177 in 3:
		var _178: Dictionary = get_pet_den(5, 5).values()[_177]

		_176.append({"key": _178.key, "name": _178.name, "level": _178.level, "perks": _178.perks})

	_174._o8c2aadb2 = Enums.ProfilePage.Pets
	_174._occac88a3({"display_name": "Ravenshollowmere", "pets": _176})

	await settle()

	print("")
	print("== Pets, someone else's card, three out (%s)" % _175)
	_o6ccbb431(_174)

	await capture("pets_other_%s" % _175)

	_174._occac88a3({"display_name": "Ravenshollowmere", "pets": []})

	await settle()

	print("")
	print("== Pets, someone else's card, none out (%s)" % _175)
	_o6ccbb431(_174)

	_174.restore_own_view()








func _o7564dca0(_179: Node, _180: String, _181: int) -> void :
	var _182: Control = _179.get_parent()
	var _183: Node = load("res://scenes/gui/elements/pet_pack.tscn").instantiate()
	var _184: Node = root.get_node("StateHub")
	var _185: Node = _179.inventory

	_184.pets = get_pet_den(5, 8)
	_184._o1b5342b0 = 5

	_179._o6724214b("")
	_179._o1a5b85ac()

	_182.add_child(_183)
	_183._oce8466ad(_185)
	_183.pet_key = _179.pets_page.selected_key
	_183.load(_181)
	_183._obb391281(get_slots(_o89d1fa81.slice(0, mini(_o89d1fa81.size(), _181))))
	_183.display()

	await settle()
	await settle()

	var _186: Control = _183.get_node("Frame")
	var _187: Control = _185.get_node("Frame")

	var _188: Control = _179.get_node("Frame")

	print("")
	print("== Pets, a %d-slot pack docked above the inventory (%s)" % [_181, _180])
	report("card", _188)
	report("pack", _186)
	report("inventory", _187)

	check(_183.visible, "the pack opens")
	check(inside(_186.get_global_rect(), Rect2(Vector2.ZERO, _oac6a8570)), "the pack sits on screen (%s)" % _186.get_global_rect())
	check(absf(_186.size.x - _187.size.x) <= _o67831618, "at the inventory's width")
	check(absf(_186.global_position.x - _187.global_position.x) <= _o67831618, "level with its left edge")
	check( not _o79246c0e(_186.get_global_rect(), _187.get_global_rect()), "clear of the inventory")
	check( not _o79246c0e(_186.get_global_rect(), _188.get_global_rect()), "clear of the card")
	check( not _o79246c0e(_188.get_global_rect(), _187.get_global_rect()), "and the card clear of the inventory")
	check_contents_fit(_186.get_node("Container"), _186)
	check_no_overlap(_186.get_node("Container"))
	check_no_overlap(_186.get_node("Container/Header/Elements"))
	check_no_overlap(_186.get_node("Container/Footer"))
	check(_183.grid.get_child_count() == _181, "a slot for each of the pack's %d" % _181)
	check(inside(_183._o9640c28a.get_global_rect(), _186.get_global_rect()), "the scroll sits inside the frame")

	var _189: Rect2 = _183.grid.get_global_rect()
	var _190: Rect2 = _183._o9640c28a.get_global_rect()

	check(_189.position.x >= _190.position.x - _o67831618 and _189.end.x <= _190.end.x + _o67831618, 
		"every column inside the scroll (%s in %s)" % [_189, _190])
	check(_183._o9640c28a.size.y <= _183.grid.size.y + _o67831618, "the scroll no taller than its rows")
	check(_186.get_node("Container").size.x <= _183.grid.size.x + _o67831618, "the scroll adds no width to the six columns")

	await capture("pets_pack_%d_%s" % [_181, _180])

	_183.queue_free()

	await settle()




func _o6da210b1() -> Node:
	var _191: Node = load("res://scenes/gui/elements/inventory.tscn").instantiate()
	var _192: Array = [["pet_food_kibble", 23], ["pet_food_stew", 6], ["pet_food_feast", 1], ["ratpet", 1]]

	_192.append_array(_o52fbc06f)
	_192.append_array(_of3b416ae)

	root.get_child(root.get_child_count() - 1).add_child(_191)

	_191._obb391281(get_slots(_192))
	_191.show()

	return _191




func get_slots(_193: Array) -> Array:
	var _194: Array = []

	for _195 in _193.size():

		var _196: int = 100 if bool(root.get_node("Utils")._o18db31c8(_193[_195][0]).get("degradable", false)) else -1

		_194.append({
			"index": _195, "key": _193[_195][0], "count": _193[_195][1], "tab": 0, "locked": false, "durability": _196, 
			"enchantments": {}, "trophy": {}, "charges": 0, "pet_stamp": _193[_195][2] if _193[_195].size() > 2 else {}
		})

	return _194






func _oce94e30c(_197: Node, _198: Node) -> void :
	var _199: Control = _198.get_node("Frame")
	var _200: Control = _197.get_node("Frame")

	_198.position.y += _200.get_global_rect().end.y - _199.get_global_rect().end.y






func get_pet_den(_201: int, _202: int) -> Dictionary:
	var _203: Dictionary = {}
	var _204: Array = ["perk_saddlebag_gold", "perk_long_feast_gold", "perk_gatherer_tutor_gold", "perk_lucky_paw_silver", "perk_kindred_spirit_gold"]
	var _205: int = int(Time.get_unix_time_from_system() * 1000.0) + _o3c040f07

	for _206 in _202:
		var _207: String = _o4773dc0a[_206 % _o4773dc0a.size()]

		_203[_207] = {
			"key": _207, "name": LONGEST_PET_NAME if _206 == 0 else ("Pip" if _206 == 1 else ""), 
			"level": 20 if _206 == 0 else 9, "experience": 541500 if _206 == 0 else 110200, 
			"level_start": 541500 if _206 == 0 else 96000, "level_next": 0 if _206 == 0 else 121500, 
			"satiety": 84000, "satiety_max": 100000, "well_fed_until": _205 if _206 == 0 else 0, 
			"summon_index": _206 if _206 < _201 else -1, "formation_spot": (_206 + 1) % _201 if _206 < _201 else -1, 
			"perks_active": true, "slots_open": 5 if _206 == 0 else 2, 
			"perks": _204 if _206 == 0 else ["perk_taskmaster_silver", "perk_light_load_silver", "", "", ""], 
			"pack_size": 24 if _206 == 0 else 0, "pack_used": 10 if _206 == 0 else 0
		}

	return _203



func get_default_den() -> Dictionary:
	var _208: Dictionary = get_pet_den(1, 3)

	_208.values()[0].built_in = 1
	_208[DEFAULT_PET] = {
		"key": DEFAULT_PET, "name": "", "level": 0, "experience": 0, "level_start": 0, "level_next": 0, "satiety": 0, 
		"satiety_max": 0, "well_fed_until": 0, "summon_index": 1, "perks_active": false, "slots_open": 0, 
		"perks": ["", "", "", "", ""], "pack_size": 0, "pack_used": 0, "registered": false, "built_in": 0
	}

	return _208


func get_hungry_den() -> Dictionary:
	var _209: Dictionary = get_pet_den(1, 1)
	var _210: Dictionary = _209.values()[0]

	_210.name = LONGEST_PET_NAME
	_210.level = 9
	_210.level_start = 96000
	_210.level_next = 121500
	_210.experience = 110200
	_210.satiety = 0
	_210.well_fed_until = 0
	_210.perks_active = false
	_210.slots_open = 2
	_210.perks = ["perk_taskmaster_silver", "perk_light_load_silver", "", "", ""]
	_210.pack_size = 0
	_210.pack_used = 0

	return _209




func capture(_211: String) -> void :

	if capture_dir.is_empty():
		return


	for _212 in 3:
		await process_frame



	RenderingServer.force_draw()

	var _213: Image = root.get_texture().get_image()


	if _213 == null or _213.is_empty():
		return

	_213.save_png(capture_dir.path_join(_211 + ".png"))


func settle() -> void :
	await process_frame
	await process_frame


func _o7f806bad(_214: Node) -> void :
	var _215: Control = _214.get_node("Frame")
	var _216: Control = _214.get_node("Frame/Container/Header")
	var _217: Control = _214.get_node("Frame/Container/Content")

	print("== Card")
	report("frame", _215)
	report("header", _216)
	report("content", _217)

	check(_215.size.is_equal_approx(_o29dd7014), "the card is %s (%s)" % [_o29dd7014, _215.size])
	check(absf(_215.global_position.x - (_oac6a8570.x - _o29dd7014.x) / 2.0) <= _o67831618, "the card is centred across")
	check(absf(_215.global_position.y - (_oac6a8570.y - _o29dd7014.y) / 2.0) <= _o67831618, "the card is centred down")
	check(absf(_216.size.y - _o67ea3af3) <= _o67831618, "the header is %d px (%.1f)" % [_o67ea3af3, _216.size.y])
	check(absf(_217.size.y - (_o29dd7014.y - 12.0 - _o67ea3af3 - 1.0)) <= _o67831618, 
		"the body takes the rest of the card (%.1f)" % _217.size.y)
	check_no_overlap(_214.get_node("Frame/Container/Header/Elements"))





func _o55c16e68(_218: Node) -> void :
	var _219: Node = root.get_node("Modules")
	var _220: Node = root.get_node("Utils")

	_218.restore_own_view()

	for _221 in ["en", "de", "largest"]:
		_219._o702d64c5("de" if _221 == "de" else "en")
		_220.apply_font_size(_o264d47e2 if _221 == "largest" else _o51c595a9)

		for _222 in Enums.ProfilePage.values():
			_218.select_page(_222)

			await settle()

			print("")
			print("== Fit sweep, %s (%s)" % [Enums.ProfilePage.keys()[_222], _221])
			check_fits_card(_218)

	_219._o702d64c5("en")
	_220.apply_font_size(_o51c595a9)






func check_fits_card(_223: Node) -> void :
	var _224: Vector2 = _o29dd7014 - Vector2(_o98c85a6d, _o98c85a6d)
	var _225: Vector2 = _223.get_node("Frame/Container/Header").get_combined_minimum_size()
	var _226: Control = _223.get_node("Frame/Container/Content")
	var _227: Vector2 = _223.get_node("Frame/Container").get_combined_minimum_size()

	check(_225.x <= _224.x + _o67831618, "the header fits the card (%s in %s)" % [_225.x, _224.x])
	check(_227.x <= _224.x + _o67831618 and _227.y <= _224.y + _o67831618, "the card holds its contents (%s in %s)" % [_227, _224])

	for _228 in _226.get_children():

		if not (_228 is Control and _228.visible):
			continue

		var _229: Vector2 = _228.get_combined_minimum_size()

		check(_229.x <= _226.size.x + _o67831618 and _229.y <= _226.size.y + _o67831618, 
			"%s fits the card (%s in %s)" % [_228.name, _229, _226.size])



func _o0413aad4(_230: Node) -> void :
	check_fits_card(_230)

	var _231: Control = _230.get_node("Frame/Container/Content/Overview")
	var _232: Control = _231.get_node("Banner")
	var _233: Control = _232.get_node("Row")
	var _234: Control = _233.get_node("Avatar")
	var _235: Control = _233.get_node("Identity")
	var _236: Control = _231.get_node("Featured")
	var _237: Control = _236.get_node("Row/Readout")
	var _238: Control = _231.get_node("Recent")
	var _239: Control = _231.get_node("Board")

	report("banner", _232)
	report("avatar", _234)
	report("identity", _235)
	report("featured", _236)
	report("readout", _237)
	report("board", _239)

	check(absf(_232.size.y - _o4961adc6) <= _o67831618, "the banner is %d px (%.1f)" % [_o4961adc6, _232.size.y])
	check(_234.size.is_equal_approx(_o336aaa17), "the avatar is %s (%s)" % [_o336aaa17, _234.size])
	check(inside(_234.get_global_rect(), _232.get_global_rect()), "the avatar sits inside the banner")
	check(absf(_235.size.x - _o20b7962b) <= _o67831618, "the identity plate is %d px wide (%.1f)" % [_o20b7962b, _235.size.x])
	check(absf(_235.size.y - _233.size.y) <= _o67831618, "the identity plate fills the row (%.1f of %.1f)" % [_235.size.y, _233.size.y])
	check(absf(_237.size.y - _236.get_node("Row").size.y) <= _o67831618, "the readout plate fills the featured row")
	check(absf(_239.get_global_rect().end.y - _231.get_global_rect().end.y) <= _o67831618, 
		"the board reaches the bottom of the page (%.1f of %.1f)" % [_239.get_global_rect().end.y, _231.get_global_rect().end.y])

	check_contents_fit(_235.get_node("Lines"), _235)
	check_contents_fit(_237.get_node("Lines"), _237)
	_oe64069c8(_238)
	check_no_overlap(_231)
	check_no_overlap(_233)
	check_no_overlap(_235.get_node("Lines"))
	check_no_overlap(_236.get_node("Row"))
	check_no_overlap(_239)
	_o55483fcc(_239)
	_o7263c79c(_234)
	check_no_overlap(_230.get_node("Frame/Container/Header/Elements"))


	if _230.displaying_others:
		check( not _230.edit_button.visible, "someone else's card offers no Edit")
	else:
		check(_230.edit_button.visible and _230.edit_button.text == "EDIT", "your own Overview offers Edit")
		check(_230.edit_button.get_minimum_size().x <= _230.edit_button.size.x + _o67831618, "Edit fits its button")



func _od9ac5e65(_240: Node) -> void :
	check_fits_card(_240)

	var _241: Control = _240.get_node("Frame/Container/Content/Equipment")
	var _242: Control = _241.get_node("Container/Left")
	var _243: Control = _242.get_node("Left Bottom")
	var _244: Control = _241.get_node("Container/Stats")
	var _245: Control = _243.get_node("Total Weight")
	var _246: Control = _243.get_node("Equipments")


	if not _244.visible:
		_244 = _241.get_node("Container/Skills")

	report("page", _241)
	report("left", _242)
	report("left bottom", _243)
	report("stats", _244)
	report("weight", _245)

	check(absf(_242.size.x - _o85382ace) <= _o67831618, "the doll column keeps %d px (%.1f)" % [_o85382ace, _242.size.x])
	check(absf(_243.size.y - _of61a48df) <= _o67831618, "the doll keeps its %d px (%.1f)" % [_of61a48df, _243.size.y])
	check(absf(_244.get_global_rect().end.x - _241.get_global_rect().end.x + 3.0) <= _o67831618, "the stats pane takes the rest")
	check_no_overlap(_241.get_node("Container"))

	for _247 in _246.get_children():
		var _248: Rect2 = (_247 as Control).get_global_rect()

		check(inside(_248, _243.get_global_rect()), "%s sits inside the doll column" % _247.name)
		check( not _o79246c0e(_248, _245.get_global_rect()), "the weight plate is clear of %s" % _247.name)


func _o65f51091(_249: Node) -> void :
	var _250: Control = _249.get_node("Frame/Container/Content/Equipment/Container/Skills")
	var _251: Control = _250.get_node("Scroll/Container")

	report("skills", _250)

	check(_250.visible and not _249.get_node("Frame/Container/Content/Equipment/Container/Stats").visible, 
		"their skills stand in for the stats")
	check(_251.get_child_count() > 0, "the grid is built (%d tiles)" % _251.get_child_count())
	check((_251 as GridContainer).columns == 3, "three skills to a row, no inventory beside their card")
	check_no_overlap(_251)

	for _252 in _251.get_children():
		var _253: Rect2 = (_252 as Control).get_global_rect()
		var _254: Rect2 = _250.get_global_rect()


		if not (_252 as Control).visible:
			continue


		check(_253.position.x >= _254.position.x - _o67831618 and _253.end.x <= _254.end.x + _o67831618, 
			"%s sits inside the pane across" % _252.name)





func _oecc1c555(_255: Node) -> void :
	var _256: Control = _255.get_node("Frame/Container/Content/Overview/Banner/Row/Identity")
	var _257: Control = _256.get_node("Lines/Name Row")
	var _258: Control = _257.get_node("Icons")
	var _259: Control = _255.get_node("Frame/Container/Content/Overview/Featured")
	var _260: int = 0

	for _261 in _258.get_children():

		if (_261 as Control).visible:
			_260 += 1

	report("name row", _257)
	report("icons", _258)
	check(_260 == 5, "five name icons show (%d)" % _260)
	check(inside(_257.get_global_rect(), _256.get_global_rect()), "the name row stays on the identity plate")
	check_contents_fit(_258, _257)
	check_no_overlap(_257)
	check_no_overlap(_258)

	for _262 in _255.overview_page.featured_slots:
		var _263: Rect2 = (_262 as Control).get_global_rect()

		check(_263.size.is_equal_approx(_o7da68c22), "the featured %s slot is %s (%s)" % [_262.family, _o7da68c22, _263.size])
		check(inside(_263, _259.get_global_rect()), "the featured %s slot sits on its plate" % _262.family)









func _of7509bcb(_264: Node, _265: bool) -> void :
	check_fits_card(_264)

	var _266: Control = _264.get_node("Frame/Container/Content/Badges")
	var _267: ScrollContainer = _266.get_node("Scroll") as ScrollContainer
	var _268: Control = _267.get_node("List")
	var _269: Label = _268.get_node("Intro") as Label
	var _270: GridContainer = _268.get_node("Grid") as GridContainer
	var _271: Label = _266.get_node("Empty") as Label
	var _272: Label = _264.get_node("Frame/Container/Header/Elements/Badge Count") as Label
	var _273: Array[Node] = _270.get_children()
	var _274: Array = []

	report("page", _266)
	report("count", _272)
	check(_272.visible, "the count reads over the case (%s)" % _272.text)
	check_label_fits(_272)
	check_no_overlap(_264.get_node("Frame/Container/Header/Elements"))


	if _271.visible:
		report("empty", _271)
		check( not _267.visible, "the empty plate stands in for the case")
		check(absf(_271.size.y - (_266.size.y - _o342f7d0e * 2.0)) <= _o67831618, "the empty plate fills the pane")
		check_label_fits(_271)

		return

	for _275 in _264.badges_page.get_sections():
		_274.append(_275.family)

	report("scroll", _267)
	report("list", _268)
	report("intro", _269)
	report("grid", _270)
	check(_268.get_combined_minimum_size().x <= _268.size.x + _o67831618
		and _268.get_global_rect().end.x <= _267.get_global_rect().end.x + _o67831618, "the case fits the pane across")
	check(_268.size.y >= _267.size.y - _o67831618, "the page fills the pane down, or scrolls")
	check(_269.visible, "the intro heads the case")
	check_label_fits(_269)
	check_no_overlap(_268)
	check_no_overlap(_270)
	check( not _273.is_empty(), "the case has sections (%d)" % _273.size())
	check(_270.columns == 2, "two sections to a row")
	check(_273.map( func(_276: Node) -> String: return _276.family) == _274, "the grid lists the families in case order")

	var _277: float = (_273[0] as Control).size.x if _273.size() > 1 else _270.size.x / 2.0

	for _278 in range(0, _273.size(), _270.columns):
		check_badge_row(_273.slice(_278, _278 + _270.columns), _277)

	for _279 in _273:
		check_badge_section(_279)


	if not _265:
		return

	_o15d217a1(_264)

	for _280 in _273:
		for _281 in _280.get_slots():
			await _o6cef0c1e(_267, _281)






func check_badge_row(_282: Array[Node], _283: float) -> void :
	var _284: Control = _282[0] as Control


	if _282.size() == 1:
		check(absf(_284.size.x - _283) <= 1.0, "%s keeps its column's width (%.1f of %.1f)" % [_284.name, _284.size.x, _283])

		return

	var _285: Control = _282[1] as Control
	var _286: Control = _o5ab4f60b(_284)
	var _287: Control = _o5ab4f60b(_285)

	check(absf(_284.global_position.y - _285.global_position.y) <= _o67831618, "%s and %s share the row's top" % [_284.name, _285.name])
	check(absf(_284.get_global_rect().end.y - _285.get_global_rect().end.y) <= _o67831618, 
		"%s and %s share the row's bottom" % [_284.name, _285.name])


	if _286 != null and _287 != null:
		check(absf(_286.get_global_rect().end.y - _287.get_global_rect().end.y) <= _o67831618, 
			"%s and %s end their lines level" % [_284.name, _285.name])




func _o5ab4f60b(_288: Control) -> Control:

	if _288._o30748b0e.visible:
		return _288._o30748b0e

	return _288.status_label if _288.status_label.visible else null






func _o15d217a1(_289: Node) -> void :
	var _290: Node = root.get_node("UIManager")
	var _291: GridContainer = _289.badges_page._o8997363e
	var _292: Array[Node] = _291.get_children()

	_290.prepare_focus(_289)

	for _293 in _292.size():
		var _294: Node = _292[_293]
		var _295: int = _293 % _291.columns

		for _296 in _294.track.get_children():
			var _297: Array[Node] = _296.get_children()

			for _298 in _297.size():
				var _299: Control = _297[_298] as Control
				var _300: String = "%s %s %d" % [_294.family, _296.name, _298]


				_299.grab_focus()


				if _295 == 0 and _293 + 1 < _292.size() and _298 == _297.size() - 1:
					check_crossing(_299, _299.find_valid_focus_neighbor(SIDE_RIGHT), _292[_293 + 1], _300 + " right")


				if _295 == 1 and _298 == 0:
					check_crossing(_299, _299.find_valid_focus_neighbor(SIDE_LEFT), _292[_293 - 1], _300 + " left")

				for _301 in [SIDE_TOP, SIDE_BOTTOM]:
					check_vertical_move(_299, _299.find_valid_focus_neighbor(_301), _292, _293, _300, _301 == SIDE_TOP)

	root.gui_release_focus()
	_290.revert_focus(_289)








func check_crossing(_302: Control, _303: Control, _304: Node, _305: String) -> void :
	var _306: bool = _o9244c2bf(_303) and _304.is_ancestor_of(_303)
	var _307: float = absf(_303.get_global_rect().get_center().y - _302.get_global_rect().get_center().y) if _306 else INF
	var _308: float = INF

	for _309 in _304.track.get_children():
		_308 = minf(_308, absf((_309 as Control).get_global_rect().get_center().y - _302.get_global_rect().get_center().y))

	check(_306 and _307 <= _308 + _o67831618 and (_303.get_index() == 0 or _303.get_index() == _303.get_parent().get_child_count() - 1), 
		"%s crosses to the nearest badge of %s (%s)" % [_305, _304.name, str(_303.get_path()) if _303 != null else "nothing"])










func check_vertical_move(_310: Control, _311: Control, _312: Array[Node], _313: int, _314: String, _315: bool) -> void :

	if not _o9244c2bf(_311):
		check(_315 and _313 < 2 and _311 != null and _311.name == "Right", "%s moves %s onto a badge or the stepper (%s)"
			%[_314, "up" if _315 else "down", str(_311.get_path()) if _311 != null else "nothing"])

		return

	var _316: Node = _311.get_parent().get_parent().get_parent().get_parent().get_parent()
	var _317: int = _312.find(_316)
	var _318: bool = not _315 and _317 == _312.size() - 1 and _317 % 2 == 0 and _313 % 2 == 1
	var _319: float = _310.get_global_rect().get_center().x
	var _320: float = INF

	for _321 in _311.get_parent().get_children():
		_320 = minf(_320, absf((_321 as Control).get_global_rect().get_center().x - _319))

	check(_317 % 2 == _313 % 2 or _318, "%s moves %s inside its column of the grid" % [_314, "up" if _315 else "down"])


	if not _318 and _311 != _310:
		check(absf(_311.get_global_rect().get_center().x - _319) <= _320 + _o67831618, "%s moves %s onto the nearest badge (%.1f for %.1f)"
			%[_314, "up" if _315 else "down", _311.get_global_rect().get_center().x, _319])





func _o9244c2bf(_322: Control) -> bool:
	return _322 != null and _322.get_parent() != null and _322.get_parent().get_parent() != null\
	and _322.get_parent().get_parent().name == "Track"






func check_badge_section(_323: Control) -> void :
	var _324: Control = _323.get_node("Header")
	var _325: Control = _324.get_node("Row")
	var _326: Control = _323.body
	var _327: Control = _326.get_node("List")
	var _328: Control = _o5ab4f60b(_323)

	report(String(_323.name).to_lower(), _323)
	check_no_overlap(_323)
	check_contents_fit(_325, _324)
	check_no_overlap(_325)
	check_label_fits(_323.name_label)
	check_label_fits(_323._o1e611bbf)
	check_contents_fit(_327, _326)
	check_contents_fit(_323.track, _326)
	check_no_overlap(_327)
	check_no_overlap(_323.track)
	check(absf(_326.get_global_rect().end.y - _323.get_global_rect().end.y) <= _o67831618, "%s's body plate fills it" % _323.name)


	if _328 != null:
		check(absf(_328.get_global_rect().end.y - _327.get_global_rect().end.y) <= _o67831618, "%s's line sits at its body's foot" % _323.name)

	_o782dbd31(_323, _327, _328)


	if _323.status_label.visible:
		check_label_fits(_323.status_label)
		check_contents_fit(_323.status_label, _326)


	if _323._o30748b0e.visible:
		check_contents_fit(_323._o30748b0e, _326)
		check_no_overlap(_323._o30748b0e)
		check_label_fits(_323.progress_label)
		check(_323.progress_bar.size.x >= 16.0, "%s's bar keeps a width to fill (%.1f)" % [_323.name, _323.progress_bar.size.x])

	for _329 in _323.get_slots():
		check_badge_slot(_329, _326)







func _o782dbd31(_330: Control, _331: Control, _332: Control) -> void :
	var _333: float = _330.body.get_global_rect().get_center().x
	var _334: Rect2 = _331.get_global_rect()


	if _332 != null:
		_334.size.y = _332.get_global_rect().position.y - _331.get_theme_constant("separation") - _334.position.y

	for _335 in _330.track.get_children():
		var _336: Array[Node] = _335.get_children()
		var _337: Rect2 = (_336[0] as Control).get_global_rect().merge((_336[-1] as Control).get_global_rect())

		check(absf(_337.get_center().x - _333) <= 1.0, "%s's %s is centred across its body (%.1f for %.1f)"
			%[_330.name, _335.name, _337.get_center().x, _333])

	check(absf(_330.track.get_global_rect().get_center().y - _334.get_center().y) <= 1.0, 
		"%s's badges are centred over the line (%.1f for %.1f)" % [_330.name, _330.track.get_global_rect().get_center().y, _334.get_center().y])





func check_badge_slot(_338: Control, _339: Control) -> void :
	var _340: Rect2 = _338.get_global_rect()
	var _341: Label = _338._o45741121

	check(_340.size.is_equal_approx(_o7da68c22), "%s is %s (%s)" % [_338.family, _o7da68c22, _340.size])
	check(inside(_340, _339.get_global_rect()), "%s sits inside its section" % _338.family)


	if not _341.text.is_empty():
		var _342: Rect2 = Rect2(_341.global_position, _341.get_minimum_size())

		check(inside(_342, _340), "%s's numeral %s stays inside its slot (%s)" % [_338.family, _341.text, _342])


	if _338.icon.texture != null:
		var _343: Vector2 = _338.icon.texture.get_size()
		var _344: Rect2 = Rect2(_338.icon.get_global_rect().get_center() - _343 / 2.0, _343)

		check(inside(_344, _340), "%s's art stays inside its slot" % _338.family)


	if _338.lock_icon.visible:
		check(inside(_338.lock_icon.get_global_rect(), _340), "%s's lock stays inside its slot" % _338.family)






func _o6cef0c1e(_345: ScrollContainer, _346: Control) -> void :
	var _347: Control = _346.tooltip


	if _347.text.is_empty():
		return

	_345.ensure_control_visible(_346)
	_347.clamp_to_node = true
	_347.ensure_built()
	_347.handle_timer_timeout()


	_347.set_process(false)

	await settle()

	_347.update_position()

	var _348: Rect2 = (_347.tooltip_node.get_node("Container/Label/Frame") as Control).get_global_rect()

	check(inside(_348, Rect2(Vector2.ZERO, _oac6a8570)), "%s's tooltip stays on screen (%s)" % [_346.family, _348])

	_347.dismiss()
	_347.clamp_to_node = false




func check_label_fits(_349: Label) -> void :
	var _350: Vector2 = _349.get_minimum_size()

	check(_350.x <= _349.size.x + _o67831618 and _350.y <= _349.size.y + _o67831618, 
		"%s fits (%s in %s)" % [_349.name, _350, _349.size])




func check_no_overlap(_351: Node) -> void :
	var _352: Array[Control] = []

	for _353 in _351.get_children():

		if _353 is Control and _353.visible:
			_352.append(_353)

	for _354 in _352.size():
		for _355 in range(_354 + 1, _352.size()):
			var _356: Rect2 = _352[_354].get_global_rect()
			var _357: Rect2 = _352[_355].get_global_rect()

			check( not _o79246c0e(_356, _357), "%s and %s do not overlap" % [_352[_354].name, _352[_355].name])





func check_contents_fit(_358: Control, _359: Control) -> void :
	check(inside(_358.get_global_rect(), _359.get_global_rect()), 
		"%s fits inside %s (%s in %s)" % [_358.name, _359.name, _358.size, _359.size])





func _o55483fcc(_360: Control) -> void :
	var _361: Array[Node] = _360.get_children()
	var _362: int = (_360 as GridContainer).columns
	var _363: float = _360.get_theme_constant("h_separation")
	var _364: Control = _361[0] as Control
	var _365: Control = _361[_361.size() - 1] as Control

	check(_361.size() == 6 and _362 == 3, "six tiles, three to a row (%d, %d)" % [_361.size(), _362])
	check(absf(_364.get_global_rect().position.x - _360.get_global_rect().position.x) <= _o67831618, "the tiles start at the board's edge")
	check(absf(_365.get_global_rect().end.x - _360.get_global_rect().end.x) <= _o67831618, "the tiles reach its right edge")
	check(absf(_365.get_global_rect().end.y - _360.get_global_rect().end.y) <= _o67831618, "and its bottom edge")
	check(absf(_364.size.x * _362 + _363 * (_362 - 1) - _360.size.x) <= 1.0, "the columns and their gaps fill the width")

	for _366 in _361:
		var _367: Control = _366.get_node("Content") as Control

		check_contents_fit(_367, _366)


		if not (_366 as Control).visible:
			continue

		check_label_fits(_367.get_node("Lines/Value") as Label)
		check_label_fits(_367.get_node("Lines/Caption") as Label)





func _oe64069c8(_368: Control) -> void :
	var _369: Control = _368.get_node("Row")


	if not _368.visible:
		return

	report("recent", _368)
	check_contents_fit(_369, _368)
	check_no_overlap(_369)
	check_label_fits(_369.get_node("Caption") as Label)

	for _370 in _369.get_children():

		if not _370 is HBoxContainer or not (_370 as Control).visible:
			continue

		check_no_overlap(_370)
		check_label_fits(_370.get_node("Lines/Name") as Label)
		check_label_fits(_370.get_node("Lines/Date") as Label)




func _o7263c79c(_371: Control) -> void :
	var _372: Control = _371.stage
	var _373: Rect2 = _371._od662ac58()

	check(inside(_372.get_global_rect(), _371.get_global_rect()), "the avatar's stage sits inside its slot")


	if not _373.has_area():
		return

	var _374: Vector2 = _371.gfx.position + _373.position * _371.gfx.scale
	var _375: Vector2 = _374 + _373.size * _371.gfx.scale

	check(_374.x >= - _o67831618 and _374.y >= - _o67831618 and _375.x <= _372.size.x + _o67831618 and _375.y <= _372.size.y + _o67831618, 
		"the character's art stays inside the stage (%s to %s in %s)" % [_374, _375, _372.size])


func inside(_376: Rect2, _377: Rect2) -> bool:
	return _376.position.x >= _377.position.x - _o67831618 and _376.position.y >= _377.position.y - _o67831618\
	and _376.end.x <= _377.end.x + _o67831618 and _376.end.y <= _377.end.y + _o67831618


func _o79246c0e(_378: Rect2, _379: Rect2) -> bool:
	return _378.position.x < _379.end.x - _o67831618 and _379.position.x < _378.end.x - _o67831618\
	and _378.position.y < _379.end.y - _o67831618 and _379.position.y < _378.end.y - _o67831618


func report(_380: String, _381: Control) -> void :
	var _382: Rect2 = _381.get_global_rect()

	print("  %-12s [%6.1f, %6.1f] %6.1f x %6.1f" % [_380, _382.position.x, _382.position.y, _382.size.x, _382.size.y])


func check(_383: bool, _384: String) -> void :

	if _383:
		print("  ok    %s" % _384)

		return

	failures += 1

	print("  FAIL  %s" % _384)


func _initialize() -> void :
	run_check.call_deferred()
