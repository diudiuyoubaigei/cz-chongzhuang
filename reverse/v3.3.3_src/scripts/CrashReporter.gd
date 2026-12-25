extends Node



























var implementation: Node = null







const _o3bf21622: String = "res://scripts/CrashReporterImpl.gd"






func _ready() -> void :
	if OS.get_name() != "Windows":
		return

	var _0: GDScript = load(_o3bf21622) as GDScript



	if _0 == null:
		push_error("CrashReporter: could not load %s -- crash reports will not be uploaded." % _o3bf21622)

		return

	implementation = _0.new()
	implementation.name = "CrashReporterImpl"

	add_child(implementation)





func _oee990043(_1: Dictionary, _2: bool = false) -> void :
	if implementation != null:
		implementation._oee990043(_1, _2)





func set_boot_phase(_3: String, _4: bool = false) -> void :
	if implementation != null:
		implementation.set_boot_phase(_3, _4)






func _od6174743(_5: String, _6: String, _7: Dictionary = {}) -> void :
	if implementation != null:
		implementation._od6174743(_5, _6, _7)





func _o7c0a0cef(_8: String, _9: int) -> void :
	if implementation != null:
		implementation._o7c0a0cef(_8, _9)
