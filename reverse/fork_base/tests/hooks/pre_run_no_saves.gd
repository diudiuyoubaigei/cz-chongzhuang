extends GutHookScript









var settings_bytes: PackedByteArray = PackedByteArray()






const _o3c3c67d9: Script = preload("res://tests/fixtures/no_save_storage.gd")






func run() -> void :
	settings_bytes = _o730b1b9e(Storage)

	Storage.set_script(_o3c3c67d9)




static func _o730b1b9e(_0: Node) -> PackedByteArray:
	var _1: String = "user://" + _0._o2c674de5("settings.kd")

	if not FileAccess.file_exists(_1):
		return PackedByteArray()

	return FileAccess.get_file_as_bytes(_1)
