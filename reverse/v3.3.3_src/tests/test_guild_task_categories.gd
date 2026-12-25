extends GutTest










var row: GuildTaskElement






const ITEM_KEY: String = "gingerbread"
const _o00208ce7: String = "spirit_of_celebration"






func _o7594f807() -> void :
	row = (load("res://resources/guilds/guild_task_element.tscn") as PackedScene).instantiate() as GuildTaskElement

	add_child_autofree(row)





func _off014a99(_0: int, _1: String) -> Dictionary:
	return {
		"task_key": "guild_test_task", 
		"category": _0, 
		"target_keys": [_1], 
		"target": 3, 
		"level_requirement": 5, 
		"guild_experience": 400
	}


func _o1049da4a() -> void :
	assert_eq(row._odde053c6(Modules.GuildTaskCategory.StoreSell), "STORE_SELL", "StoreSell")
	assert_eq(row._odde053c6(Modules.GuildTaskCategory.WorldEvent), "WORLD_EVENT", "WorldEvent")


func _o033fa27c() -> void :
	assert_eq(row.category_name(Modules.GuildTaskCategory.StoreSell), tr("GUILD_TASK_CATEGORY_STORE_SELL"), "store label")
	assert_eq(row.category_name(Modules.GuildTaskCategory.WorldEvent), tr("GUILD_TASK_CATEGORY_WORLD_EVENT"), "event label")
	assert_eq(row._o6f0413fe(Modules.GuildTaskCategory.StoreSell, ITEM_KEY), tr("GUILD_TASK_HOW_STORE_SELL"), "store sentence")
	assert_eq(row._o6f0413fe(Modules.GuildTaskCategory.WorldEvent, _o00208ce7), tr("GUILD_TASK_HOW_WORLD_EVENT"), "event sentence")


func _oef2fd47e() -> void :
	row.update(_off014a99(Modules.GuildTaskCategory.StoreSell, ITEM_KEY), -1, true)

	assert_eq(row.name_label.text, tr("GUILD_TASK_NAME") % ["Gingerbread Cookie", 3], "the item sold")
	assert_eq(row.detail_label.text, tr("GUILD_TASK_DETAIL") % [tr("GUILD_TASK_CATEGORY_STORE_SELL"), 5, 400], "its category")

	row.update(_off014a99(Modules.GuildTaskCategory.WorldEvent, _o00208ce7), -1, true)

	assert_eq(row.name_label.text, tr("GUILD_TASK_NAME") % ["Spirit of Celebration", 3], "the boss caught")
	assert_eq(row.detail_label.text, tr("GUILD_TASK_DETAIL") % [tr("GUILD_TASK_CATEGORY_WORLD_EVENT"), 5, 400], "its category")


func _o7396142e() -> void :
	var _2: int = Modules.GuildTaskCategory.size()

	assert_eq(row._odde053c6(_2), "", "no suffix")
	assert_eq(row._o6f0413fe(_2, ITEM_KEY), "", "no sentence")
