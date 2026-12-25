extends GutTest





















const _o0235ed74: String = "{\n\t\"major\": \"v3.2.3\",\n\t\"patch\": {\n\t\t\"version\": 5, \"file\": \"patch-v3.2.3-5.pck\", \"size\": 1000, \"sha256\": \"deadbeef\",\n\t\t\"signature\": \"c2ln\", \"baseline_build\": 2, \"platforms\": [\"android\", \"ios\"],\n\t\t\"url\": \"https://api/patch-v3.2.3-5.pck\"\n\t},\n\t\"patches\": [\n\t\t{\n\t\t\t\"version\": 4, \"file\": \"patch-v3.2.3-4.pck\", \"size\": 1000, \"sha256\": \"deadbeef\",\n\t\t\t\"signature\": \"c2ln\", \"baseline_build\": 1, \"platforms\": [],\n\t\t\t\"url\": \"https://api/patch-v3.2.3-4.pck\"\n\t\t},\n\t\t{\n\t\t\t\"version\": 5, \"file\": \"patch-v3.2.3-5.pck\", \"size\": 1000, \"sha256\": \"deadbeef\",\n\t\t\t\"signature\": \"c2ln\", \"baseline_build\": 2, \"platforms\": [\"android\", \"ios\"],\n\t\t\t\"url\": \"https://api/patch-v3.2.3-5.pck\"\n\t\t}\n\t]\n}"





















const _o26038a65: String = "{\n\t\"major\": \"v3.2.3\",\n\t\"patch\": {\n\t\t\"version\": 3, \"file\": \"patch-v3.2.3-3.pck\", \"size\": 1000, \"sha256\": \"deadbeef\",\n\t\t\"signature\": \"c2ln\", \"baseline_build\": 1, \"url\": \"https://api/patch-v3.2.3-3.pck\"\n\t}\n}"


















func manifest(fixture: String) -> Dictionary:
	return JSON.parse_string(fixture) as Dictionary




func _ob2c050aa() -> void :
	var parsed: Dictionary = manifest(_o0235ed74)

	assert_eq(PatchManifest.select(parsed, 1, "windows").get("version"), 4.0, 
		"build 1 takes the entry cut against build 1")
	assert_eq(PatchManifest.select(parsed, 2, "android").get("version"), 5.0, 
		"build 2 takes the entry cut against build 2")



func _o26693b02() -> void :
	assert_true(PatchManifest.select(manifest(_o0235ed74), 3, "android").is_empty(), 
		"a build with no entry is offered no patch at all")


func _o38d13a8a() -> void :
	assert_true(PatchManifest.select(manifest(_o0235ed74), 0, "android").is_empty(), 
		"build 0 matches nothing, so an unstamped binary stays on the store baseline")




func _o0c891ab4() -> void :
	var parsed: Dictionary = manifest(_o0235ed74)

	assert_eq(PatchManifest.select(parsed, 2, "ios").get("version"), 5.0, 
		"a released platform on the matching build takes the patch")
	assert_true(PatchManifest.select(parsed, 2, "windows").is_empty(), 
		"a platform left out of the release takes nothing, even on the matching build")


func _o1d02f425() -> void :
	var parsed: Dictionary = manifest(_o0235ed74)

	for platform in ["android", "ios", "windows", "macos", "linux"]:
		assert_eq(PatchManifest.select(parsed, 1, platform).get("version"), 4.0, 
			"build 1 is released to every platform, including " + platform)


func _o8129dfe3() -> void :
	var parsed: Dictionary = manifest(_o0235ed74)

	assert_eq(PatchManifest.select(parsed, 1, "").get("version"), 4.0, 
		"no platform id still matches a patch released everywhere")
	assert_true(PatchManifest.select(parsed, 2, "").is_empty(), 
		"no platform id can never match a patch released to named platforms")


func _oa241de07() -> void :
	assert_true(PatchManifest._o4139a81e({}, "android"), 
		"an entry with no platform list is released everywhere")
	assert_true(PatchManifest._o4139a81e({"platforms": []}, "android"), 
		"an empty platform list is released everywhere")
	assert_false(PatchManifest._o4139a81e({"platforms": ["ios"]}, "android"), 
		"a named list excludes every platform not in it")





func _o68890b05() -> void :
	assert_eq(PatchManifest.select(manifest(_o26038a65), 1, "android").get("version"), 3.0, 
		"the legacy single entry is returned as-is")



func _o786a6262() -> void :
	var chosen: Dictionary = PatchManifest.select(manifest(_o26038a65), 99, "android")

	assert_eq(chosen.get("baseline_build"), 1.0, 
		"the entry is handed back unfiltered for the caller to reject on build")


func _o8c3303fc() -> void :
	assert_true(PatchManifest.select({}, 1, "android").is_empty(), 
		"no manifest content means no patch")
	assert_true(PatchManifest.select({"major": "v3.2.3", "patches": []}, 1, "android").is_empty(), 
		"an empty patch list means no patch")






func _oe942ba4b() -> void :
	var parsed: Dictionary = manifest(_o0235ed74)
	var files: Array = []

	for entry in parsed.get("patches", []):
		files.append(entry.get("file"))

	assert_has(files, parsed.get("patch", {}).get("file"), 
		"the entry served to older clients is one of the published per-build entries")
