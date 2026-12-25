extends RefCounted










const QUEST_KEY: String = "tutorial"


const _o519b2ccd: String = "tutorialtam"


const FIRE_TILE: Array = [1620, 58]


const SEE_OFF_PATH: String = "gullhaven_departure"
const SEE_OFF_TILE: Vector2i = Vector2i(1508, 115)


const FOLLOW_PATH: Array = [[1600, 60], [1610, 62]]
const FOLLOW_LEAD: Vector2i = Vector2i(1620, 64)




const _o3d256e84: Dictionary = {
	"tutorial": {
		"name": "tutorial:NAME", 
		"stages": [
			{
				"id": "arrive", 
				"objectives": [{"task": 1, "keys": ["tutorialodile"]}], 
				"inputs": ["move"], 
				"lead": {"x": 1573, "y": 120}
			}, 
			{
				"id": "dash", 
				"objectives": [{"task": 2}], 
				"inputs": ["hotbar_1"], 
				"lead": {"x": 1590, "y": 97}, 
				"demos": [{"npc": "tutorialtam", "play": "run", "path": [[1591, 97], [1595, 97]], "loop": true}]
			}, 
			{
				"id": "camp_cook", 
				"objectives": [{"task": 7, "keys": ["rawbeef"]}], 
				"bubbles": [
					{"target": [1620, 58], "icons": ["item:rawbeef", "action:cook"]}, 
					{"target": "tutorialines", "icons": ["action:cook"]}
				], 
				"lead": {"x": 1618, "y": 58}, 
				"camera": {"finish": SEE_OFF_PATH}, 
				"seeOff": {"x": SEE_OFF_TILE.x, "y": SEE_OFF_TILE.y}
			}, 
			{
				"id": "to_ferry", 
				"objectives": [{"task": Enums.QuestStageTask.Trigger, "keys": ["ferry"]}], 
				"objective": "tutorial:OBJECTIVE_FOLLOW", 
				"lead": {"x": FOLLOW_LEAD.x, "y": FOLLOW_LEAD.y, "path": FOLLOW_PATH}
			}
		]
	}
}









static func block(_0: int, _1: bool = false) -> Dictionary:
	if _1:
		return {"key": QUEST_KEY, "finished": true}

	return {"key": QUEST_KEY, "finished": false, "stage": _0, "progress": [0], "npc_keys": [], "npc_positions": []}





static func progress(_2: int, _3: bool = false) -> Dictionary:
	return {"opcode": Opcodes.Quest.Progress, "quest": block(_2, _3)}


static func _od32b99a6() -> QuestStageData:
	var _4: QuestStageData = QuestStageData.new()

	_4.definitions = _o3d256e84

	return _4
