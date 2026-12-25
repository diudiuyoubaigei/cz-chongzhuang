extends SceneTree














var failures: int = 0





const _oaa66b2c6: String = "res://scenes/entities/player_animation.tscn"





func run_check() -> void :
	var _0: Node = load(_oaa66b2c6).instantiate()

	root.add_child(_0)

	await process_frame


	var _1: Dictionary = {
		"hair": _0.hair_sprite, "hair mask": _0._o01fae911, 
		"eyes": _0.eyes_sprite, "eyes mask": _0._of34609b7, 
		"shirt": _0.chest_sprite, "shirt mask": _0._ob16136e4, 
		"trousers": _0.legs_sprite, "trousers mask": _0._oec482b08, 
	}




	var _2: Texture2D = PlaceholderTexture2D.new()

	_0.base_sprite.texture = _2

	for _3 in _1.values():
		_3.visible = false

	for _4 in _0.equipments.values():
		_4.set_visibility(true)

	_0.show_base_appearance()

	await process_frame

	for _5 in _1:
		check(_1[_5].visible, "%s still drawn" % _5)

	check(_0.base_sprite.texture != _2, "the base skin texture is back from under the outfit")



	var _6: Node = root.get_node_or_null("Modules")
	var _7: int = _6.Equipment.Mount

	var _8: int = 0

	for _9 in _0.equipments:
		var _10: Node = _0.equipments[_9]

		if _9 == _7:
			continue

		if _10.e_visible:
			_8 += 1

	check(_8 == 0, "no equipment left drawn (%d pieces visible)" % _8)

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)

func check(_11: bool, _12: String) -> void :
	if _11:
		print("  ok    %s" % _12)

		return

	failures += 1

	print("  FAIL  %s" % _12)

func _initialize() -> void :
	run_check.call_deferred()
