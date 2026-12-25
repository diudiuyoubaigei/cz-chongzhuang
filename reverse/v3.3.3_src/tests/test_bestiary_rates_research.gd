extends GutTest











var log_panel: CollectionLog






const _oaa66b2c6: String = "res://scenes/gui/elements/collection_log.tscn"






func _o7594f807() -> void :
	log_panel = (load(_oaa66b2c6) as PackedScene).instantiate() as CollectionLog

	add_child_autofree(log_panel)




func _o89383cf8(stage: int) -> Dictionary:
	return {
		"stage": stage, 
		"requirements": [{"task": Modules.BestiaryTask.DamageTaken, "target": 500, "current": 120, "met": false}], 
		"required_tasks": 1
	}


func _o17934d5e() -> String:
	var text: String = ""

	for label in log_panel._o0dce91e3.find_children("*", "Label", true, false):
		text += (label as Label).text + "\n"

	return text


func _o56a6b4b1() -> void :
	log_panel.build_drops_tab({"drops": []}, _o89383cf8(CollectionLog._oe4f89a75), CollectionLog._oe4f89a75)

	assert_true(_o17934d5e().contains("120/500"), "the damage task toward the rates is listed")


func _odea85364() -> void :
	var record: Dictionary = _o89383cf8(CollectionLog._o86d664f4)

	log_panel.build_drops_tab({"drops": []}, record, CollectionLog._o86d664f4)

	assert_false(_o17934d5e().contains("120/500"), "a fully revealed entry draws no research")
