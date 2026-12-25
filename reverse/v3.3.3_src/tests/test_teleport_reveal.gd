extends GutTest











const _ofa33b5ba: String = "res://scenes/entities/character.tscn"


const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _o89ca83f6: String = "Player Animation"


const _o1262ea26: String = "res://scenes/transition.tscn"


const ORIGIN: Vector2i = Vector2i(40, 40)
const _oe73f7011: Vector2i = Vector2i(40, 20)


const _oa64ffb38: float = 2.0






func _ob63d44dc() -> Character:
	var character: Character = (load(_ofa33b5ba) as PackedScene).instantiate() as Character

	add_child_autofree(character)
	character.set_grid_position(ORIGIN)

	return character


func make_player() -> Player:
	var player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var rig: PlayerAnimation = player.get_node(_o89ca83f6) as PlayerAnimation

	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)

	add_child_autofree(player)

	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	player.set_grid_position(ORIGIN)

	return player




func _o55781ea7(player: Player) -> void :
	player._oe69c2c5c(Modules.Effects.TeleportOut)
	player._o4d215524()
	_of0d5aab1(player)




func _of0d5aab1(character: Character) -> void :
	if character.reveal_tween and character.reveal_tween.is_valid():
		character.reveal_tween.custom_step(_oa64ffb38)




func feet(character: Character) -> float:
	var sprite: Sprite2D = character.animation.base_sprite

	return (sprite.get_global_transform() * sprite.get_rect()).end.y





func _oaa1b6967(character: Character) -> bool:
	if not character._oa12c8d2e():
		return false

	var material: ShaderMaterial = character.reveal_material
	var cut: float = material.get_shader_parameter("cut")
	var all_out: bool = cut == 1.0 if material.get_shader_parameter("keep_above") else cut == 0.0

	return all_out and material.get_shader_parameter("foot_y") == feet(character) and character.entity_info.modulate.a == 0.0




func _oa733b657(character: Character) -> bool:
	return character._oa12c8d2e() and character._oe8c55234



func _o2c8f80a5() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportOut)
	_of0d5aab1(character)
	character._oe69c2c5c(Modules.Effects.TeleportIn)

	assert_eq(character._o767e40df, Modules.Effects.TeleportIn, "held for the move")
	assert_null(character._o5f48a1d7(Modules.Effects.TeleportIn), "no burst where it left")
	assert_true(_oaa1b6967(character))

	character._o5d1bae37(_oe73f7011)

	assert_true(_oa733b657(character), "builds up where it lands")
	assert_true(_oaa1b6967(character), "out until the burst peaks")
	assert_not_null(character._o5f48a1d7(Modules.Effects.TeleportIn))

	_of0d5aab1(character)

	assert_false(character._oa12c8d2e(), "whole once built up")

func _od65e6e90() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportOut)
	_of0d5aab1(character)
	character._o5d1bae37(_oe73f7011)

	assert_false(_oa733b657(character))
	assert_true(_oaa1b6967(character), "the line moved north with it, so nothing shows before the arrival")

	character._oe69c2c5c(Modules.Effects.TeleportIn)

	assert_true(_oa733b657(character), "the arrival plays at once where it landed")
	assert_true(_oaa1b6967(character))

func _oe3a89b31() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportOut)
	_of0d5aab1(character)
	character._oe69c2c5c(Modules.Effects.TeleportIn)
	character._o8d690bd5(character.teleport_serial)

	assert_true(_oa733b657(character), "a teleport cancelled in place lands where it began")
	assert_eq(character._o767e40df, Modules.Effects.None)

func _o8cb817ed() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportOut)
	_of0d5aab1(character)
	character._o5d1bae37(_oe73f7011)
	character._o8d690bd5(character.teleport_serial)

	assert_false(character._oa12c8d2e())
	assert_eq(character.entity_info.modulate.a, 1.0)

func _oba663ea8() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportOut)

	var departure_wait: int = character.teleport_serial

	_of0d5aab1(character)
	character._o5d1bae37(_oe73f7011)

	var landing_wait: int = character.teleport_serial

	character._oe69c2c5c(Modules.Effects.TeleportIn)
	character._o8d690bd5(departure_wait)
	character._o8d690bd5(landing_wait)

	assert_true(_oa733b657(character), "the build up runs to its end")
	assert_true(_oaa1b6967(character))



func _od9d0dab8() -> void :
	var player: Player = make_player()

	_o55781ea7(player)

	var departure_wait: int = player.teleport_serial

	player._oe69c2c5c(Modules.Effects.TeleportIn)


	player._o8d690bd5(player.teleport_serial)
	player._o8d690bd5(departure_wait)

	assert_eq(player._o767e40df, Modules.Effects.TeleportIn, "never played behind the black screen")
	assert_true(_oaa1b6967(player))


	player.set_grid_position(_oe73f7011)
	player._odba6b1b3()

	assert_true(_oa733b657(player), "builds up as the screen clears")
	assert_true(_oaa1b6967(player))
	assert_not_null(player._o5f48a1d7(Modules.Effects.TeleportIn))

func _o6e7da2a0() -> void :
	var player: Player = make_player()

	_o55781ea7(player)

	var departure_wait: int = player.teleport_serial

	player._o8d690bd5(departure_wait)

	assert_true(_oaa1b6967(player), "its own teleport is still in flight")

	player.set_grid_position(_oe73f7011)
	player._odba6b1b3()


	await wait_physics_frames(1)

	assert_true(_oaa1b6967(player), "landed north of where it left, and still nothing shows")

	var landing_wait: int = player.teleport_serial

	player._o8d690bd5(departure_wait)

	assert_true(_oaa1b6967(player), "a stale wait leaves it alone")

	player._oe69c2c5c(Modules.Effects.TeleportIn)
	player._o8d690bd5(landing_wait)

	assert_true(_oa733b657(player), "one arrival, played once")
	assert_true(_oaa1b6967(player))

func _ocd7a2501() -> void :
	var player: Player = make_player()

	player._oe69c2c5c(Modules.Effects.TeleportOut)

	assert_false(player._o9c88b52d(), "only the teleporting player's own client waits for its screen")

	player._o4d215524()

	assert_true(player._o9c88b52d())

	player._odba6b1b3()

	assert_false(player._o9c88b52d(), "landed")

func _o4bdf9089() -> void :
	var player: Player = make_player()
	var serial: int = player.teleport_serial

	player._o4d215524()
	player._odba6b1b3()

	assert_false(player._oa12c8d2e())
	assert_eq(player.teleport_serial, serial, "no wait armed")

func _o4e35b636() -> void :
	var transition: Transition = (load(_o1262ea26) as PackedScene).instantiate() as Transition

	add_child_autofree(transition)

	var fade_in: float = transition.animation.get_animation("transition_to_alpha_fast").length
	var unseen: float = Character._o5abb55c8.x * StatusEffect._o78a64b03

	assert_true(fade_in <= unseen, "the screen is clear before the character starts to show")



func _o385094f8() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportIn)
	character.position.y += 24.0

	await wait_physics_frames(2)

	assert_true(_oa733b657(character), "the arrival goes on")
	assert_true(_oaa1b6967(character), "the line walked with it")

func _ocd7096bd() -> void :
	var player: Player = make_player()

	_o55781ea7(player)
	player.position.y -= 24.0

	await wait_physics_frames(2)

	assert_true(_oaa1b6967(player), "the line walked with it")

func _ofb842365() -> void :
	var character: Character = _ob63d44dc()

	character._oe69c2c5c(Modules.Effects.TeleportIn)
	character.reveal_tween.custom_step(Character._o5abb55c8.x * StatusEffect._o78a64b03 + 0.1)
	character.position.y += 24.0

	await wait_physics_frames(2)

	assert_true(_oa733b657(character), "not cut short")
	assert_eq(character.reveal_material.get_shader_parameter("foot_y"), feet(character))

func _oe28b94bd() -> void :
	var player: Player = make_player()

	player.flash_hit()
	player._oe69c2c5c(Modules.Effects.TeleportOut)

	assert_null(player.flash_tween, "the flash cannot hand the layers back mid-dissolve")
	assert_null(player.animation.base_sprite.material)
	assert_true(player.animation.base_sprite.use_parent_material, "the body dissolves with the rest")
