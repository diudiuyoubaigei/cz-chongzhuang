extends GutTest













func _ob1c37a75() -> Dictionary:
	return {
		"in_game": true, 
		"logged_in": true, 
		"development": false, 
		"settings": {"location": true, "party": true, "name": true}, 
		"display_name": "Alice", 
		"combat_level": 42, 
		"world_name": "Kaetram 1", 
		"server_id": 1, 
		"location": "", 
		"dead": false, 
		"minigame": Modules.Minigame.None, 
		"in_duel": false, 
		"guild_war": false, 
		"wastelands_level": 0, 
		"opponent": {}, 
		"wild_fishing": false, 
		"fishing_fighting": false, 
		"fishing": false, 
		"fishing_level": 1, 
		"skilling_skill": -1, 
		"skilling_level": 0, 
		"open_interfaces": [], 
		"dialogue": {"active": false, "name": ""}, 
		"housing": {"inside": false, "owner": false, "building": false}, 
		"boat": {"aboard": false, "helm": false}, 
		"tutorial": false, 
		"quest": "", 
		"party": {"in_party": false, "size": 0, "owner": ""}, 
		"guild": {"in_guild": false, "name": "", "online": 0}
	}


func _o65e02f93() -> void :
	var _0: Dictionary = _ob1c37a75()
	_0.in_game = false

	var _1: Dictionary = Discord.compose(_0)

	assert_eq(_1.details, "In the main menu", "menu details")
	assert_eq(_1.state, "", "menu has no state line")
	assert_eq(_1.party_size, 0, "menu has no party")


func _o0a8d7529() -> void :
	var _2: Dictionary = _ob1c37a75()
	_2.logged_in = false
	_2.tutorial = true

	var _3: Dictionary = Discord.compose(_2)

	assert_eq(_3.details, "Logging in", "login details")
	assert_eq(_3.state, "", "no character line before login")


func _oe5628892() -> void :
	var _4: Dictionary = _ob1c37a75()

	assert_eq(Discord.compose(_4).details, "Exploring", "no place name yet")

	_4.location = "Mudwich"

	assert_eq(Discord.compose(_4).details, "Exploring Mudwich", "place name folded in")


func _o24dcb49e() -> void :
	var _5: Dictionary = _ob1c37a75()
	_5.location = "Swamps"

	assert_eq(Discord.compose(_5).details, "Exploring the Swamps", "plural place")

	_5.location = "Ant Tunnels"
	_5.fishing = true

	assert_eq(Discord.compose(_5).details, "Fishing in the Ant Tunnels", "plural place after an activity")

	_5.location = "Chymos"

	assert_eq(Discord.compose(_5).details, "Fishing in Chymos", "a town ending in s stays bare")

	_5.location = "Forest Dragon's Lair"

	assert_eq(Discord.compose(_5).details, "Fishing in Forest Dragon's Lair", "possessive stays bare")


func _o3add1dc3() -> void :
	var _6: Dictionary = _ob1c37a75()
	_6.location = "Mudwich"
	_6.settings.location = false

	assert_eq(Discord.compose(_6).details, "Exploring", "location hidden")


func _od91cd98f() -> void :
	var _7: Dictionary = _ob1c37a75()
	_7.location = "Mudwich"
	_7.fishing = true
	_7.fishing_level = 43

	var _8: Dictionary = Discord.compose(_7)

	assert_eq(_8.details, "Fishing in Mudwich", "activity in place")
	assert_eq(_8.small_image, "skill_fishing", "skill icon")
	assert_eq(_8.small_image_text, "Fishing level 43", "skill level tooltip")


func _o381b56de() -> void :
	var _9: Dictionary = _ob1c37a75()
	_9.location = "Mudwich"
	_9.fishing = true
	_9.wild_fishing = true

	var _10: Dictionary = Discord.compose(_9)

	assert_eq(_10.details, "Wild Fishing in Mudwich", "wild fishing wins over the spot")
	assert_eq(_10.small_image, "skill_fishing", "fishing icon")
	assert_eq(_10.small_image_text, "Waiting for a bite", "waiting phase")
	assert_eq(_10.activity_key, "wild_fishing", "one clock across the cast")

	_9.fishing_fighting = true

	_10 = Discord.compose(_9)

	assert_eq(_10.small_image_text, "Reeling one in", "fighting phase")
	assert_eq(_10.activity_key, "wild_fishing", "the clock does not restart on a bite")


func _odd2ff24c() -> void :
	var _11: Dictionary = _ob1c37a75()
	_11.skilling_skill = Modules.Skills.Mining
	_11.skilling_level = 12

	var _12: Dictionary = Discord.compose(_11)

	assert_eq(_12.details, "Mining", "skill name")
	assert_eq(_12.small_image, "skill_mining", "skill icon")


func _oab2d62f7() -> void :
	var _13: Dictionary = _ob1c37a75()
	_13.location = "Patsow"
	_13.fishing = true
	_13.opponent = {"name": "Ogre Lord", "player": false, "boss": true, "level": 120}

	var _14: Dictionary = Discord.compose(_13)

	assert_eq(_14.details, "Fighting Ogre Lord in Patsow", "boss named")
	assert_eq(_14.small_image, "activity_boss", "boss icon")
	assert_eq(_14.small_image_text, "Level 120", "mob level tooltip")


func _ofad21964() -> void :
	var _15: Dictionary = _ob1c37a75()
	_15.opponent = {"name": "Bob", "player": true, "boss": false, "level": 50}

	var _16: Dictionary = Discord.compose(_15)

	assert_eq(_16.details, "Fighting another player", "no player name")
	assert_false("Bob" in _16.small_image_text, "no player name in the tooltip")


func _of1d56451() -> void :
	var _17: Dictionary = _ob1c37a75()
	_17.dead = true
	_17.fishing = true
	_17.opponent = {"name": "Ogre Lord", "player": false, "boss": true, "level": 120}

	assert_eq(Discord.compose(_17).details, "Dead", "dead wins")


func _o7d6d5d93() -> void :
	var _18: Dictionary = _ob1c37a75()
	_18.location = "Mudwich"
	_18.open_interfaces = ["inventory", "bank"]

	assert_eq(Discord.compose(_18).details, "Banking in Mudwich", "bank open")


func _o254c48c8() -> void :
	var _19: Dictionary = _ob1c37a75()
	_19.location = "Mudwich"
	_19.housing = {"inside": true, "owner": true, "building": false}

	assert_eq(Discord.compose(_19).details, "At home", "home, no place")

	_19.housing.building = true

	assert_eq(Discord.compose(_19).details, "Decorating the house", "build mode")


func _o45331657() -> void :
	var _20: Dictionary = _ob1c37a75()

	assert_eq(Discord.compose(_20).state, "Alice, level 42 | Playing solo", "character then solo")

	_20.combat_level = 0

	assert_eq(Discord.compose(_20).state, "Alice | Playing solo", "no level before the skill batch")


func _o31f54e2b() -> void :
	var _21: Dictionary = _ob1c37a75()
	_21.settings.name = false

	var _22: Dictionary = Discord.compose(_21)

	assert_eq(_22.state, "Playing solo", "group alone")
	assert_false("Alice" in _22.large_image_text, "name not moved to the tooltip")


func _o098c5673() -> void :
	var _23: Dictionary = _ob1c37a75()
	_23.party = {"in_party": true, "size": 3, "owner": "Alice"}
	_23.guild = {"in_guild": true, "name": "The Shardholders", "online": 0}

	var _24: Dictionary = Discord.compose(_23)

	assert_eq(_24.state, "Alice, level 42 | In a party", "party state")
	assert_eq(_24.party_size, 3, "party size")
	assert_eq(_24.party_max, Discord._of9724af3, "party cap")
	assert_true(_24.party_id.begins_with("party:"), "party id set")
	assert_true("Guild: The Shardholders" in _24.large_image_text, "guild moves to the tooltip")


func _oa735c51c() -> void :
	var _25: Dictionary = _ob1c37a75()
	_25.party = {"in_party": true, "size": 2, "owner": "Alice"}
	_25.guild = {"in_guild": true, "name": "The Shardholders", "online": 1}

	var _26: String = Discord.compose(_25).large_image_text

	assert_true("With 1 other player" in _26, "one other player")
	assert_true("1 guildmate online" in _26, "one guildmate")

	_25.party.size = 4
	_25.guild.online = 3

	_26 = Discord.compose(_25).large_image_text

	assert_true("With 3 other players" in _26, "several other players")
	assert_true("3 guildmates online" in _26, "several guildmates")


func _o66fd8f74() -> void :
	var _27: Dictionary = _ob1c37a75()
	_27.guild = {"in_guild": true, "name": "The Shardholders", "online": 0}

	assert_eq(Discord.compose(_27).state, "Alice, level 42 | Guild: The Shardholders", "guild state")

	_27.guild.in_guild = false

	var _28: Dictionary = Discord.compose(_27)

	assert_eq(_28.state, "Alice, level 42 | Playing solo", "solo state")
	assert_eq(_28.party_size, 0, "no party size")


func _odfe516d0() -> void :
	var _29: Dictionary = _ob1c37a75()
	_29.settings.party = false
	_29.party = {"in_party": true, "size": 3, "owner": "Alice"}
	_29.guild = {"in_guild": true, "name": "The Shardholders", "online": 5}

	var _30: Dictionary = Discord.compose(_29)

	assert_eq(_30.state, "Alice, level 42", "character alone")
	assert_eq(_30.party_size, 0, "party size hidden")
	assert_false("guildmates" in _30.large_image_text, "guild count hidden")


func _obb268edd() -> void :
	var _31: Dictionary = _ob1c37a75()

	assert_true("Kaetram 1" in Discord.compose(_31).large_image_text, "world name shown")

	_31.world_name = ""

	assert_true("World 1" in Discord.compose(_31).large_image_text, "server id fallback")


func _o41627a75() -> void :
	var _32: Dictionary = _ob1c37a75()
	_32.location = "A".repeat(300)

	var _33: Dictionary = Discord.compose(_32)

	assert_true(_33.details.to_utf8_buffer().size() <= Discord._o5cf8942d, "details clipped")
	assert_true(_33.details.ends_with("..."), "clipped text ends with an ellipsis")
