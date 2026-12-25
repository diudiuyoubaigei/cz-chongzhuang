extends GutTest

































var profile: Profile


var saved_fade_duration: float = 0.0


var saved_definitions: Dictionary = {}






const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"




const FAMILIES: Dictionary = {
	"test_ladder": {
		"name": "Test Angler", "description": "Lands fish for the test.", "category": "fishing", 
		"source": "stat", "slot": "chosen", 
		"tiers": [
			{"icon": "interface/badges/wild_fishing_quantity/quantity_1", "milestone": {"stat": "wild_fish_caught", "minimum": 1}}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_2", "milestone": {"stat": "wild_fish_caught", "minimum": 10}}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_3", "milestone": {"stat": "wild_fish_caught", "minimum": 25}}
		]
	}, 
	"test_account": {
		"name": "Test Account", "description": "Plays a test mode.", "category": "identity", 
		"source": "account_type", "slot": "account", 
		"tiers": [
			{"icon": "sprites/crowns/ironman", "name": "Test Ironman", "value": ["IRONMAN"]}, 
			{"icon": "sprites/crowns/hardcore_ironman", "name": "Test Hardcore", "value": ["HARDCORE_IRONMAN"]}
		]
	}, 
	"test_member": {
		"name": "Test Supporter", "description": "Supports the test.", "category": "community", 
		"source": "rank", "slot": "chosen", 
		"tiers": [
			{"icon": "sprites/crowns/tier1", "name": "Test Tier One", "value": ["TIER_ONE"]}, 
			{"icon": "sprites/crowns/tier2", "name": "Test Tier Two", "value": ["TIER_TWO"]}
		]
	}, 
	"test_given": {
		"name": "Test Artist", "description": "Draws for the test.", "category": "community", 
		"source": "rank", "slot": "chosen", 
		"tiers": [{"icon": "crowns/artist", "value": ["ARTIST"]}]
	}, 
	"test_secret": {
		"name": "Test Secret", "description": "Handed out in secret.", "category": "events", 
		"source": "grant", "slot": "chosen", "secret": true, 
		"tiers": [{"icon": "interface/badges/one-offs/valentines_2026"}]
	}
}


const EARNED_AT: int = 1727308800000



const _o54e9cc32: Dictionary = {
	"name": "Test Sale", "description": "Bought in the test sale.", "category": "events", 
	"source": "purchase", "slot": "chosen", 
	"tiers": [{
		"icon": "interface/badges/one-offs/valentines_2026", "value": ["k.test.sale"], "from": "2026-01-01", "until": "2026-12-31"
	}]
}


const _obfc0e3aa: Array[String] = ["PROFILE_TIP_PURCHASE", "PROFILE_TIP_LOCKED_PURCHASE"]


const _o4ebdf3f4: Array[String] = [
	"fr", "es", "nl", "id", "pt", "ro", "ru", "tl", "pl", "ar", "nb", "hi", "de", "ja", "it", "tr", "ko", "zh"
]


const SECTION: String = "badges:SECTION_SKILLING"


const SKILL_ICON: String = "interface/badges/skilling_individual/mining_120"
const _o00205cff: String = "interface/badges/skilling_individual/cooking_120"
const _o9e437f40: String = "interface/badges/one-offs/valentines_2026"


const _o0fa2f85b: Dictionary = {
	"name": "Test Booster", "description": "Boosts the test server.", "category": "community", 
	"source": "discord_boost", "slot": "chosen", 
	"tiers": [{"icon": "interface/badges/one-offs/discord_booster", "frames": 8}]
}


const _o19f2cd43: Array[String] = ["PROFILE_TIP_WHILE_DISCORD_BOOST", "PROFILE_TIP_LOCKED_DISCORD_BOOST"]








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration



func _o7594f807() -> void :
	saved_definitions = Utils.profile_definitions.duplicate(true)
	Utils.profile_definitions["badges"] = FAMILIES.duplicate(true)
	Utils._o778be3cb += 1

	StateHub.profile.clear()

	var host: Control = Control.new()

	host.size = Vector2(800, 450)

	add_child_autofree(host)

	profile = (load(_o11c8df74) as PackedScene).instantiate() as Profile

	host.add_child(profile)
	profile.select_page(Enums.ProfilePage.Badges)


func _o8d502f94() -> void :
	Utils.profile_definitions.clear()
	Utils.profile_definitions.merge(saved_definitions)
	Utils._o778be3cb += 1

	StateHub.profile.clear()


	await wait_process_frames(1)






func held(family: String, tier: int, completed: int = 0) -> Dictionary:
	return {"family": family, "tier": tier, "completed": completed}


func _o4b29a7b8() -> Texture2D:
	var image: Image = Image.create(4, 4, false, Image.FORMAT_RGBA8)

	image.fill(Color(0, 1, 0, 1))

	return ImageTexture.create_from_image(image)






func _o55b51dbd(text: String, part: String, detail: String) -> void :
	assert_true(text.contains(part), "%s: \"%s\"" % [detail, part])


func get_sections() -> Array[BadgeFamilySection]:
	return profile.badges_page.get_sections()


func _oa87a53ee() -> Array[String]:
	var keys: Array[String] = []

	for section in get_sections():
		keys.append(section.family)

	return keys




func _odd941622(key: String) -> BadgeFamilySection:
	for section in get_sections():

		if section.family == key:
			return section

	return null





func _o54954c64(key: String, tier: int) -> BadgeSlotElement:
	var section: BadgeFamilySection = _odd941622(key)


	if section == null or tier >= section.get_slots().size():
		return null

	return section.get_slots()[tier]




func _oc00f9784(section: BadgeFamilySection) -> Array:
	var sizes: Array = []

	for row in section.track.get_children():
		sizes.append(row.get_child_count())

	return sizes




func make_long_ladder(count: int) -> Dictionary:
	var family: Dictionary = FAMILIES.test_ladder.duplicate(true)

	family.name = "Test Long"
	family.tiers = []

	for tier in count:
		family.tiers.append({
			"icon": "interface/badges/wild_fishing_quantity/quantity_%d" % (tier + 1), 
			"milestone": {"stat": "wild_fish_caught", "minimum": tier + 1}
		})

	return family





func _o73764a79(title: String, secret: bool = false) -> Dictionary:
	return {
		"name": title, "description": "Masters a skill for the test.", "category": "skills", "source": "stat", 
		"slot": "chosen", "section": SECTION, "secret": secret, 
		"tiers": [{"icon": SKILL_ICON, "frames": 8, "milestone": {"stat": "test_skill_level", "minimum": 120}}]
	}



func use_section_families() -> void :
	var definitions: Dictionary = {}

	definitions["test_ladder"] = FAMILIES.test_ladder.duplicate(true)
	definitions["test_skill_one"] = _o73764a79("Test Skill One")
	definitions["test_skill_two"] = _o73764a79("Test Skill Two")
	definitions["test_account"] = FAMILIES.test_account.duplicate(true)
	definitions["test_skill_secret"] = _o73764a79("Test Skill Secret", true)
	definitions["test_skill_three"] = _o73764a79("Test Skill Three")

	for key in ["test_member", "test_given", "test_secret"]:
		definitions[key] = FAMILIES[key].duplicate(true)

	Utils.profile_definitions["badges"] = definitions
	Utils._o778be3cb += 1




func _o58483240(section: BadgeFamilySection) -> Array[String]:
	var families: Array[String] = []

	for slot in section.get_slots():
		families.append(slot.family)

	return families





func _o7df1908c() -> void :
	assert_eq(Resources._o6ab17fca("interface/badges/account_age/age_1"), 
		load("res://images/interface/badges/account_age/age_1.png"), "badge art rides the interface channel")
	assert_eq(Resources._o6ab17fca("sprites/crowns/ironman"), load("res://images/sprites/crowns/ironman.png"), 
		"a crown is a sprite")
	assert_eq(Resources._o6ab17fca("crowns/ironman"), load("res://images/sprites/crowns/ironman.png"), 
		"an unrooted path is a sprite too")


func _o08912984() -> void :
	assert_null(Resources._o6ab17fca(""), "no path, no art")
	assert_null(Resources._o6ab17fca("interface/badges/no_such_family/none"), "missing badge art")
	assert_null(Resources._o6ab17fca("sprites/crowns/no_such_crown"), "a missing crown")
	assert_null(Resources._o6ab17fca("no_such_icon"), "a bare name")


func _o7f402aa3() -> void :
	var sent: Texture2D = _o4b29a7b8()

	Resources._oa1313b57("badges/account_age/age_1.png", sent)
	Resources._o5d04769d("crowns/ironman.png", sent)

	assert_eq(Resources._o6ab17fca("interface/badges/account_age/age_1"), sent, "sent badge art")
	assert_eq(Resources._o6ab17fca("sprites/crowns/ironman"), sent, "a sent crown")

	Resources.InterfaceOverrides["badges"].erase("account_age/age_1.png")
	Resources.SpriteOverrides.erase("crowns/ironman.png")
	Resources._od2a96712()



func _o0490f97c() -> void :
	var icon: String = "interface/badges/account_age/age_1"
	var first: Texture2D = Resources._o6ab17fca(icon)

	assert_not_null(first, "the art resolves")
	assert_same(Resources._o6ab17fca(icon), first, "a repeat hands back the same texture")
	assert_true(Resources.resource_cache.has(Resources._o4ee5c4bd + "badges/account_age/age_1.png"), 
		"and the bundled file stays loaded")

	var planted: Texture2D = _o4b29a7b8()

	Resources.badge_icons[icon] = planted

	assert_same(Resources._o6ab17fca(icon), planted, "a repeat is answered from what is held, not resolved again")

	Resources._o6ab17fca("sprites/crowns/no_such_crown")

	assert_true(Resources.badge_icons.has("sprites/crowns/no_such_crown"), "a miss is held as well")

	Resources._od2a96712()



func _oec56ac55() -> void :
	var crown: Texture2D = Resources._o6ab17fca("sprites/crowns/ironman")
	var badge: Texture2D = Resources._o6ab17fca("interface/badges/account_age/age_1")
	var sent: Texture2D = _o4b29a7b8()

	Resources._o5d04769d("crowns/ironman.png", sent)
	Resources._oa1313b57("badges/account_age/age_1.png", sent)

	assert_same(Resources._o6ab17fca("sprites/crowns/ironman"), sent, "a crown sent later replaces the one held")
	assert_same(Resources._o6ab17fca("interface/badges/account_age/age_1"), sent, "and so does badge art")

	Resources.SpriteOverrides.erase("crowns/ironman.png")
	Resources.InterfaceOverrides["badges"].erase("account_age/age_1.png")
	Resources._od2a96712()

	assert_same(Resources._o6ab17fca("sprites/crowns/ironman"), crown, "the override cleared, the bundled crown is back")
	assert_same(Resources._o6ab17fca("interface/badges/account_age/age_1"), badge, "and the bundled badge art")




func _o9d693dcc() -> void :
	var strip: Texture2D = load("res://images/" + SKILL_ICON + ".png")

	Resources._od2a96712()

	var texture: Texture2D = BadgeText._o5cdbf949({"tiers": [{"icon": SKILL_ICON, "frames": 8}]}, 0)
	var animation: AnimatedTexture = texture as AnimatedTexture

	assert_true(texture is AnimatedTexture, "art of eight frames loops")


	if animation == null:
		return

	assert_eq(animation.frames, 8, "through every frame")
	assert_eq(animation.get_size(), Vector2(16, 16), "drawn a frame at a time")
	assert_eq(animation.get_frame_duration(7), Resources._o621314c5, "each for the one speed")
	assert_eq(animation.get_frame_texture(1).get_image().get_data(), 
		strip.get_image().get_region(Rect2i(16, 0, 16, 16)).get_data(), "each frame cut from its place on the strip")
	assert_same(Resources._o6ab17fca(SKILL_ICON, 8), texture, "one texture for every copy, so they play in step")

	var seven: Texture2D = Resources._o0d2b51c1(load("res://images/" + _o00205cff + ".png"), 8)
	var single: Texture2D = load("res://images/" + _o9e437f40 + ".png")

	assert_eq(seven.get("frames"), 7, "a strip of seven plays seven, whatever the tier says")
	assert_same(Resources._o0d2b51c1(single, 8), single, "art of one frame is drawn as it is")
	assert_same(BadgeText._o5cdbf949({"tiers": [{"icon": "interface/badges/account_age/age_1"}]}, 0), 
		load("res://images/interface/badges/account_age/age_1.png"), "and a tier naming no frames is the plain art")

	Resources._od2a96712()




func _o49cde1f6() -> void :
	assert_eq(Utils._o81c2a15e("total_level", 1500), "1,500", "a count is grouped")
	assert_eq(Utils._o81c2a15e("no_such_stat", 12000), "12,000", "an unknown statistic is a count")

	assert_eq(Utils._o81c2a15e("stand_still_best", 60), tr("PROFILE_UNIT_MINUTE"), "one minute")
	assert_eq(Utils._o81c2a15e("stand_still_best", 1800), tr("PROFILE_UNIT_MINUTES") % "30", "minutes")
	assert_eq(Utils._o81c2a15e("stand_still_best", 90), tr("PROFILE_UNIT_MINUTES") % "1.5", "a part minute")
	assert_eq(Utils._o81c2a15e("stand_still_best", 3540), tr("PROFILE_UNIT_MINUTES") % "59", "minutes up to the hour")
	assert_eq(Utils._o81c2a15e("total_time_played", 3000), tr("PROFILE_UNIT_MINUTES") % "50", "any time statistic")

	assert_eq(Utils._o81c2a15e("stand_still_best", 3600), tr("PROFILE_UNIT_HOUR"), "a stretch of one hour")
	assert_eq(Utils._o81c2a15e("stand_still_best", 57600), tr("PROFILE_UNIT_HOURS") % "16", "a stretch in hours")
	assert_eq(Utils._o81c2a15e("stand_still_best", 86400), tr("PROFILE_UNIT_DAY"), "a stretch of one day")
	assert_eq(Utils._o81c2a15e("stand_still_best", 259200), tr("PROFILE_UNIT_DAYS") % "3", "a stretch in days")
	assert_eq(Utils._o81c2a15e("stand_still_best", 604800), tr("PROFILE_UNIT_WEEK"), "a stretch of one week")
	assert_eq(Utils._o81c2a15e("stand_still_best", 50000), tr("PROFILE_UNIT_HOURS") % "13.9", "progress in the largest unit reached")
	assert_eq(Utils._o81c2a15e("stand_still_best", 200000), tr("PROFILE_UNIT_DAYS") % "2.3", "progress in days")
	assert_eq(Utils._o81c2a15e("stand_still_best", 3700), tr("PROFILE_UNIT_HOUR"), "what reads as one is singular")
	assert_eq(Utils._o81c2a15e("total_time_played", 604800), tr("PROFILE_UNIT_HOURS") % "168", "online time stays in hours")

	assert_eq(Utils._o81c2a15e("total_time_played", 3600), tr("PROFILE_UNIT_HOUR"), "one hour")
	assert_eq(Utils._o81c2a15e("total_time_played", 18000000), tr("PROFILE_UNIT_HOURS") % "5,000", "hours")
	assert_eq(Utils._o81c2a15e("total_time_played", 5400), tr("PROFILE_UNIT_HOURS") % "1.5", "a part hour")

	assert_eq(Utils._o81c2a15e("character_age_days", 1), tr("PROFILE_UNIT_DAY"), "one day")
	assert_eq(Utils._o81c2a15e("character_age_days", 7), tr("PROFILE_UNIT_DAYS") % "7", "days")
	assert_eq(Utils._o81c2a15e("character_age_days", 30), tr("PROFILE_UNIT_MONTH"), "one month")
	assert_eq(Utils._o81c2a15e("character_age_days", 180), tr("PROFILE_UNIT_MONTHS") % "6", "months")
	assert_eq(Utils._o81c2a15e("character_age_days", 365), tr("PROFILE_UNIT_YEAR"), "one year")
	assert_eq(Utils._o81c2a15e("character_age_days", 1825), tr("PROFILE_UNIT_YEARS") % "5", "years")
	assert_eq(Utils._o81c2a15e("character_age_days", 400), tr("PROFILE_UNIT_DAYS") % "400", "an uneven age in days")

	assert_eq(Utils._o81c2a15e("wild_fish_weight_grams", 500), tr("F_RECORDS_GRAMS") % "500", "grams")
	assert_eq(Utils._o81c2a15e("wild_fish_weight_grams", 250000), tr("F_RECORDS_KILOGRAMS") % "250", "kilograms")
	assert_eq(Utils._o81c2a15e("wild_fish_weight_grams", 2500000), tr("PROFILE_UNIT_TONNES") % "2.5", "tonnes")
	assert_eq(Utils._o81c2a15e("wild_fish_weight_grams", 5000000), tr("PROFILE_UNIT_TONNES") % "5", "whole tonnes")

	assert_eq(Utils._o81c2a15e("lifetime_spend_usd", 1000), tr("PROFILE_UNIT_DOLLARS") % "1,000", "dollars")
	assert_eq(Utils._o81c2a15e("website_spend_usd", 250), tr("PROFILE_UNIT_DOLLARS") % "250", "website dollars")
	assert_eq(Utils._o81c2a15e("tokens_spent", 2500), "2,500", "tokens are a count")

	assert_eq(Utils._o81c2a15e("store_gold_earned", 1500000), "1,500,000", "gold is a count")
	assert_eq(Utils._o81c2a15e("total_level_percent", 40), tr("PROFILE_UNIT_PERCENT") % "40", "a percent")

	assert_eq(Utils._o81c2a15e("wiki_edits_published", 1), tr("PROFILE_UNIT_EDIT"), "one edit")
	assert_eq(Utils._o81c2a15e("wiki_edits_published", 25), tr("PROFILE_UNIT_EDITS") % "25", "edits")

	assert_eq(Utils._o81c2a15e("skills_at_level_99", 1), tr("PROFILE_UNIT_SKILL"), "one skill")
	assert_eq(Utils._o81c2a15e("skills_at_max_experience", 20), tr("PROFILE_UNIT_SKILLS") % "20", "skills")



func _o75332a2b() -> void :
	for stat in Utils._o83830bc0:
		var key: String = BadgeText._oa5704fd6 + String(stat).to_upper()

		assert_ne(tr(key), key, "%s has a sentence" % stat)
		assert_eq(tr(key).count("%s"), 1, "%s takes its number once" % stat)

	assert_eq(BadgeText._o95939139("wild_fish_caught", 50), tr("PROFILE_NEED_WILD_FISH_CAUGHT") % "50", 
		"a threshold reads through its sentence")
	assert_eq(BadgeText._o95939139("wild_fish_weight_grams", 1000000), 
		tr("PROFILE_NEED_WILD_FISH_WEIGHT_GRAMS") % (tr("PROFILE_UNIT_TONNES") % "1"), "in its unit")
	assert_eq(BadgeText._o95939139("no_such_stat", 5), "", "an unknown statistic says nothing")


func _oda2f4afc() -> void :
	assert_eq(Utils._ob0ec7944(1), "I", "one")
	assert_eq(Utils._ob0ec7944(4), "IV", "four")
	assert_eq(Utils._ob0ec7944(9), "IX", "nine")
	assert_eq(Utils._ob0ec7944(13), "XIII", "thirteen, the longest ladder today")
	assert_eq(Utils._ob0ec7944(0), "0", "nothing below one")






func _oc4a87224() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 1)]})

	assert_eq(_oa87a53ee(), ["test_ladder", "test_account", "test_member", "test_given"] as Array[String], 
		"a section a family, in file order, the secret one hidden")

	var ladder: BadgeFamilySection = _odd941622("test_ladder")
	var slots: Array[BadgeSlotElement] = ladder.get_slots()

	assert_eq(ladder.name_label.text, "Test Angler", "the section names its family")
	assert_eq(ladder._o1e611bbf.text, tr("PROFILE_BADGE_PROGRESS") % ["II", "III"], "beside the tier held over the top one")
	assert_eq(slots.size(), 3, "every tier on the track")

	for tier in slots.size():
		assert_eq(slots[tier].icon.texture, load("res://images/interface/badges/wild_fishing_quantity/quantity_%d.png" % (tier + 1)), 
			"tier %d in its own art" % (tier + 1))

	assert_false(slots[0].lock_icon.visible, "a tier passed wears no lock")
	assert_null(slots[0].icon.material, "and shows in its own colours")
	assert_false(slots[0].current, "but is not the one held")
	assert_false(slots[0].marker.visible, "nor framed")
	assert_eq(slots[0]._o45741121.text, "", "nor counted")
	assert_true(slots[1].current, "the tier held is the current one")
	assert_true(slots[1].marker.visible, "framed, so where you stand reads at a glance")
	assert_eq(slots[1].texture_normal, slots[1].resting_texture, "over the plain bed, so a hover still lights it")
	assert_eq(slots[1]._o45741121.text, "II", "and counted")
	assert_false(slots[1].lock_icon.visible, "in colour")
	assert_true(slots[2].lock_icon.visible, "a tier ahead wears the lock")
	assert_eq(slots[2].icon.material, BadgeSlotElement._oe8332b70, "greyed")
	assert_false(slots[2].marker.visible, "with no frame")

	var member: BadgeFamilySection = _odd941622("test_member")

	assert_eq(member._o1e611bbf.text, tr("PROFILE_BADGE_PROGRESS") % ["0", "II"], "a ladder not started counts none held")

	for slot in member.get_slots():
		assert_true(slot.lock_icon.visible, "every tier of a family not started is locked")
		assert_false(slot.current, "and none is lit")

	assert_eq(_odd941622("test_account")._o1e611bbf.text, tr("PROFILE_BADGE_NOT_EARNED"), "a family of alternatives is earned or not")
	assert_eq(_odd941622("test_given")._o1e611bbf.text, tr("PROFILE_BADGE_NOT_EARNED"), "and so is a family of one tier")
	assert_true(profile.badges_page.badge_intro_label.visible, "your own case explains itself")
	assert_eq(profile.badges_page.badge_intro_label.text, tr("PROFILE_BADGES_LADDERS_INTRO"), "in those words")
	assert_false(profile.badges_page._o88bff36a.visible, "it is not empty")




func _o4a3d87be() -> void :
	profile.display_view({
		"own": true, "badges": [held("test_ladder", 0), held("test_account", 1), held("test_given", 0)]
	})

	var ladder: Array[BadgeSlotElement] = _odd941622("test_ladder").get_slots()
	var account: BadgeSlotElement = _o54954c64("test_account", 1)
	var given: BadgeSlotElement = _o54954c64("test_given", 0)

	assert_true(ladder[0].marker.visible, "the tier held on a ladder is framed")
	assert_eq(ladder[0].texture_normal, ladder[0].resting_texture, "over the plain bed")
	assert_eq(ladder[0].marker.mouse_filter, Control.MOUSE_FILTER_IGNORE, "and the frame takes no input")
	assert_false(ladder[1].marker.visible, "a tier ahead is not framed")
	assert_true(account.current, "a family of alternatives holds its tier")
	assert_false(account.marker.visible, "unframed, since it is no ladder")
	assert_eq(account.texture_normal, account.texture_hover, "and lit, as before")
	assert_false(given.marker.visible, "nor is a badge of one tier framed")
	assert_eq(given.texture_normal, given.texture_hover, "since held or locked already says it all")

	for slot in _odd941622("test_member").get_slots():
		assert_false(slot.marker.visible, "a ladder not started frames nothing")

	profile.display_view({
		"own": true, "badges": [held("test_ladder", 2), held("test_account", 1), held("test_given", 0)]
	})

	assert_false(ladder[0].marker.visible, "climbing takes the frame off the tier passed")
	assert_eq(ladder[0].texture_normal, ladder[0].resting_texture, "leaving it on the plain bed")
	assert_true(ladder[2].marker.visible, "and puts it on the tier now held")

	profile.display_view({"badges": [held("test_ladder", 2)]})

	assert_same(_o54954c64("test_ladder", 2), ladder[2], "someone else's card keeps the slots")
	assert_true(ladder[2].current, "holding its tier too")
	assert_false(ladder[2].marker.visible, "with no frame")
	assert_eq(ladder[2].texture_normal, ladder[2].texture_hover, "on the lit bed, as before")


func _oc3fed01e() -> void :
	var badges: Array = [held("test_ladder", 1), held("test_given", 0)]

	profile.display_view({"own": true, "badges": badges, "featured": ["test_ladder"]})

	assert_true(_o54954c64("test_ladder", 1).marker.visible, "the Badges page frames the tier held")
	assert_eq(profile.overview_page.featured_slots[0].family, "test_ladder", "the featured row shows the same ladder")

	for slot in profile.overview_page.featured_slots:
		assert_false(slot.marker.visible, "with no frame")

	profile.badge_picker._o936868f1(badges, {"featured": ["test_ladder"]}, {"featured": 3}, "Rowan")

	for slot in profile.badge_picker.grid.get_children() + profile.badge_picker._o44aa75a4.get_children():
		assert_false((slot as BadgeSlotElement).marker.visible, "nor does the picker, in its grid or its row")

	profile.badge_picker.close()




func _oa3f88e44() -> void :
	var definitions: Dictionary = {"test_long": make_long_ladder(13), "test_eight": make_long_ladder(8)}

	definitions.merge(FAMILIES.duplicate(true))
	Utils.profile_definitions["badges"] = definitions
	Utils._o778be3cb += 1

	profile.display_view({"own": true, "badges": []})

	var long: BadgeFamilySection = _odd941622("test_long")
	var eight: BadgeFamilySection = _odd941622("test_eight")

	assert_eq(profile.badges_page._o8997363e.columns, 2, "two sections to a row")
	assert_eq(_oa87a53ee(), ["test_long", "test_eight", "test_ladder", "test_account", "test_member", "test_given"] as Array[String], 
		"in file order, left to right then top to bottom")
	assert_eq(long.track.size_flags_vertical, Control.SIZE_EXPAND | Control.SIZE_SHRINK_CENTER, 
		"the block of rows centred in the height over the line")
	assert_eq(_oc00f9784(long), [7, 6], "thirteen tiers are seven and six")
	assert_eq(_oc00f9784(eight), [7, 1], "eight are seven and one")
	assert_eq(_oc00f9784(_odd941622("test_ladder")), [3], "a short ladder is one row")

	for row in long.track.get_children() + eight.track.get_children():
		assert_eq((row as HBoxContainer).alignment, BoxContainer.ALIGNMENT_CENTER, "%s is centred" % row.name)

	assert_same(eight._o363dda39(1, 0), eight.get_slots()[7], "the eighth alone on the second row")
	assert_same(eight._o363dda39(1, 6), eight.get_slots()[7], "which is its last badge whatever the place")
	assert_same(eight._o363dda39(5, 3), eight.get_slots()[7], "and its last row whatever the row")

	Utils.profile_definitions["badges"]["test_long"] = make_long_ladder(6)
	Utils._o778be3cb += 1

	profile.display_view({"own": true, "badges": []})

	assert_same(_odd941622("test_long"), long, "the section stays as its ladder shortens")
	assert_eq(_oc00f9784(long), [6], "its second row gone with the tiers it held")


func _o652f786d() -> void :
	var reordered: Dictionary = {"test_secret": FAMILIES.test_secret.duplicate(true)}

	reordered.merge(FAMILIES.duplicate(true))
	Utils.profile_definitions["badges"] = reordered
	Utils._o778be3cb += 1

	profile.display_view({"own": true, "badges": []})

	var slot: BadgeSlotElement = _o54954c64("test_ladder", 0)
	var place: int = _oa87a53ee().find("test_ladder")

	slot.grab_focus()
	profile.display_view({"own": true, "badges": [held("test_secret", 0)]})

	assert_eq(_oa87a53ee().find("test_ladder"), place + 1, "the family joining ahead of it moves it along")
	assert_same(_o54954c64("test_ladder", 0), slot, "keeping its slots")
	assert_true(slot.has_focus(), "and the pad keeps its place on the badge")

	slot.release_focus()


func _o5235a970() -> void :
	profile.display_view({"own": true, "badges": [held("test_secret", 0)]})

	assert_not_null(_odd941622("test_secret"), "the secret shows once held")
	assert_eq(_oa87a53ee().back(), "test_secret", "where the file writes it")
	assert_eq(_odd941622("test_secret")._o1e611bbf.text, tr("PROFILE_BADGE_EARNED"), "earned")
	assert_eq(_odd941622("test_secret").status_label.text, tr("PROFILE_TIP_LOCKED_GIVEN"), "and says the team gives it out")


func _o78ada13e() -> void :
	profile.display_view({"own": true, "badges": []})

	assert_eq(get_sections().size(), 4, "every family bar the secret")
	assert_eq(profile.badges_page.badge_intro_label.text, tr("PROFILE_BADGES_EMPTY_OWN"), "the intro says how badges are earned")
	assert_ne(tr("PROFILE_BADGES_EMPTY_OWN"), "PROFILE_BADGES_EMPTY_OWN", "in real copy")

	for section in get_sections():
		for slot in section.get_slots():
			assert_true(slot.lock_icon.visible, "%s is not started" % section.family)



func _oa8c2ba79() -> void :
	profile.display_view({"badges": [held("test_ladder", 2), held("test_secret", 0)]})

	assert_eq(_oa87a53ee(), ["test_ladder", "test_secret"] as Array[String], "only what they hold, their secret included")

	for slot in _odd941622("test_ladder").get_slots():
		assert_false(slot.lock_icon.visible, "a ladder climbed to the top is in colour throughout")

	assert_true(_o54954c64("test_ladder", 2).current, "with its top tier lit")
	assert_eq(profile.badges_page.badge_intro_label.text, tr("PROFILE_BADGES_OTHER_INTRO"), "their card explains itself too")

	profile.display_view({"badges": [held("test_ladder", 0)]})

	assert_eq(_odd941622("test_ladder").get_slots().size(), 1, "a tier they have not reached is left off")


func _o739aeff7() -> void :
	profile.display_view({"badges": []})

	assert_false(profile.badges_page._o5858e937.visible, "no case to scroll")
	assert_true(profile.badges_page._o88bff36a.visible, "the empty plate stands in")
	assert_eq(profile.badges_page._o88bff36a.text, tr("PROFILE_BADGES_EMPTY_OTHER"), "saying they have none yet")
	assert_ne(tr("PROFILE_BADGES_EMPTY_OTHER"), "PROFILE_BADGES_EMPTY_OTHER", "in real copy")



func _o47833161() -> void :
	profile.display_view({"badges": [held("test_ladder", 0), held("no_such_family", 0)]})

	var section: BadgeFamilySection = _odd941622("no_such_family")
	var slot: BadgeSlotElement = _o54954c64("no_such_family", 0)

	assert_not_null(section, "the section is there")
	assert_eq(_oa87a53ee().back(), "no_such_family", "after the families this client knows")
	assert_eq(section.name_label.text, tr("PROFILE_BLOCK_UNKNOWN"), "named as a thing not available yet, never by its raw key")
	assert_eq(section.get_slots().size(), 1, "with one badge")
	assert_null(slot.icon.texture, "with no art, rather than a broken image")
	assert_eq(slot.tooltip.text, "", "and nothing to say")
	assert_false(section.status_label.visible, "nor a line under it")




func _odf3f3dd0() -> void :
	profile.select_page(Enums.ProfilePage.Overview)
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	assert_false(profile._o86b19ff4.visible, "the count waits for its page")

	profile.select_page(Enums.ProfilePage.Badges)

	assert_true(profile._o86b19ff4.visible, "and shows on it")
	assert_eq(profile._o86b19ff4.text, tr("PROFILE_BADGE_COUNT") % [1, 7], 
		"one tier of seven: the ladder's three, the account family's one, and the ranks' two and one")

	profile.display_view({"own": true, "badges": [held("test_ladder", 0), held("test_secret", 0)]})

	assert_eq(profile._o86b19ff4.text, tr("PROFILE_BADGE_COUNT") % [1, 7], "a held secret counts on neither side")

	profile.display_view({"own": true, "badges": [held("test_ladder", 2), held("test_account", 1), held("test_member", 1)]})

	assert_eq(profile._o86b19ff4.text, tr("PROFILE_BADGE_COUNT") % [6, 7], 
		"the ladder and the rank each tier up to the one held, the account family its one")



func _o9a3210d0() -> void :
	var accuracy: Dictionary = _o73764a79("Test Accuracy")
	var mining: Dictionary = _o73764a79("Test Mining")

	accuracy.tiers[0].milestone.stat = "skill_level_accuracy"
	mining.tiers[0].milestone.stat = "skill_level_mining"
	Utils.profile_definitions.badges["test_accuracy"] = accuracy
	Utils.profile_definitions.badges["test_mining"] = mining
	Utils._o778be3cb += 1

	assert_eq(BadgeText._oc82a004c(accuracy), Enums.Skills.Accuracy, "a skill badge names its skill")
	assert_eq(BadgeText._oc82a004c(FAMILIES.test_ladder), -1, "and a family on any other statistic none")

	profile.display_view({"own": true, "badges": [held("test_mining", 0)]})

	assert_eq(profile._o86b19ff4.text, tr("PROFILE_BADGE_COUNT") % [1, 9], "both skills count for an account that trains every one")

	profile.display_view({"own": true, "account_type": Enums.AccountType.PacifistIronman, "badges": [held("test_mining", 0)]})

	assert_eq(profile._o86b19ff4.text, tr("PROFILE_BADGE_COUNT") % [1, 8], "a pacifist's leaves accuracy out")




func _o46cb11d2() -> void :
	var definitions: Dictionary = {"test_long": make_long_ladder(13)}

	definitions.merge(FAMILIES.duplicate(true))
	Utils.profile_definitions["badges"] = definitions
	Utils._o778be3cb += 1

	profile.display_view({"own": true, "badges": []})
	profile.select_page(Enums.ProfilePage.Badges)

	var long: Array[BadgeSlotElement] = _odd941622("test_long").get_slots()
	var ladder: Array[BadgeSlotElement] = _odd941622("test_ladder").get_slots()
	var account: Array[BadgeSlotElement] = _odd941622("test_account").get_slots()
	var member: Array[BadgeSlotElement] = _odd941622("test_member").get_slots()
	var given: Array[BadgeSlotElement] = _odd941622("test_given").get_slots()

	assert_eq(profile.focus_entry, long[0], "the pad lands on the first badge")
	assert_eq(long[0].focus_neighbor_right, long[1].get_path(), "right walks the row")
	assert_eq(long[1].focus_neighbor_left, long[0].get_path(), "and left walks it back")
	assert_eq(long[0].focus_neighbor_left, long[0].get_path(), "the page's left edge holds the pad")
	assert_eq(long[7].focus_neighbor_left, long[7].get_path(), "on every row")
	assert_eq(long[6].focus_neighbor_right, ladder[0].get_path(), "a row's end crosses to the nearest badge beside it")
	assert_eq(long[12].focus_neighbor_right, ladder[0].get_path(), "from either row onto the one row beside them")
	assert_eq(ladder[0].focus_neighbor_left, long[6].get_path(), "and back onto the end of the nearest row, the upper of two")
	assert_eq(ladder[2].focus_neighbor_right, ladder[2].get_path(), "the page's right edge holds the pad")
	assert_eq(long[3].focus_neighbor_bottom, long[9].get_path(), "down from the middle of seven lands in the middle of six")
	assert_eq(long[0].focus_neighbor_bottom, long[7].get_path(), "and from its start onto the nearest, the row's start")
	assert_eq(long[6].focus_neighbor_bottom, long[12].get_path(), "and from its end onto the row's end")
	assert_eq(long[12].focus_neighbor_top, long[5].get_path(), "up onto the nearest badge of the row above, the earlier of two")
	assert_eq(long[12].focus_neighbor_bottom, account[1].get_path(), "the last row runs on down into the section below")
	assert_eq(account[1].focus_neighbor_top, long[10].get_path(), "and up onto the badge nearest it")
	assert_eq(ladder[0].focus_neighbor_bottom, member[0].get_path(), "the right column runs down on its own")
	assert_eq(member[1].focus_neighbor_bottom, given[0].get_path(), "over a short last row onto its last section")
	assert_eq(given[0].focus_neighbor_bottom, given[0].get_path(), "the page's foot holds the pad")
	assert_eq(given[0].focus_neighbor_right, given[0].get_path(), "and so does a lone last section's end")
	assert_eq(long[0].focus_neighbor_top, profile.page_right_button.get_path(), "from the first row the pad climbs to the stepper")
	assert_eq(ladder[1].focus_neighbor_top, profile.page_right_button.get_path(), "in either column")


	await wait_process_frames(2)

	long[6].grab_focus()

	assert_eq(long[6].focus_neighbor_right, ladder[0].get_path(), "taking focus, a row's end points at the level row beside it")

	ladder[0].grab_focus()

	assert_has([long[6].get_path(), long[12].get_path()], ladder[0].focus_neighbor_left, 
		"and a row's start back at the end of the level row to its left")

	ladder[0].release_focus()
	profile.display_view({"badges": []})

	assert_eq(profile.focus_entry, profile.page_right_button, "an empty case lands on the stepper")


func _od6ef1b0d() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	var slot: BadgeSlotElement = _o54954c64("test_ladder", 0)

	profile.display_view({"own": true, "badges": [held("test_ladder", 0)], "display_name": "Rowan"})

	assert_same(_o54954c64("test_ladder", 0), slot, "the same slot, so the scroll and the pad stay put")



func _o8e057765() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	var section: BadgeFamilySection = _odd941622("test_ladder")
	var slot: BadgeSlotElement = _o54954c64("test_ladder", 0)
	var reordered: Dictionary = {}

	Utils.profile_definitions.badges.test_ladder.tiers.append({
		"icon": "interface/badges/wild_fishing_quantity/quantity_4", "milestone": {"stat": "wild_fish_caught", "minimum": 50}
	})
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	assert_eq(section.get_slots().size(), 3, "nothing moves until the version does")

	Utils._o778be3cb += 1
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	assert_same(_odd941622("test_ladder"), section, "the same section")
	assert_same(_o54954c64("test_ladder", 0), slot, "keeping its slots")
	assert_eq(section.get_slots().size(), 4, "with the new tier on the track")
	assert_eq(section._o1e611bbf.text, tr("PROFILE_BADGE_PROGRESS") % ["I", "IV"], "and counted in the readout")

	for key in ["test_given", "test_member", "test_account", "test_ladder", "test_secret"]:
		reordered[key] = Utils.profile_definitions.badges[key]

	Utils.profile_definitions["badges"] = reordered
	Utils._o778be3cb += 1
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	assert_eq(_oa87a53ee(), ["test_given", "test_member", "test_account", "test_ladder"] as Array[String], 
		"the sections follow the file")



func _oe9166b08() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)], "progress": {"wild_fish_caught": 3}})

	var section: BadgeFamilySection = _odd941622("test_ladder")
	var slot: BadgeSlotElement = _o54954c64("test_ladder", 1)
	var member_drawn: Array = _odd941622("test_member").drawn

	assert_true(section._o30748b0e.visible, "a ladder climbed on a statistic shows the bar to its next tier")
	assert_false(section.status_label.visible, "in place of a line")
	assert_eq(section.progress_label.text, tr("PROFILE_BADGE_PROGRESS") % ["3", "10"], "your number against the next minimum")
	assert_eq(section.progress_bar.value, 3.0, "which the bar fills to")
	assert_eq(section.progress_bar.max_value, 10.0, "out of the minimum")
	assert_true(section.progress_label.self_modulate.is_equal_approx(Color.WHITE.lerp(BadgeFamilySection._o2a86d060, 0.3)), 
		"its number three tenths of the way to green")

	profile.display_view({"own": true, "badges": [held("test_ladder", 0)], "progress": {"wild_fish_caught": 7}})

	assert_same(_odd941622("test_ladder"), section, "the same section")
	assert_same(_o54954c64("test_ladder", 1), slot, "and the same slots")
	assert_eq(section.progress_label.text, tr("PROFILE_BADGE_PROGRESS") % ["7", "10"], "with your new number")
	assert_true(section.progress_label.self_modulate.is_equal_approx(Color.WHITE.lerp(BadgeFamilySection._o2a86d060, 0.7)), 
		"greener as the minimum nears")
	_o55b51dbd(slot.tooltip.text, tr("PROFILE_TIP_PROGRESS") % "7", "which the next tier says too")
	assert_same(_odd941622("test_member").drawn, member_drawn, "a section none of whose numbers moved is not drawn again")




func _o4254046d() -> void :
	var statue: Dictionary = FAMILIES.test_ladder.duplicate(true)

	statue.currentStat = "test_ladder_current"
	Utils.profile_definitions["badges"]["test_ladder"] = statue
	Utils._o778be3cb += 1

	profile.display_view({
		"own": true, "badges": [held("test_ladder", 0)], "progress": {"wild_fish_caught": 7, "test_ladder_current": 2}
	})

	var section: BadgeFamilySection = _odd941622("test_ladder")

	assert_true(section._o30748b0e.visible, "the first bar shows")
	assert_eq(section.progress_label.text, tr("PROFILE_BADGE_PROGRESS_BEST") % ["7", "10"], "reading as your best")
	assert_true(section._oe8b30ca4.visible, "the second bar shows under it")
	assert_eq(section._oc256059e.text, tr("PROFILE_BADGE_PROGRESS_CURRENT") % ["2", "10"], "the number under way against the same tier")
	assert_eq(section._o0fe14c95.value, 2.0, "which the bar fills to")
	assert_eq(section._o0fe14c95.max_value, 10.0, "out of the same minimum")

	profile.display_view({"own": true, "badges": [held("test_ladder", 0)], "progress": {"wild_fish_caught": 7, "test_ladder_current": 0}})

	assert_eq(section._oc256059e.text, tr("PROFILE_BADGE_PROGRESS_CURRENT") % ["0", "10"], "a stretch that ended reads as nothing, in place")

	profile.display_view({"own": true, "badges": [held("test_ladder", 0)], "progress": {"wild_fish_caught": 7}})

	assert_false(section._oe8b30ca4.visible, "no second number, no second bar")
	assert_eq(section.progress_label.text, tr("PROFILE_BADGE_PROGRESS") % ["7", "10"], "and the first reads plain")

	profile.display_view({"badges": [held("test_ladder", 0)], "progress": {"wild_fish_caught": 7, "test_ladder_current": 2}})

	assert_false(section._oe8b30ca4.visible, "someone else's card shows neither bar")
	assert_false(section._o30748b0e.visible, "nor the first")


func _od62969b2() -> void :
	profile.display_view({"badges": [held("test_ladder", 0)]})

	var ladder: BadgeFamilySection = _odd941622("test_ladder")

	profile.display_view({"badges": [held("test_ladder", 1), held("test_secret", 0)]})

	assert_same(_odd941622("test_ladder"), ladder, "the section held already stays")
	assert_true(_o54954c64("test_ladder", 1).current, "lit at the tier now held")
	assert_false(_o54954c64("test_ladder", 0).current, "and no longer at the one before")
	assert_not_null(_odd941622("test_secret"), "the new one joins")

	profile.display_view({"badges": [held("test_secret", 0)]})

	assert_null(_odd941622("test_ladder"), "one no longer held leaves")
	assert_eq(get_sections().size(), 1, "the rest kept")



func _ocfbce36d() -> void :
	profile.display_view({"own": true, "badges": []})
	profile.select_page(Enums.ProfilePage.Overview)
	profile.display_view({"own": true, "badges": [held("test_ladder", 0)]})

	assert_true(_o54954c64("test_ladder", 0).lock_icon.visible, "off screen, the case stays as it was last drawn")
	assert_true(profile.badges_page.badges_stale, "marked to draw as it shows")

	profile.select_page(Enums.ProfilePage.Badges)

	assert_false(_o54954c64("test_ladder", 0).lock_icon.visible, "stepping onto it draws it")
	assert_false(profile.badges_page.badges_stale, "and nothing waits")



func _odf8c7778() -> void :
	profile.display_view({
		"own": true, "badges": [held("test_ladder", 2), held("test_member", 0), held("test_account", 1)]
	})

	assert_eq(_odd941622("test_ladder").status_label.text, tr("COMPLETED"), "a ladder climbed to its top says it is complete")
	assert_false(_odd941622("test_ladder")._o30748b0e.visible, "with no bar")
	assert_eq(_odd941622("test_ladder").status_label.self_modulate, BadgeFamilySection._o2a86d060, "in green")
	assert_eq(_odd941622("test_member").status_label.text, tr("PROFILE_TIP_WHILE_RANK"), "a rank badge follows the rank")
	assert_eq(_odd941622("test_member").status_label.self_modulate, Color.WHITE, "every other line in white")
	assert_eq(_odd941622("test_account").status_label.text, tr("PROFILE_TIP_WHILE_ACCOUNT") % "Test Hardcore", 
		"an account badge follows the mode")
	assert_eq(_odd941622("test_given").status_label.text, tr("PROFILE_TIP_LOCKED_GIVEN"), "and one not held says where it comes from")

	profile.display_view({"badges": [held("test_ladder", 0)]})

	var ladder: BadgeFamilySection = _odd941622("test_ladder")

	assert_false(ladder._o30748b0e.visible, "someone else's card carries no number of theirs")
	assert_false(ladder.status_label.visible, "nor the tier they have yet to reach")
	assert_eq(ladder.get_slots().size(), 1, "and its track shows only the tiers they hold")


func _of6a67510() -> void :
	var member: Dictionary = {"source": "rank", "slot": "staff", "tiers": [{}, {}]}
	var account: Dictionary = {"source": "account_type", "slot": "account", "tiers": [{}, {}]}

	assert_true(BadgeText._o40a426a3(member, {"tier": 1}, 0), "an admin is a moderator too")
	assert_false(BadgeText._o40a426a3(account, {"tier": 1}, 0), "an account type is not a step on the one before")



func _o797aff4f() -> void :
	var reordered: Dictionary = {}

	assert_eq(BadgeText.get_position("test_account"), 1, "the place the file writes it at")
	assert_eq(BadgeText._odafbd891, Utils._o778be3cb, "indexed at the definitions version")

	for key in ["test_secret", "test_given", "test_member", "test_account", "test_ladder"]:
		reordered[key] = FAMILIES[key]

	Utils.profile_definitions["badges"] = reordered

	assert_eq(BadgeText.get_position("test_account"), 1, "the index stands until the version moves")

	Utils._o778be3cb += 1

	assert_eq(BadgeText.get_position("test_account"), 3, "and follows the definitions once it does")
	assert_eq(BadgeText.get_position("no_such_family"), reordered.size(), "an unknown family after every known one")



func _o7ba4d930() -> void :
	assert_eq(BadgeText._occ6c17f7(["test_given", "no_such_family", "test_ladder", "test_member"]), 
		["test_ladder", "test_member", "test_given", "no_such_family"] as Array[String], "file order, the unknown one last")


func _o0d4f3302() -> void :
	var paid: Array[String] = BadgeText._o4138829d()
	var tiers: Array[String] = ["TIER_ONE", "TIER_TWO", "TIER_THREE"]

	assert_eq(paid, tiers, "the paid tiers")
	assert_same(BadgeText._o4138829d(), paid, "the same list every time")
	assert_true(BadgeText._ofaf4e327(FAMILIES.test_member), "a family on the paid tiers is the membership")
	assert_false(BadgeText._ofaf4e327(FAMILIES.test_given), "a given rank is not")




func _oa924bb21() -> void :
	use_section_families()

	assert_eq(BadgeText._o404feccb("test_skill_two"), SECTION, "a family in a section is listed under it")
	assert_eq(BadgeText._o404feccb("test_ladder"), "test_ladder", "and one on its own under its own key")
	assert_eq(BadgeText._o35eedaf7(SECTION), 
		["test_skill_one", "test_skill_two", "test_skill_secret", "test_skill_three"] as Array[String], "in file order")
	assert_eq(BadgeText.get_position(SECTION), BadgeText.get_position("test_skill_one"), "at its first family's place")
	assert_true(BadgeText._o35eedaf7("test_ladder").is_empty(), "a family's key names no section")




func _o7067b229() -> void :
	use_section_families()
	profile.display_view({"own": true, "badges": [held("test_skill_two", 0, EARNED_AT)]})

	var section: BadgeFamilySection = _odd941622(SECTION)
	var slots: Array[BadgeSlotElement] = section.get_slots()

	assert_eq(_oa87a53ee(), ["test_ladder", SECTION, "test_account", "test_member", "test_given"] as Array[String], 
		"one section, at its first family's place")
	assert_eq(section.name_label.text, tr(SECTION), "named by the section")
	assert_ne(tr(SECTION), SECTION, "in real copy")
	assert_eq(section._o1e611bbf.text, tr("PROFILE_BADGE_COUNT") % [1, 3], "one held of the three not secret")
	assert_eq(_o58483240(section), ["test_skill_one", "test_skill_two", "test_skill_three"] as Array[String], 
		"a badge a family in file order, the secret one hidden")
	assert_true(slots[1].current, "the one held is lit")
	assert_false(slots[1].marker.visible, "unframed, since a section is no ladder")
	assert_false(slots[1].lock_icon.visible, "in colour")
	assert_true(slots[0].lock_icon.visible, "one not held is locked")
	assert_false(slots[0].current, "and not lit")
	_o55b51dbd(slots[0].tooltip.text, "Test Skill One", "each badge keeps its own words")
	_o55b51dbd(slots[1].tooltip.text, tr("PROFILE_TIP_EARNED_ON") % profile._o5283490a(floori(EARNED_AT / 1000.0)), 
		"the one held with when it was earned")
	assert_eq(slots[0].focus_neighbor_right, slots[1].get_path(), "a pad walks the badges like a track")

	profile.display_view({"own": true, "badges": [held("test_skill_two", 0), held("test_skill_secret", 0)]})

	assert_eq(_o58483240(section), 
		["test_skill_one", "test_skill_two", "test_skill_secret", "test_skill_three"] as Array[String], "a secret joins once held")
	assert_eq(section._o1e611bbf.text, tr("PROFILE_BADGE_COUNT") % [2, 4], "and counts")



func _odb613528() -> void :
	use_section_families()
	profile.display_view({"badges": [held("test_ladder", 0), held("test_skill_three", 0), held("test_given", 0)]})

	var section: BadgeFamilySection = _odd941622(SECTION)

	assert_eq(_oa87a53ee(), ["test_ladder", SECTION, "test_given"] as Array[String], "the section at its first family's place")
	assert_eq(_o58483240(section), ["test_skill_three"] as Array[String], "with only the badge they hold")
	assert_true(section.get_slots()[0].current, "lit")
	assert_eq(section._o1e611bbf.text, tr("PROFILE_BADGE_COUNT") % [1, 3], "counted over the three not secret")

	profile.display_view({"badges": [held("test_ladder", 0)]})

	assert_null(_odd941622(SECTION), "holding none of it, the section leaves")



func _o2f9dd291() -> void :
	use_section_families()
	profile.display_view({"own": true, "badges": [held("test_skill_two", 0)]})

	var section: BadgeFamilySection = _odd941622(SECTION)
	var first: BadgeSlotElement = section.get_slots()[0]
	var line_key: String = SECTION + BadgeText._o4acb4964

	assert_eq(section.status_label.text, tr(line_key), "the line says how the badges are earned")
	assert_ne(tr(line_key), line_key, "in real copy")
	assert_false(section._o30748b0e.visible, "with no bar")

	profile.display_view({"own": true, "badges": [held("test_skill_one", 0), held("test_skill_two", 0)]})

	assert_same(_odd941622(SECTION), section, "the same section")
	assert_same(section.get_slots()[0], first, "keeping its slots")
	assert_true(first.current, "the badge earned lit")
	assert_false(first.lock_icon.visible, "in colour")
	assert_eq(section._o1e611bbf.text, tr("PROFILE_BADGE_COUNT") % [2, 3], "and counted")

	profile.display_view({
		"own": true, "badges": [held("test_skill_one", 0), held("test_skill_two", 0), held("test_skill_three", 0)]
	})

	assert_eq(section.status_label.text, tr("COMPLETED"), "every badge held completes it")
	assert_eq(section.status_label.self_modulate, BadgeFamilySection._o2a86d060, "in green")

	for key in ["test_skill_one", "test_skill_two", "test_skill_secret", "test_skill_three"]:
		Utils.profile_definitions.badges[key].section = "test_section_without_copy"

	Utils._o778be3cb += 1
	profile.display_view({"own": true, "badges": [held("test_skill_two", 0)]})

	assert_false(_odd941622("test_section_without_copy").status_label.visible, "a section with no line in the copy shows none")



func _o2edc2590() -> void :
	use_section_families()
	Resources._od2a96712()
	profile.display_view({"own": true, "icons": ["test_skill_two"], "badges": [held("test_skill_two", 0)]})

	var slots: Array[BadgeSlotElement] = _odd941622(SECTION).get_slots()
	var texture: Texture2D = slots[1].icon.texture

	assert_true(texture is AnimatedTexture, "the badge loops on its slot")
	assert_same(slots[0].icon.texture, texture, "as does every slot wearing the same art, in step")
	assert_same(profile.overview_page.name_icons.get_child(0).texture, texture, "and the card's name icon")
	assert_same(Utils._o51c6e871([{"family": "test_skill_two", "tier": 0}])[0], texture, 
		"and a nameplate's or a chat line's")

	Resources._od2a96712()





func _o9ab01ac4() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 1)]})

	var text: String = _o54954c64("test_ladder", 1).tooltip.text

	_o55b51dbd(text, "Test Angler II", "the tier's name with its numeral")
	_o55b51dbd(text, tr("PROFILE_TIP_TIER") % ["Test Angler", 2, 3], "where it stands on the ladder")
	_o55b51dbd(text, "Lands fish for the test.", "what it is")
	_o55b51dbd(text, tr("PROFILE_NEED_WILD_FISH_CAUGHT") % "10", "what earned it")
	_o55b51dbd(text, tr("PROFILE_TIP_UNDATED"), "undated from before the records")
	_o55b51dbd(text, 
		tr("PROFILE_TIP_NEXT_NEED") % ["Test Angler III", tr("PROFILE_NEED_WILD_FISH_CAUGHT") % "25"], 
		"what the next tier needs")
	assert_false(text.contains(tr("PROFILE_TIP_PROGRESS").replace("%s", "")), "no number of yours until the server sends it")


func _ob37d0861() -> void :
	profile.display_view({
		"own": true, "badges": [held("test_ladder", 0, EARNED_AT)], "progress": {"wild_fish_caught": 7}
	})

	var text: String = _o54954c64("test_ladder", 0).tooltip.text

	_o55b51dbd(text, tr("PROFILE_TIP_PROGRESS") % "7", "your number on it")
	_o55b51dbd(text, tr("PROFILE_TIP_EARNED_ON") % profile._o5283490a(floori(EARNED_AT / 1000.0)), "when it was earned")


func _o7ded4f47() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 2)]})

	_o55b51dbd(_o54954c64("test_ladder", 2).tooltip.text, tr("PROFILE_TIP_TOP"), "the top tier says so")



func _oc8df71a8() -> void :
	var view: Dictionary = {"badges": [held("test_ladder", 2), held("test_secret", 0)]}

	StateHub.profile.badges.assign([held("test_ladder", 0), held("test_secret", 0)])
	profile.display_view(view)

	var ladder_held: String = _o54954c64("test_ladder", 2).tooltip.text
	var secret_held: String = _o54954c64("test_secret", 0).tooltip.text

	StateHub.profile.badges.assign([])
	profile.display_view(view.duplicate(true))

	assert_eq(_o54954c64("test_ladder", 2).tooltip.text, ladder_held, "holding the badge yourself changes nothing")
	assert_eq(_o54954c64("test_secret", 0).tooltip.text, secret_held, "nor does not holding it")
	assert_false(ladder_held.contains(tr("PROFILE_TIP_TOP")), "their card does not look ahead for them")


func _o7ef61952() -> void :
	profile.display_view({"own": true, "badges": []})

	var ladder: String = _o54954c64("test_ladder", 0).tooltip.text

	_o55b51dbd(ladder, "Test Angler", "the family's name")
	_o55b51dbd(ladder, tr("PROFILE_TIP_LOCKED") % (tr("PROFILE_NEED_WILD_FISH_CAUGHT") % "1"), 
		"and what its first tier needs")
	_o55b51dbd(_o54954c64("test_member", 0).tooltip.text, tr("PROFILE_TIP_LOCKED_SUPPORTER"), 
		"a membership rank comes with a membership")
	_o55b51dbd(_o54954c64("test_given", 0).tooltip.text, tr("PROFILE_TIP_LOCKED_GIVEN"), 
		"another rank is the team's to give")
	_o55b51dbd(_o54954c64("test_account", 0).tooltip.text, tr("PROFILE_TIP_LOCKED_ACCOUNT"), 
		"an account type is picked at the start")



func _o56fff1f5() -> void :
	profile.display_view({"own": true, "badges": [held("test_ladder", 1, EARNED_AT)], "progress": {"wild_fish_caught": 12}})

	var passed: String = _o54954c64("test_ladder", 0).tooltip.text
	var ahead: String = _o54954c64("test_ladder", 2).tooltip.text

	_o55b51dbd(passed, "Test Angler I", "a tier passed names itself")
	_o55b51dbd(passed, tr("PROFILE_TIP_TIER") % ["Test Angler", 1, 3], "and its place on the ladder")
	_o55b51dbd(passed, tr("PROFILE_NEED_WILD_FISH_CAUGHT") % "1", "and what it took")
	assert_false(passed.contains(tr("PROFILE_TIP_UNDATED")), "with no date, which the card holds for the tier held alone")
	assert_false(passed.contains(tr("PROFILE_TIP_EARNED_ON").replace("%s", "")), "nor one of the tier held")
	_o55b51dbd(ahead, "Test Angler III", "a tier ahead names itself")
	_o55b51dbd(ahead, tr("PROFILE_NEED_WILD_FISH_CAUGHT") % "25", "and what it needs")
	_o55b51dbd(ahead, tr("PROFILE_TIP_PROGRESS") % "12", "with your number beside the next one")

	profile.display_view({"badges": [held("test_ladder", 1)], "progress": {"wild_fish_caught": 12}})

	for slot in _odd941622("test_ladder").get_slots():
		assert_false(slot.tooltip.text.contains(tr("PROFILE_TIP_PROGRESS") % "12"), "someone else's card never words a number as yours")



func _o2dfb0bab() -> void :
	profile.display_view({"own": true, "badges": [held("test_member", 0), held("test_account", 1)]})

	var member: String = _o54954c64("test_member", 0).tooltip.text
	var account: String = _o54954c64("test_account", 1).tooltip.text

	_o55b51dbd(member, "Test Tier One", "a named tier reads by its name")
	_o55b51dbd(member, tr("PROFILE_TIP_WHILE_RANK"), "a rank badge follows the rank")
	assert_false(member.contains(tr("PROFILE_TIP_UNDATED")), "with no date")
	assert_false(member.contains(tr("PROFILE_TIP_NEXT").replace("%s.", "")), "and no next tier")
	_o55b51dbd(account, tr("PROFILE_TIP_WHILE_ACCOUNT") % "Test Hardcore", "an account badge follows the mode")
	assert_false(account.contains(tr("PROFILE_TIP_TIER") % ["Test Account", 2, 2]), "and is no ladder to count")





func _oc534417e() -> void :
	Utils.profile_definitions["badges"]["test_sale"] = _o54e9cc32.duplicate(true)
	Utils._o778be3cb += 1

	profile.display_view({"own": true, "badges": []})

	_o55b51dbd(_o54954c64("test_sale", 0).tooltip.text, tr("PROFILE_TIP_LOCKED_PURCHASE"), "one not held comes with a store purchase")
	assert_eq(_odd941622("test_sale").status_label.text, tr("PROFILE_TIP_LOCKED_PURCHASE"), "and so does the line under it")

	profile.display_view({"own": true, "badges": [held("test_sale", 0, EARNED_AT)]})

	var text: String = _o54954c64("test_sale", 0).tooltip.text

	_o55b51dbd(text, "Bought in the test sale.", "the description names the sale")
	_o55b51dbd(text, tr("PROFILE_TIP_PURCHASE"), "a purchase brought it")
	_o55b51dbd(text, tr("PROFILE_TIP_EARNED_ON") % profile._o5283490a(floori(EARNED_AT / 1000.0)), "dated by the purchase")
	assert_false(text.contains(tr("PROFILE_TIP_TOP")), "with no ladder to climb")
	assert_eq(_odd941622("test_sale").status_label.text, tr("PROFILE_TIP_PURCHASE"), "the line under it says a purchase brought it")


func _o94cd17b0() -> void :
	assert_eq(BadgeText._o043e1647(_o54e9cc32, 0), tr("PROFILE_TIP_PURCHASE"), "how a held one was earned")
	assert_eq(BadgeText._o9cfecd88(_o54e9cc32), tr("PROFILE_TIP_LOCKED_PURCHASE"), "what starting one takes")
	assert_eq(BadgeText._o3029afb0({"source": "purchase", "value": ["k.test.sale"], "from": "2026-01-01"}), 
		tr("PROFILE_TIP_LOCKED_PURCHASE"), "a frame or a banner sold the same way")
	assert_eq(BadgeText._oe5cc7082(_o54e9cc32, 0), "", "no statistic or achievement to word")
	assert_false(BadgeText._o61965ab9(_o54e9cc32), "nothing is climbed to reach it")


func _o424ad355() -> void :
	var saved_locale: String = TranslationServer.get_locale()
	var english: Dictionary = {}

	TranslationServer.set_locale("en")

	for key in _obfc0e3aa:
		english[key] = tr(key)

		assert_ne(english[key], key, "%s has English" % key)

	for locale in _o4ebdf3f4:

		Modules.ensure_locale_loaded(locale)
		TranslationServer.set_locale(locale)

		assert_true(Modules.loaded_locales.has(TranslationServer.standardize_locale(locale)), "the client ships %s" % locale)

		for key in _obfc0e3aa:
			assert_ne(tr(key), english[key], "%s is translated for %s" % [key, locale])

	TranslationServer.set_locale(saved_locale)






func _o64949c21() -> void :
	assert_eq(BadgeText._o6a41fea5(_o0fa2f85b, held("test_booster", 0)), tr("PROFILE_TIP_WHILE_DISCORD_BOOST"), 
		"a held one follows the boost")
	assert_eq(BadgeText._o9cfecd88(_o0fa2f85b), tr("PROFILE_TIP_LOCKED_DISCORD_BOOST"), "one not held says how to get it")
	assert_eq(BadgeText._o043e1647(_o0fa2f85b, 0), "", "and names no requirement of its own")
	assert_false(BadgeText._o61965ab9(_o0fa2f85b), "nothing is climbed to reach it")
	assert_false(BadgeText._oc2b2f710(_o0fa2f85b), "it is held while the boost lasts")
	assert_eq(Enums.UnlockSource.DiscordBoost, Enums.UnlockSource.Purchase + 1, "mirroring the server's ordinal")

	for key in _o19f2cd43:
		assert_ne(tr(key), key, "%s has English" % key)



func _obc20e7fb() -> void :
	Utils.profile_definitions["badges"]["test_booster"] = _o0fa2f85b.duplicate(true)
	Utils._o778be3cb += 1

	profile.display_view({"own": true, "badges": []})

	assert_eq(_odd941622("test_booster").status_label.text, tr("PROFILE_TIP_LOCKED_DISCORD_BOOST"), "the line says how to get one")
	_o55b51dbd(_o54954c64("test_booster", 0).tooltip.text, tr("PROFILE_TIP_LOCKED_DISCORD_BOOST"), "and so does its tooltip")

	profile.display_view({"own": true, "badges": [held("test_booster", 0, EARNED_AT)]})

	var slot: BadgeSlotElement = _o54954c64("test_booster", 0)

	assert_eq(_odd941622("test_booster").status_label.text, tr("PROFILE_TIP_WHILE_DISCORD_BOOST"), "held, it follows the boost")
	_o55b51dbd(slot.tooltip.text, tr("PROFILE_TIP_WHILE_DISCORD_BOOST"), "and its tooltip says so")
	assert_false(slot.tooltip.text.contains(tr("PROFILE_TIP_EARNED_ON").replace("%s", "")), "with no date")
	assert_false(slot.tooltip.text.contains(tr("PROFILE_TIP_TOP")), "and no tier to climb to")
	assert_true(slot.icon.texture is AnimatedTexture, "on its looping art")





func _ob024d1a4() -> void :
	profile.select_page(Enums.ProfilePage.Overview)
	profile.display_view({
		"own": true, 
		"badges": [
			held("test_ladder", 2, EARNED_AT), held("test_secret", 0, EARNED_AT + 86400000), 
			held("test_member", 1, EARNED_AT + 172800000), held("test_given", 0)
		]
	})

	var overview: ProfileOverview = profile.overview_page
	var shown: Array[String] = []

	for entry in overview._oa6581f66:

		if entry.visible:
			shown.append((entry.get_node("Lines/Name") as Label).text)

	assert_true(overview.recent.visible, "the row shows")
	assert_eq(overview._o29b17080.text, tr("PROFILE_RECENT_UNLOCKS"), "under its caption")
	assert_eq(shown, ["Test Secret", "Test Angler III"], "newest first, a rank and an undated badge left out")
	assert_eq((overview._oa6581f66[0].get_node("Lines/Date") as Label).text, 
		profile._o5283490a(floori((EARNED_AT + 86400000) / 1000.0)), "each with its day")

	profile.display_view({"own": true, "badges": [held("test_given", 0)]})

	assert_false(overview.recent.visible, "nothing dated leaves the row out")



func _o97bf13fa() -> void :
	profile.display_view({
		"badges": [
			held("test_ladder", 0), held("test_given", 0), held("test_member", 1), held("test_account", 0), 
			held("no_such_family", 0)
		]
	})

	var shown: Array[String] = []

	for slot in profile.overview_page.featured_slots:
		shown.append(slot.family)

	assert_eq(shown, ["test_member", "test_given", "test_account"], "the two tops in file order, then half a ladder")
	assert_eq(profile.overview_page.featured_count_label.text, tr("PROFILE_BADGES_TOTAL") % 5, "the count reads every held badge")



func _oa3bcc09d() -> void :
	profile.display_view({
		"featured": ["test_member", "no_longer_held", "test_member"], 
		"badges": [held("test_ladder", 0), held("test_given", 0), held("test_member", 0)]
	})

	var shown: Array[String] = []

	for slot in profile.overview_page.featured_slots:
		shown.append(slot.family)

	assert_eq(shown, ["test_member", "test_given", "test_ladder"], "the pin, then the rest by how far they climbed")

	profile.display_view({"badges": []})

	for slot in profile.overview_page.featured_slots:
		assert_eq(slot.family, "", "an empty row is bare beds")
		assert_null(slot.icon.texture, "with no art")
		assert_eq(slot.tooltip.text, "", "and nothing to say")



func _o2e28006c() -> void :
	profile.display_view({
		"icons": ["test_account", "no_longer_held", "test_ladder"], 
		"badges": [held("test_account", 1), held("test_ladder", 2)]
	})

	var rects: Array[Node] = profile.overview_page.name_icons.get_children()

	assert_true(profile.overview_page.name_icons.visible, "the row shows")
	assert_eq(rects[0].texture, load("res://images/sprites/crowns/hardcore_ironman.png"), "the account tier held")
	assert_eq(rects[1].texture, load("res://images/interface/badges/wild_fishing_quantity/quantity_3.png"), 
		"the ladder tier held, the family not held skipped")
	assert_false(rects[2].visible, "the rest wait")

	profile.display_view({"badges": []})

	assert_false(profile.overview_page.name_icons.visible, "no icons take no room")
