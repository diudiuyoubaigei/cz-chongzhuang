class_name Equipment

extends Node2D













var type: Modules.Equipment




var key: String = ""


var item_name: String = ""


var count: int = -1


var enchantments: Dictionary = {}


var durability: int = 0


var charges: int = 0




var bow: bool = false


var staff: bool = false




var _o0269b6b3: String = ""




var transparent: bool = false


var mounted: bool = false


var layered: bool = false


var offset_x: int = 0


var offset_y: int = 0


var show_hair: bool = false


var override_base: bool = false


var _o08f5cdf9: bool = false


var foreground: bool = false


var background: bool = false




var light: Dictionary = {}


var attack_stats: Dictionary = Utils._o59605080()


var defense_stats: Dictionary = Utils._o59605080()


var bonuses: Dictionary = Utils._o1851f924()


var attack_style: Modules.AttackStyle = Modules.AttackStyle.None


var attack_styles: Array = []


var scrolls: Array = []





var e_visible: bool = true


var sprite: Sprite2D


var mask_sprite: Sprite2D


var shadow_sprite: Sprite2D







func equip(_0: Dictionary = {}) -> void :
	key = _0.key

	if "count" in _0:
		count = _0.count

	durability = _0.durability if "durability" in _0 else -1
	charges = _0.charges if "charges" in _0 else 0
	enchantments = _0.enchantments if "enchantments" in _0 else {}
	mounted = _0.mounted if "mounted" in _0 else false




	if "attack_style" in _0:
		attack_style = _0.attack_style

	var _1: Dictionary = Utils._o18db31c8(key)

	item_name = _1.name if "name" in _1 else ""

	attack_stats = _1.attackStats if "attackStats" in _1 else Utils._o59605080()
	defense_stats = _1.defenseStats if "defenseStats" in _1 else Utils._o59605080()
	bonuses = _1.bonuses if "bonuses" in _1 else Utils._o1851f924()
	attack_styles = _1.attackStyles if "attackStyles" in _1 else []

	light = _1.light if "light" in _1 else {}


	_o0269b6b3 = _1.weaponType if "weaponType" in _1 else ""
	bow = _o0269b6b3 == "bow"
	staff = _o0269b6b3 == "staff"

	transparent = _1.transparent if "transparent" in _1 else false
	show_hair = _1.showHair if "showHair" in _1 else false
	override_base = _1.overrideBase if "overrideBase" in _1 else false
	foreground = _1.foreground if "foreground" in _1 else false
	background = _1.background if "background" in _1 else false
	scrolls = _1.scrolls if "scrolls" in _1 else []
	layered = _1.layered if "layered" in _1 else false
	offset_x = _1.offsetX if "offsetX" in _1 else 0
	offset_y = _1.offsetY if "offsetY" in _1 else 0
	_o08f5cdf9 = _1.archerCosmetic if "archerCosmetic" in _1 else false

	draw(key)





func draw(_2: String) -> void :

	if not sprite:
		return

	sprite.texture = Utils._oe7274a75(type, _2)

	if mask_sprite:
		mask_sprite.texture = sprite.texture


	if shadow_sprite:
		shadow_sprite.texture = sprite.texture


func unequip(_3 = -1) -> void :
	if _3 > 0:
		count = _3
	else:
		key = ""
		item_name = ""
		count = -1
		durability = -1
		charges = 0
		enchantments = {}
		light = {}
		attack_stats = Utils._o59605080()
		defense_stats = Utils._o59605080()
		bonuses = Utils._o1851f924()
		attack_style = Modules.AttackStyle.None
		attack_styles = []
		bow = false
		staff = false
		transparent = false
		show_hair = false
		override_base = false
		foreground = false
		background = false
		_o08f5cdf9 = false
		layered = false
		mounted = false
		offset_y = 0

		if sprite:
			sprite.texture = null
			mask_sprite.texture = null

			if shadow_sprite:
				shadow_sprite.texture = null


func is_empty() -> bool:
	return key == ""


func _o911ab359() -> bool:
	return not is_empty() and mounted


func set_visibility(_4: bool) -> void :
	e_visible = _4


	if sprite and mask_sprite:
		sprite.visible = e_visible
		mask_sprite.visible = e_visible


		if shadow_sprite:
			shadow_sprite.visible = e_visible


func _of7e17d14() -> Dictionary:
	return {
		"type": type, 
		"key": key, 
		"item_name": item_name, 
		"count": count, 
		"enchantments": enchantments, 
		"durability": durability, 
		"charges": charges, 
		"attack_stats": attack_stats, 
		"defense_stats": defense_stats, 
		"bonuses": bonuses, 
		"attack_style": attack_style, 
		"attack_styles": attack_styles, 
		"light": light, 
		"transparent": transparent, 
		"show_hair": show_hair, 
		"override_base": override_base, 
		"foreground": foreground, 
		"background": background, 
		"scrolls": scrolls, 
		"path_type": Utils._o143660f5(type)
	}
