extends SceneTree




















const _o3ca227a2: PackedStringArray = ["local", "development", "production"]


const _o29fb8b30: Dictionary[String, Array] = {
	"kaetram/network/environment": ["local", "development", "production"], 
	"kaetram/network/hub_host": ["192.168.1.101", "devhub.kaetram.com", "hub.kaetram.com"], 
	"kaetram/network/hub_port": [20526, 20526, 20526], 
	"kaetram/network/showcase_port": [15527, 15527, 15527], 
	"kaetram/network/api_url": ["https://devapi.kaetram.com", "https://devapi.kaetram.com", "https://api.kaetram.com"], 
	"kaetram/network/website_url": ["https://testwebsite.kaetram.com", "https://testwebsite.kaetram.com", "https://kaetram.com"], 
	"kaetram/network/direct_connection": [false, false, false], 
	"kaetram/network/bypass_updater": [true, false, false], 
	"kaetram/debug/debugging": [true, true, false], 
	"kaetram/debug/dump_region_data": [false, false, false], 
	"kaetram/logging/enabled": [true, true, false], 
	"kaetram/logging/level": ["debug", "debug", "debug"], 
	"kaetram/logging/timestamps": [true, true, true], 
	"kaetram/logging/colors": [true, true, true], 
	"kaetram/logging/engine_reporting": [true, true, true], 
	"kaetram/crash_reporting/upload_enabled": [true, true, true], 
	"kaetram/crash_reporting/upload_in_editor": [false, false, false], 
}



const _of40e45eb: Dictionary[String, Variant] = {
	"kaetram/network/game_version": "v3.3.2", 
}







static func _o7374ced5(_0: String, _1: int) -> String:
	return _0 if _1 == 0 else "%s.%s" % [_0, _o3ca227a2[_1]]


static func write(_2: String, _3: Variant) -> int:

	if ProjectSettings.has_setting(_2) and ProjectSettings.get_setting(_2) == _3:
		return 0

	print("%s: %s -> %s" % [_2, ProjectSettings.get_setting(_2, null), _3])
	ProjectSettings.set_setting(_2, _3)

	return 1

func _initialize() -> void :
	var _4: int = 0

	for _5: String in _o29fb8b30:
		for _6: int in _o3ca227a2.size():
			_4 += write(_o7374ced5(_5, _6), _o29fb8b30[_5][_6])

	for _7: String in _of40e45eb:
		_4 += write(_7, _of40e45eb[_7])


	if _4 > 0:
		var _8: Error = ProjectSettings.save()

		print("Saved project settings: %s" % error_string(_8))


		if _8 != OK:
			quit(1)
			return

	print("environments: %d settings changed" % _4)
	quit(0)
