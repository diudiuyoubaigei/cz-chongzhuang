extends Node
















var presence: Object = null


var connected: bool = false


var tick_elapsed: float = _ob15f1165


var _o805a45f1: float = _ofe30f0ca


var _obb40e489: Dictionary = {}


var pending_card: Dictionary = {}



var _of255fd97: int = int(Time.get_unix_time_from_system())




var skilling_skill: int = -1


var skilling_until: int = 0


var _o09ce09c7: String = ""


var _of68a8b19: int = 0






const _o004ba60b: int = 1241448944949792890


const _ob15f1165: float = 1.0


const _ofe30f0ca: float = 5.0


const _o6e087662: int = 6000


const _oc911641d: int = 10000



const _of9724af3: int = PartyState._o2ea9ac70


const _o5cf8942d: int = 128


const LARGE_IMAGE: String = "logo"


const _o984da909: String = " | "


const _o23d49ecb: Array[Dictionary] = [
	{"interfaces": ["trade"], "text": "DISCORD_ACTIVITY_TRADING", "image": "activity_trade"}, 
	{"interfaces": ["bank", "guild_bank"], "text": "DISCORD_ACTIVITY_BANKING", "image": "activity_bank"}, 
	{"interfaces": ["store", "token_store", "in_app_store", "adventuring_store"], "text": "DISCORD_ACTIVITY_SHOPPING", "image": "activity_store"}, 
	{"interfaces": ["exchange"], "text": "DISCORD_ACTIVITY_EXCHANGE", "image": "activity_exchange"}, 
	{"interfaces": ["enchanter"], "text": "DISCORD_ACTIVITY_ENCHANTING", "image": "activity_enchant"}, 
	{"interfaces": ["world_map"], "text": "DISCORD_ACTIVITY_MAP", "image": "activity_map"}
]



const _o7940b58a: Array[String] = [
	"Tunnels", "Sewers", "Swamps", "Wastelands", "Caves", "Caverns", "Lairs", "Mines", "Docks", "Fields", 
	"Hills", "Ruins", "Woods", "Islands", "Plains", "Marshes", "Gardens", "Catacombs", "Depths", "Falls", 
	"Springs", "Cliffs", "Peaks", "Halls", "Chambers", "Tombs", "Crypts", "Vaults", "Lands", "Barracks"
]







func _ready() -> void :
	presence = Utils.get_plugin("DiscordPresence")


	if presence == null:
		set_process(false)
		return

	NetEvents.animationpacket_received.connect(_o5e2af7dd)
	NetEvents.crafting_received.connect(_o86e2bab3)
	NetEvents.hit_received.connect(_obb338848)

	if Modules.GameSettings.discord_presence:
		connect_presence()




func is_available() -> bool:
	return presence != null



func _ofa4c5a43() -> void :
	if presence == null:
		return

	if not Modules.GameSettings.discord_presence:
		disconnect_presence()
		return

	if not connected:
		connect_presence()

	refresh()



func connect_presence() -> void :
	presence.start(str(_o004ba60b))

	connected = true
	_obb40e489 = {}


func disconnect_presence() -> void :
	if connected:
		presence.stop()

	connected = false
	_obb40e489 = {}
	pending_card = {}




func refresh() -> void :
	var card: Dictionary = compose(gather())

	card["start_timestamp"] = _of255fd97

	if card == _obb40e489:
		pending_card = {}
		return

	pending_card = card

	if _o805a45f1 >= _ofe30f0ca:
		push(card)



func push(card: Dictionary) -> void :
	pending_card = {}
	_o805a45f1 = 0.0
	_obb40e489 = card

	presence.set_activity({
		"details": card.details, 
		"state": card.state, 
		"timestamps": {"start": card.start_timestamp}, 
		"assets": {
			"large_image": card.large_image, 
			"large_text": card.large_image_text, 
			"small_image": card.small_image, 
			"small_text": card.small_image_text
		}, 
		"party": {"id": card.party_id, "size": [card.party_size, card.party_max]}
	})








func gather() -> Dictionary:
	var game: GameBase = get_tree().current_scene as GameBase
	var now: int = Time.get_ticks_msec()
	var skill: int = skilling_skill if now < skilling_until else -1

	var snapshot: Dictionary = {
		"in_game": game != null, 
		"logged_in": false, 
		"development": Modules.Network.HOST == "127.0.0.1" or Modules.Network.HOST == "localhost", 
		"settings": {
			"location": Modules.GameSettings.discord_presence_location, 
			"party": Modules.GameSettings.discord_presence_party, 
			"name": Modules.GameSettings.discord_presence_name
		}, 
		"display_name": Modules.DISPLAY_NAME, 
		"combat_level": StateHub.skills.combat_level, 
		"world_name": Modules._od568bbac, 
		"server_id": Modules._o883cb6b7, 
		"location": Modules._od8714015, 
		"dead": Modules.DEAD, 
		"minigame": Modules._oa94db18d, 
		"in_duel": Modules._oa9bec664, 
		"guild_war": not StateHub.guild.war_active.is_empty(), 
		"wastelands_level": Modules._o31473863, 
		"opponent": {}, 
		"wild_fishing": StateHub.fishing._of1e79e38(), 
		"fishing_fighting": StateHub.fishing.phase == FishingState._o308855c8, 
		"fishing": false, 
		"fishing_level": StateHub.skills.get_level(Modules.Skills.Fishing), 
		"skilling_skill": skill, 
		"skilling_level": StateHub.skills.get_level(skill) if skill != -1 else 0, 
		"open_interfaces": [], 
		"dialogue": {"active": false, "name": ""}, 
		"housing": {"inside": false, "owner": false, "building": false}, 
		"boat": {"aboard": not StateHub.vehicle.boarded.is_empty(), "helm": false}, 
		"tutorial": false, 
		"quest": "", 
		"party": {"in_party": StateHub.party.in_party, "size": StateHub.party.members.size(), "owner": StateHub.party._o09ac4ba7(), "id": StateHub.party.id}, 
		"guild": {"in_guild": StateHub.guild.in_guild, "name": StateHub.guild.name, "online": gather_guildmates_online()}
	}

	if game == null:
		return snapshot

	var interface = game.get("interface")

	if interface == null:
		return snapshot

	snapshot.logged_in = not StateHub.player.username.is_empty() and interface.quests.loaded and StateHub.skills.total_level > 0


	snapshot.open_interfaces = interface.open_interfaces.duplicate()
	snapshot.opponent = _oe4b1a5ab(game, now)
	snapshot.dialogue = {"active": Modules._o49c93873, "name": gather_speaker(game)}
	snapshot.housing = {
		"inside": interface.housing.is_inside_house, 
		"owner": interface.housing.is_owner, 
		"building": interface.housing.is_build_mode
	}
	snapshot.boat.helm = game._o8d3bebdd != null and game._o8d3bebdd._o7ab1e52d()
	snapshot.tutorial = game.interface.quests._of20ccf65()
	snapshot.quest = _o1ca7f530(game)


	snapshot.fishing = game.player.fishing

	return snapshot


func _oe4b1a5ab(game: GameBase, now: int) -> Dictionary:
	var entity = game.target if game.has_combat_target() else null


	if entity == null and now < _of68a8b19 and not _o09ce09c7.is_empty():
		entity = game.entities.find(_o09ce09c7)

	if entity == null or not is_instance_valid(entity) or entity.dead:
		return {}

	return {
		"name": entity.display_name, 
		"player": entity.is_player(), 
		"boss": entity.boss, 
		"level": entity.level
	}


func gather_speaker(game: GameBase) -> String:
	var speaker_name: String = game.interface.dialogue_choice.npc_display_name

	if not speaker_name.is_empty():
		return speaker_name

	var instance: String = game.interface.npc_dialogue.npc_instance

	if instance.is_empty():
		return ""

	var npc = game.entities.find(instance)

	return npc.display_name if npc != null else ""


func _o1ca7f530(game: GameBase) -> String:
	var tracker = game.interface.quest_tracker

	if not tracker._oe76e6a1e():
		return ""

	return tr(tracker._o72e49080().quest_name)


func gather_guildmates_online() -> int:
	var online: int = 0

	for username in StateHub.guild.members:
		if username != Modules.USERNAME and StateHub.guild.members[username].get("server_id", -1) > 0:
			online += 1

	return online




func compose(snapshot: Dictionary) -> Dictionary:
	if not snapshot.in_game:
		return _ob5b346e5(tr("DISCORD_ACTIVITY_MENU"), "", "menu", "", "", "", 0, 0)

	if not snapshot.logged_in:
		return _ob5b346e5(tr("DISCORD_ACTIVITY_LOGGING_IN"), "", "login", "", "", "", 0, 0)

	var current_activity: Dictionary = _od81a2ac2(snapshot)
	var location: String = snapshot.location if snapshot.settings.location else ""
	var details: String = current_activity.text


	if current_activity.exploring and not location.is_empty():
		details = tr("DISCORD_ACTIVITY_EXPLORING_PLACE") % [_o7e0bf701(location)]
	elif current_activity.place and not location.is_empty():
		details = tr("DISCORD_ACTIVITY_IN_PLACE") % [current_activity.text, _o7e0bf701(location)]

	var party: Dictionary = _o700de83d(snapshot)
	var small_text: String = current_activity.detail if not current_activity.detail.is_empty() else current_activity.text

	return _ob5b346e5(details, _o4ca817bc(snapshot, party), current_activity.key, current_activity.image, small_text, _of4453bda(snapshot, party), party.size, party.max, party.id)


func _od81a2ac2(snapshot: Dictionary) -> Dictionary:
	if snapshot.dead:
		return activity(tr("DISCORD_ACTIVITY_DEAD"), "dead", "activity_dead")

	if snapshot.in_duel:
		return activity(tr("DISCORD_ACTIVITY_DUEL"), "duel", "activity_minigame")

	if snapshot.guild_war:
		return activity(tr("DISCORD_ACTIVITY_GUILD_WAR"), "guild_war", "activity_minigame")

	if snapshot.minigame == Modules.Minigame.Colosseum:
		return activity(tr("DISCORD_ACTIVITY_COLOSSEUM"), "colosseum", "activity_minigame", "", false)

	if not snapshot.opponent.is_empty():
		return _oe31df9cb(snapshot.opponent)

	if snapshot.wild_fishing:
		return _o83352b26(snapshot.fishing_fighting)

	if snapshot.fishing:
		return _o0b67b838(Modules.Skills.Fishing, snapshot.fishing_level)

	if snapshot.skilling_skill != -1:
		return _o0b67b838(snapshot.skilling_skill, snapshot.skilling_level)

	for entry in _o23d49ecb:
		for key in entry.interfaces:
			if key in snapshot.open_interfaces:
				return activity(tr(entry.text), key, entry.image)

	if snapshot.dialogue.active:
		return _ob80f80d9(snapshot.dialogue.name)

	if snapshot.housing.inside:
		return _o28b026be(snapshot.housing)

	if snapshot.boat.aboard:
		var text: String = tr("DISCORD_ACTIVITY_SAILING") if snapshot.boat.helm else tr("DISCORD_ACTIVITY_ABOARD")

		return activity(text, "boat", "activity_boat")

	if snapshot.wastelands_level > 0:
		var danger: String = tr("DISCORD_DETAIL_DANGER") % [snapshot.wastelands_level]

		return activity(tr("DISCORD_ACTIVITY_WASTELANDS"), "wastelands", "activity_wastelands", danger, false)

	if snapshot.tutorial:
		return activity(tr("DISCORD_ACTIVITY_TUTORIAL"), "tutorial", "activity_tutorial")

	var detail: String = tr("DISCORD_DETAIL_QUEST") % [snapshot.quest] if not snapshot.quest.is_empty() else ""

	return activity(tr("DISCORD_ACTIVITY_EXPLORING"), "exploring", "activity_explore", detail, true, true)


func _oe31df9cb(opponent: Dictionary) -> Dictionary:
	if opponent.player:
		return activity(tr("DISCORD_ACTIVITY_PVP"), "pvp", "activity_combat")

	var detail: String = tr("DISCORD_DETAIL_LEVEL") % [opponent.level] if opponent.level > 0 else ""
	var image: String = "activity_boss" if opponent.boss else "activity_combat"

	return activity(tr("DISCORD_ACTIVITY_FIGHTING") % [opponent.name], "fight:" + opponent.name, image, detail)



func _o83352b26(fighting: bool) -> Dictionary:
	var detail: String = tr("DISCORD_DETAIL_FISHING_FIGHTING") if fighting else tr("DISCORD_DETAIL_FISHING_WAITING")

	return activity(tr("DISCORD_ACTIVITY_WILD_FISHING"), "wild_fishing", "skill_fishing", detail)


func _o0b67b838(skill: int, level: int) -> Dictionary:
	var skill_name: String = Modules._occbfc01c[skill]
	var text: String = tr("CRAFTING_GERUND_BREW") if skill == Modules.Skills.Alchemy else tr(skill_name.to_upper() + "_NAME")
	var detail: String = tr("DISCORD_DETAIL_SKILL_LEVEL") % [text, level] if level > 0 else ""

	return activity(text, "skill:" + skill_name, "skill_" + skill_name.to_lower(), detail)


func _ob80f80d9(speaker: String) -> Dictionary:
	if speaker.is_empty():
		return activity(tr("DISCORD_ACTIVITY_TALKING_SOMEONE"), "talking", "activity_talk")

	return activity(tr("DISCORD_ACTIVITY_TALKING") % [speaker], "talking", "activity_talk")


func _o28b026be(housing: Dictionary) -> Dictionary:
	if housing.building:
		return activity(tr("DISCORD_ACTIVITY_DECORATING"), "house", "activity_house", "", false)

	if housing.owner:
		return activity(tr("DISCORD_ACTIVITY_HOME"), "house", "activity_house", "", false)

	return activity(tr("DISCORD_ACTIVITY_VISITING"), "house", "activity_house", "", false)



func _o700de83d(snapshot: Dictionary) -> Dictionary:
	var result: Dictionary = {"text": "", "size": 0, "max": 0, "id": "", "shows_party": false}

	if not snapshot.settings.party:
		return result

	if snapshot.party.in_party and snapshot.party.size > 0:


		var key: String = str(snapshot.party.get("id", ""))

		if key.is_empty():
			key = str(snapshot.party.owner)

		result.text = tr("DISCORD_STATE_PARTY")
		result.size = snapshot.party.size
		result.max = _of9724af3
		result.id = "party:" + key.to_lower().sha256_text().substr(0, 16)
		result.shows_party = true
	elif snapshot.guild.in_guild and not snapshot.guild.name.is_empty():
		result.text = tr("DISCORD_STATE_GUILD") % [snapshot.guild.name]
	else:
		result.text = tr("DISCORD_STATE_SOLO")

	return result


func _o4ca817bc(snapshot: Dictionary, party: Dictionary) -> String:
	var parts: Array[String] = []

	if snapshot.settings.name and not snapshot.display_name.is_empty():
		parts.append(_od8b323da(snapshot))

	if not party.text.is_empty():
		parts.append(party.text)

	return _o984da909.join(parts)


func _od8b323da(snapshot: Dictionary) -> String:
	if snapshot.combat_level <= 0:
		return snapshot.display_name

	return tr("DISCORD_STATE_CHARACTER") % [snapshot.display_name, snapshot.combat_level]



func _of4453bda(snapshot: Dictionary, party: Dictionary) -> String:
	var parts: Array[String] = []

	if not snapshot.world_name.is_empty():
		parts.append(snapshot.world_name)
	elif snapshot.server_id > 0:
		parts.append(tr("DISCORD_DETAIL_WORLD") % [snapshot.server_id])

	if snapshot.settings.party:
		if party.shows_party and snapshot.guild.in_guild and not snapshot.guild.name.is_empty():
			parts.append(tr("DISCORD_STATE_GUILD") % [snapshot.guild.name])

		if snapshot.guild.in_guild and snapshot.guild.online > 0:
			parts.append(_o23ce779d("DISCORD_DETAIL_GUILDMATES", snapshot.guild.online))


		if party.shows_party and snapshot.party.size > 1:
			parts.append(_o23ce779d("DISCORD_DETAIL_PARTY_OTHERS", snapshot.party.size - 1))

	if snapshot.development:
		parts.append(tr("DISCORD_DETAIL_DEVELOPMENT"))

	return _o984da909.join(parts)



func activity(text: String, key: String, image: String, detail: String = "", place: bool = true, exploring: bool = false) -> Dictionary:
	return {"text": text, "key": key, "image": image, "detail": detail, "place": place, "exploring": exploring}



func _o23ce779d(key: String, count: int) -> String:
	return tr(key + "_ONE" if count == 1 else key + "_MANY") % [count]


func _o7e0bf701(place_name: String) -> String:
	var last: String = place_name.get_slice(" ", place_name.get_slice_count(" ") - 1)

	if not last in _o7940b58a:
		return place_name

	return tr("DISCORD_PLACE_PLURAL") % [place_name]


func _ob5b346e5(details: String, state: String, key: String, small_image: String, small_text: String, large_text: String, party_size: int, party_max: int, party_id: String = "") -> Dictionary:
	return {
		"details": clip(details), 
		"state": clip(state), 
		"large_image": LARGE_IMAGE, 
		"large_image_text": clip(large_text), 
		"small_image": small_image, 
		"small_image_text": clip(small_text), 
		"party_id": party_id, 
		"party_size": party_size, 
		"party_max": party_max, 
		"activity_key": key
	}


func clip(text: String) -> String:
	if text.to_utf8_buffer().size() <= _o5cf8942d:
		return text

	var kept: String = ""

	for character in text:
		if (kept + character).to_utf8_buffer().size() > _o5cf8942d - 3:
			break

		kept += character

	return kept.strip_edges() + "..."




func _o5e2af7dd(info: Dictionary) -> void :
	if info.get("instance", "") != Modules.INSTANCE or info.get("other_instance", "").is_empty():
		return

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null or game.get("entities") == null:
		return

	var resource = game.entities.find(info.other_instance)

	if resource == null:
		return

	if resource._o1dc65a33():
		latch_skill(Modules.Skills.Lumberjacking)
	elif resource._o21e1cdbe():
		latch_skill(Modules.Skills.Mining)
	elif resource._o24c482ab():
		latch_skill(Modules.Skills.Foraging)
	elif resource._obf8e9984():
		latch_skill(Modules.Skills.Fishing)


func _o86e2bab3(info: Dictionary) -> void :
	if info.get("opcode", -1) != Opcodes.Crafting.Craft or info.get("instance", "") != Modules.INSTANCE:
		return


	if int(info.get("count", 0)) <= 0:
		skilling_until = 0
		return

	latch_skill(int(info.get("type", -1)), int(info.get("duration", 0)))


func latch_skill(skill: int, duration: int = 0) -> void :
	if not skill in Modules._occbfc01c:
		return

	skilling_skill = skill
	skilling_until = Time.get_ticks_msec() + maxi(duration, 0) + _o6e087662


func _obb338848(info: Dictionary) -> void :
	var attacker: String = info.get("instance", "")
	var target: String = info.get("target_instance", "")
	var other: String = ""

	if attacker == Modules.INSTANCE:
		other = target
	elif target == Modules.INSTANCE:
		other = attacker


	if other.is_empty() or other == Modules.INSTANCE:
		return

	_o09ce09c7 = other
	_of68a8b19 = Time.get_ticks_msec() + _oc911641d




func _exit_tree() -> void :
	if presence == null:
		return

	NetEvents.animationpacket_received.disconnect(_o5e2af7dd)
	NetEvents.crafting_received.disconnect(_o86e2bab3)
	NetEvents.hit_received.disconnect(_obb338848)


func _process(delta: float) -> void :
	if not connected:
		return

	tick_elapsed += delta
	_o805a45f1 += delta

	if tick_elapsed >= _ob15f1165:
		tick_elapsed = 0.0
		refresh()

	if not pending_card.is_empty() and _o805a45f1 >= _ofe30f0ca:
		push(pending_card)
