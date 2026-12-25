class_name StageHold

extends RefCounted
















var quest_stages: QuestStageData
var hotbar: Node


static var current: StageHold






const _o4e3a7714: String = "holdUntil"



const _o9eb95cc7: String = "holdFacing"
const _o6e132403: int = -1






signal walk_refused()









func initialize(stages: QuestStageData, bar: Node) -> void :
	quest_stages = stages
	hotbar = bar

	current = self


func release() -> void :
	if current == self:
		current = null


func _o1628163b() -> String:
	return str(quest_stages._o6b9b2f68(StageGuide._oda4c971d, _o4e3a7714, ""))


func _oc80e9e40() -> bool:
	var ability: String = _o1628163b()

	return not ability.is_empty() and _o43968dbb(ability) >= 0




func _o3ff5c169() -> int:
	var facing: String = str(quest_stages._o6b9b2f68(StageGuide._oda4c971d, _o9eb95cc7, ""))


	if not NpcDemo._o6c551ed1.has(facing) or not _oc80e9e40():
		return _o6e132403

	return NpcDemo._o6c551ed1[facing]




func _o43968dbb(ability: String) -> int:

	if not is_instance_valid(hotbar) or hotbar.get("grid") == null:
		return -1

	var grid: Node = hotbar.get("grid") as Node

	for index in grid.get_child_count():

		if str(grid.get_child(index).get("key")) == ability:
			return index

	return -1


func _o8ec0b02e() -> void :

	if _oc80e9e40():
		walk_refused.emit()


static func is_holding() -> bool:
	return current != null and current._oc80e9e40()




static func _o8f1a0656(asked: Orientation.Points) -> Orientation.Points:
	var facing: int = current._o3ff5c169() if current != null else _o6e132403

	return asked if facing == _o6e132403 else facing as Orientation.Points


static func _o41c36ecf() -> void :
	if current != null:
		current._o8ec0b02e()
