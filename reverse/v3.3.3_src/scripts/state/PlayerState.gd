class_name PlayerState

extends GameState















var username: String = ""


var display_name: String = ""


var pvp: bool = false


var account_type: int = 0




var rank: int = 0


var active_subscription: bool = false


var membership_expiration: int = 0




var health: int = 0
var max_health: int = 0


var mana: int = 0
var max_mana: int = 0


var divinity: int = 0
var max_divinity: int = 0


var total_weight: float = 0.0





var appearance: Dictionary = {}
















func apply(_0: Dictionary) -> void :

	if "username" in _0:
		username = _0.username

	if "name" in _0:
		display_name = _0.name

	if "pvp" in _0:
		pvp = _0.pvp

	if "account_type" in _0:
		account_type = _0.account_type

	if "rank" in _0:
		rank = _0.rank

	if "active_subscription" in _0:
		active_subscription = _0.active_subscription

	if "membership_expiration" in _0:
		membership_expiration = _0.membership_expiration


	if "membership_expiration_time" in _0:
		membership_expiration = _0.membership_expiration_time

	if "health" in _0:
		health = _0.health

	if "max_health" in _0:
		max_health = _0.max_health

	if "mana" in _0:
		mana = _0.mana

	if "max_mana" in _0:
		max_mana = _0.max_mana

	if "divinity" in _0:
		divinity = _0.divinity

	if "max_divinity" in _0:
		max_divinity = _0.max_divinity

	if "total_weight" in _0:
		total_weight = _0.total_weight

	if "appearance" in _0:
		appearance = _0.appearance

	emit_changed()



func _ocaa6dcdb(_1: int, _2: int, _3: int) -> void :
	match _1:
		Modules.PointsType.Health:
			health = _2
			max_health = _3
		Modules.PointsType.Mana:
			mana = _2
			max_mana = _3
		Modules.PointsType.Divinity:
			divinity = _2
			max_divinity = _3
		_:
			return

	emit_changed()


func _o7cca90d3() -> bool:
	return rank == Modules.Ranks.TierOne or rank == Modules.Ranks.TierTwo or rank == Modules.Ranks.TierThree




func _oac782ffe() -> bool:
	return rank == Modules.Ranks.Admin or rank == Modules.Ranks.HollowAdmin or rank == Modules.Ranks.Moderator or \
	rank == Modules.Ranks.Artist or (rank >= Modules.Ranks.TierOne and rank <= Modules.Ranks.TierSeven)



func clear() -> void :
	username = ""
	display_name = ""
	pvp = false
	account_type = 0
	rank = 0
	active_subscription = false
	membership_expiration = 0
	health = 0
	max_health = 0
	mana = 0
	max_mana = 0
	divinity = 0
	max_divinity = 0
	total_weight = 0.0
	appearance = {}

	emit_changed()
