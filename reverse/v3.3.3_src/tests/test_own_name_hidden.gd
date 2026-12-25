extends GutTest











var saved_hide_own_name: bool = false
var _o81ef8430: bool = false






const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _o89ca83f6: String = "Player Animation"






func _o7594f807() -> void :
	saved_hide_own_name = Modules.GameSettings.hide_own_name
	_o81ef8430 = Modules.GameSettings.hide_other_names


func _o8d502f94() -> void :
	Modules.GameSettings.hide_own_name = saved_hide_own_name
	Modules.GameSettings.hide_other_names = _o81ef8430


func make_player() -> Player:
	var _0: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var _1: PlayerAnimation = _0.get_node(_o89ca83f6) as PlayerAnimation

	for _2 in [_1.shadow_sprite, _1.base_sprite, _1.mask_sprite]:
		autofree(_2)

	add_child_autofree(_0)

	for _3 in _1.equipments.values():
		autofree(_3)

	for _4 in _1.shadow_caster.layers:
		autofree(_4)

	return _0


func _oee6d148f() -> void :
	Modules.GameSettings.hide_own_name = true
	Modules.GameSettings.hide_other_names = false

	var _5: EntityInfo = make_player()._o70ed819d()

	_5.set_display_name("Tester")
	assert_true(_5.name_label.visible, "before it is yours, the plate follows Hide Other Names")

	_5._obf551629()
	assert_false(_5.name_label.visible, "once it is yours, Hide Own Name hides it")


func _od58052c0() -> void :
	Modules.GameSettings.hide_own_name = false
	Modules.GameSettings.hide_other_names = true

	var _6: EntityInfo = make_player()._o70ed819d()

	_6.set_display_name("Tester")
	_6._obf551629()

	assert_true(_6.name_label.visible, "Hide Other Names never hides your own name")
