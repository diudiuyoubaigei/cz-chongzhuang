class_name ProfileBadges

extends NinePatchRect











@onready var _o5858e937: ScrollContainer = $"Scroll"
@onready var _o8997363e: GridContainer = $"Scroll/List/Grid"


@onready var badge_intro_label: Label = $"Scroll/List/Intro"


@onready var _o88bff36a: Label = $"Empty"


@onready var card: Profile = owner as Profile






var view: Dictionary:
	get:
		return card.view


var _o03a32e32: PackedScene = preload("res://resources/profile/badge_family_section.tscn")


var _ofab3206b: Array = []



var _oe9cea80e: Dictionary = {}


var badges_stale: bool = false








const _o99eccf82: Color = Color(1, 1, 0, 1)
const _o129ff027: Color = Color(1, 0.85, 0.4, 1)







func _ready() -> void :
	visibility_changed.connect(handle_visibility_changed)







func display_badge(slot: BadgeSlotElement, key: String) -> void :
	var family: Dictionary = BadgeText._o64a901df(key)
	var entry: Dictionary = BadgeText._o3968c4c1(view.get("badges", []), key)
	var locked: bool = entry.is_empty()
	var tier: int = 0 if locked else BadgeText._o5e1bed2e(family, int(entry.get("tier", 0)))
	var numeral: String = "" if locked else BadgeText._o8927ffcb(family, tier)

	slot.display(key, BadgeText._o5cdbf949(family, tier), numeral, locked, _o3790521a(key, entry))





func _oeafbabd7() -> void :

	if not is_visible_in_tree():
		badges_stale = true

		return

	badges_stale = false

	var own: bool = view.get("own", false)
	var badges: Array = view.get("badges", [])
	var state: Array = [
		own, badges, view.get("progress", {}), StateHub.profile.badges, Utils._o778be3cb, 
		TranslationServer.get_locale()
	]


	if state == _ofab3206b:
		return


	_ofab3206b = state.duplicate(true)

	var first_slot: BadgeSlotElement = _o6d918557(_oa82f8097())


	if own:
		badge_intro_label.text = tr("PROFILE_BADGES_EMPTY_OWN" if badges.is_empty() else "PROFILE_BADGES_LADDERS_INTRO")

	else:
		badge_intro_label.text = tr("PROFILE_BADGES_OTHER_INTRO")


	_o5858e937.visible = first_slot != null
	_o88bff36a.visible = first_slot == null
	_o88bff36a.text = tr("PROFILE_BADGES_EMPTY_OWN" if own else "PROFILE_BADGES_EMPTY_OTHER")

	card._o5961ee23(Enums.ProfilePage.Badges, first_slot)


func handle_visibility_changed() -> void :

	if not badges_stale or not is_visible_in_tree():
		return

	_oeafbabd7()







func _o6d918557(case: Array[String]) -> BadgeSlotElement:
	for key in _oe9cea80e.keys():

		if not key in case:
			free_badge_node(_oe9cea80e[key])
			_oe9cea80e.erase(key)

	for index in case.size():
		var section: BadgeFamilySection = _o2ac8166e(case[index])

		_o8997363e.move_child(section, index)
		_of4a5eb84(section, case[index])

	_o7055d703()

	for section in get_sections():

		if not section.get_slots().is_empty():
			return section.get_slots()[0]

	return null




func _o2ac8166e(key: String) -> BadgeFamilySection:

	if _oe9cea80e.has(key):
		return _oe9cea80e[key]

	var section: BadgeFamilySection = _o03a32e32.instantiate() as BadgeFamilySection


	section.name = key.validate_node_name().to_pascal_case()
	section.family = key

	_o8997363e.add_child(section)
	section.badge_focused.connect(_o46d0c30a.bind(section))

	_oe9cea80e[key] = section

	return section


func get_sections() -> Array[BadgeFamilySection]:
	var sections: Array[BadgeFamilySection] = []

	sections.assign(_o8997363e.get_children())

	return sections





func _o7055d703() -> void :
	var sections: Array[BadgeFamilySection] = get_sections()
	var across: int = _o8997363e.columns

	for index in sections.size():

		var side: int = index % across
		var beside_left: BadgeFamilySection = sections[index - 1] if side > 0 else null
		var beside_right: BadgeFamilySection = sections[index + 1] if side < across - 1 and index + 1 < sections.size() else null
		var above: BadgeFamilySection = sections[index - across] if index >= across else null

		_oc1cdc186(sections[index], beside_left, beside_right, above, _o48d07054(sections, index))

	UIManager._ocede837d(card)






func _o48d07054(sections: Array[BadgeFamilySection], index: int) -> BadgeFamilySection:
	var across: int = _o8997363e.columns


	if index + across < sections.size():
		return sections[index + across]


	if index - index % across + across < sections.size():
		return sections.back()

	return null










func _oc1cdc186(section: BadgeFamilySection, beside_left: BadgeFamilySection, beside_right: BadgeFamilySection, 
		above: BadgeFamilySection, below: BadgeFamilySection) -> void :
	var slots: Array[BadgeSlotElement] = section.get_slots()
	var rows: int = section.get_rows()

	for index in slots.size():
		var slot: BadgeSlotElement = slots[index]
		var row: int = floori(float(index) / BadgeFamilySection._o91938436)
		var place: int = index % BadgeFamilySection._o91938436
		var offset: float = section._o6c0ac228(index)


		if place > 0:
			slot.focus_neighbor_left = slots[index - 1].get_path()
		else:
			slot.focus_neighbor_left = _o98fba880(beside_left, section._o7d26c1c9(row), BadgeFamilySection._o91938436, slot)


		if place < section.get_row_size(row) - 1:
			slot.focus_neighbor_right = slots[index + 1].get_path()
		else:
			slot.focus_neighbor_right = _o98fba880(beside_right, section._o7d26c1c9(row), 0, slot)


		if row > 0:
			slot.focus_neighbor_top = section._oa0ee77a8(row - 1, offset).get_path()


		elif above == null:
			slot.focus_neighbor_top = card.page_right_button.get_path()
		else:
			slot.focus_neighbor_top = _o59f73fcc(above._oa0ee77a8(above.get_rows() - 1, offset), slot)


		if row < rows - 1:
			slot.focus_neighbor_bottom = section._oa0ee77a8(row + 1, offset).get_path()
		elif below == null:
			slot.focus_neighbor_bottom = slot.get_path()
		else:
			slot.focus_neighbor_bottom = _o59f73fcc(below._oa0ee77a8(0, offset), slot)


		slot.focus_previous = ^"" if index == 0 else slots[index - 1].get_path()
		slot.focus_next = ^"" if index == slots.size() - 1 else slots[index + 1].get_path()







func _o46d0c30a(slot: BadgeSlotElement, section: BadgeFamilySection) -> void :
	var sections: Array[BadgeFamilySection] = get_sections()
	var index: int = sections.find(section)
	var side: int = index % _o8997363e.columns


	if slot.get_index() == 0 and side > 0:
		slot.focus_neighbor_left = _o59f73fcc(_o0eace524(sections[index - 1], slot, false), slot)


	if slot.get_index() == slot.get_parent().get_child_count() - 1 and side < _o8997363e.columns - 1 and index + 1 < sections.size():
		slot.focus_neighbor_right = _o59f73fcc(_o0eace524(sections[index + 1], slot, true), slot)







func _o0eace524(beside: BadgeFamilySection, slot: Control, start: bool) -> BadgeSlotElement:
	var middle: float = slot.get_global_rect().get_center().y
	var nearest: Node = null
	var distance: float = INF

	for row in beside.track.get_children():
		var gap: float = absf((row as Control).get_global_rect().get_center().y - middle)


		if gap < distance - 0.5:
			nearest = row
			distance = gap


	if nearest == null:
		return null

	return nearest.get_child(0 if start else nearest.get_child_count() - 1) as BadgeSlotElement








func _o98fba880(beside: BadgeFamilySection, row_offset: float, place: int, fallback: Control) -> NodePath:

	if beside == null:
		return fallback.get_path()

	return _o59f73fcc(beside._o363dda39(beside._o1654d090(row_offset), place), fallback)





func _o59f73fcc(slot: BadgeSlotElement, fallback: Control) -> NodePath:
	return fallback.get_path() if slot == null else slot.get_path()







func _of4a5eb84(section: BadgeFamilySection, key: String) -> void :
	var members: Array[String] = BadgeText._o35eedaf7(key)


	if not members.is_empty():
		draw_shared_section(section, key, members)

		return

	var family: Dictionary = BadgeText._o64a901df(key)
	var entry: Dictionary = BadgeText._o3968c4c1(view.get("badges", []), key)
	var drawn: Array = [
		entry, view.get("own", false), _o17dec2c3(family), BadgeText._o3968c4c1(StateHub.profile.badges, key), 
		Utils._o778be3cb, TranslationServer.get_locale()
	]


	if drawn == section.drawn:
		return

	section.drawn = drawn.duplicate(true)


	if family.is_empty():
		section.set_heading(tr("PROFILE_BLOCK_UNKNOWN"), tr("PROFILE_BADGE_EARNED"))
		section._o782a84db(1)
		section.get_slots()[0].display(key, null, "", false, "")
		section.get_slots()[0].set_current(false)
		section.show_line("")

		return

	var held: int = -1 if entry.is_empty() else BadgeText._o5e1bed2e(family, int(entry.get("tier", 0)))
	var shown: Array[int] = []

	for tier in BadgeText._o28dcbb0c(family).size():

		if view.get("own", false) or BadgeText._o40a426a3(family, entry, tier):
			shown.append(tier)

	section.set_heading(BadgeText._o15703203(family), BadgeText._ob179949d(family, entry))
	section._o782a84db(shown.size())

	var slots: Array[BadgeSlotElement] = section.get_slots()


	var marked: bool = view.get("own", false) and BadgeText._o51138117(family)

	for index in shown.size():
		var tier: int = shown[index]
		var numeral: String = BadgeText._o8927ffcb(family, tier) if tier == held else ""

		slots[index].display(key, BadgeText._o5cdbf949(family, tier), numeral, not BadgeText._o40a426a3(family, entry, tier), 
			_o8d662753(key, entry, tier))
		slots[index].set_current(tier == held, marked)

	_o3f360347(section, family, entry)









func draw_shared_section(section: BadgeFamilySection, key: String, members: Array[String]) -> void :
	var badges: Array = view.get("badges", [])
	var drawn: Array = [view.get("own", false), Utils._o778be3cb, TranslationServer.get_locale()]
	var listed: Array[String] = []
	var held: int = 0
	var total: int = 0

	for member in members:
		drawn.append([
			BadgeText._o3968c4c1(badges, member), _o17dec2c3(BadgeText._o64a901df(member)), 
			BadgeText._o3968c4c1(StateHub.profile.badges, member)
		])


	if drawn == section.drawn:
		return

	section.drawn = drawn.duplicate(true)

	for member in members:

		held += 0 if BadgeText._o3968c4c1(badges, member).is_empty() else 1
		total += 1 if _ob86c6857(member) else 0


		if _o88bea6f6(member):
			listed.append(member)

	section.set_heading(BadgeText._o988b3fa5(key), tr("PROFILE_BADGE_COUNT") % [held, total])
	section._o782a84db(listed.size())

	var slots: Array[BadgeSlotElement] = section.get_slots()

	for index in listed.size():
		display_badge(slots[index], listed[index])
		slots[index].set_current( not BadgeText._o3968c4c1(badges, listed[index]).is_empty())


	if held == total:
		section._ob081b655()

	elif view.get("own", false):
		section.show_line(BadgeText._oddccc855(key))
	else:
		section.show_line("")









func _o3f360347(section: BadgeFamilySection, family: Dictionary, entry: Dictionary) -> void :
	var next: int = 0 if entry.is_empty() else BadgeText._o5e1bed2e(family, int(entry.get("tier", 0))) + 1


	if not BadgeText._o61965ab9(family):
		section.show_line(BadgeText._o6a41fea5(family, entry))

		return


	if next >= BadgeText._o28dcbb0c(family).size():
		section._ob081b655()

		return


	if not view.get("own", false):
		section.show_line("")

		return

	var milestone: Dictionary = BadgeText._o55425607(family, next)
	var stat: String = str(milestone.get("stat", ""))
	var progress: Dictionary = view.get("progress", {})


	if stat.is_empty() or not progress.has(stat):
		section.show_line(BadgeText._o8c2a0ab1(family, next))

		return

	var value: int = int(progress[stat])
	var goal: int = int(milestone.get("minimum", 0))
	var current: String = str(family.get("currentStat", ""))
	var paired: bool = not current.is_empty() and progress.has(current)


	section._o84321117(value, goal, tr("PROFILE_BADGE_PROGRESS_BEST" if paired else "PROFILE_BADGE_PROGRESS") % [
		Utils._o81c2a15e(stat, value), Utils._o81c2a15e(stat, goal)
	])


	if not paired:
		return

	var now: int = int(progress[current])


	section._oee443459(now, goal, tr("PROFILE_BADGE_PROGRESS_CURRENT") % [
		Utils._o81c2a15e(stat, now), Utils._o81c2a15e(stat, goal)
	])





func _o17dec2c3(family: Dictionary) -> Dictionary:
	var progress: Dictionary = view.get("progress", {})
	var numbers: Dictionary = {}
	var current: String = str(family.get("currentStat", ""))

	for tier in BadgeText._o28dcbb0c(family).size():
		var stat: String = str(BadgeText._o55425607(family, tier).get("stat", ""))


		if progress.has(stat):
			numbers[stat] = progress[stat]


	if progress.has(current):
		numbers[current] = progress[current]

	return numbers




func free_badge_node(node: Node) -> void :
	node.get_parent().remove_child(node)
	node.queue_free()




func _oa82f8097() -> Array[String]:
	var badges: Array = view.get("badges", [])
	var definitions: Dictionary = Utils.profile_definitions.get("badges", {})
	var keys: Array[String] = []

	for key in definitions:
		var case_key: String = BadgeText._o404feccb(key)


		if not _o88bea6f6(key) or case_key in keys:
			continue

		keys.append(case_key)

	for entry in badges:

		var key: String = str(entry.get("family", "")) if entry is Dictionary else ""


		if not key.is_empty() and not definitions.has(key) and not key in keys:
			keys.append(key)

	return BadgeText._occ6c17f7(keys)





func _o88bea6f6(key: String) -> bool:
	return not BadgeText._o3968c4c1(view.get("badges", []), key).is_empty()\
	or (view.get("own", false) and not BadgeText._o64a901df(key).get("secret", false))





func _ob86c6857(key: String) -> bool:
	return not BadgeText._o64a901df(key).get("secret", false)\
	or not BadgeText._o3968c4c1(view.get("badges", []), key).is_empty()





func _ocd05dd62(key: String) -> bool:
	var family: Dictionary = BadgeText._o64a901df(key)

	return not family.get("secret", false) and not BadgeText._o8f66ee3d(family, int(view.get("account_type", 0)))


func _oe4833ffa() -> int:
	var badges: Array = view.get("badges", [])
	var earned: int = 0

	for key in Utils.profile_definitions.get("badges", {}):

		if _ocd05dd62(key):
			earned += BadgeText._o0d2d9029(BadgeText._o64a901df(key), BadgeText._o3968c4c1(badges, key))

	return earned




func _o357f82e2() -> int:
	var total: int = 0

	for key in Utils.profile_definitions.get("badges", {}):
		var family: Dictionary = BadgeText._o64a901df(key)


		if _ocd05dd62(key):
			total += BadgeText._o0d2d9029(family, {"family": key, "tier": BadgeText._o28dcbb0c(family).size() - 1})

	return total








func _o8d662753(key: String, entry: Dictionary, tier: int) -> String:
	var family: Dictionary = BadgeText._o64a901df(key)
	var held: int = -1 if entry.is_empty() else BadgeText._o5e1bed2e(family, int(entry.get("tier", 0)))
	var earned: bool = BadgeText._o40a426a3(family, entry, tier)
	var lines: Array[String] = []


	if tier == held:
		return _o3790521a(key, entry)

	add_tooltip_line(lines, BadgeText._o0b1c691b(family, tier), _o99eccf82 if earned else ProfileOverview._obe43e846)


	if BadgeText._o51138117(family):
		add_tooltip_line(lines, tr("PROFILE_TIP_TIER") % [
			BadgeText._o15703203(family), tier + 1, BadgeText._o28dcbb0c(family).size()
		], ProfileOverview._obe43e846)

	add_tooltip_line(lines, BadgeText.get_description(family, tier))


	if earned:
		add_tooltip_line(lines, BadgeText._o043e1647(family, tier))

		return "\n".join(lines)

	add_tooltip_line(lines, _o1af20a4e(family, entry, tier), _o129ff027)

	var progress: String = _o09883fbe(family, tier) if view.get("own", false) and tier == held + 1 else ""


	if not progress.is_empty():
		add_tooltip_line(lines, tr("PROFILE_TIP_PROGRESS") % progress, ProfileOverview._oeea02d0a)

	return "\n".join(lines)







func _o1af20a4e(family: Dictionary, entry: Dictionary, tier: int) -> String:

	if not BadgeText._o61965ab9(family) or (entry.is_empty() and tier == 0):
		return BadgeText._o9cfecd88(family)

	return BadgeText._oe5cc7082(family, tier)








func _o3790521a(key: String, entry: Dictionary) -> String:
	var family: Dictionary = BadgeText._o64a901df(key)
	var lines: Array[String] = []


	if family.is_empty():
		return ""


	if entry.is_empty():
		add_tooltip_line(lines, BadgeText._o15703203(family), ProfileOverview._obe43e846)
		add_tooltip_line(lines, BadgeText.get_description(family, 0))
		add_tooltip_line(lines, BadgeText._o9cfecd88(family), _o129ff027)

		return "\n".join(lines)

	var tier: int = BadgeText._o5e1bed2e(family, int(entry.get("tier", 0)))

	add_tooltip_line(lines, BadgeText._o0b1c691b(family, tier), _o99eccf82)


	if BadgeText._o51138117(family):
		add_tooltip_line(lines, tr("PROFILE_TIP_TIER") % [
			BadgeText._o15703203(family), tier + 1, BadgeText._o28dcbb0c(family).size()
		], ProfileOverview._obe43e846)

	add_tooltip_line(lines, BadgeText.get_description(family, tier))
	add_tooltip_line(lines, BadgeText._o043e1647(family, tier))
	add_tooltip_line(lines, _o5cbb446a(family, tier, entry), ProfileOverview._obe43e846)


	if view.get("own", false):
		for line in _o8ccc8597(family, tier):
			add_tooltip_line(lines, line, ProfileOverview._oeea02d0a)

	return "\n".join(lines)






func add_tooltip_line(lines: Array[String], text: String, colour: Color = ProfileOverview._o071cbb92) -> void :

	if text.is_empty():
		return


	if colour == ProfileOverview._o071cbb92:
		lines.append(text)

		return

	lines.append("[color=#%s]%s[/color]" % [colour.to_html(false), text])







func _o5cbb446a(family: Dictionary, tier: int, entry: Dictionary) -> String:
	var completed: int = int(entry.get("completed", 0))

	match str(family.get("source", "achievement")):

		"account_type":
			return tr("PROFILE_TIP_WHILE_ACCOUNT") % BadgeText._o0b1c691b(family, tier)


		"rank":
			return tr("PROFILE_TIP_WHILE_RANK")


		"default":
			return ""


		"discord_boost":
			return BadgeText._o6a41fea5(family, entry)


	if completed <= 0:
		return tr("PROFILE_TIP_UNDATED")

	return tr("PROFILE_TIP_EARNED_ON") % card._o5283490a(floori(completed / 1000.0))






func _o8ccc8597(family: Dictionary, tier: int) -> Array[String]:

	if not BadgeText._o61965ab9(family):
		return []


	if tier >= BadgeText._o28dcbb0c(family).size() - 1:
		return [tr("PROFILE_TIP_TOP")]

	var lines: Array[String] = [BadgeText._o8c2a0ab1(family, tier + 1)]
	var progress: String = _o09883fbe(family, tier + 1)


	if not progress.is_empty():
		lines.append(tr("PROFILE_TIP_PROGRESS") % progress)

	return lines






func _o09883fbe(family: Dictionary, tier: int) -> String:
	var stat: String = str(BadgeText._o55425607(family, tier).get("stat", ""))
	var progress: Dictionary = view.get("progress", {})


	if stat.is_empty() or not progress.has(stat):
		return ""

	return Utils._o81c2a15e(stat, int(progress[stat]))
