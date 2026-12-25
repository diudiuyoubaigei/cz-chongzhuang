class_name WorldElement

extends Button








@onready var flag: TextureRect = $"Container/Flag"


@onready var name_label: Label = $"Container/Name"


@onready var _o637dd1f9: Label = $"Container/Players"


@onready var sparkle: CPUParticles2D = $"Sparkle"



@onready var boosts: MarginContainer = $"Container/Boosts"


@onready var boost_icons: Array[TextureRect] = [
	$"Container/Boosts/Icons/Experience", $"Container/Boosts/Icons/Drops", $"Container/Boosts/Icons/Movement"
]


@onready var _oeb59f3a5: Tooltip = $"Container/Boosts/Tooltip"






var peer: PacketPeerUDP = PacketPeerUDP.new()


var _o0c067d48: Timer = Timer.new()


var host: String = ""


var port: int = _ob260eff7


var region: String = "US"


var pvp: bool = false


var players: int = 0


var max_players: int = 0


var boost: bool = false



var boost_effects: Array = []


var boost_remaining: int = 0


var status: String = _of76c4dda


var _o1d9acbdc: int = 0


var _o4d817cf2: String = ""


var start_time: int = 0




var _o16ded3ac: int = -1






const _o78d798fa: float = 7.0


const _ob260eff7: int = 20256


const _of76c4dda: String = "online"
const _o923cfc1b: String = "shutdown"


const _o7f2a09ee: Color = Color(0.5, 0.5, 0.5, 0.7)
const _ocb75e33a: Color = Color(0.85, 0.7, 1.0)



const _oc387e584: Array[String] = [
	"WISHING_WELL_EFFECT_XP", "WISHING_WELL_EFFECT_DROP", "WISHING_WELL_EFFECT_MOVEMENT", "WISHING_WELL_EFFECT_CRAFTING", 
	"WISHING_WELL_EFFECT_ENCHANTING", "WISHING_WELL_EFFECT_HOTSPOTS", "WISHING_WELL_EFFECT_TROPHIES"
]


const _o7a966d3e: float = 4.0


const _o19d9abf7: int = 1000






signal pinged






func _ready() -> void :
	add_child(_o0c067d48)
	_o0c067d48.timeout.connect(ping)
	_o0c067d48.start(_o78d798fa)


	boosts.item_rect_changed.connect(_o1c40b074)


func update(info: Dictionary) -> void :
	if "name" in info:
		name = info.name

	if "host" in info:
		var connection_info: Array = str(info.host).split(":")

		host = connection_info[0]


		port = int(connection_info[1]) if connection_info.size() > 1 else _ob260eff7

	if "region" in info:
		region = info.region.to_lower()

	if "pvp" in info:
		pvp = info.pvp

	if "players" in info:
		players = info.players

	if "maxPlayers" in info:
		max_players = info.maxPlayers

	if "boost" in info:
		boost = info.boost

	if "boostEffects" in info and info.boostEffects is Array:
		boost_effects = info.boostEffects

	if "boostRemaining" in info:
		boost_remaining = int(info.boostRemaining)

	if "status" in info:
		status = info.status



	modulate = _o7f2a09ee if status == _o923cfc1b else Color.WHITE
	self_modulate = _ocb75e33a if boost and status != _o923cfc1b else Color.WHITE
	sparkle.emitting = boost and status != _o923cfc1b

	if status == _o923cfc1b:
		disabled = true

	_ofe210ca8()

	if region in Resources._obe1ded85:
		flag.texture = Resources._obe1ded85[region]

	name_label.text = name
	_o637dd1f9.text = tr("WORLD_PLAYER_COUNT") % [players, max_players]
	_o4d817cf2 = name_label.text


	if _o16ded3ac != -1:
		IP.erase_resolve_item(_o16ded3ac)

	_o16ded3ac = IP.resolve_hostname_queue_item(host)




func _ofe210ca8() -> void :
	boosts.visible = boost and status != _o923cfc1b

	if not boosts.visible:
		return

	for index in boost_icons.size():
		boost_icons[index].visible = boost_effects.is_empty() or (index < boost_effects.size() and int(boost_effects[index]) > 0)

	_oeb59f3a5.set_text(_o54021a6b())


func _o1c40b074() -> void :
	var area: Rect2 = Rect2(boosts.get_parent_control().position + boosts.position, boosts.size)

	sparkle.position.x = area.get_center().x
	sparkle.emission_rect_extents.x = maxf(area.size.x / 2.0 - _o7a966d3e, 1.0)


func _o54021a6b() -> String:
	var lines: PackedStringArray = ["[b]%s[/b]" % tr("WISHING_WELL_INFO_TITLE")]

	for index in mini(boost_effects.size(), _oc387e584.size()):
		var percent: int = int(boost_effects[index])

		if percent > 0:
			lines.append("%s +%d%%" % [tr(_oc387e584[index]), percent])

	if boost_remaining > 0:
		lines.append("[color=%s]%s[/color]" % [EffectBarElement._oe4bfece4, tr("EFFECT_TIME_LEFT") % Utils._oae91a6b2(boost_remaining / _o19d9abf7)])

	return "\n".join(lines)


func poll_resolver() -> void :
	var resolve_status: int = IP.get_resolve_item_status(_o16ded3ac)

	if resolve_status == IP.RESOLVER_STATUS_WAITING:
		return

	var ip_address: String = IP.get_resolve_item_address(_o16ded3ac) if resolve_status == IP.RESOLVER_STATUS_DONE else ""

	IP.erase_resolve_item(_o16ded3ac)
	_o16ded3ac = -1


	if ip_address.is_empty():
		Log.warning("World %s host %s did not resolve, so it shows no latency." % [name_label.text, host], "WorldElement")
		return



	peer.connect_to_host(ip_address, port)
	ping()


func ping() -> void :
	start_time = Time.get_ticks_msec()
	peer.put_packet(PackedByteArray([1]))
	_o0c067d48.start(_o78d798fa)


func is_available() -> bool:
	return status == _of76c4dda


func _process(_delta: float) -> void :
	if _o16ded3ac != -1:
		poll_resolver()

	if peer.get_available_packet_count() > 0:
		peer.get_packet()
		peer.close()

		_o1d9acbdc = Time.get_ticks_msec() - start_time
		name_label.text = tr("WORLD_LATENCY") % [_o4d817cf2, _o1d9acbdc]

		pinged.emit()
