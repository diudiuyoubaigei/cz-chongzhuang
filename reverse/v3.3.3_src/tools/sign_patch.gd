extends SceneTree











func _init():
	var _0: = OS.get_cmdline_user_args()
	var _1: = Crypto.new()

	if _0.size() >= 3 and _0[0] == "keygen":
		var _2: = _1.generate_rsa(2048)
		var _3: = _2.save(_0[1], false)
		var _4: = _2.save(_0[2], true)
		print("KEYGEN priv=", _3, " pub=", _4)
	elif _0.size() >= 4 and _0[0] == "sign" and _0[3].is_valid_int():
		var _5: = Marshalls.base64_to_utf8(OS.get_environment("PATCH_SIGNING_PRIVATE_KEY"))
		if _5.is_empty():
			printerr("SIGN missing PATCH_SIGNING_PRIVATE_KEY env var")
			quit(1)
			return
		var _6: = CryptoKey.new()
		var _7: = _6.load_from_string(_5, false)
		if _7 != OK:
			printerr("SIGN failed to load private key: ", _7)
			quit(1)
			return
		var _8: = FileAccess.get_file_as_bytes(_0[1])
		if _8.is_empty():
			printerr("SIGN could not read pack: ", _0[1])
			quit(1)
			return
		var _9: = ProjectSettings.get_content_patch_manifest(_0[1], int(_0[3]))
		if _9.is_empty():
			printerr("SIGN could not build the patch manifest for: ", _0[1])
			quit(1)
			return
		var _10: = _1.sign(HashingContext.HASH_SHA256, _9.sha256_buffer(), _6)
		var _11: = FileAccess.open(_0[2], FileAccess.WRITE)
		if _11 == null:
			printerr("SIGN could not open output: ", _0[2])
			quit(1)
			return
		_11.store_buffer(_10)
		_11.close()
		print("SIGN ok bytes=", _10.size(), " over=", _8.size())
	else:
		printerr("Usage: keygen <priv> <pub> | sign <in.pck> <out.sig> <baseline_build>")
		quit(1)
		return

	quit()
