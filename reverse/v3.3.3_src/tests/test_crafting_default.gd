extends GutTest









var crafting: Crafting






const _o05711e24: String = "cookedshrimp"
const _o128af8aa: String = "cookedbeef"


const _o3d256e84: Dictionary = {
	"tutorial": {
		"stages": [{"id": "camp_cook", "objectives": [{"task": Enums.QuestStageTask.Cooking, "keys": [_o128af8aa]}]}]
	}
}


const PROGRESS: Dictionary = {
	"opcode": Opcodes.Quest.Progress, 
	"quest": {"key": "tutorial", "finished": false, "stage": 0, "progress": [0], "npc_keys": [], "npc_positions": []}
}






func _o7594f807() -> void :
	crafting = Crafting.new()

	for _0 in [_o05711e24, _o128af8aa]:
		crafting.rows_by_key[_0] = autofree(Node.new())


func _o8d502f94() -> void :
	crafting.free()

	StateHub.quest_stages.clear()
	StateHub.quest_stages.definitions = {}


func _ob4d5f1e3() -> void :
	StateHub.quest_stages.definitions = _o3d256e84
	StateHub.quest_stages.apply(PROGRESS)

	crafting.asked_key = crafting._o22449625()

	assert_eq(crafting.asked_key, _o128af8aa, "the quest asks for the second row")
	assert_eq(crafting._o9e18c6f7(), _o128af8aa, "it opens on the asked recipe, not the first row")

	crafting._o8790963e[crafting.crafting_type] = _o05711e24

	assert_eq(crafting._o9e18c6f7(), _o128af8aa, "and not on the one picked last")


func _o10603677() -> void :
	assert_eq(crafting._o9e18c6f7(), _o05711e24, "the first row with nothing picked")

	crafting._o8790963e[crafting.crafting_type] = _o128af8aa

	assert_eq(crafting._o9e18c6f7(), _o128af8aa, "the one picked last")

	crafting._o8790963e[crafting.crafting_type] = "gone"

	assert_eq(crafting._o9e18c6f7(), _o05711e24, "a pick no longer listed falls back to the first")
