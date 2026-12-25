extends GutTest














var status: StatusEffect






const _o85e6714a: Array = [Modules.Effects.TeleportOut, Modules.Effects.TeleportIn, Modules.Effects.EscapeCharge, 
	Modules.Effects.EscapeOut, Modules.Effects.EscapeIn]






func _o7594f807() -> void :
	status = (load("res://scenes/entities/status_effect.tscn") as PackedScene).instantiate() as StatusEffect
	status.name = "teleportout"
	status._o2be4f83d()

	add_child_autofree(status)


func _ob7ccc5f8() -> void :
	for effect in _o85e6714a:
		assert_true(Modules._o23cccf32.get(effect, {}).get("layered", false), str(effect))

	assert_false(Modules._o23cccf32.get(Modules.Effects.Critical, {}).get("layered", false))


func _ob527be5e() -> void :
	assert_eq(status.back.z_index + status.z_index, StatusEffect._o9311f89f)
	assert_gt(StatusEffect._o9311f89f, CharacterAnimation._o089cdd20)
	assert_lt(StatusEffect._o9311f89f, CharacterAnimation._o0d2ef0fd)
	assert_eq(status.back.offset, status.offset)


func _oc3327e4f() -> void :
	status.frame = 4

	assert_eq(status.back.hframes, status.hframes)
	assert_eq(status.back.frame, 4)


func _o5e76c681() -> void :
	status.update("teleportout")

	assert_not_null(status.back.texture, "teleportout_back finds teleport_out_back.png")
	assert_eq(status.back.texture, Resources._o0ffa3c53("teleportout" + StatusEffect._o4c9b0b5b))

	status._o66bc68e4(["escape_charge_1", "escape_charge_2"], 10.0, 10.0)

	assert_not_null(status.back.texture, "escape_charge_1_back.png")
	assert_eq(status.back.texture, Resources._o0ffa3c53("escape_charge_1" + StatusEffect._o4c9b0b5b))


func _o4ba39e78() -> void :
	var removed: StatusEffect = (load("res://scenes/entities/status_effect.tscn") as PackedScene).instantiate() as StatusEffect
	removed._o2be4f83d()

	add_child(removed)

	var back: Sprite2D = removed.back

	removed.free()

	assert_false(is_instance_valid(back))


func _of3fc0494() -> void :
	var plain: StatusEffect = (load("res://scenes/entities/status_effect.tscn") as PackedScene).instantiate() as StatusEffect

	add_child_autofree(plain)

	assert_null(plain.back)
