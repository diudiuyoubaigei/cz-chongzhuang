class_name Platform































static var _o8fc0f70e: bool = OS.get_name() == "iOS" or OS.get_name() == "Android"


static var _o0f1d47ce: bool = OS.get_name() == "Android"


static var _o239d60dc: bool = OS.get_name() == "iOS"









static var _odd9925e1: bool = false





static var _o410ec2bc: String = {
	"Android": "android", 
	"iOS": "ios", 
	"Windows": "windows", 
	"macOS": "macos", 
	"Linux": "linux"
}.get(OS.get_name(), "")




static var NAME: String = ""




static var _o627fa6f2: bool = false


static var _o84ccface: bool = true


static var _odc042c66: String = ""


static var _o0118f11d: String = ""


static var _o18dc7635: String = "https://kaetram.com"






static var _of3cc4304: Dictionary = {
	HOST = "localhost", 
	PORT = 9001, 
	HUB_HOST = "localhost", 
	HUB_PORT = 15526, 
	SHOWCASE_HOST = "localhost", 
	SHOWCASE_PORT = 15527, 
	PRODUCTION = false, 
	DIRECT_CONNECTION = false, 
	GAME_VERSION = "", 
	BUILD_NUMBER = 0, 
	MINOR_VERSION = "", 
	MINOR_VERSION_BASE = "", 
	SERVER_API_ENDPOINT = "", 
	BYPASS_UPDATER = false, 
	PATCH_URL_BASE = ""
}


static var _o72253697: Dictionary = {
	INVENTORY_SIZE = 36, 
	BANK_SIZE = 600, 
	HOTBAR_SIZE = 9, 
	UI_TOUCH_OFFSET = 42, 
	MAX_ABILITY_CAST_RANGE = 10
}


static var _o6a8cdb14: Dictionary = {
	DIAGONAL_FLAG = 536870912, 
	VERTICAL_FLAG = 1073741824, 
	HORIZONTAL_FLAG = 2147483648
}











static func _o52b10a3b() -> void :
	if not _odd9925e1:
		return

	_odd9925e1 = false


	Engine.max_fps = maxi(int(Modules.GameSettings.max_fps), 0)

	DisplayServer.window_set_vsync_mode(
		DisplayServer.VSYNC_ENABLED if Modules.GameSettings.vsync_enabled else DisplayServer.VSYNC_DISABLED
	)
