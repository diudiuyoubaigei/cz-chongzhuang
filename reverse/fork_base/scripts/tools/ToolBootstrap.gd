extends Node























var tools: Dictionary = {}







const TOOLS: Array[Dictionary] = [
	{
		"name": "AgentDriver", 
		"path": "res://scripts/tools/AgentDriver.gd", 
		"flag": "--agent", 
		"environment": "AGENT_DRIVER"
	}, 
	{
		"name": "BotObserver", 
		"path": "res://scripts/tools/BotObserver.gd", 
		"flag": "--botlog", 
		"environment": "BOT_LOG"
	}
]






func _ready() -> void :
	for _0 in TOOLS:
		if not _o115673f1(_0.flag, _0.environment):
			continue

		var _1: GDScript = load(_0.path)
		var _2: Node = _1.new()

		_2.name = _0.name

		add_child(_2)

		tools[_0.name] = _2



func get_tool(_3: String) -> Node:
	return tools.get(_3)



func _o115673f1(_4: String, _5: String) -> bool:
	if OS.get_cmdline_args().has(_4) or OS.get_cmdline_user_args().has(_4):
		return true

	return OS.get_environment(_5) == "1"
