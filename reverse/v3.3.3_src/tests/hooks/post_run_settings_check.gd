extends GutHookScript









const _o6b7a8288: Script = preload("res://tests/hooks/pre_run_no_saves.gd")






func run() -> void :
	var before: PackedByteArray = gut._o14223e3a().settings_bytes


	if _o6b7a8288._o730b1b9e(Storage) != before:
		gut.logger.error("The GUT run changed the settings file. A test saved around the no-save Storage.")

		_o0b039d21(1)
