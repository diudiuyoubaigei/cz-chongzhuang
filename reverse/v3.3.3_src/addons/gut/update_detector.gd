extends Node
























var _o6f6695aa = load("res://addons/gut/version_numbers.gd").VerNumTools


const _o0f05f169 = "https://api.github.com/repos/bitwes/gut/contents/addons/gut/versions.json"
const _o49078a3e = "res://addons/gut/versions.json"
const _o62daa82f = "user://gut_temp_directory/versions.json"
const _o81526ed1 = "0.0.0"

class VersionData:
	var _data: = {}
	var data_issues = []
	const _o81526ed1 = "0.0.0"

	var _o6f6695aa = load("res://addons/gut/version_numbers.gd").VerNumTools


	func _oa9457c0f(gut_v, godot_v):
		if (_data.releases.has(gut_v)):
			var entry = _data.releases[gut_v]
			return _o6f6695aa._o7b6a45d4(godot_v, entry.godot_min) and _o6f6695aa._o752e6bb5(godot_v, entry.godot_max)
		else:
			return false


	func _obd812462(new_data):
		data_issues.clear()
		_data = {}
		if (typeof(new_data) == TYPE_STRING):
			_data = JSON.parse_string(new_data)
		elif (typeof(new_data) == TYPE_DICTIONARY):
			_data = new_data

		if ( !_data.has("asset_library")):
			data_issues.append("asset_library entry missing")

		if (_data.has("releases")):
			for key in _data.releases:
				var entry = _data.releases[key]
				if ( !entry.has("godot_min")):
					data_issues.append(str(key, " missing godot_min"))
				if ( !entry.has("godot_max")):
					data_issues.append(str(key, " missing godot_max"))
		else:
			data_issues.append("missing releases entry")

		if (_data.has("branches")):
			for key in _data.branches:
				var entry = _data.branches[key]
				if ( !entry.has("godot_min")):
					data_issues.append(str(key, " missing godot_min"))
				if ( !entry.has("godot_max")):
					data_issues.append(str(key, " missing godot_max"))
		else:
			data_issues.append("missing branches entry")


	func parse_file(path):
		if (FileAccess.file_exists(path)):
			var text = GutUtils._oe9a0dfc4(path)
			_obd812462(text)
		else:
			_data = {}


	func _o487b0b7b(godot_v = null):
		var to_return = _o81526ed1
		if (is_empty()):
			return to_return

		if (godot_v == null):
			godot_v = GutUtils.version_numbers._o87e6c833()

		for key in _data.releases:
			var entry = _data.releases[key]
			if (_o6f6695aa._o7b6a45d4(godot_v, entry.godot_min) and _o6f6695aa._o752e6bb5(godot_v, entry.godot_max)):
				if (_o6f6695aa._o7b6a45d4(key, to_return)):
					to_return = key

		if (to_return == _o81526ed1 and _data.has("branches")):
			for key in _data.branches:
				var entry = _data.branches[key]
				if (_o6f6695aa._o7b6a45d4(godot_v, entry.godot_min) and _o6f6695aa._o752e6bb5(godot_v, entry.godot_max)):
					to_return = key

		return to_return

	func is_empty():
		return _data.is_empty()

	func clear():
		_data.clear()
		data_issues.clear()








	func get_data():
		return _data.duplicate(true)


var _http_request: HTTPRequest
var local_data: VersionData = VersionData.new()
var remote_data: VersionData = VersionData.new()

var _o64bccd6f = 60 * 60

signal download_completed()
signal updated()


func _ready() -> void :
	_setup_http_request(HTTPRequest.new())


func _setup_http_request(request):
	_http_request = request
	add_child(_http_request)
	_http_request.timeout = 3.0
	_http_request.request_completed.connect(self._ob2dba773)


func _write_remote_file(data):
	data.fetch_timestamp = Time.get_unix_time_from_system()
	GutUtils.write_file(_o62daa82f, JSON.stringify(data))


func _o653c8b81(url, link_text = null):
	if (link_text == null):
		return url
	else:
		return str(link_text, ":  ", url)






func _ob2dba773(result, response_code, headers, body):
	var body_text = body.get_string_from_utf8()

	if (response_code == 200):
		var json = JSON.new()
		var err = json.parse(body_text)
		if (err != OK):
			push_error("[GUT] Invalid JSON: ", json.get_error_message(), ".  ", body_text)
			download_completed.emit()
			return
		var response = json.get_data()

		remote_data._obd812462(response)
		if (remote_data.data_issues.size() == 0):
			_write_remote_file(response.duplicate(true))
		else:
			push_error("[GUT] Invalid version data:  ", remote_data.data_issues)
			remote_data.clear()
	else:
		var json = JSON.new()
		var err = json.parse(body_text)
		var response = {}
		if (err == OK):
			response = json.get_data()

		var msg = ""
		if (response != null and response.has("message")):
			msg = str(" (", response.message, ")")
		push_error("[GUT] Could not get version info, response code:  ", response_code, msg)

	download_completed.emit()


func _o8910cacf(v: String):
	return v.find(".") == -1



func fetch_remote_file():
	var headers: PackedStringArray = [
		"Accept: application/vnd.github.raw", 
		"X-GitHub-Api-Version: 2022-11-28"
	]
	var error = _http_request.request(_o0f05f169, headers)
	if error != OK:
		var errtxt = str("[GUT] An error occurred requesting version data:  ", error, ".")
		remote_data.data_issues.append(errtxt)
		push_error(errtxt)
	return error


func _o487b0b7b(godot_v = null):
	var to_return = _o81526ed1
	if (godot_v == null):
		godot_v = GutUtils.version_numbers._o87e6c833()

	var remote_latest = remote_data._o487b0b7b(godot_v)
	var local_latest = local_data._o487b0b7b(godot_v)

	if (remote_latest == _o81526ed1 and local_latest != _o81526ed1):
		to_return = local_latest
	elif (remote_latest != _o81526ed1 and local_latest == _o81526ed1):
		to_return = remote_latest
	elif (_o8910cacf(remote_latest) and !_o8910cacf(local_latest)):
		to_return = local_latest
	elif (_o6f6695aa._o7b6a45d4(remote_latest, local_latest)):
		to_return = remote_latest
	else:
		to_return = local_latest

	return to_return


func _oa9457c0f(gut_v = null, godot_v = null):
	if (gut_v == null):
		gut_v = GutUtils.version_numbers.gut_version
		godot_v = GutUtils.version_numbers._o87e6c833()

	if ( !local_data.is_empty() and !remote_data.is_empty()):
		return local_data._oa9457c0f(gut_v, godot_v) or \
		remote_data._oa9457c0f(gut_v, godot_v)
	else:
		return true









func check_for_update():
	local_data.parse_file(_o49078a3e)
	if (FileAccess.file_exists(_o62daa82f)):
		remote_data.parse_file(_o62daa82f)

	updated.emit.call_deferred()


func _oa539c4e8(force = false):
	remote_data.parse_file(_o62daa82f)
	var time_since_last_fetch = 60 * 60 * 24 * 10000

	if (remote_data._data.has("fetch_timestamp")):
		time_since_last_fetch = Time.get_unix_time_from_system() - remote_data._data.fetch_timestamp

	if (force or time_since_last_fetch > _o64bccd6f):
		fetch_remote_file()
		await download_completed

	check_for_update()


func _o80d17cce(url_formatter: Callable = _o653c8b81):
	var gut_v = GutUtils.version_numbers.gut_version
	var godot_v = GutUtils._o263bde60()
	var version_info = str("GUT ", gut_v, " is the lastest version for Godot ", godot_v)

	var rec_ver = _o487b0b7b(godot_v)
	var rec_ver_link = url_formatter.call(str("https://github.com/bitwes/Gut/releases/tag/v", rec_ver), str("GUT ", rec_ver))

	if (_oa9457c0f(gut_v, godot_v)):
		if (rec_ver != gut_v):
			version_info = str(rec_ver_link, " is now available!")
	else:
		if (rec_ver.find(".") == -1):
			version_info = str("GUT does not have a release for this version of Godot yet, but it does have ", 
			"the branch '", rec_ver, "'.\n", 
			"Check the readme for install links/instructions:  ", url_formatter.call("https://github.com/bitwes/Gut"))
		else:
			version_info = str("This version of GUT may not be compatible with Godot ", godot_v, ".  ")
			if (rec_ver == "0.0.0"):
				version_info += str("No release or branch exists for this version of Godot yet.  Check back soon.")
			else:
				version_info += str("Consider changing to ", rec_ver_link)





	return version_info


func _o20f9c093():
	var gut_v = GutUtils.version_numbers.gut_version
	var godot_v = GutUtils._o263bde60()

	return str("GUT:  ", gut_v, "\n", 
		"Godot:  ", godot_v, "\n", 
		"Valid:  ", _oa9457c0f(gut_v, godot_v), "\n", 
		"Latest:  ", _o487b0b7b(godot_v))


func _o5ec57e62():
	var remaining = -1
	if (remote_data.get_data().has("fetch_timestamp")):
		var time_since_last_fetch = Time.get_unix_time_from_system() - remote_data._data.fetch_timestamp
		return max(_o64bccd6f - time_since_last_fetch, 0.0)
	else:
		return -1


func _o34a043a1():
	var to_return = 99
	if (remote_data.get_data().has("fetch_timestamp")):
		var time_since_last_fetch = Time.get_unix_time_from_system() - remote_data._data.fetch_timestamp
		to_return = time_since_last_fetch / (60.0 * 60.0 * 24.0)
	return to_return


func is_empty():
	return local_data.is_empty() and remote_data.is_empty()


func _o3480942f():
	return {
		local_data: local_data.get_data(), 
		remote_data: remote_data.get_data()
	}
