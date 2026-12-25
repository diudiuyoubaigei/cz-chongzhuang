extends GutTest













func _od5ceeae3() -> void :
	var _0: String = Utils._oe92247e6("@ Hello all @queenkiss@")

	assert_true(_0.begins_with("@ Hello all "), "the stray delimiter stays literal")
	assert_true(_0.contains("queenkiss.tres"), "the emote after it still converts")


func _od4d77e8a() -> void :
	assert_eq(Utils._oe92247e6("say @hi there@ now"), "say @hi there@ now")


func _o8eeb10ed() -> void :
	assert_eq(Utils._oe92247e6("@#ff0000@red"), "@#ff0000@red")


func _o7c087f10() -> void :
	assert_eq(Utils._oe92247e6("@notarealthing@"), "@notarealthing@")


func _oef75ddfb() -> void :
	assert_true(Utils._oe92247e6("@wave@hi").begins_with("[wave]"))


func _o378416a9() -> void :
	assert_eq(Utils._oe92247e6("@item:cheese@"), "[img]res://images/sprites/items/cheese.png[/img]")
	assert_true(Utils._oe92247e6("@cheese@").contains("emojis/cheese.tres"), "the bare name keeps the emote")


func _o2f538914() -> void :
	assert_eq(Utils._oe92247e6("@cheeseblock@"), "[img]res://images/sprites/items/cheeseblock.png[/img]")
	assert_eq(Utils._oe92247e6("@item:cheeseblock@"), "[img]res://images/sprites/items/cheeseblock.png[/img]")


func _of059b98b() -> void :
	assert_eq(Utils._oe92247e6("@item:notarealthing@"), "@item:notarealthing@")
	assert_eq(Utils._oe92247e6("@item:red@"), "@item:red@")
	assert_eq(Utils._oe92247e6("@item:@"), "@item:@")


func _o3ac812ad() -> void :
	var _1: String = Utils._o2d1eb7ae("raw sausage")

	assert_ne(_1, "", "the fixture item exists")
	assert_eq(Utils._oe92247e6("@raw sausage@"), "[img]res://images/sprites/items/" + _1 + ".png[/img]")
	assert_eq(Utils._oe92247e6("@item:raw sausage@"), "[img]res://images/sprites/items/" + _1 + ".png[/img]")


func _o02faa55f() -> void :
	assert_eq(Utils._oe92247e6("say @hi there@ now"), "say @hi there@ now")
	assert_true(Utils._oe92247e6("@ Hello all @queenkiss@").contains("queenkiss.tres"))
