extends SceneTree

## Prints which environment the client resolved, so we can confirm the
## production/dev endpoints are selected correctly.

func _init() -> void:
	print("has_feature(production) = ", OS.has_feature("production"))
	print("has_feature(development) = ", OS.has_feature("development"))
	print("has_feature(steam) = ", OS.has_feature("steam"))

	print("kaetram/network/environment (raw)      = ",
		ProjectSettings.get_setting("kaetram/network/environment", "<unset>"))
	print("kaetram/network/environment (override) = ",
		ProjectSettings.get_setting_with_override("kaetram/network/environment"))
	print("kaetram/network/api_url (override)     = ",
		ProjectSettings.get_setting_with_override("kaetram/network/api_url"))
	print("kaetram/network/hub_host (override)    = ",
		ProjectSettings.get_setting_with_override("kaetram/network/hub_host"))
	print("kaetram/network/game_version           = ",
		ProjectSettings.get_setting("kaetram/network/game_version", "<unset>"))

	print("logging/enabled has_setting   = ", ProjectSettings.has_setting("kaetram/logging/enabled"))
	print("logging/enabled override      = ",
		ProjectSettings.get_setting_with_override("kaetram/logging/enabled"))
	print("logging/level override        = ",
		ProjectSettings.get_setting_with_override("kaetram/logging/level"))

	var log_node := root.get_node_or_null("Log")
	print("Log autoload present          = ", log_node != null)
	if log_node != null:
		print("Log.enabled                   = ", log_node.enabled)
		print("Log.min_level                 = ", log_node.min_level)
	quit()
