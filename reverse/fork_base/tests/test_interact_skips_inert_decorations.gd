extends GutTest













const _o8da0aa54: String = "miscellaneous_bank_chest"
const _ob9092047: String = "miscellaneous_oak_chest"
const _o418f4b35: String = "flower_1"








func _of4afbd27(_0: String) -> Decoration:
	var _1: Decoration = autofree(Decoration.new()) as Decoration

	_1.key = _0
	_1.type = Modules.EntityType.Decoration

	return _1


func _obcbcbd9b() -> void :
	assert_true(_of4afbd27(_o8da0aa54)._oeb3277f4(), "the bank runs its action")


func _odefca5dc() -> void :
	assert_true(_of4afbd27(_ob9092047)._oeb3277f4(), "a chest opens")


func _o32b89154() -> void :
	assert_false(_of4afbd27(_o418f4b35)._oeb3277f4(), "a flower only examines")


func _o8035cf23() -> void :
	assert_true(_of4afbd27(_o418f4b35).is_interactable(), "the inert decoration stays in the TAB cycle")


func _o23d29c18() -> void :
	var _2: OptionMenu = autofree(OptionMenu.new()) as OptionMenu

	var _3: Array[String] = _2._o4addb0ac(_of4afbd27(_o8da0aa54))
	var _4: Array[String] = _2._o4addb0ac(_of4afbd27(_o418f4b35))

	assert_true(_3.has(Modules._oa5ebe96e.Interact), "the bank lists Interact")
	assert_false(_4.has(Modules._oa5ebe96e.Interact), "the flower does not")
