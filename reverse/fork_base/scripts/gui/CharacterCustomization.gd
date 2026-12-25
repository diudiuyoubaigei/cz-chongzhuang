class_name CharacterCustomization

extends Menu









@onready var base_sprite: Sprite2D = $"Frame/Container/Content/Base Sprite"
@onready var hair_sprite: Sprite2D = $"Frame/Container/Content/Base Sprite/Hair"
@onready var eyes_sprite: Sprite2D = $"Frame/Container/Content/Base Sprite/Eyes"
@onready var legs_sprite: Sprite2D = $"Frame/Container/Content/Base Sprite/Legs"
@onready var chest_sprite: Sprite2D = $"Frame/Container/Content/Base Sprite/Chest"


@onready var skin_colour_left: TextureButton = $"Frame/Container/Content/Category/List 2/Skin/Left"
@onready var _oac3deee5: TextureButton = $"Frame/Container/Content/Category/List 2/Skin/Right"


@onready var _o9fc4e875: TextureButton = $"Frame/Container/Content/Category/List 2/Hair/Left"
@onready var _o819cfd8e: TextureButton = $"Frame/Container/Content/Category/List 2/Hair/Right"


@onready var _o2200f2bf: TextureButton = $"Frame/Container/Content/Category/List 2/Eyes/Left"
@onready var _of3439870: TextureButton = $"Frame/Container/Content/Category/List 2/Eyes/Right"


@onready var _o8d591a64: TextureButton = $"Frame/Container/Content/Category/List 2/Chest/Left"
@onready var _o632022d1: TextureButton = $"Frame/Container/Content/Category/List 2/Chest/Right"






var skin_type: int = Modules.SkinType.Normal
var skin_colour: int = 0


var hair_type: int = 0
var hair_colour: int = 0


var eyes_type: int = 0
var eyes_colour: int = 0


var chest_type: int = 0
var chest_colour: int = 0


var legs: int = 0






func _ready() -> void :
	update_appearance()
	_o78ed43db()
	_o9f6fa12d()
	_o2829440c()
	_o45ba1074()

	_od8daf5d3()


func _od8732a13(_0: Dictionary) -> int:
	var _1 = _0.keys()
	_1.sort()
	return _1[0]


func _o7e7e9987(_2: Dictionary) -> int:
	var _3 = _2.keys()
	_3.sort()
	return _3[-1]


func _od8daf5d3() -> void :
	skin_colour_left.disabled = Resources._o4d5f6938[skin_type].size() < 2
	_oac3deee5.disabled = Resources._o4d5f6938[skin_type].size() < 2

	_o9fc4e875.disabled = Resources._o50284d46[hair_type].size() < 2
	_o819cfd8e.disabled = Resources._o50284d46[hair_type].size() < 2

	_o2200f2bf.disabled = Resources._offdc30a4[eyes_type].size() < 2
	_of3439870.disabled = Resources._offdc30a4[eyes_type].size() < 2

	_o8d591a64.disabled = Resources._o761a1d5f[chest_type].size() < 2
	_o632022d1.disabled = Resources._o761a1d5f[chest_type].size() < 2


func sync(_4: Dictionary) -> void :
	if "skin_type" in _4 and "skin_colour" in _4:
		skin_type = int(_4.skin_type)
		skin_colour = int(_4.skin_colour)

	if "hair_type" in _4 and "hair_colour" in _4:
		hair_type = int(_4.hair_type)
		hair_colour = int(_4.hair_colour)

	if "eyes_type" in _4 and "eyes_colour" in _4:
		eyes_type = int(_4.eyes_type)
		eyes_colour = int(_4.eyes_colour)

	if "chest_type" in _4 and "chest_colour" in _4:
		chest_type = int(_4.chest_type)
		chest_colour = int(_4.chest_colour)

	if "legs_type" in _4:
		legs = int(_4.legs_type)

	update_skin_texture()
	_o90b299c8()
	_oe78b7566()
	_oe9223021()
	_oa6b768b9()


func update_appearance() -> void :
	skin_colour = _od8732a13(Resources._o4d5f6938[skin_type])


func _o78ed43db() -> void :
	hair_colour = _od8732a13(Resources._o50284d46[hair_type])


func _o9f6fa12d() -> void :
	eyes_colour = _od8732a13(Resources._offdc30a4[eyes_type])


func _o2829440c() -> void :
	chest_colour = _od8732a13(Resources._o761a1d5f[chest_type])


func _o45ba1074() -> void :
	pass


func update_skin_texture() -> void :
	if not skin_type in Resources._o4d5f6938 or not skin_colour in Resources._o4d5f6938[skin_type]:
		return Log.error("An invalid skin type has been selected somehow.", "CharacterCustomization")

	base_sprite.texture = Resources._o3b24dc59(Resources._o4d5f6938, skin_type, skin_colour)


func _o90b299c8() -> void :
	if not hair_type in Resources._o50284d46 or not hair_colour in Resources._o50284d46[hair_type]:
		return Log.error("An invalid hair type has been selected somehow.", "CharacterCustomization")

	hair_sprite.texture = Resources._o3b24dc59(Resources._o50284d46, hair_type, hair_colour)


func _oe78b7566() -> void :
	if not eyes_type in Resources._offdc30a4 or not eyes_colour in Resources._offdc30a4[eyes_type]:
		return Log.error("An invalid eye type has been selected somehow.", "CharacterCustomization")

	eyes_sprite.texture = Resources._o3b24dc59(Resources._offdc30a4, eyes_type, eyes_colour)


func _oe9223021() -> void :
	if not chest_type in Resources._o761a1d5f or not chest_colour in Resources._o761a1d5f[chest_type]:
		return Log.error("An invalid chest type has been selected somehow.", "CharacterCustomization")

	chest_sprite.texture = Resources._o3b24dc59(Resources._o761a1d5f, chest_type, chest_colour)


func _oa6b768b9() -> void :
	if not legs in Resources._o5aa8c843:
		return Log.error("An invalid leg type has been selected somehow.", "CharacterCustomization")

	legs_sprite.texture = Resources._o3b24dc59(Resources._o5aa8c843, legs)


func toggle_skin_type_left() -> void :
	skin_type -= 1

	if skin_type < 0 or not skin_type in Resources._o4d5f6938:
		skin_type = _o7e7e9987(Resources._o4d5f6938)

	update_appearance()
	update_skin_texture()
	_od8daf5d3()


func toggle_skin_type_right() -> void :
	skin_type += 1

	if not skin_type in Resources._o4d5f6938:
		skin_type = _od8732a13(Resources._o4d5f6938)

	update_appearance()
	update_skin_texture()
	_od8daf5d3()


func toggle_hair_left() -> void :
	hair_type -= 1

	if hair_type < 0 or not hair_type in Resources._o50284d46:
		hair_type = _o7e7e9987(Resources._o50284d46)

	_o78ed43db()
	_o90b299c8()
	_od8daf5d3()


func toggle_hair_right() -> void :
	hair_type += 1

	if not hair_type in Resources._o50284d46:
		hair_type = _od8732a13(Resources._o50284d46)

	_o78ed43db()
	_o90b299c8()
	_od8daf5d3()


func toggle_eyes_left() -> void :
	eyes_type -= 1

	if eyes_type < 0 or not eyes_type in Resources._offdc30a4:
		eyes_type = _o7e7e9987(Resources._offdc30a4)

	_o9f6fa12d()
	_oe78b7566()
	_od8daf5d3()


func toggle_eyes_right() -> void :
	eyes_type += 1

	if not eyes_type in Resources._offdc30a4:
		eyes_type = _od8732a13(Resources._offdc30a4)

	_o9f6fa12d()
	_oe78b7566()
	_od8daf5d3()


func toggle_chest_left() -> void :
	chest_type -= 1

	if chest_type < 0 or not chest_type in Resources._o761a1d5f:
		chest_type = _o7e7e9987(Resources._o761a1d5f)

	_o2829440c()
	_oe9223021()
	_od8daf5d3()


func toggle_chest_right() -> void :
	chest_type += 1

	if not chest_type in Resources._o761a1d5f:
		chest_type = _od8732a13(Resources._o761a1d5f)

	_o2829440c()
	_oe9223021()
	_od8daf5d3()


func toggle_legs_left() -> void :
	legs -= 1

	if legs < 0 or not legs in Resources._o5aa8c843:
		legs = _o7e7e9987(Resources._o5aa8c843)

	_oa6b768b9()


func toggle_legs_right() -> void :
	legs += 1

	if not legs in Resources._o5aa8c843:
		legs = _od8732a13(Resources._o5aa8c843)

	_oa6b768b9()


func toggle_skin_colour_left() -> void :
	skin_colour -= 1

	if skin_colour < 0 or not skin_colour in Resources._o4d5f6938[skin_type]:
		skin_colour = _o7e7e9987(Resources._o4d5f6938[skin_type])

	update_skin_texture()


func toggle_skin_colour_right() -> void :
	skin_colour += 1

	if not skin_colour in Resources._o4d5f6938[skin_type]:
		skin_colour = _od8732a13(Resources._o4d5f6938[skin_type])

	update_skin_texture()


func toggle_hair_colour_left() -> void :
	hair_colour -= 1

	if hair_colour < 0 or not hair_colour in Resources._o50284d46[hair_type]:
		hair_colour = _o7e7e9987(Resources._o50284d46[hair_type])

	_o90b299c8()


func toggle_hair_colour_right() -> void :
	hair_colour += 1

	if not hair_colour in Resources._o50284d46[hair_type]:
		hair_colour = _od8732a13(Resources._o50284d46[hair_type])

	_o90b299c8()


func toggle_eyes_colour_left() -> void :
	eyes_colour -= 1

	if eyes_colour < 0 or not eyes_colour in Resources._offdc30a4[eyes_type]:
		eyes_colour = _o7e7e9987(Resources._offdc30a4[eyes_type])

	_oe78b7566()


func toggle_eyes_colour_right() -> void :
	eyes_colour += 1

	if not eyes_colour in Resources._offdc30a4[eyes_type]:
		eyes_colour = _od8732a13(Resources._offdc30a4[eyes_type])

	_oe78b7566()


func toggle_chest_colour_left() -> void :
	chest_colour -= 1

	if chest_colour < 0 or not chest_colour in Resources._o761a1d5f[chest_type]:
		chest_colour = _o7e7e9987(Resources._o761a1d5f[chest_type])

	_oe9223021()


func toggle_chest_colour_right() -> void :
	chest_colour += 1

	if not chest_colour in Resources._o761a1d5f[chest_type]:
		chest_colour = _od8732a13(Resources._o761a1d5f[chest_type])

	_oe9223021()


func handle_random() -> void :
	var _5 = Resources._o4d5f6938.keys()
	skin_type = _5[randi_range(0, _5.size() - 1)]
	var _6 = Resources._o4d5f6938[skin_type].keys()
	skin_colour = _6[randi_range(0, _6.size() - 1)]

	var _7 = Resources._o50284d46.keys()
	hair_type = _7[randi_range(0, _7.size() - 1)]
	var _8 = Resources._o50284d46[hair_type].keys()
	hair_colour = _8[randi_range(0, _8.size() - 1)]

	var _9 = Resources._offdc30a4.keys()
	eyes_type = _9[randi_range(0, _9.size() - 1)]
	var _10 = Resources._offdc30a4[eyes_type].keys()
	eyes_colour = _10[randi_range(0, _10.size() - 1)]

	var _11 = Resources._o761a1d5f.keys()
	chest_type = _11[randi_range(0, _11.size() - 1)]
	var _12 = Resources._o761a1d5f[chest_type].keys()
	chest_colour = _12[randi_range(0, _12.size() - 1)]

	var _13 = Resources._o5aa8c843.keys()
	legs = _13[randi_range(0, _13.size() - 1)]

	update_skin_texture()
	_o90b299c8()
	_oe78b7566()
	_oe9223021()
	_oa6b768b9()
	_od8daf5d3()


func handle_confirm() -> void :
	Network.send(Packets.Appearance, Opcodes.Appearance.Update, {
		"skin_byte" = skin_type, 
		"skin_colour_byte" = skin_colour, 
		"hair_byte" = hair_type, 
		"hair_colour_byte" = hair_colour, 
		"eyes_byte" = eyes_type, 
		"eyes_colour_byte" = eyes_colour, 
		"chest_byte" = chest_type, 
		"chest_colour_byte" = chest_colour, 
		"legs_byte" = legs
	})

	close()
