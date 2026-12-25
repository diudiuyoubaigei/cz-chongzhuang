class_name Audio

extends AudioStreamPlayer











@onready var combat: AudioStreamPlayer2D = get_node_or_null("Combat")


@onready var combat_secondary: AudioStreamPlayer2D = get_node_or_null("CombatSecondary")


@onready var gathering: AudioStreamPlayer2D = get_node_or_null("Gathering")


@onready var crafting_channel: AudioStreamPlayer2D = get_node_or_null("Crafting")


@onready var ui: AudioStreamPlayer = get_node_or_null("UI")


@onready var walking: AudioStreamPlayer2D = get_node_or_null("Walking")


@onready var armour: AudioStreamPlayer2D = get_node_or_null("Armour")


@onready var notifications: AudioStreamPlayer = get_node_or_null("Notifications")







var listener: AudioListener2D


var fade_tween: Tween


var crossfade_tween: Tween


var music_buffer: AudioStreamPlayer



var current_song: String = ""



var _oe0607e4e: bool = false


var master_volume_offset: float = Modules.GameSettings.master_offset


var music_volume_offset: float = Modules.GameSettings.music_offset


var sfx_volume_offset: float = Modules.GameSettings.sfx_offset


var walking_volume_offset: float = Modules.GameSettings.walking_offset


var notification_volume_offset: float = Modules.GameSettings.notification_offset


var ambience_volume_offset: float = Modules.GameSettings.ambience_offset




var soundscapes: Dictionary = {}



var _o2c94eed0: Dictionary = {}



var listener_position: Vector2 = Vector2.ZERO


var diurnal_cycle: Modules.DiurnalCycles = Modules.DiurnalCycles.Day


var _o01918dea: Vector2i = Vector2i.ZERO


var _o05ea69bb: Dictionary = {}



var playbacks: Dictionary = {}



var _of347ceda: Dictionary = {}


var crafting_randomizers: Dictionary = {}


var magic_randomizers: Dictionary = {}





var _ob965b086: Dictionary = {}



var walking_remote: AudioStreamPlayer2D




var fishing: AudioStreamPlayer2D



var fishing_rod: AudioStreamPlayer2D



var _o0021e8d1: Dictionary = {}



var _obad2b29d: Dictionary = {}


var _o6dafd97c: String = ""


var fishing_bed_tweens: Dictionary = {}






const _oa232c7c9: float = -20


const _o70be2605: float = -15


const _o7293169d: float = -15


const _oded92924: int = 150


const _o117d5e15: int = 200


const _of757bf83: int = 200


const _o0a49597b: int = 550


const _oe07220b8: int = 200



const _o565068b6: int = 60



const _o6322be95: int = 6


const _oa975b216: float = -15


const _o1402870d: float = 2.0








const _o148aa5a3: float = 400.0
const _oab6ff421: float = 1.5


const _o11f78c5c: float = 320.0
const _o1f79d188: float = 2.0


const _oa018ed45: float = 224.0
const _o92dbe41b: float = 2.5





const _o779c098e: float = 6.0


const _o9fb598bf: float = 0.12
const _o025ddd7a: float = 0.35





const _o69f1a7bd: Dictionary = {
	"fishing/reel": 0.0, 
	"fishing/reel_fight": 9.0, 
	"fishing/slack": 2.9, 
	"fishing/slack_fight": 2.2
}








const _o2c7ea43b: Dictionary = {
	"blade_hit": ["attack/blade_hit_", ""], 
	"miss": ["attack/miss_", ""], 
	"clash": ["attack/clash_", ""], 
	"archery_shoot": ["attack/archery_shoot_", ""], 
	"archery_hurt": ["hurt/archery_hurt_", ""], 
	"hurt_male": ["hurt/hurt_male_", ""], 
	"generic_hit": ["hurt/generic_hit_", ""], 
	"kill": ["kill", ""], 
	"mining": ["skills/mining_", ""], 
	"lumberjacking": ["skills/lumberjacking_", ""], 
	"fishing": ["skills/fishing_", "attempt"], 
	"fishing_attempt": ["skills/fishing_attempt_", ""], 
	"foraging": ["skills/foraging_", ""], 
	"digging": ["skills/digging_", ""], 
	"architecture_decoration": ["skills/architecture_decoration_", ""], 
	"architecture_piece": ["skills/architecture_piece_", ""], 
	"kazoo_levelup": ["jingles/kazoo_levelup_", ""], 
	"armour_heavy": ["armour/armour_heavy_", ""], 
	"armour_medium": ["armour/armour_medium_", ""], 
	"armour_light": ["armour/armour_light_", ""], 
	"dirt": ["dirt_", ""], 
	"grass": ["grass_", ""], 
	"snow": ["snow_", ""], 
	"stone": ["stone_", ""], 
	"wood_walk": ["wood_", ""], 
	"gallop_dirt": ["mounts/gallop_dirt_", ""], 
	"gallop_grass": ["mounts/gallop_grass_", ""], 
	"gallop_snow": ["mounts/gallop_snow_", ""], 
	"gallop_stone": ["mounts/gallop_stone_", ""], 
	"gallop_wood": ["mounts/gallop_wood_", ""], 
	"summon_whistle": ["mounts/summon_whistle_", ""], 
	"fishing_cast": ["fishing/cast_", ""], 
	"fishing_bite": ["fishing/bite_", ""], 
	"fishing_snap": ["fishing/snap_", ""], 
	"fishing_trophy": ["fishing/trophy_", ""], 
}


const _o72e669e3: Dictionary = {
	"block_shield": "attack/block_shield", 
	"fishing_catch": "fishing/catch", 
	"fishing_lure": "fishing/lure", 
	"overboard_shatter": "teleport", 
}







func _ready() -> void :

	AudioController.audio_volume_changed.connect(_o7c0ed107)
	AudioController.play_sfx_requested.connect(_o9f8304fc)


	music_buffer = AudioStreamPlayer.new()
	music_buffer.bus = "Music"
	music_buffer.volume_db = -80
	add_child(music_buffer)



	bus = "Music"
	_o5ca83bb7(combat, "Combat", 4)
	_o5ca83bb7(combat_secondary, "Combat", 2)
	_o5ca83bb7(gathering, "Gathering", 2)
	_o5ca83bb7(crafting_channel, "Crafting", 2)
	_o5ca83bb7(ui, "UI", 8)




	_o5ca83bb7(walking, "Walking", 4)
	_o5ca83bb7(armour, "Walking", 6)


	walking_remote = AudioStreamPlayer2D.new()
	add_child(walking_remote)
	_o5ca83bb7(walking_remote, "Walking", 4)
	_o5ca83bb7(notifications, "UI")


	fishing = AudioStreamPlayer2D.new()
	add_child(fishing)
	_o5ca83bb7(fishing, "Gathering", 6)

	fishing_rod = AudioStreamPlayer2D.new()
	add_child(fishing_rod)
	_o5ca83bb7(fishing_rod, "Gathering", 4)




	listener = AudioListener2D.new()
	add_child(listener)
	listener.make_current()


	_oe9633cff(combat, _o148aa5a3, _oab6ff421)
	_oe9633cff(combat_secondary, _o148aa5a3, _oab6ff421)
	_oe9633cff(gathering, _o11f78c5c, _o1f79d188)
	_oe9633cff(crafting_channel, _o11f78c5c, _o1f79d188)
	_oe9633cff(walking, _oa018ed45, _o92dbe41b)
	_oe9633cff(walking_remote, _oa018ed45, _o92dbe41b)
	_oe9633cff(armour, _oa018ed45, _o92dbe41b)
	_oe9633cff(fishing, _o11f78c5c, _o1f79d188)
	_oe9633cff(fishing_rod, _o11f78c5c, _o1f79d188)


	for _0 in [gathering, fishing, fishing_rod]:
		add_remote_channel(_0)




	set_master_volume_offset(master_volume_offset)
	set_music_volume_offset(music_volume_offset)
	set_sfx_volume_offset(sfx_volume_offset)
	set_walking_volume_offset(walking_volume_offset)
	set_notification_volume_offset(notification_volume_offset)
	set_ambience_volume_offset(ambience_volume_offset)









func _o5ca83bb7(_1: Node, _2: String, _3: int = 0) -> void :
	if not _1: return


	_1.bus = _2


	if _3 > 0:
		var _4: AudioStreamPolyphonic = AudioStreamPolyphonic.new()
		_4.polyphony = _3

		_1.stream = _4
		_1.play()


		playbacks[_1] = _1.get_stream_playback()





func add_remote_channel(_5: AudioStreamPlayer2D) -> void :

	if not _5:
		return

	var _6: AudioStreamPlayer2D = AudioStreamPlayer2D.new()

	add_child(_6)
	_o5ca83bb7(_6, _5.bus, _o6322be95)
	_oe9633cff(_6, _5.max_distance, _5.attenuation)

	_o0021e8d1[_5] = _6







func _oe9633cff(_7: Node, _8: float, _9: float) -> void :
	if not (_7 is AudioStreamPlayer2D): return

	_7.max_distance = _8
	_7.attenuation = _9





func _o4708123f(_10: Vector2) -> void :
	listener_position = _10


	if listener: listener.position = _10

	_ob22107ef()




func _off3dd26f(_11: Modules.DiurnalCycles) -> void :
	diurnal_cycle = _11

	_oa197aa1e()







func _o4acc01df(_12: AudioStreamPlayer2D, _13: Vector2) -> bool:
	var _14: float = _12.max_distance

	if _14 <= 0: return true

	return listener_position.distance_squared_to(_13) < _14 * _14













func _o9c06db68(_15: String) -> AudioStream:
	if _ob965b086.has(_15):
		return _ob965b086[_15]

	var _16: AudioStream = null

	if _o72e669e3.has(_15):
		_16 = Resources.get_sound(_o72e669e3[_15])
	elif _o2c7ea43b.has(_15):
		var _17: Array = _o2c7ea43b[_15]

		_16 = _oa0848a7c(_17[0], _17[1])

	_ob965b086[_15] = _16

	return _16




func _oa0848a7c(_18: String, _19: String = "") -> AudioStreamRandomizer:
	var _20: AudioStreamRandomizer = AudioStreamRandomizer.new()
	_20.playback_mode = AudioStreamRandomizer.PLAYBACK_RANDOM_NO_REPEATS


	for _21 in Resources._o7f20cc8f:
		if _21.begins_with(_18):

			if not _19.is_empty() and _21.contains(_19): continue

			var _22: AudioStream = Resources._o0c3a47ce(Resources._o7f20cc8f[_21])

			if _22:
				_20.add_stream(-1, _22)

	if _20.get_streams_count() > 0:
		return _20

	return null





func play_positional(_23: AudioStreamPlayer2D, _24: AudioStream, _25: Vector2, 
		_26: String, _27: int, _28: float = 1, _29: float = 0.0) -> void :
	if not _23 or not _24: return




	if not _o4acc01df(_23, _25): return


	var _30: float = Time.get_ticks_msec()
	if _30 - _o05ea69bb.get(_26, 0.0) < _27 / _28: return

	_o05ea69bb[_26] = _30


	_23.position = _25


	if _23 in playbacks:
		playbacks[_23].play_stream(_24, 0, _29)
	else:
		_23.stream = _24
		_23.play(0)





func play_shared(_31: AudioStreamPlayer2D, _32: AudioStream, _33: Vector2, _34: String, 
		_35: int, _36: bool, _37: float = 0.0) -> void :

	if not _36:
		play_positional(_31, _32, _33, _34, _35, 1, _37)

		return

	play_positional(_o0021e8d1.get(_31), _32, _33, _34 + "_remote", _35, 1, _37)




func play_nonpositional(_38: AudioStreamPlayer, _39: AudioStream) -> void :
	if not _39: return


	if _38 in playbacks:
		var _40: AudioStreamPlaybackPolyphonic = playbacks[_38]


		if _39 in _of347ceda and _40.is_stream_playing(_of347ceda[_39]):
			return


		_of347ceda[_39] = _40.play_stream(_39)
	else:
		_38.stream = _39
		_38.play(0)






func _o2d816d79(_41: String = "") -> void :


	if _41 == current_song and (playing or music_buffer.playing): return

	current_song = _41


	if fade_tween:
		fade_tween.kill()

	if crossfade_tween:
		crossfade_tween.kill()


	var _42: AudioStream = Resources._o21fcd6fa(_41)



	if not _42:
		current_song = ""

		fade_tween = create_tween()
		fade_tween.tween_property(self, "volume_db", -80, 2)
		fade_tween.tween_callback(stop)

		if music_buffer.playing:
			crossfade_tween = create_tween()
			crossfade_tween.tween_property(music_buffer, "volume_db", -80, 2)
			crossfade_tween.tween_callback(music_buffer.stop)

		return


	_42.loop = true
	music_buffer.stream = _42
	music_buffer.volume_db = -80
	music_buffer.play(0)


	fade_tween = create_tween()
	fade_tween.tween_property(self, "volume_db", -80, 2)
	fade_tween.tween_callback(stop)


	var _43: float = _oa232c7c9 + music_volume_offset
	crossfade_tween = create_tween()
	crossfade_tween.tween_property(music_buffer, "volume_db", _43, 2)
	crossfade_tween.tween_callback(_ob2e2e001)


func _ob2e2e001() -> void :

	stream = music_buffer.stream
	volume_db = music_buffer.volume_db

	play(music_buffer.get_playback_position())


	music_buffer.stop()
	music_buffer.volume_db = -80





func _o935eda86(_44: String, _45: Vector2) -> void :

	match _44:
		"skills/fishing_attempt":
			play_fishing_attempt_sfx(_45)
			return

		"skills/fishing":
			play_fishing_sfx(_45)
			return

		"skills/digging":
			play_digging_sfx(_45)
			return

		"skills/architecture_decoration":
			play_architecture_decoration_sfx(_45)
			return

		"skills/architecture_piece":
			play_architecture_piece_sfx(_45)
			return


	if _44.begins_with("jingles/"):
		play_jingle(_44)
		return

	if _44.begins_with("magic/"):
		play_magic_sfx(_44, _45)
		return


	_o85f5117c(_44, _45)



func _o85f5117c(_46: String, _47: Vector2) -> void :
	var _48: AudioStream = Resources.get_sound(_46)
	if not _48: return


	if _46.begins_with("attack/") or _46.begins_with("hurt/"):
		play_positional(combat, _48, _47, "combat", _oded92924)


	elif _46.begins_with("skills/"):
		play_positional(gathering, _48, _47, "gathering", _o117d5e15)


	elif _46.begins_with("armour/"):
		play_positional(armour, _48, _47, "armour", _oe07220b8)


	else:
		play_nonpositional(ui, _48)



func play_ui_sfx(_49: String) -> void :
	play_nonpositional(ui, Resources.get_sound(_49))



func _o98c73443(_50: int, _51: bool) -> void :
	var _52: bool = _50 == Modules.Equipment.Pendant or _50 == Modules.Equipment.Ring

	if _51:
		play_ui_sfx("misc/equip_jewelry" if _52 else "misc/equip")
	else:
		play_ui_sfx("misc/unequip_jewelry" if _52 else "misc/unequip")




func _o8235e2bb(_53: Vector2) -> void :
	play_positional(combat, _o9c06db68("blade_hit"), _53, "combat", _oded92924)


func _ofd3e1f75(_54: Vector2) -> void :
	play_positional(combat, _o9c06db68("miss"), _54, "combat", _oded92924)




func _o7fe27ec2(_55: Vector2, _56: bool = false) -> void :

	var _57: AudioStream = _o9c06db68("block_shield") if _56 and randi_range(0, 1) == 0 else _o9c06db68("clash")

	play_positional(combat, _57, _55, "combat", _oded92924)


func _o8d881af5(_58: Vector2) -> void :
	play_positional(combat, _o9c06db68("archery_shoot"), _58, "combat", _oded92924)


func _o0ceab374(_59: Vector2) -> void :
	play_positional(combat, _o9c06db68("archery_hurt"), _59, "combat", _oded92924)




func _o04296adc(_60: int, _61: Vector2) -> void :

	play_positional(combat, _o9c06db68("hurt_male"), _61, "combat", _oded92924)


	var _62: AudioStream = _o9c06db68("archery_hurt") if _60 == Modules.CombatStyle.Archery else _o9c06db68("generic_hit")

	if not _62: return


	combat_secondary.position = _61

	if combat_secondary in playbacks:
		var _63: AudioStreamPlaybackPolyphonic = playbacks[combat_secondary]


		if _62 in _of347ceda and _63.is_stream_playing(_of347ceda[_62]):
			return

		_of347ceda[_62] = _63.play_stream(_62)
	else:
		combat_secondary.stream = _62
		combat_secondary.play(0)


func _o7c8d7735(_64: Vector2) -> void :
	play_positional(combat, _o9c06db68("kill"), _64, "combat", _oded92924)







func play_magic_sfx(_65: String, _66: Vector2) -> void :
	if _65 not in magic_randomizers:

		magic_randomizers[_65] = _oa0848a7c(_65 + "_")

	play_positional(combat, magic_randomizers[_65], _66, "magic", _oded92924)






func _od11c5736(_67: Vector2, _68: bool = false) -> void :
	play_shared(gathering, _o9c06db68("mining"), _67, "gathering", _o117d5e15, _68)




func _o79333b95(_69: Vector2, _70: bool = false) -> void :
	play_shared(gathering, _o9c06db68("lumberjacking"), _69, "gathering", _o117d5e15, _70)




func play_fishing_sfx(_71: Vector2, _72: bool = false) -> void :
	play_shared(gathering, _o9c06db68("fishing"), _71, "gathering", _o117d5e15, _72)




func play_fishing_attempt_sfx(_73: Vector2, _74: bool = false) -> void :
	play_shared(gathering, _o9c06db68("fishing_attempt"), _73, "gathering", _o117d5e15, _74)




func _ob5f77680(_75: Vector2, _76: bool = false) -> void :
	play_shared(gathering, _o9c06db68("foraging"), _75, "gathering", _o117d5e15, _76)


func play_digging_sfx(_77: Vector2) -> void :
	play_positional(gathering, _o9c06db68("digging"), _77, "gathering", _o117d5e15)


func play_architecture_decoration_sfx(_78: Vector2) -> void :
	play_positional(crafting_channel, _o9c06db68("architecture_decoration"), _78, "crafting", _o117d5e15)


func play_architecture_piece_sfx(_79: Vector2) -> void :
	play_positional(crafting_channel, _o9c06db68("architecture_piece"), _79, "crafting", _o117d5e15)






func _ob1df1631(_80: Vector2, _81: bool = false) -> void :
	play_shared(fishing_rod, _o9c06db68("fishing_cast"), _80, "fishing_cast", _o565068b6, _81)




func _od4fb9a90(_82: Vector2, _83: bool = false) -> void :
	play_shared(fishing, _o9c06db68("fishing_lure"), _82, "fishing_lure", _o565068b6, _83, 
		_o779c098e)


func _oec1796f8(_84: Vector2) -> void :
	play_positional(fishing, _o9c06db68("fishing_bite"), _84, "fishing_bite", _o565068b6)




func _o3322498d(_85: Vector2, _86: bool = false) -> void :
	play_shared(fishing, _o9c06db68("fishing_catch"), _85, "fishing_catch", _o565068b6, _86)





func _odd29a24c(_87: Vector2, _88: bool) -> void :

	if _88:
		play_nonpositional(ui, _o9c06db68("fishing_trophy"))

		return

	play_shared(fishing, _o9c06db68("fishing_trophy"), _87, "fishing_trophy", _o565068b6, true)




func _o21c54c3a(_89: Vector2, _90: bool = false) -> void :
	play_shared(fishing, _o9c06db68("fishing_snap"), _89, "fishing_snap", _o565068b6, _90)











func _of1ad4b67(_91: bool, _92: bool, _93: bool) -> void :
	var _94: String = ""


	if _91:
		_94 = ("fishing/reel" if _93 else "fishing/slack") + ("_fight" if _92 else "")

	if _94 == _o6dafd97c:
		return


	if _o6dafd97c.is_empty():
		start_fishing_beds()

	_o6dafd97c = _94

	for _95 in _obad2b29d:
		fade_fishing_bed(_95, _o93a5d556(_95))


func start_fishing_beds() -> void :

	if _obad2b29d.is_empty():
		for _96 in _o69f1a7bd:
			var _97: AudioStreamPlayer = AudioStreamPlayer.new()

			_97.stream = Resources.get_sound(_96)
			_97.bus = "Gathering"
			_97.volume_db = -80.0

			add_child(_97)

			_obad2b29d[_96] = _97

	for _98 in _obad2b29d:
		var _99: AudioStreamPlayer = _obad2b29d[_98]


		if _99.playing or _99.stream == null:
			continue

		var _100: float = 0.0


		if _99.stream is AudioStreamOggVorbis:
			_100 = (_99.stream as AudioStreamOggVorbis).loop_offset

		_99.volume_db = -80.0
		_99.play(_100)





func fade_fishing_bed(_101: String, _102: float) -> void :
	var _103: AudioStreamPlayer = _obad2b29d[_101]


	if fishing_bed_tweens.get(_101):
		fishing_bed_tweens[_101].kill()

	var _104: bool = _o6dafd97c.is_empty()
	var _105: Tween = create_tween()

	_105.tween_property(_103, "volume_db", _102, _o025ddd7a if _104 else _o9fb598bf)


	if _104:
		_105.tween_callback(_103.stop)

	fishing_bed_tweens[_101] = _105






func _o93a5d556(_106: String) -> float:

	if _106 != _o6dafd97c:
		return -80.0

	return _o70be2605 + sfx_volume_offset + float(_o69f1a7bd[_106])


func _o35eaf6cc() -> void :

	if _o6dafd97c.is_empty() or not _obad2b29d.has(_o6dafd97c):
		return

	fade_fishing_bed(_o6dafd97c, _o93a5d556(_o6dafd97c))






func _o087425a3(_107: Vector2, _108: bool = false) -> void :
	play_shared(fishing, _o9c06db68("overboard_shatter"), _107, "overboard_shatter", _o565068b6, _108)




func _o52df62b6(_109: String, _110: Vector2) -> void :

	if _109 not in crafting_randomizers:
		crafting_randomizers[_109] = _oa0848a7c("skills/" + _109 + "_")

	play_positional(crafting_channel, crafting_randomizers[_109], _110, "crafting", _o117d5e15)






func play_jingle(_111: String = "") -> void :
	if _111.begins_with("jingles/levelup_") and _o9c06db68("kazoo_levelup") and randi() % 100 == 10:
		play_nonpositional(ui, _o9c06db68("kazoo_levelup"))
		return

	var _112: AudioStream = Resources.get_sound(_111) if not _111.is_empty() else null

	play_nonpositional(ui, _112 if _112 else _o9c06db68("kazoo_levelup"))





func _o016fa38e(_113: AudioStream, _114: bool) -> void :
	if _113 is AudioStreamMP3 or _113 is AudioStreamOggVorbis:
		_113.loop = _114
	elif _113 is AudioStreamWAV:
		_113.loop_mode = AudioStreamWAV.LOOP_FORWARD if _114 else AudioStreamWAV.LOOP_DISABLED


func _of9cc5707() -> void :
	var _115: AudioStream = Resources.get_sound("lowhealth")
	if not _115: return




	_o016fa38e(_115, false)

	play_nonpositional(notifications, _115)


func _oecfd9860() -> void :
	var _116: AudioStream = Resources.get_sound("lowhealth")
	if not _116: return


	if _oe0607e4e: return


	notifications.stream = _116

	_o016fa38e(_116, true)

	_oe0607e4e = true

	notifications.play(0)


func _o7d34cd38() -> void :


	if not _oe0607e4e: return

	_oe0607e4e = false

	notifications.stop()


	_o016fa38e(Resources.get_sound("lowhealth"), false)


func _o59bd30e6(_117: String) -> void :
	play_nonpositional(notifications, Resources.get_sound(_117))




func _ocaa034dc(_118: String, _119: Vector2, _120: float, _121: String = "", _122: bool = false, _123: bool = false) -> void :

	if _123 and not Modules.GameSettings.hear_other_footsteps:
		return

	var _124: AudioStreamRandomizer


	var _125: AudioStreamPlayer2D = walking_remote if _123 else walking
	var _126: String = "walking_remote" if _123 else "walking"


	if _122:
		match _118:
			"dirt", "sand": _124 = _o9c06db68("gallop_dirt")
			"grass": _124 = _o9c06db68("gallop_grass")
			"snow": _124 = _o9c06db68("gallop_snow")
			"stone": _124 = _o9c06db68("gallop_stone")
			"wood": _124 = _o9c06db68("gallop_wood")

		play_positional(_125, _124, _119, _126, _o0a49597b, _120)
		return


	match _118:
		"dirt", "sand": _124 = _o9c06db68("dirt")
		"grass": _124 = _o9c06db68("grass")
		"snow": _124 = _o9c06db68("snow")
		"stone": _124 = _o9c06db68("stone")
		"wood": _124 = _o9c06db68("wood_walk")

	play_positional(_125, _124, _119, _126, _of757bf83, _120)


	if not _123:
		play_armour_sfx(_121, _119, _120)


func _o6654c614() -> void :
	play_nonpositional(ui, _o9c06db68("summon_whistle"))


func play_armour_sfx(_127: String, _128: Vector2, _129: float) -> void :
	if _127.is_empty(): return

	var _130: AudioStreamRandomizer


	match _127:
		"heavy": _130 = _o9c06db68("armour_heavy")
		"medium": _130 = _o9c06db68("armour_medium")
		"light": _130 = _o9c06db68("armour_light")
		_: return

	play_positional(armour, _130, _128, "armour", _oe07220b8, _129)





func _ob22107ef() -> void :
	if soundscapes.is_empty() and _o2c94eed0.is_empty(): return

	var _131: Vector2i = MapParser._o459270e2(Vector2i(listener_position))
	if _131 == _o01918dea: return

	_o01918dea = _131
	_of770b505()
	_o85b6ccd8()


func _o748b3c22(_132: Dictionary) -> void :
	var _133: int = _132.area_id


	if _132.soundscape.is_empty():
		remove_soundscape_source(_133)
		return


	var _134: int = _132.get("radius", 0)
	var _135: bool = _132.get("directional", false)

	var _136: Dictionary = {
		"area_id": _133, 
		"soundscape": _132.soundscape, 
		"day_soundscape": _132.get("day_soundscape", ""), 
		"night_soundscape": _132.get("night_soundscape", ""), 
		"dawn_soundscape": _132.get("dawn_soundscape", ""), 
		"dusk_soundscape": _132.get("dusk_soundscape", ""), 
		"radius": _134, 
		"directional": _135, 
	}


	if _134 > 0:
		_136["source_x"] = _132.source_x
		_136["source_y"] = _132.source_y


	var _137: String = _o7e44c7f0(_136)
	_136["resolved_key"] = _137




	var _138: float = -80
	if _133 in _o2c94eed0:
		var _139: Dictionary = _o2c94eed0[_133]

		if _139.directional and "directional_player" in _139:
			_138 = _139.directional_player.volume_db
			_139.directional_player.stop()
			_139.directional_player.queue_free()
		elif _139.resolved_key in soundscapes:
			soundscapes[_139.resolved_key].sources.erase(_133)

	_136["carry_volume_db"] = _138
	_o2c94eed0[_133] = _136
	_o2b238f0b(_137, _136)




func _o7e44c7f0(_140: Dictionary) -> String:
	match diurnal_cycle:
		Modules.DiurnalCycles.Day:
			if not _140.day_soundscape.is_empty(): return _140.day_soundscape

		Modules.DiurnalCycles.Night:
			if not _140.night_soundscape.is_empty(): return _140.night_soundscape

		Modules.DiurnalCycles.Dawn:
			if not _140.dawn_soundscape.is_empty(): return _140.dawn_soundscape
			if not _140.day_soundscape.is_empty(): return _140.day_soundscape

		Modules.DiurnalCycles.Dusk:
			if not _140.dusk_soundscape.is_empty(): return _140.dusk_soundscape
			if not _140.night_soundscape.is_empty(): return _140.night_soundscape

	return _140.soundscape



func _o2b238f0b(_141: String, _142: Dictionary) -> void :

	if _142.directional and _142.radius > 0:
		add_directional_soundscape(_141, _142)
		return


	if _141 not in soundscapes:
		var _143: AudioStream = Resources.get_sound("soundscapes/" + _141)
		if not _143: return

		var _144: AudioStreamPlayer = AudioStreamPlayer.new()
		_144.bus = "Ambience"
		_144.volume_db = -80


		if _143 is AudioStreamOggVorbis:
			_143.loop = true

		_144.stream = _143
		add_child(_144)
		_144.play(0)

		soundscapes[_141] = {"player": _144, "sources": {}, "fade_tween": null}


	soundscapes[_141].sources[_142.area_id] = _142




	if soundscapes[_141].fade_tween:
		soundscapes[_141].fade_tween.kill()
		soundscapes[_141].fade_tween = null


	if _142.radius > 0:
		update_proximity_volume(_141)
	else:
		fade_soundscape(_141, _oa975b216 + ambience_volume_offset)




func add_directional_soundscape(_145: String, _146: Dictionary) -> void :
	var _147: AudioStream = Resources.get_sound("soundscapes/" + _145)
	if not _147: return

	if _147 is AudioStreamOggVorbis:
		_147.loop = true

	var _148: AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	_148.bus = "Ambience"
	_148.volume_db = _146.get("carry_volume_db", -80)


	_148.max_distance = 10000
	_148.attenuation = 0.0


	_148.position = Vector2(_146.source_x, _146.source_y) * 16

	_148.stream = _147
	add_child(_148)
	_148.play(0)


	_146["directional_player"] = _148


	update_directional_volume(_146)


func remove_soundscape_source(_149: int) -> void :
	if _149 not in _o2c94eed0: return

	var _150: Dictionary = _o2c94eed0[_149]


	if _150.directional and "directional_player" in _150:
		_150.directional_player.stop()
		_150.directional_player.queue_free()
		_o2c94eed0.erase(_149)
		return

	var _151: String = _150.resolved_key

	_o2c94eed0.erase(_149)

	if _151 not in soundscapes: return

	soundscapes[_151].sources.erase(_149)


	if soundscapes[_151].sources.is_empty():
		fade_soundscape_out(_151)
		return


	update_proximity_volume(_151)



func _oa197aa1e() -> void :
	for _152 in _o2c94eed0.keys():
		var _153: Dictionary = _o2c94eed0[_152]
		var _154: String = _153.resolved_key
		var _155: String = _o7e44c7f0(_153)


		if _155 == _154: continue


		if _153.directional and "directional_player" in _153:
			_153.directional_player.stop()
			_153.directional_player.queue_free()
			_153.erase("directional_player")
		elif _154 in soundscapes:

			soundscapes[_154].sources.erase(_152)

			if soundscapes[_154].sources.is_empty():
				fade_soundscape_out(_154)


		_153["resolved_key"] = _155
		_o2b238f0b(_155, _153)


func fade_soundscape(_156: String, _157: float) -> void :
	if _156 not in soundscapes: return

	var _158: Dictionary = soundscapes[_156]

	if _158.fade_tween:
		_158.fade_tween.kill()

	_158.fade_tween = create_tween()
	_158.fade_tween.tween_property(_158.player, "volume_db", _157, _o1402870d)


func fade_soundscape_out(_159: String) -> void :
	if _159 not in soundscapes: return

	var _160: Dictionary = soundscapes[_159]

	if _160.fade_tween:
		_160.fade_tween.kill()

	_160.fade_tween = create_tween()
	_160.fade_tween.tween_property(_160.player, "volume_db", -80, _o1402870d)
	_160.fade_tween.tween_callback(_oee188f3a.bind(_159))


func _oee188f3a(_161: String) -> void :
	if _161 not in soundscapes: return

	soundscapes[_161].player.stop()
	soundscapes[_161].player.queue_free()
	soundscapes.erase(_161)


func _of770b505() -> void :
	for _162 in soundscapes:
		update_proximity_volume(_162)


func update_proximity_volume(_163: String) -> void :
	if _163 not in soundscapes: return


	var _164: bool = false

	for _165 in soundscapes[_163].sources.values():
		if _165.radius > 0:
			_164 = true
			break

	if not _164: return


	soundscapes[_163].player.volume_db = _oc52c5ec0(soundscapes[_163])



func _oc52c5ec0(_166: Dictionary) -> float:
	var _167: Vector2i = MapParser._o459270e2(Vector2i(listener_position))
	var _168: float = 1.0

	for _169 in _166.sources.values():
		if _169.radius <= 0: continue

		var _170: Vector2 = Vector2(_169.source_x, _169.source_y)
		var _171: float = Vector2(_167).distance_to(_170)
		var _172: float = float(_169.radius)


		var _173: float = clampf(_171 / _172, 0.0, 1.0)

		if _173 < _168:
			_168 = _173

	var _174: float = 1.0 - _168

	if _174 <= 0.0: return -80

	return _oa975b216 + ambience_volume_offset + linear_to_db(_174)


func _o85b6ccd8() -> void :
	for _175 in _o2c94eed0.values():
		if _175.directional and "directional_player" in _175:
			update_directional_volume(_175)



func update_directional_volume(_176: Dictionary) -> void :
	var _177: Vector2i = MapParser._o459270e2(Vector2i(listener_position))
	var _178: Vector2 = Vector2(_176.source_x, _176.source_y)
	var _179: float = Vector2(_177).distance_to(_178)
	var _180: float = float(_176.radius)

	if _180 <= 0: return

	var _181: float = 1.0 - clampf(_179 / _180, 0.0, 1.0)

	if _181 <= 0.0:
		_176.directional_player.volume_db = -80
		return

	_176.directional_player.volume_db = _oa975b216 + ambience_volume_offset + linear_to_db(_181)


func _o7664dfc8() -> void :
	for _182 in soundscapes.keys():
		if soundscapes[_182].fade_tween:
			soundscapes[_182].fade_tween.kill()

		soundscapes[_182].player.stop()
		soundscapes[_182].player.queue_free()


	for _183 in _o2c94eed0.values():
		if _183.directional and "directional_player" in _183:
			_183.directional_player.stop()
			_183.directional_player.queue_free()

	soundscapes.clear()
	_o2c94eed0.clear()




func _o7c0ed107(_184: Modules.AudioType, _185: float) -> void :
	match _184:
		Modules.AudioType.Master:
			set_master_volume_offset(_185)

		Modules.AudioType.Music:
			set_music_volume_offset(_185)

		Modules.AudioType.SFX:
			set_sfx_volume_offset(_185)

		Modules.AudioType.Walking:
			set_walking_volume_offset(_185)

		Modules.AudioType.Notification:
			set_notification_volume_offset(_185)

		Modules.AudioType.Ambience:
			set_ambience_volume_offset(_185)



func _o9f8304fc(_186: String, _187: Vector2) -> void :

	var _188: Vector2 = listener_position if _187 == Vector2.ZERO else _187

	_o85f5117c(_186, _188)


func set_master_volume_offset(_189: float) -> void :
	master_volume_offset = _189
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), master_volume_offset)


func set_music_volume_offset(_190: float) -> void :
	music_volume_offset = _190
	volume_db = _oa232c7c9 + music_volume_offset


	if music_buffer.playing:
		music_buffer.volume_db = _oa232c7c9 + music_volume_offset



func set_sfx_volume_offset(_191: float) -> void :
	sfx_volume_offset = _191

	var _192: float = _o70be2605 + sfx_volume_offset

	if combat: combat.volume_db = _192
	if combat_secondary: combat_secondary.volume_db = _192
	if gathering: gathering.volume_db = _192
	if fishing: fishing.volume_db = _192
	if fishing_rod: fishing_rod.volume_db = _192
	if crafting_channel: crafting_channel.volume_db = _192
	if ui: ui.volume_db = _192

	for _193 in _o0021e8d1.values():
		_193.volume_db = _192

	_o35eaf6cc()



func set_walking_volume_offset(_194: float) -> void :
	walking_volume_offset = _194

	var _195: float = _o70be2605 + walking_volume_offset

	if walking: walking.volume_db = _195
	if walking_remote: walking_remote.volume_db = _195
	if armour: armour.volume_db = _195


func set_notification_volume_offset(_196: float) -> void :
	notification_volume_offset = _196

	if notifications: notifications.volume_db = _o7293169d + notification_volume_offset


func set_ambience_volume_offset(_197: float) -> void :
	ambience_volume_offset = _197


	for _198 in soundscapes:
		var _199: bool = false

		for _200 in soundscapes[_198].sources.values():
			if _200.radius > 0:
				_199 = true
				break

		if _199:
			update_proximity_volume(_198)
		else:
			soundscapes[_198].player.volume_db = _oa975b216 + ambience_volume_offset


	_o85b6ccd8()
