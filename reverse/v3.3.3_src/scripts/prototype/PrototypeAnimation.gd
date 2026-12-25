class_name PrototypeAnimation

extends CharacterAnimation




















var body: int = 0



var last_sound_frame: int = -1



var armour: Dictionary = {}







const _o9fb49071: int = 6
const _oc20e6dff: int = 10


const _oada41357: Array[Texture2D] = [
	preload("res://images/sprites/player/base_prototype_male.png"), 
	preload("res://images/sprites/player/base_prototype_female.png")
]



const _of317379c: Array[int] = [
	Modules.Equipment.Legplates, 
	Modules.Equipment.Chestplate, 
	Modules.Equipment.Helmet
]



const _o6241f11a: String = "res://images/sprites/player/%s_prototype/"









@warning_ignore("unused_signal")
signal equipment_updated






func _ready() -> void :

	super._ready()

	animation = $"Base Animation"



	_o9dc30467 = true

	_od1e6471b()
	_ocf174293()

	play("idle")


func _o1d22a0eb() -> void :
	body = (body + 1) % _oada41357.size()

	_od1e6471b()


func _od1e6471b() -> void :
	var texture: Texture2D = _oada41357[body]

	base_sprite.texture = texture
	mask_sprite.texture = texture

	base_sprite.hframes = _o9fb49071
	base_sprite.vframes = _oc20e6dff

	mask_sprite.hframes = _o9fb49071
	mask_sprite.vframes = _oc20e6dff







func _o238103b9(slot: int) -> void :
	var piece: Dictionary = armour[slot]

	piece.index = (piece.index + 1) % (piece.variants.size() + 1)

	_o2339eef3(slot)


func _o6c8a978c() -> void :
	for slot in armour:
		armour[slot].index = 0

		_o2339eef3(slot)


func _oc528bb9b(slot: int) -> String:
	var piece: Dictionary = armour[slot]

	return "" if piece.index == 0 else str(piece.variants[piece.index - 1].key)


func _ocf174293() -> void :
	for slot in _of317379c:
		armour[slot] = {
			sprite = _o2e52ed91(slot, base_sprite), 
			mask = _o2e52ed91(slot, mask_sprite), 
			variants = _oe1ad0467(slot), 
			index = 0
		}





func _o2e52ed91(slot: int, parent: Sprite2D) -> Sprite2D:
	var sprite: Sprite2D = Sprite2D.new()

	sprite.name = Modules._o128a04ca[slot]
	sprite.offset = parent.offset
	sprite.hframes = _o9fb49071
	sprite.vframes = _oc20e6dff
	sprite.visible = false

	parent.add_child(sprite)

	return sprite





func _oe1ad0467(slot: int) -> Array:
	var found: Dictionary = {}

	Resources._o33b793c3(found, _o6241f11a % Utils._o143660f5(slot))

	var keys: Array = found.keys()

	keys.sort()

	var variants: Array = []

	for key in keys:
		variants.append({key = key, path = found[key]})

	return variants


func _o2339eef3(slot: int) -> void :
	var piece: Dictionary = armour[slot]
	var texture: Texture2D = null

	if piece.index > 0:
		texture = Resources._o122c3a96(piece.variants[piece.index - 1].path)

	piece.sprite.texture = texture
	piece.sprite.visible = texture != null

	piece.mask.texture = texture
	piece.mask.visible = texture != null


func _o7af33ce0() -> void :
	super._o7af33ce0()

	_od1e6471b()





func _process(delta: float) -> void :
	super._process(delta)

	var body_frame: int = base_sprite.frame
	var mirrored: bool = base_sprite.flip_h

	for piece in armour.values():
		piece.sprite.frame = body_frame
		piece.sprite.flip_h = mirrored

		piece.mask.frame = body_frame
		piece.mask.flip_h = mirrored
