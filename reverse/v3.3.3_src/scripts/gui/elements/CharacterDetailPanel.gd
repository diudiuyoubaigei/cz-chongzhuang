class_name CharacterDetailPanel

extends NinePatchRect










@onready var icons_row: HBoxContainer = $"VBox/Icons"


@onready var player_sprite: Sprite2D = $"VBox/SpriteContainer/PlayerSprite"


@onready var name_label: Label = $"VBox/Name"


@onready var rank_label: Label = $"VBox/Rank"


@onready var level_label: Label = $"VBox/Level"


@onready var _o67de7cf1: Button = $"VBox/Play"






var base_texture: Texture2D = preload("res://images/sprites/player/base.png")


var _o18660f52: Texture2D = preload("res://images/sprites/player/base_nohead.png")


var current_username: String = ""


var skin_type: int = 0
var skin_colour: int = 0






signal play_pressed(username: String)






func display(_0: String, _1: int, _2: int, _3: int = 0, _4: Dictionary = {}, _5: Array = [], _6: String = "") -> void :
	current_username = _0


	name_label.text = Utils._oa722637c(_6, _0)


	for _7 in icons_row.get_children():
		_7.queue_free()


	if Resources._o3a2c95be.has(_2):
		add_icon(Resources._o3a2c95be[_2])


	if _3 != Modules.AccountType.Normal and Resources._oecb7688d.has(_3):
		add_icon(Resources._oecb7688d[_3])


	var _8: String = tr("RANK_PLAYER")


	if _2 == Modules.Ranks.HollowAdmin:
		_8 = tr("RANK_ADMIN")
	elif Utils._o9399ed2b.has(_2):
		_8 = tr(Utils._o9399ed2b[_2])

	rank_label.text = _8


	if Modules._oddc84e95.has(_2):
		rank_label.add_theme_color_override("font_color", Color(Modules._oddc84e95[_2]))
	else:
		rank_label.add_theme_color_override("font_color", Color(0.7, 0.7, 0.7))


	level_label.visible = _1 > 0
	if _1 > 0:
		level_label.text = tr("TOTAL_LEVEL") % _1

	_od13a8c96(_4, _5)


	var _9: Node = get_parent().get_node_or_null("Container") if get_parent() else null

	if _9:
		_9.modulate = Color(0.5, 0.5, 0.5, 1)

	visible = true


func add_icon(_10: Texture2D) -> void :
	var _11: TextureRect = TextureRect.new()
	_11.texture = _10
	_11.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icons_row.add_child(_11)



func _od13a8c96(_12: Dictionary, _13: Array) -> void :

	for _14 in player_sprite.get_children():
		_14.queue_free()


	var _15: bool = false
	var _16: bool = false
	var _17: bool = false
	var _18: bool = false
	var _19: bool = false
	var _20: bool = false
	var _21: bool = false


	skin_type = _12.get("skin_type", 0)
	skin_colour = _12.get("skin_colour", 0)

	if skin_type in Resources._o4d5f6938 and skin_colour in Resources._o4d5f6938[skin_type]:
		player_sprite.texture = Resources._o3b24dc59(Resources._o4d5f6938, skin_type, skin_colour)
	else:
		player_sprite.texture = base_texture



	_o531ecf70("Eyes", _12.get("eyes_type", 0), Resources._offdc30a4, _12.get("eyes_colour", 0))
	_o531ecf70("Hair", _12.get("hair_type", 0), Resources._o50284d46, _12.get("hair_colour", 0))
	_o531ecf70("Legs", _12.get("legs_type", 0), Resources._o5aa8c843)
	_o531ecf70("Chest", _12.get("chest_type", 0), Resources._o761a1d5f, _12.get("chest_colour", 0))


	for _22 in _13:
		var _23: String = Utils._o143660f5(_22.type)

		if _23.is_empty():
			continue



		var _24: Texture2D = Utils._oe7274a75(_22.type, _22.key)

		if _24 == null:
			continue


		var _25: Dictionary = Utils._o18db31c8(_22.key) if _22.key in Utils.item_definitions else {}


		if _22.type == Modules.Equipment.Helmet and _25.get("transparent", false):
			_15 = true



		if _25.get("overrideBase", false):
			_16 = true

		if _25.get("foreground", false):
			_20 = true

		if _25.get("background", false):
			_21 = true

		if _22.type == Modules.Equipment.Helmet and _25.get("showHair", false):
			_17 = true

		if _22.type == Modules.Equipment.HelmetSkin and _25.get("showHair", false):
			_18 = true

		if _22.type == Modules.Equipment.Skin and _25.get("showHair", false):
			_19 = true


		var _26: Sprite2D = Sprite2D.new()
		_26.name = str(_22.type)
		_26.texture = _24
		_26.hframes = player_sprite.hframes
		_26.vframes = player_sprite.vframes
		player_sprite.add_child(_26)


	update_appearance(_15, _16, _17, _18, _19, _20, _21)


	player_sprite.frame = 0

	for _27 in player_sprite.get_children():
		_27.frame = 0
		_27.flip_h = false



func update_appearance(_28: bool, _29: bool, _30: bool, _31: bool, _32: bool, _33: bool, _34: bool) -> void :
	var _35: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Skin)) as Sprite2D
	var _36: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.HelmetSkin)) as Sprite2D
	var _37: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.ShieldSkin)) as Sprite2D

	var _38: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Helmet)) as Sprite2D
	var _39: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Chestplate)) as Sprite2D
	var _40: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Legplates)) as Sprite2D
	var _41: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Shield)) as Sprite2D

	var _42: Sprite2D = player_sprite.get_node_or_null("Hair") as Sprite2D
	var _43: Sprite2D = player_sprite.get_node_or_null("Eyes") as Sprite2D
	var _44: Sprite2D = player_sprite.get_node_or_null("Legs") as Sprite2D
	var _45: Sprite2D = player_sprite.get_node_or_null("Chest") as Sprite2D



	if _28 and not _36:
		if skin_type in Resources._o13860ab5 and skin_colour in Resources._o13860ab5[skin_type]:
			player_sprite.texture = Resources._o3b24dc59(Resources._o13860ab5, skin_type, skin_colour)
		else:
			player_sprite.texture = _o18660f52


	if _37 and _41:
		_41.visible = false


	if _35:
		if _29:
			player_sprite.texture = _35.texture



		if _38: _38.visible = false
		if _39: _39.visible = false
		if _40: _40.visible = false

		if _44: _44.visible = false
		if _45: _45.visible = false
	else:

		if _36 and _38:
			_38.visible = false


		if _44:
			_44.visible = not _40


		if _45:
			_45.visible = not _39





	if _42:
		if _35 and not _32:
			_42.visible = false
		elif _36:
			_42.visible = _31
		elif _35:
			_42.visible = _32
		elif _38:
			_42.visible = _30
		else:
			_42.visible = true



	if _43:
		_43.visible = not _28 and not _29

		if _28 and _36:
			_43.visible = true


	var _46: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Cape)) as Sprite2D
	var _47: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.CapeSkin)) as Sprite2D

	if _47 and _46:
		_46.visible = false


	var _48: int = 0

	if _33:
		if _35:
			_48 = _35.get_index() + 1
		else:
			_48 = 7

	if _34:
		_48 = 0

	if _46:
		player_sprite.move_child(_46, _48)

	if _47:
		player_sprite.move_child(_47, _48)


func _o531ecf70(_49: String, _50: int, _51: Dictionary, _52: int = -1) -> void :
	if _50 < 0 or not _50 in _51:
		return

	var _53: Sprite2D = Sprite2D.new()
	_53.name = _49



	var _54: Texture2D = Resources._o3b24dc59(_51, _50, _52)

	if _54 == null:
		return

	_53.texture = _54

	_53.hframes = player_sprite.hframes
	_53.vframes = player_sprite.vframes
	player_sprite.add_child(_53)


func clear() -> void :
	current_username = ""
	visible = false


	for _55 in player_sprite.get_children():
		_55.queue_free()

	player_sprite.texture = null


	var _56: Node = get_parent().get_node_or_null("Container") if get_parent() else null

	if _56:
		_56.modulate = Color(1, 1, 1, 1)


func handle_play_pressed() -> void :
	if current_username.is_empty(): return

	play_pressed.emit(current_username)
