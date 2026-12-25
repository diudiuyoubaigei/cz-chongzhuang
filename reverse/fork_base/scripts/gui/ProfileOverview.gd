class_name ProfileOverview

extends VBoxContainer











@onready var banner: ProfileBanner = $"Banner"


@onready var avatar: PlayerPreview = $"Banner/Row/Avatar"



@onready var name_icons: NameIconRow = $"Banner/Row/Identity/Lines/Name Row/Icons"
@onready var name_label: Label = $"Banner/Row/Identity/Lines/Name Row/Name"
@onready var _oa66f5445: Label = $"Banner/Row/Identity/Lines/Account Type"
@onready var guild_label: Label = $"Banner/Row/Identity/Lines/Guild"
@onready var status_label: Label = $"Banner/Row/Identity/Lines/Status"


@onready var featured_slots: Array[BadgeSlotElement] = [
	$"Featured/Row/Slot 1", 
	$"Featured/Row/Slot 2", 
	$"Featured/Row/Slot 3"
]


@onready var featured_count_label: Label = $"Featured/Row/Readout/Lines/Count"
@onready var _obb0fc639: Label = $"Featured/Row/Readout/Lines/Hint"



@onready var recent: PanelContainer = $"Recent"
@onready var _o29b17080: Label = $"Recent/Row/Caption"
@onready var _oa6581f66: Array[HBoxContainer] = [
	$"Recent/Row/Entry 1", 
	$"Recent/Row/Entry 2", 
	$"Recent/Row/Entry 3"
]


@onready var board: GridContainer = $"Board"


@onready var card: Profile = owner as Profile






var view: Dictionary:
	get:
		return card.view


var value_role: StringName






const _oe49dc0c4: Array[int] = [
	Enums.ProfileBlock.TotalLevel, 
	Enums.ProfileBlock.CombatLevel, 
	Enums.ProfileBlock.Quests, 
	Enums.ProfileBlock.Achievements, 
	Enums.ProfileBlock.CollectionLog, 
	Enums.ProfileBlock.Playtime
]


const _o588be57f: Array[String] = [
	"PROFILE_BLOCK_TOTAL_LEVEL", 
	"PROFILE_BLOCK_COMBAT_LEVEL", 
	"PROFILE_BLOCK_QUESTS", 
	"PROFILE_BLOCK_ACHIEVEMENTS", 
	"PROFILE_BLOCK_COLLECTION_LOG", 
	"PROFILE_BLOCK_PLAYTIME", 
	"PROFILE_BLOCK_MEMBER_SINCE", 
	"PROFILE_BLOCK_GUILD", 
	"PROFILE_BLOCK_PVP", 
	"PROFILE_BLOCK_FISHING", 
	"PROFILE_BLOCK_COLOSSEUM", 
	"PROFILE_BLOCK_ADVENTURING"
]



const _o9b030ed2: Array[Texture2D] = [
	preload("res://images/interface/icons/star.png"), 
	preload("res://images/interface/skills/accuracy.png"), 
	preload("res://images/sprites/items/book.png"), 
	preload("res://images/interface/achievements/medal.png"), 
	preload("res://images/sprites/items/scroll.png"), 
	preload("res://images/interface/icons/clock.png"), 
	preload("res://images/interface/icons/user.png"), 
	preload("res://images/interface/icons/house.png"), 
	preload("res://images/interface/skills/strength.png"), 
	preload("res://images/interface/skills/fishing.png"), 
	preload("res://images/interface/skills/defense.png"), 
	preload("res://images/interface/skills/adventuring.png")
]


const _oe45fbc7e: Array[String] = ["PROFILE_VISIBLE_EVERYONE", "PROFILE_VISIBLE_FRIENDS", "PROFILE_VISIBLE_ONLY_ME"]



const _o071cbb92: Color = Color(1, 1, 1, 1)
const _obe43e846: Color = Color(0.8, 0.8, 0.8, 1)
const _oeea02d0a: Color = Color(0.3, 0.8, 0.3, 1)






func _ready() -> void :
	value_role = (board.get_child(0).get_node("Content/Lines/Value") as Label).theme_type_variation



func _oaf7eca61() -> void :
	var guild: Dictionary = view.get("guild", {})
	var seat: String = _ob8ffb7e6(guild)

	name_label.text = str(view.get("display_name", ""))
	_oa66f5445.text = Utils._o601f60d6(int(view.get("account_type", 0)), true)


	if guild.is_empty():
		guild_label.text = tr("PROFILE_NO_GUILD")
		guild_label.add_theme_color_override("font_color", _obe43e846)

	elif not seat.is_empty():
		guild_label.text = tr("PROFILE_GUILD_LINE") % [guild.name, seat]
		guild_label.add_theme_color_override("font_color", _o071cbb92)

	else:
		guild_label.text = str(guild.name)
		guild_label.add_theme_color_override("font_color", _o071cbb92)

	render_status()





func _ob8ffb7e6(guild: Dictionary) -> String:
	var rank_name: String = str(guild.get("rank_name", ""))
	var rank: int = int(guild.get("rank", -1))


	if not rank_name.is_empty():
		return rank_name


	if rank < 0 or rank >= Enums.GuildRank.size():
		return ""

	return StateHub.guild._o1b3573b4(rank)


func render_status() -> void :

	if view.get("own", false):
		var privacy: int = clampi(int(view.get("privacy", Enums.ProfilePrivacy.Everyone)), 0, _oe45fbc7e.size() - 1)

		status_label.text = tr(_oe45fbc7e[privacy])
		status_label.add_theme_color_override("font_color", _obe43e846)

	elif view.get("online", false):
		status_label.text = tr("PROFILE_ONLINE") % int(view.get("world", 0))
		status_label.add_theme_color_override("font_color", _oeea02d0a)

	else:
		status_label.text = tr("PROFILE_LAST_SEEN") % Utils._o62585026(int(view.get("last_seen", 0)) * 1000)
		status_label.add_theme_color_override("font_color", _obe43e846)




func _o3ae18b57() -> void :
	var textures: Array[Texture2D] = BadgeText._o6ff4d53b(view.get("icons", []), view.get("badges", []))

	name_icons.visible = name_icons.set_textures(textures) > 0



func _ofa0e72f5() -> void :
	var featured: Array[String] = _oee940532()
	var held: int = view.get("badges", []).size()

	for index in featured_slots.size():

		if index >= featured.size():
			featured_slots[index].clear()
			continue

		card.badges_page.display_badge(featured_slots[index], featured[index])



	if held == 0:
		featured_count_label.text = tr("PROFILE_FEATURED_EMPTY")
		_obb0fc639.text = tr("PROFILE_FEATURED_EMPTY_OWN")
		_obb0fc639.visible = view.get("own", false)

		return


	featured_count_label.text = tr("PROFILE_BADGES_ONE") if held == 1 else tr("PROFILE_BADGES_TOTAL") % held
	_obb0fc639.text = tr("PROFILE_BADGES_OPEN")
	_obb0fc639.visible = true




func _o0c17a73c() -> void :
	var latest: Array[Dictionary] = _o822c1df6()

	recent.visible = not latest.is_empty()
	_o29b17080.text = tr("PROFILE_RECENT_UNLOCKS")

	for index in _oa6581f66.size():
		var entry: HBoxContainer = _oa6581f66[index]


		if index >= latest.size():
			entry.hide()
			continue

		var family: Dictionary = BadgeText._o64a901df(str(latest[index].family))
		var tier: int = BadgeText._o5e1bed2e(family, int(latest[index].tier))

		entry.show()

		(entry.get_node("Icon") as TextureRect).texture = BadgeText._o5cdbf949(family, tier)
		(entry.get_node("Lines/Name") as Label).text = BadgeText._o0b1c691b(family, tier)
		(entry.get_node("Lines/Date") as Label).text = card._o5283490a(floori(int(latest[index].completed) / 1000.0))



func _o822c1df6() -> Array[Dictionary]:
	var dated: Array[Dictionary] = []

	for entry in view.get("badges", []):
		var family: Dictionary = BadgeText._o64a901df(str(entry.get("family", ""))) if entry is Dictionary else {}



		if family.is_empty() or not BadgeText._oc2b2f710(family) or int(entry.get("completed", 0)) <= 0:
			continue

		dated.append(entry)

	dated.sort_custom( func(first: Dictionary, second: Dictionary) -> bool: return int(first.completed) > int(second.completed))

	return dated.slice(0, _oa6581f66.size())



func _oee940532() -> Array[String]:
	return BadgeText._o186926cd(view.get("badges", []), view.get("featured", []), featured_slots.size())


func _o566e8a0d() -> void :
	var blocks: Array = view.get("board", _oe49dc0c4)
	var values: Dictionary = _o8fda7954()
	var tiles: Array[Node] = board.get_children()

	for index in tiles.size():
		var tile: Control = tiles[index] as Control
		var block: int = int(blocks[index]) if index < blocks.size() else -1



		if block < 0 or block >= _o588be57f.size():
			tile.hide()
			continue

		tile.show()
		_o13c32b5b(tile, block, values)



func _o8fda7954() -> Dictionary:
	var values: Dictionary = view.get("values", {}).duplicate()


	if not values.has(Enums.ProfileBlock.Guild):
		values[Enums.ProfileBlock.Guild] = str(view.get("guild", {}).get("name", ""))

	return values






func _o13c32b5b(tile: Control, block: int, values: Dictionary) -> void :
	var icon: TextureRect = tile.get_node("Content/Icon") as TextureRect
	var value_label: Label = tile.get_node("Content/Lines/Value") as Label
	var caption_label: Label = tile.get_node("Content/Lines/Caption") as Label

	icon.texture = _o9b030ed2[block]
	caption_label.text = tr(_o588be57f[block])


	if not values.has(block):
		value_label.text = tr("PROFILE_BLOCK_UNKNOWN")
		value_label.theme_type_variation = caption_label.theme_type_variation
		value_label.add_theme_color_override("font_color", caption_label.get_theme_color("font_color"))

		return

	value_label.text = _od4648365(block, values[block])
	value_label.theme_type_variation = value_role
	value_label.remove_theme_color_override("font_color")





func _od4648365(block: int, value: Variant) -> String:
	match block:

		Enums.ProfileBlock.Playtime:
			return tr("PROFILE_HOURS") % floori(float(value) / Utils.SECONDS_PER_HOUR)


		Enums.ProfileBlock.MemberSince:
			return card._o5283490a(int(value))


		Enums.ProfileBlock.Guild:
			return str(value) if str(value) != "" else tr("PROFILE_NO_GUILD")


		Enums.ProfileBlock.PvpRecord:
			return tr("PROFILE_PVP_VALUE") % [Utils._obad342f3(int(value[0])), Utils._obad342f3(int(value[1]))]


	return Utils._obad342f3(int(value))


func _o28f395b6() -> void :
	var equipment: Array[Dictionary] = []


	equipment.assign(view.get("equipment", []))

	avatar._o5bc477ad(view.get("appearance", {}), equipment)
