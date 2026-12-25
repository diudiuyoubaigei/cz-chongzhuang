extends GutTest












var saved_locale: String = ""






const COLLIDING_NAME: String = "DEATH"
const _o74086633: String = "id"


const _odc8842ec: String = "res://scenes/abstracts/entity_info.tscn"
const _of22e5a2f: String = "Container/Control/HBoxContainer/Guild Name"


const _oa3ad9fda: Dictionary = {
	"res://scenes/abstracts/entity_info.tscn": [_of22e5a2f], 
	"res://scenes/gui/elements/guilds.tscn": [
		"Frame/Container/Header/Elements/Title", 
		"Frame/Container/Content/View/Guild View/Info/Sections/Motd/Body/Text", 
		"Frame/Container/Content/View/Guild View/Info/Sections/About/Body/Text"
	], 
	"res://scenes/gui/elements/guild_war_hud.tscn": [
		"Frame/Container/Content/Sections/Scores/Ours/Name", 
		"Frame/Container/Content/Sections/Scores/Theirs/Name"
	], 
	"res://scenes/gui/elements/fishing_records.tscn": [
		"Frame/Container/Content/Pane/Guild Page/Body/Boards/Scroll/List/Boards Group/Header/Label"
	], 
	"res://scenes/gui/elements/profile.tscn": [
		"Frame/Container/Content/Overview/Banner/Row/Identity/Lines/Guild", 
		"Frame/Container/Content/Pets/Body/Pane/Identity/Row/Lines/Name Plate/Row/Name"
	], 
	"res://scenes/gui/elements/pet_pack.tscn": ["Frame/Container/Header/Elements/Title"], 
	"res://scenes/gui/popups/profile/pet_feed_popup.tscn": ["Frame/Container/Content/Body/Head/Row/Lines/Name"], 
	"res://resources/profile/pet_den_row.tscn": ["Container/Lines/Name"], 
	"res://resources/profile/pet_tile_element.tscn": ["Container/Lines/Name"], 
	"res://resources/guilds/guild_element.tscn": ["Name"], 
	"res://resources/guilds/guild_promoted_element.tscn": ["Card/Container/Name"], 
	"res://resources/guilds/guild_invite_element.tscn": ["Container/Info/Name"], 
	"res://resources/guilds/guild_application_element.tscn": ["Container/Top/Info/Name", "Container/Note/Label"], 
	"res://resources/guilds/guild_war_setup_element.tscn": ["Container/Name"], 
	"res://resources/guilds/guild_rival_element.tscn": ["Container/Opponent"], 
	"res://resources/guilds/guild_war_element.tscn": ["Container/Info/Opponent"], 
	"res://resources/guilds/guild_bank_rights_element.tscn": ["Label"], 
	"res://resources/guilds/guild_event_element.tscn": ["Body/Heading/Title", "Body/Detail"], 
	"res://resources/leaderboards/rank_row.tscn": ["Elements/Name"], 
	"res://resources/leaderboards/rank_plate_row.tscn": ["Elements/Name"], 
	"res://resources/lists/list_static_value_element.tscn": ["Row/Value"]
}






func _o7594f807() -> void :
	saved_locale = TranslationServer.get_locale()


func _o8d502f94() -> void :
	TranslationServer.set_locale(saved_locale)


func _o55946944() -> void :
	TranslationServer.set_locale(_o74086633)

	assert_ne(tr(COLLIDING_NAME), COLLIDING_NAME, "the name is a key with its own wording")


func _o5785f9d4() -> void :
	for _0 in _oa3ad9fda:
		var _1: Node = (load(_0) as PackedScene).instantiate()

		for _2 in _oa3ad9fda[_0]:
			var _3: Node = _1.get_node_or_null(_2)

			assert_not_null(_3, "%s has %s" % [_0, _2])

			if _3:
				assert_false(_3.can_auto_translate(), "%s: %s shows its text as written" % [_0, _2])

		_1.free()


func _oaaa88a21() -> void :
	TranslationServer.set_locale(_o74086633)

	var _4: EntityInfo = (load(_odc8842ec) as PackedScene).instantiate() as EntityInfo

	add_child_autofree(_4)

	_4._oe15ef717({"name": COLLIDING_NAME, "identifier": COLLIDING_NAME.to_lower()})

	var _5: Label = _4.get_node(_of22e5a2f) as Label

	assert_eq(_5.text, COLLIDING_NAME)
	assert_false(_5.can_auto_translate(), "and draws it untranslated")
