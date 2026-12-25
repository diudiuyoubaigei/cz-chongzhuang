extends GutTest












var log_panel: CollectionLog


var saved_definitions: Dictionary = {}






const _ob30bdc28: Dictionary = {
	"testrock": {"name": "Test Ore", "type": "rock", "item": "coal", "level": 10}, 
	"testrockwild": {"name": "Test Ore", "type": "rock", "item": "coal", "level": 10, "collectionResource": "testrock"}, 
	"otherrock": {"name": "Other Ore", "type": "rock", "item": "copperore"}, 
	"orphanrock": {"name": "Orphan Ore", "type": "rock", "item": "tinore", "collectionResource": "nosuchrock"}
}






func _o7594f807() -> void :
	saved_definitions = Utils.resource_definitions
	Utils.resource_definitions = _ob30bdc28.duplicate(true)

	log_panel = CollectionLog.new()


func _o8d502f94() -> void :
	log_panel.free()

	Utils.resource_definitions = saved_definitions


func _o25f0b684() -> void :
	assert_eq(log_panel._o53797518("testrockwild"), "testrock")
	assert_eq(log_panel._o53797518("testrock"), "testrock")
	assert_eq(log_panel._o53797518("otherrock"), "otherrock")


func _o910278e9() -> void :
	assert_eq(log_panel._o53797518("orphanrock"), "orphanrock")


func _o1aaea266() -> void :
	var _0: Dictionary = log_panel._odd8f448c({"testrock": 3, "testrockwild": 4, "otherrock": 2})

	assert_eq(_0, {"testrock": 7, "otherrock": 2})


func _o3387f3b0() -> void :
	assert_eq(log_panel._o4e539735(), 3, "testrock, otherrock and orphanrock")


func _o8af779da() -> void :
	log_panel.statistics = {"resources": {"testrockwild": 1}}
	assert_eq(log_panel._ob0644f06(), 1, "the variant alone fills the slot")

	log_panel.statistics = {"resources": {"testrock": 5, "testrockwild": 1}}
	assert_eq(log_panel._ob0644f06(), 1, "the two together are still one slot")


func _o8850b8d9() -> void :
	var _1: Dictionary = saved_definitions

	assert_eq(_1.get("coalrockwild", {}).get("collectionResource", ""), "coalrock")

	for _2 in _1:
		var _3: String = String(_1[_2].get("collectionResource", ""))

		if _3.is_empty():
			continue

		assert_true(_3 in _1, _2 + " names a resource the data has")
		assert_false("collectionResource" in _1.get(_3, {}), _3 + " has a slot of its own")
		assert_eq(_1[_2].get("type", ""), _1.get(_3, {}).get("type", ""), _2 + " shares a slot within its own skill")
