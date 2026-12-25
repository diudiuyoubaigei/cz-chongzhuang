extends Node2D









const _o9bd54bec = "e4601d5c4488953a9bd78a1436f4e0014a874e8b9ed6b0986ae9e8b725527406"



const _o6f44ed53: int = 826426443


const _o99528139: int = 8






func _o2c674de5(_0: String) -> String:
	if Modules.Network.PRODUCTION:
		return _0

	var _1: int = _0.rfind(".")

	if _1 == -1:
		return _0 + "_dev"

	return _0.substr(0, _1) + "_dev" + _0.substr(_1)











func save(_2: Dictionary, _3: bool = false, _4 = "settings.kd") -> void :
	var _5: String = _o2c674de5(_4)
	var _6: String = "user://%s.%d.tmp" % [_5, OS.get_process_id()]
	var _7: FileAccess

	if _3:
		_7 = FileAccess.open_encrypted_with_pass(_6, FileAccess.WRITE, _o9bd54bec)
	else:
		_7 = FileAccess.open(_6, FileAccess.WRITE)

	if not _7:
		return



	var _8: PackedByteArray = var_to_bytes(_2)

	_7.store_32(_o6f44ed53)


	_7.store_32(_8.size())
	_7.store_buffer(_8.compress(FileAccess.COMPRESSION_GZIP))


	_7.close()

	var _9: int = DirAccess.rename_absolute(_6, "user://" + _5)



	if _9 != OK:
		DirAccess.remove_absolute(_6)
		Log.warning("Could not swap in save file %s (error %d)." % [_5, _9], "Storage")






func load(_10: bool = false, _11 = "settings.kd") -> Dictionary:
	var _12: String = "user://" + _o2c674de5(_11)

	if not FileAccess.file_exists(_12):
		return {}

	var _13: Dictionary = _o3da8555e(_12, _10)




	if _13.is_empty():
		_13 = _o3da8555e(_12, not _10)

	return _13






func _o3da8555e(_14: String, _15: bool) -> Dictionary:
	var _16: FileAccess

	if _15:
		_16 = FileAccess.open_encrypted_with_pass(_14, FileAccess.READ, _o9bd54bec)
	else:
		_16 = FileAccess.open(_14, FileAccess.READ)

	if not _16:
		return {}

	var _17: int = _16.get_length()

	if _17 > _o99528139 and _16.get_32() == _o6f44ed53:
		var _18: int = _16.get_32()
		var _19: PackedByteArray = _16.get_buffer(_17 - _o99528139)

		_16.close()

		var _20: PackedByteArray = _19.decompress(_18, FileAccess.COMPRESSION_GZIP)

		if _20.is_empty():
			return {}


		var _21: Variant = bytes_to_var(_20)

		return _21 if _21 is Dictionary else {}


	_16.seek(0)

	var _22: String = _16.get_as_text()

	_16.close()

	var _23: JSON = JSON.new()

	if _23.parse(_22) != OK:
		return {}



	var _24: Variant = _23.get_data()

	return _24 if _24 is Dictionary else {}
