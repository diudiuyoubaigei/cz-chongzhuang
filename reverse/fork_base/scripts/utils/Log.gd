extends Node























var enabled: bool = true


var min_level: Level = Level.DEBUG


var _oa7f9329d: bool = true


var use_colors: bool = true



var engine_reporting: bool = true






const _o0d110317: String = "#6a6a6a"
const _of89ee212: String = "#569cd6"




enum Level{DEBUG, INFO, NOTICE, WARNING, ERROR, CRITICAL}


const _o51c563db: Dictionary = {
	Level.DEBUG: "DEBUG", 
	Level.INFO: "INFO", 
	Level.NOTICE: "NOTICE", 
	Level.WARNING: "WARN", 
	Level.ERROR: "ERROR", 
	Level.CRITICAL: "CRIT"
}


const _o19752905: Dictionary = {
	Level.DEBUG: "#7a7a7a", 
	Level.INFO: "#d4d4d4", 
	Level.NOTICE: "#4ec9b0", 
	Level.WARNING: "#dcdcaa", 
	Level.ERROR: "#f44747", 
	Level.CRITICAL: "#ff5555"
}


const _of436027b: Dictionary = {
	"debug": Level.DEBUG, 
	"info": Level.INFO, 
	"notice": Level.NOTICE, 
	"warning": Level.WARNING, 
	"error": Level.ERROR, 
	"critical": Level.CRITICAL
}






func _ready() -> void :
	load_config()




func load_config() -> void :
	enabled = bool(ClientEnvironment.get_value(ClientEnvironment._o886498ad, enabled))
	_oa7f9329d = bool(ClientEnvironment.get_value(ClientEnvironment._oca84165f, _oa7f9329d))
	use_colors = bool(ClientEnvironment.get_value(ClientEnvironment._oaeb9c042, use_colors))
	engine_reporting = bool(ClientEnvironment.get_value(ClientEnvironment._o34996f99, engine_reporting))

	var level: String = str(ClientEnvironment.get_value(ClientEnvironment._o684dce16, "")).to_lower()
	min_level = _of436027b.get(level, min_level)






func debug(message, category: String = "") -> void :
	write(Level.DEBUG, message, category)




func info(message, category: String = "") -> void :
	write(Level.INFO, message, category)




func notice(message, category: String = "") -> void :
	write(Level.NOTICE, message, category)




func warning(message, category: String = "") -> void :
	write(Level.WARNING, message, category)




func error(message, category: String = "") -> void :
	write(Level.ERROR, message, category)




func critical(message, category: String = "") -> void :
	write(Level.CRITICAL, message, category)



func set_enabled(value: bool) -> void :
	enabled = value



func set_level(level: Level) -> void :
	min_level = level








func write(level: Level, message, category: String) -> void :
	if not enabled or level < min_level:
		return

	var text: String = str(message)

	if use_colors:
		print_rich(_oa317489c(level, text, category))
	else:
		print(_o52f3ae6a(level, text, category))


	if not engine_reporting:
		return

	var raw: String = ("[%s] %s" % [category, text]) if category != "" else text

	if level == Level.WARNING:
		push_warning(raw)
	elif level >= Level.ERROR:
		push_error(raw)






func _oa317489c(level: Level, text: String, category: String) -> String:
	var line: String = ""

	if _oa7f9329d:
		line += "[color=%s]%s[/color] " % [_o0d110317, timestamp()]

	line += "[color=%s][%s][/color] " % [_o19752905[level], _o51c563db[level]]

	if category != "":
		line += "[color=%s][%s][/color] " % [_of89ee212, category]

	return line + text







func _o52f3ae6a(level: Level, text: String, category: String) -> String:
	var line: String = ""

	if _oa7f9329d:
		line += "%s " % timestamp()

	line += "[%s] " % _o51c563db[level]

	if category != "":
		line += "[%s] " % category

	return line + text




func timestamp() -> String:
	var now: Dictionary = Time.get_time_dict_from_system()
	var millis: int = int(fmod(Time.get_unix_time_from_system(), 1.0) * 1000.0)

	return "%02d:%02d:%02d.%03d" % [now.hour, now.minute, now.second, millis]
