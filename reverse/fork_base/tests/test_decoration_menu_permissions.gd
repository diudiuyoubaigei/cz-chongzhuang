extends GutTest












var menu: OptionMenu
var housing: Housing


var was_building: bool = false
var _o9fad003a: String = ""






const _o548b5680: String = "roomie"
const OWNER: String = "landlord"






func _o7594f807() -> void :
	was_building = Modules._o5e6ea8bc
	_o9fad003a = Modules.USERNAME

	menu = autofree(OptionMenu.new()) as OptionMenu
	housing = autofree(Housing.new()) as Housing

	housing.is_inside_house = true
	menu._o761915c6(housing)


func _o8d502f94() -> void :
	Modules._o5e6ea8bc = was_building
	Modules.USERNAME = _o9fad003a




func _of4afbd27(_0: String = OWNER) -> Decoration:
	var _1: Decoration = autofree(Decoration.new()) as Decoration

	_1.key = "flower_1"
	_1.type = Modules.EntityType.Decoration
	_1.instance = "decoration-1"
	_1.placed_by = _0

	return _1


func become_roommate() -> void :
	housing.is_roommate = true

	Modules.USERNAME = _o548b5680
	Modules._o5e6ea8bc = true





func _oc8f7dc37(_2: Decoration, _3: bool) -> void :
	var _4: Array[String] = menu._o4addb0ac(_2)

	assert_eq(_4.has(Modules._oa5ebe96e.Remove), _3, "Remove")
	assert_eq(_4.has(Modules._oa5ebe96e.Relocate), _3, "Relocate")


func _of1bfedb3() -> void :
	housing.is_owner = true
	Modules.USERNAME = OWNER

	Modules._o5e6ea8bc = false

	var _5: Array[String] = menu._o4addb0ac(_of4afbd27())

	assert_true(_5.has(Modules._oa5ebe96e.Remove), "Remove")
	assert_false(_5.has(Modules._oa5ebe96e.Relocate), "no Relocate out of build mode")

	Modules._o5e6ea8bc = true

	assert_true(menu._o4addb0ac(_of4afbd27()).has(Modules._oa5ebe96e.Relocate), "Relocate in build mode")
	_oc8f7dc37(_of4afbd27(_o548b5680), true)
	_oc8f7dc37(_of4afbd27(""), true)


func _ob8961428() -> void :
	Modules.USERNAME = "passerby"
	Modules._o5e6ea8bc = false

	assert_eq(menu._o4addb0ac(_of4afbd27()), [Modules._oa5ebe96e.Examine] as Array[String])


func _o1833b1c0() -> void :
	become_roommate()

	_oc8f7dc37(_of4afbd27(_o548b5680), true)


func _od7da6ac8() -> void :
	become_roommate()

	_oc8f7dc37(_of4afbd27(OWNER), false)
	_oc8f7dc37(_of4afbd27(""), false)


func _o2671beae() -> void :
	Modules.USERNAME = _o548b5680
	Modules._o5e6ea8bc = true

	_oc8f7dc37(_of4afbd27(_o548b5680), false)


func _o3d7981e7() -> void :
	housing.is_owner = true
	housing.is_inside_house = false

	assert_false(menu._o4addb0ac(_of4afbd27()).has(Modules._oa5ebe96e.Remove))
