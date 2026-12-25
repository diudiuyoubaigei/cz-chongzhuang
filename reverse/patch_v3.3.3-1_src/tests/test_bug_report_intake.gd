extends GutTest









var saved_locale: String = ""


var saved_verified: bool = false
var _o93395e68: int = 0
var _o8a65ae47: int = 0
var _ode36c732: Dictionary = {}






const _o7ed76618: String = "en"


const _oa96aa19c: String = "res://scenes/gui/elements/settings.tscn"


const _o759c7f68: Array[String] = [
	"v3.3.2", "v3.3.3", "v3.3.3-1", "v3.3.3-12", "v3.3.3a", "v3.3.3a-2", "v3.3.3b", "v3.3.4", "v3.4.0", "v4.0.0"
]


const _o11b9a194: Array[String] = ["", "dev", "v3.3", "v3.3.3aa", "v3.3.3-x", "V3.3.3", "v3.3.3 ", "v3.3.3\n"]






func before_all() -> void :
	saved_locale = TranslationServer.get_locale()

	TranslationServer.set_locale(_o7ed76618)


func after_all() -> void :
	TranslationServer.set_locale(saved_locale)


func _o7594f807() -> void :
	saved_verified = Modules._o7f1a07bb
	_o93395e68 = Modules.RANK
	_o8a65ae47 = Modules._o12b35149
	_ode36c732 = Modules._o75319dec


func _o8d502f94() -> void :
	Modules._o7f1a07bb = saved_verified
	Modules.RANK = _o93395e68
	Modules._o12b35149 = _o8a65ae47
	Modules._o75319dec = _ode36c732


func _ode260c71(platform: String, paused: bool, min_version: String) -> Dictionary:
	return {"paused": false, "platforms": {platform: {"paused": paused, "min_version": min_version}}, "blocks": []}


func _od2eba65b(version: String, platform: String) -> Dictionary:
	return {"paused": false, "platforms": {}, "blocks": [{"version": version, "platform": platform}]}


func _o50e6e6c9() -> Settings:
	var panel: Settings = (load(_oa96aa19c) as PackedScene).instantiate() as Settings

	add_child_autofree(panel)

	Modules._o7f1a07bb = true
	Modules.RANK = Modules.Ranks.None
	Modules._o12b35149 = 0

	return panel


func _o945ff04d() -> void :
	for i in range(_o759c7f68.size() - 1):
		var older: String = _o759c7f68[i]
		var newer: String = _o759c7f68[i + 1]

		assert_lt(BugReportIntake._oc8c939db(older, newer), 0, "%s < %s" % [older, newer])
		assert_gt(BugReportIntake._oc8c939db(newer, older), 0, "%s > %s" % [newer, older])


func _oa3bfb22c() -> void :
	assert_gt(BugReportIntake._oc8c939db("v3.3.10", "v3.3.9"), 0)
	assert_gt(BugReportIntake._oc8c939db("v3.3.3-10", "v3.3.3-9"), 0)
	assert_eq(BugReportIntake._o65c32ffe("1.4.2"), [1, 4, 2, 1, 0] as Array[int])


func _o19ddf8c7() -> void :
	assert_eq(BugReportIntake._oc8c939db("3.3.3a", "v3.3.3a"), 0)
	assert_eq(BugReportIntake._oc8c939db("v3.3.3-0", "v3.3.3"), 0)


func _o5424ec59() -> void :
	for version in _o11b9a194:
		assert_true(BugReportIntake._o65c32ffe(version).is_empty(), "\"%s\" does not parse" % version)
		assert_true(BugReportIntake._o02b8bf17(version, "v0.0.0"), "\"%s\" is older than v0.0.0" % version)
		assert_true(BugReportIntake._o02b8bf17(version, "v3.3.3"), "\"%s\" is older than v3.3.3" % version)


func _oab1edcf6() -> void :
	var windows: Dictionary = _ode260c71("Windows", false, "v3.3.3b")
	var every_platform: Dictionary = _od2eba65b("v3.3.3b", "")
	var android: Dictionary = _od2eba65b("v3.3.3b", "Android")
	var paused_and_outdated: Dictionary = _ode260c71("Windows", true, "v3.3.3b")

	assert_eq(BugReportIntake._ob15cb815({}, "v3.3.3", "Windows"), BugReportIntake.State.OPEN, "empty rules")
	assert_eq(BugReportIntake._ob15cb815({"paused": true}, "v3.3.3b", "iOS"), BugReportIntake.State.PAUSED, "global")

	assert_eq(BugReportIntake._ob15cb815(windows, "v3.3.3a-2", "Windows"), BugReportIntake.State.UPDATE_REQUIRED)
	assert_eq(BugReportIntake._ob15cb815(windows, "v3.3.3b", "Windows"), BugReportIntake.State.OPEN)
	assert_eq(BugReportIntake._ob15cb815(windows, "v3.3.3a", "iOS"), BugReportIntake.State.OPEN)
	assert_eq(BugReportIntake._ob15cb815(windows, "dev", "Windows"), BugReportIntake.State.UPDATE_REQUIRED)
	assert_eq(BugReportIntake._ob15cb815(windows, "dev", "iOS"), BugReportIntake.State.OPEN)

	assert_eq(BugReportIntake._ob15cb815(every_platform, "v3.3.3b", "iOS"), BugReportIntake.State.PAUSED)
	assert_eq(BugReportIntake._ob15cb815(android, "v3.3.3b", "iOS"), BugReportIntake.State.OPEN)
	assert_eq(BugReportIntake._ob15cb815(android, "v3.3.3b", "Android"), BugReportIntake.State.PAUSED)

	assert_eq(BugReportIntake._ob15cb815(paused_and_outdated, "v3.3.3a", "Windows"), BugReportIntake.State.PAUSED)


func _o89764de1() -> void :
	var panel: Settings = _o50e6e6c9()

	Modules._o75319dec = {"paused": true, "platforms": {}, "blocks": []}
	panel._o33a47715()

	assert_true(panel.bug_report_status.visible, "the status shows")
	assert_eq(panel.bug_report_status.text, tr("BUG_REPORT_PAUSED"))
	assert_ne(panel.bug_report_status.text, "BUG_REPORT_PAUSED", "the line is translated")
	assert_true(panel.bug_report_type.disabled, "the type is locked")
	assert_true(panel.bug_report_send.disabled, "send is locked")
	assert_false(panel.bug_report_view_reports.disabled, "old reports stay open")


func _o9903d29f() -> void :
	var panel: Settings = _o50e6e6c9()

	Modules._o75319dec = _ode260c71(OS.get_name(), false, "v999.0.0")
	panel._o33a47715()

	assert_true(panel.bug_report_status.visible, "the status shows")
	assert_eq(panel.bug_report_status.text, tr("BUG_REPORT_UPDATE_REQUIRED"))
	assert_ne(panel.bug_report_status.text, "BUG_REPORT_UPDATE_REQUIRED", "the line is translated")
	assert_true(panel.bug_report_type.disabled, "the type is locked")
	assert_false(panel.bug_report_view_reports.disabled, "old reports stay open")


func _ob59f6aaf() -> void :
	var panel: Settings = _o50e6e6c9()

	Modules._o75319dec = {"paused": true, "platforms": {}, "blocks": []}
	panel._o33a47715()

	Modules._o75319dec = {}
	panel._o33a47715()

	assert_false(panel.bug_report_status.visible, "the status hides")
	assert_false(panel.bug_report_type.disabled, "the type is open")


func _o52cc9e23() -> void :
	var panel: Settings = _o50e6e6c9()

	Modules.RANK = Modules.Ranks.Cheater
	Modules._o75319dec = {"paused": true, "platforms": {}, "blocks": []}
	panel._o33a47715()

	assert_eq(panel.bug_report_status.text, tr("BUG_REPORT_CHEATER_LOCKED"))
