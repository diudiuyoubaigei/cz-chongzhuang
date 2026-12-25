class_name PlayerPreview

extends NinePatchRect























@onready var stage: Control = $"Container/Stage"


@onready var animation: AnimationPlayer = $"Container/Stage/Base Animation"


@onready var gfx: Node2D = $"Container/Stage/GFX"


@onready var _oc3321669: Node2D = $"Container/Stage/GFX/Decoupler"




@onready var base_sprite: Sprite2D = $"Container/Stage/GFX/Decoupler/Base Sprite"


@onready var eyes_sprite: Sprite2D = $"Container/Stage/GFX/Decoupler/Base Sprite/Eyes"
@onready var hair_sprite: Sprite2D = $"Container/Stage/GFX/Decoupler/Base Sprite/Hair"
@onready var legs_sprite: Sprite2D = $"Container/Stage/GFX/Decoupler/Base Sprite/Legs"
@onready var chest_sprite: Sprite2D = $"Container/Stage/GFX/Decoupler/Base Sprite/Chest"





@onready var mount_back: Sprite2D = $"Container/Stage/GFX/Decoupler/Mount Back"



@onready var mount_front: Sprite2D = $"Container/Stage/GFX/Decoupler/Mount Front"




@onready var pet: Node2D = $"Container/Stage/GFX/Pet"


@onready var _obdda54ad: Sprite2D = $"Container/Stage/GFX/Pet/Base Sprite"





@onready var _o081ba374: Sprite2D = $"Container/Stage/GFX/Decoupler/Nightcap"




@onready var left_button: TextureButton = $"Container/Controls/Rotate/Left"
@onready var _o6ec3653d: TextureButton = $"Container/Controls/Rotate/Right"


@onready var _o61048269: Checkmark = $"Container/Controls/Walk/Checkmark"








@export var fit_artwork: bool = false



@export var placed_by_parent: bool = false


var base_texture: Texture2D = preload("res://images/sprites/player/bases/skin_2.png")


var layers: Dictionary = {}


var authored_layers: Array[Sprite2D] = []


var rig_sprites: Array[Sprite2D] = []


var _o90b835dc: Vector2 = Vector2.ZERO




var skin_type: int = 0
var skin_colour: int = 0
var hair_type: int = 0
var hair_colour: int = 0
var eyes_type: int = 0
var eyes_colour: int = 0
var chest_type: int = 0
var chest_colour: int = 0
var legs_type: int = 0




var item_key: String = ""


var loadout: Array[Dictionary] = []



var worn: Dictionary = {}


var _o7f02697c: int = 0


var pet_animation: AnimationPlayer = null




var facing_index: int = 0


var walking: bool = false




var head_points: Dictionary = {}






const _o6c551ed1: Array[Orientation.Points] = [
	Orientation.Points.Down, 
	Orientation.Points.Right, 
	Orientation.Points.Up, 
	Orientation.Points.Left
]



const _o30a42394: float = 64.0




const _odb22e763: float = 56.0


const _ocf21a045: String = "pet"





const _obe90de3b: Vector2i = Vector2i(6, 12)


const _o8a0e1c40: int = 6






func _ready() -> void :
	for child in base_sprite.get_children():
		authored_layers.append(child as Sprite2D)


		if child.name in Modules.Equipment:
			layers[Modules.Equipment[child.name]] = child

	for sprite in gfx.find_children("*", "Sprite2D", true, false):
		rig_sprites.append(sprite as Sprite2D)

	_o90b835dc = base_sprite.position

	left_button.pressed.connect(_o885fef55)
	_o6ec3653d.pressed.connect(_o5ece79ac)
	_o61048269.toggled.connect(_o64314213)
	stage.resized.connect(_o48ae09e9)


	base_sprite.frame_changed.connect(_o79676c10)

	apply_appearance()
	_o672542d5()
	refresh_playback()







func _ob980e1c5(appearance: Dictionary) -> void :
	skin_type = int(appearance.get("skin_type", 0))
	skin_colour = int(appearance.get("skin_colour", 0))
	hair_type = int(appearance.get("hair_type", 0))
	hair_colour = int(appearance.get("hair_colour", 0))
	eyes_type = int(appearance.get("eyes_type", 0))
	eyes_colour = int(appearance.get("eyes_colour", 0))
	chest_type = int(appearance.get("chest_type", 0))
	chest_colour = int(appearance.get("chest_colour", 0))
	legs_type = int(appearance.get("legs_type", 0))


	if not is_node_ready():
		return

	apply_appearance()


	_o672542d5()










func _o5bc477ad(appearance: Dictionary, equipment: Array[Dictionary]) -> void :
	item_key = ""


	loadout = equipment.duplicate()

	_ob980e1c5(appearance)




func preview_item(key: String) -> void :
	item_key = key
	loadout = []


	if not is_node_ready():
		return

	_o672542d5()


func _o11688f87() -> void :
	preview_item("")


func reset() -> void :
	facing_index = 0
	walking = false
	item_key = ""
	loadout = []


	if not is_node_ready():
		return


	_o61048269.set_pressed_no_signal(false)
	_o61048269.refresh_texture()

	_o672542d5()


func _o672542d5() -> void :
	show_bare_base()
	_ob09c1dc1()
	_oec2dceb6()
	_od6a3f746()
	_o38c598de()





func show_bare_base() -> void :
	for layer in layers.values():
		layer.texture = null
		layer.show()

	worn.clear()

	base_sprite.texture = _o9653607b()
	base_sprite.position = _o90b835dc
	base_sprite.show()

	eyes_sprite.show()
	hair_sprite.show()
	legs_sprite.show()
	chest_sprite.show()

	mount_back.hide()
	mount_front.hide()
	mount_back.texture = null
	mount_front.texture = null
	_o7f02697c = 0

	pet.hide()
	_obdda54ad.texture = null

	_o081ba374.hide()
	_o081ba374.texture = null



	if pet_animation:
		pet.remove_child(pet_animation)
		pet_animation.queue_free()
		pet_animation = null



func apply_appearance() -> void :

	eyes_sprite.texture = Resources._o3b24dc59(Resources._offdc30a4, eyes_type, eyes_colour)
	hair_sprite.texture = Resources._o3b24dc59(Resources._o50284d46, hair_type, hair_colour)
	legs_sprite.texture = Resources._o3b24dc59(Resources._o5aa8c843, legs_type)
	chest_sprite.texture = Resources._o3b24dc59(Resources._o761a1d5f, chest_type, chest_colour)


func _o9653607b() -> Texture2D:
	var body: Texture2D = Resources._o3b24dc59(Resources._o4d5f6938, skin_type, skin_colour)


	return body if body != null else base_texture



func _ob09c1dc1() -> void :

	if item_key.is_empty():
		return

	var definition: Dictionary = Utils._o18db31c8(item_key)


	if "equipmentType" in definition:
		show_equipment(int(definition.equipmentType) as Modules.Equipment, item_key, definition)



		if mount_back.visible:
			base_sprite.hide()

		return


	if "skin" in definition:
		var skin_key: String = definition.skin

		return show_equipment(Modules.Equipment.Skin, skin_key, Utils._o18db31c8(skin_key))



	if Decoration._oae8326b5(item_key, false) in Resources._o5b851ce3:
		return _o66c98652(item_key)


	if item_key.ends_with(_ocf21a045):
		show_pet(item_key.trim_suffix(_ocf21a045), definition)


func _oec2dceb6() -> void :
	for slot in loadout:
		var key: String = slot.get("key", "")


		if key.is_empty():
			continue

		show_equipment(int(slot.get("type", -1)) as Modules.Equipment, key, Utils._o18db31c8(key))









func show_equipment(type: Modules.Equipment, key: String, definition: Dictionary) -> void :

	if type == Modules.Equipment.Mount:
		return _o62729059(key, definition)

	var layer: Sprite2D = layers.get(type) as Sprite2D


	if layer == null:
		return

	var art: Texture2D = Utils._oe7274a75(type, key)


	if art == null:
		return

	layer.texture = art
	worn[type] = definition







func _od6a3f746() -> void :
	var skin: Dictionary = worn.get(Modules.Equipment.Skin, {})
	var helmet: Dictionary = worn.get(Modules.Equipment.Helmet, {})
	var helmet_skin: Dictionary = worn.get(Modules.Equipment.HelmetSkin, {})
	var weapon_skin: Dictionary = worn.get(Modules.Equipment.WeaponSkin, {})
	var has_skin: bool = Modules.Equipment.Skin in worn
	var has_helmet_skin: bool = Modules.Equipment.HelmetSkin in worn
	var transparent: bool = helmet.get("transparent", false)
	var override_base: bool = skin.get("overrideBase", false)


	layers[Modules.Equipment.Helmet].visible = not has_helmet_skin and not has_skin
	layers[Modules.Equipment.Chestplate].visible = not has_skin
	layers[Modules.Equipment.Legplates].visible = not has_skin
	layers[Modules.Equipment.Weapon].visible = not Modules.Equipment.WeaponSkin in worn
	layers[Modules.Equipment.Cape].visible = not Modules.Equipment.CapeSkin in worn
	layers[Modules.Equipment.Shield].visible = not Modules.Equipment.ShieldSkin in worn


	if weapon_skin.get("archerCosmetic", false):
		layers[Modules.Equipment.Shield].hide()
		layers[Modules.Equipment.ShieldSkin].hide()


	chest_sprite.visible = not has_skin and not Modules.Equipment.Chestplate in worn
	legs_sprite.visible = not has_skin and not Modules.Equipment.Legplates in worn


	if override_base:
		base_sprite.texture = layers[Modules.Equipment.Skin].texture



	if transparent and not has_helmet_skin:
		var headless: Texture2D = Resources._o3b24dc59(Resources._o13860ab5, skin_type, skin_colour)


		if headless != null:
			base_sprite.texture = headless


	if has_skin and not skin.get("showHair", false):
		hair_sprite.hide()

	elif has_helmet_skin:
		hair_sprite.visible = helmet_skin.get("showHair", false)

	elif has_skin:
		hair_sprite.visible = skin.get("showHair", false)

	elif Modules.Equipment.Helmet in worn:
		hair_sprite.visible = helmet.get("showHair", false)



	eyes_sprite.visible = ( not transparent and not override_base) or (transparent and has_helmet_skin)






func _o62729059(key: String, definition: Dictionary) -> void :
	var layered: bool = definition.get("layered", false)


	var back: Texture2D = Utils._oe7274a75(Modules.Equipment.Mount, (key + "_back") if layered else key)


	if back == null:
		return

	mount_back.texture = back
	mount_front.texture = Utils._oe7274a75(Modules.Equipment.Mount, key + "_front") if layered else null
	_o7f02697c = definition.get("offsetX", 0)


	base_sprite.position.y = _o90b835dc.y + definition.get("offsetY", 0)

	mount_back.show()
	mount_front.show()





func show_pet(pet_key: String, definition: Dictionary) -> void :
	var sheet: Texture2D = Resources._o54e57178(pet_key) as Texture2D


	if sheet == null:
		return

	var animation_key: String = definition.get("animation", "")
	var sprite_info: Dictionary = Utils._oeca0ba78("pets", animation_key)
	var offset_x: float = sprite_info.get("offset_x", 0)
	var offset_y: float = sprite_info.get("offset_y", CharacterAnimation._o335c8d1f)

	_obdda54ad.texture = sheet
	_obdda54ad.hframes = sprite_info.horizontal_frames
	_obdda54ad.vframes = sprite_info.vertical_frames
	_obdda54ad.frame = 0
	_obdda54ad.offset = Vector2(offset_x, offset_y)


	pet_animation = Utils._o6b65d908(sprite_info)
	pet.add_child(pet_animation)

	base_sprite.hide()
	pet.show()





func _o66c98652(key: String) -> void :
	var strip: Texture2D = Resources._o0ffa3c53(Decoration._oae8326b5(key, false)) as Texture2D


	if strip == null:
		return

	_o081ba374.texture = strip
	_o081ba374.hframes = maxi(strip.get_width() / maxi(strip.get_height(), 1), 1)
	_o081ba374.frame = 0
	_o081ba374.show()


	hair_sprite.hide()


func _o38c598de() -> void :
	var clip: String = ("walk" if walking else "idle") + Orientation.get_suffix(_o3ff5c169())


	animation.play(clip)
	animation.advance(0)


	if pet_animation and pet_animation.has_animation(clip):
		pet_animation.play(clip)
		pet_animation.advance(0)

	_of6aed456()
	_o79bac201()
	_o79676c10()


	_o48ae09e9()


func _o3ff5c169() -> Orientation.Points:
	return _o6c551ed1[facing_index]












func _of6aed456() -> void :
	for index in authored_layers.size():
		base_sprite.move_child(authored_layers[index], index)


	move_layer_pair(Modules.Equipment.Cape, Modules.Equipment.CapeSkin, 1)

	_o709f52c0()
	_ob6927413()


	_o709f52c0()
	_ob6927413()



func _o709f52c0() -> void :
	var cape: Dictionary = worn.get(Modules.Equipment.CapeSkin, worn.get(Modules.Equipment.Cape, {}))
	var skin_index: int = (layers[Modules.Equipment.Skin] as Sprite2D).get_index()
	var cape_index: int = 0


	if cape.get("foreground", false):
		cape_index = 8 if skin_index == 7 else 9


	if cape.get("background", false):
		move_layer_pair(Modules.Equipment.Cape, Modules.Equipment.CapeSkin, 0)

	else:
		move_layer_pair(Modules.Equipment.Cape, Modules.Equipment.CapeSkin, -1 if _o3ff5c169() == Orientation.Points.Up else cape_index + 1)



func _ob6927413() -> void :
	var weapon: Dictionary = worn.get(Modules.Equipment.WeaponSkin, worn.get(Modules.Equipment.Weapon, {}))
	var facing_up: bool = _o3ff5c169() == Orientation.Points.Up


	var weapon_index: int = 3 if facing_up else -1


	if weapon.get("overrideZ", false):
		weapon_index = -1 if facing_up else 5

	move_layer_pair(Modules.Equipment.Weapon, Modules.Equipment.WeaponSkin, weapon_index)






func move_layer_pair(first: Modules.Equipment, second: Modules.Equipment, index: int) -> void :
	base_sprite.move_child(layers[first], index)
	base_sprite.move_child(layers[second], index)




func _o79bac201() -> void :
	var facing: Orientation.Points = _o3ff5c169()
	var shift: int = 0


	if facing == Orientation.Points.Right:
		shift = - _o7f02697c

	elif facing == Orientation.Points.Left:
		shift = _o7f02697c

	mount_back.position.x = shift
	mount_front.position.x = shift
	base_sprite.position.x = _o90b835dc.x + shift





func _o79676c10() -> void :
	var frame: int = base_sprite.frame


	var flipped: bool = _o3ff5c169() == Orientation.Points.Left

	base_sprite.flip_h = flipped
	mount_back.flip_h = flipped
	mount_front.flip_h = flipped
	_obdda54ad.flip_h = flipped

	for layer in authored_layers:
		layer.frame = frame
		layer.flip_h = flipped


	mount_back.frame = frame % (mount_back.hframes * mount_back.vframes)
	mount_front.frame = mount_back.frame

	_of1a258a4()



func _of1a258a4() -> void :

	if not _o081ba374.visible or base_sprite.texture == null:
		return

	var frame_size: Vector2 = base_sprite.texture.get_size() / Vector2(base_sprite.hframes, base_sprite.vframes)
	var cap_width: float = _o081ba374.texture.get_width() / float(_o081ba374.hframes)
	var head: Vector2i = _ob483a518(base_sprite.frame)
	var left: float = head.x - _obe90de3b.x


	if base_sprite.flip_h:
		left = frame_size.x - left - cap_width

	_o081ba374.flip_h = base_sprite.flip_h
	_o081ba374.position = base_sprite.position + base_sprite.offset - frame_size / 2.0 + Vector2(left, head.y - _obe90de3b.y)





func _ob483a518(frame: int) -> Vector2i:
	var texture: Texture2D = base_sprite.texture
	var key: String = str(texture.get_rid())


	if not head_points.has(key):
		head_points[key] = _ocb575c22(texture, base_sprite.hframes, base_sprite.vframes)

	var points: Array = head_points[key]


	return points[frame] if frame < points.size() else _obe90de3b








func _ocb575c22(texture: Texture2D, columns: int, rows: int) -> Array:
	var points: Array = []
	var image: Image = texture.get_image()


	if image == null or (image.is_compressed() and image.decompress() != OK):
		return points

	@warning_ignore("integer_division")
	var frame_size: Vector2i = Vector2i(image.get_width() / columns, image.get_height() / rows)

	for index in columns * rows:
		@warning_ignore("integer_division")
		var origin: Vector2i = Vector2i((index % columns) * frame_size.x, (index / columns) * frame_size.y)
		var used: Rect2i = image.get_region(Rect2i(origin, frame_size)).get_used_rect()
		var left: int = frame_size.x


		if used.size.y <= 0:
			points.append(_obe90de3b)
			continue

		for y in range(used.position.y, mini(used.position.y + _o8a0e1c40, used.end.y)):
			for x in range(used.position.x, used.end.x):

				if image.get_pixel(origin.x + x, origin.y + y).a > 0.0:
					left = mini(left, x)
					break

		points.append(Vector2i(left, used.position.y))

	return points







func _o48ae09e9() -> void :

	if placed_by_parent:
		return

	var across: int = floori(stage.size.x / _o30a42394)
	var down: int = floori(stage.size.y / _odb22e763)
	var zoom: int = maxi(1, mini(across, down))
	var sprite_centre: Vector2 = _oc3321669.position + _o90b835dc + base_sprite.offset
	var origin: Vector2 = stage.size / 2.0 - sprite_centre * zoom


	if fit_artwork:
		origin += _obdb88241(origin, zoom)

	gfx.scale = Vector2(zoom, zoom)
	gfx.position = origin.floor()










func _obdb88241(origin: Vector2, zoom: int) -> Vector2:
	var drawn: Rect2 = _od662ac58()


	if not drawn.has_area():
		return Vector2.ZERO

	var start: Vector2 = origin + drawn.position * zoom
	var drawn_size: Vector2 = drawn.size * zoom
	var shift: Vector2 = Vector2(0.0, (stage.size.y - drawn_size.y) / 2.0 - start.y)


	if drawn_size.x > stage.size.x:
		shift.x = (stage.size.x - drawn_size.x) / 2.0 - start.x

	elif start.x < 0.0:
		shift.x = - start.x

	elif start.x + drawn_size.x > stage.size.x:
		shift.x = stage.size.x - (start.x + drawn_size.x)

	return shift






func _od662ac58() -> Rect2:
	var drawn: Rect2 = Rect2()

	for sprite in rig_sprites:

		if sprite.texture == null or not _oc0eda819(sprite):
			continue

		@warning_ignore("integer_division")
		var row: int = sprite.frame / maxi(sprite.hframes, 1)
		var bounds: Rect2 = SpriteBounds.measure(sprite.texture, sprite.hframes, sprite.vframes, row)


		if not bounds.has_area():
			continue


		if sprite.flip_h:
			bounds.position.x = - bounds.end.x

		bounds.position += _oac3ca933(sprite)


		drawn = drawn.merge(bounds) if drawn.has_area() else bounds

	return drawn








func _oc0eda819(sprite: Sprite2D) -> bool:
	var node: Node = sprite

	while node != gfx:

		if not (node as CanvasItem).visible:
			return false

		node = node.get_parent()

	return true





func _oac3ca933(sprite: Sprite2D) -> Vector2:
	var point: Vector2 = sprite.offset
	var node: Node2D = sprite

	while node != gfx:
		point += node.position
		node = node.get_parent() as Node2D

	return point


func refresh_playback() -> void :
	stage.process_mode = Node.PROCESS_MODE_INHERIT if is_visible_in_tree() else Node.PROCESS_MODE_DISABLED




func turn(step: int) -> void :
	facing_index = posmod(facing_index + step, _o6c551ed1.size())

	_o38c598de()






func set_pose(facing: Orientation.Points, walk: bool) -> void :
	var index: int = maxi(_o6c551ed1.find(facing), 0)


	if index == facing_index and walk == walking:
		return

	facing_index = index
	walking = walk

	_o38c598de()






func _o907e3974(at: Vector2, zoom: float) -> void :
	gfx.scale = Vector2(zoom, zoom)
	gfx.position = stage.get_global_transform().affine_inverse() * (get_global_transform() * at)


func _o885fef55() -> void :
	turn(-1)


func _o5ece79ac() -> void :
	turn(1)




func _o64314213(toggled_on: bool) -> void :
	walking = toggled_on

	_o38c598de()


func _notification(what: int) -> void :

	if what == NOTIFICATION_VISIBILITY_CHANGED and is_node_ready():
		refresh_playback()
