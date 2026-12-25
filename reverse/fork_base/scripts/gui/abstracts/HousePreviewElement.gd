class_name HousePreviewElement

extends Button












@onready var privacy_icon: TextureRect = $"Content/Info/Name Row/Privacy"


@onready var _o6d9dc6e2: Tooltip = $"Content/Info/Name Row/Privacy/Tooltip"


@onready var _o7a6a7588: Label = $"Content/Info/Name Row/Owner Name"


@onready var home_dot: PanelContainer = $"Content/Info/Name Row/Home"


@onready var _of99aee19: TextureRect = $"Content/Info/Name Row/Decorated"


@onready var stars: RatingStars = $"Content/Info/Name Row/Stars"


@onready var _o00bd72c1: Label = $"Content/Info/Rating Row/Ratings"


@onready var _o86430784: Label = $"Content/Info/Rating Row/Visitors"


@onready var favourites_label: Label = $"Content/Info/Rating Row/Favourites"


@onready var _oc3e02ecc: Label = $"Content/Info/Stats"


@onready var favorite_button: TextureButton = $"Content/Favorite Button"


@onready var heart_pop: AnimatedSpriteSheet = $"Content/Favorite Button/Pop"






var owner_username: String = ""


var is_favorited: bool = false


var favorited_count: int = 0


var heart_tween: Tween = null






const _odda6ae33: Dictionary = {
	Modules.HousePrivacy.Public: preload("res://images/interface/icons/privacy_public.png"), 
	Modules.HousePrivacy.FriendsOnly: preload("res://images/interface/icons/privacy_friends.png"), 
	Modules.HousePrivacy.Private: preload("res://images/interface/icons/privacy_private.png")
}


const _oabaf2191: Dictionary = {
	Modules.HousePrivacy.Public: "HOUSING_PRIVACY_PUBLIC", 
	Modules.HousePrivacy.FriendsOnly: "HOUSING_PRIVACY_FRIENDS", 
	Modules.HousePrivacy.Private: "HOUSING_PRIVACY_PRIVATE"
}


const _oa7034073: int = -1


const _oa0f63a2d: Color = Color(1.3, 1.3, 1.3, 1)


const _od200bfcf: float = 1.35
const _ofe32c05e: float = 0.09
const _of184d79c: float = 0.16






signal favorite_toggled(owner: String, favorited: bool)


signal visit_requested(owner: String)






func _ready() -> void :
	pressed.connect(_o838523fd)

	favorite_button.toggled.connect(_ob50f68c6)
	favorite_button.mouse_entered.connect(_o90ab089f.bind(true))
	favorite_button.mouse_exited.connect(_o90ab089f.bind(false))
	heart_pop.finished.connect(heart_pop.hide)






func update(_0: Dictionary) -> void :
	owner_username = str(_0.get("username", "")).to_lower()
	favorited_count = int(_0.get("favoritedCount", 0))
	is_favorited = bool(_0.get("favorited", false))

	_o7a6a7588.text = _o69368255(_0)

	var _1: String = str(_0.get("activeTime", ""))


	home_dot.visible = bool(_0.get("ownerHome", not _1.is_empty()))
	_of99aee19.visible = bool(_0.get("decorated", false))

	_o430be00d(int(_0.get("privacy", _oa7034073)))
	_o12df480a(float(_0.get("averageRating", 0.0)), int(_0.get("totalRatings", 0)))

	_o86430784.text = Utils._o1d4231fd(int(_0.get("visitorCount", 0)))
	_oc3e02ecc.text = _o5b357f0d(int(_0.get("decorationsCount", 0)), _1)

	favorite_button.set_pressed_no_signal(is_favorited)

	_oba811e25()




func _o69368255(_2: Dictionary) -> String:
	var _3: String = str(_2.get("username", ""))
	var _4: String = str(_2.get("display_name", ""))
	var _5: String = str(_2.get("worldName", ""))


	if _4.is_empty():
		_4 = Utils._o8a5fe642(_3)

	if not bool(_2.get("isOnline", false)):
		return tr("HOUSE_PREVIEW_OWNER_OFFLINE") % [_4]

	if _5.is_empty():
		return _4

	return tr("HOUSE_PREVIEW_OWNER_WORLD") % [_4, _5]





func _o5b357f0d(_6: int, _7: String) -> String:
	var _8: PackedStringArray = []


	if _6 > 0:
		_8.append(tr("HOUSE_PREVIEW_DECORATIONS_ONE" if _6 == 1 else "HOUSE_PREVIEW_DECORATIONS_MANY") % [_6])

	if not _7.is_empty():
		_8.append(tr("HOUSE_PREVIEW_ACTIVE_TIME") % [_7])

	return " | ".join(_8) if not _8.is_empty() else tr("HOUSE_PREVIEW_NO_STATS")




func _o430be00d(_9: int) -> void :
	privacy_icon.visible = _odda6ae33.has(_9)

	if not privacy_icon.visible:
		return

	privacy_icon.texture = _odda6ae33[_9]
	_o6d9dc6e2.set_text(_oabaf2191[_9])





func _o12df480a(_10: float, _11: int) -> void :
	stars._o12df480a(_10 if _11 > 0 else 0.0)

	_o00bd72c1.text = "(%s)" % Utils._o1d4231fd(_11) if _11 > 0 else tr("NO_RATINGS_YET")




func _oe0f1f96d(_12: bool) -> void :

	if _12 != is_favorited:
		favorited_count = maxi(0, favorited_count + (1 if _12 else -1))

	is_favorited = _12

	favorite_button.set_pressed_no_signal(_12)

	_oba811e25()


func _oba811e25() -> void :
	favourites_label.text = Utils._o1d4231fd(favorited_count)


func _o79c7cbf0() -> void :
	favorite_button.hide()


func _o838523fd() -> void :
	visit_requested.emit(owner_username)




func _ob50f68c6(_13: bool) -> void :
	is_favorited = _13
	favorited_count = maxi(0, favorited_count + (1 if _13 else -1))

	_oba811e25()

	if _13:
		pop_heart()

	favorite_toggled.emit(owner_username, _13)


func pop_heart() -> void :
	if Modules.GameSettings.reduced_effects:
		return

	if heart_tween:
		heart_tween.kill()

	favorite_button.pivot_offset = favorite_button.size / 2.0

	heart_tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	heart_tween.tween_property(favorite_button, "scale", Vector2.ONE * _od200bfcf, _ofe32c05e)
	heart_tween.tween_property(favorite_button, "scale", Vector2.ONE, _of184d79c)

	heart_pop.show()
	heart_pop._o51de6544()




func _o90ab089f(_14: bool) -> void :
	favorite_button.modulate = _oa0f63a2d if _14 else Color.WHITE
