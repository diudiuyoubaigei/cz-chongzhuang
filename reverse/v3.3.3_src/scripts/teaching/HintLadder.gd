class_name HintLadder

extends Node










var keys: Array[String] = []


var _o1cc93d28: Rung = Rung.NONE


var _oe24da7b2: float = 0.0


var _o7d81f924: Callable = Callable()


static var used_keys: Dictionary = {}






enum Rung{NONE, CAP, DEMO, PULSE}


const _od28f6c78: float = 4.0


const _obdff0255: float = 12.0









signal rung_changed(rung: Rung, key: String)








func start(stage_keys: Array) -> void :
	keys.clear()

	for key in stage_keys:
		if not used_keys.has(str(key)):
			keys.append(str(key))

	_oe24da7b2 = 0.0

	set_rung(Rung.NONE)
	set_process( not keys.is_empty())
	set_process_input( not keys.is_empty())


func stop() -> void :
	start([])


func _o85a26e9e() -> String:
	return keys[0] if not keys.is_empty() else ""




func mark_used(key: String) -> void :
	used_keys[key] = true

	if not keys.has(key):
		return

	keys.erase(key)
	_oe24da7b2 = 0.0

	set_rung(Rung.NONE)

	if keys.is_empty():
		set_process(false)
		set_process_input(false)


func _oea89cd55() -> void :
	if keys.is_empty():
		return

	set_rung(Rung.DEMO if _o1cc93d28 < Rung.DEMO else Rung.PULSE)




func advance(delta: float) -> void :
	if keys.is_empty() or (_o7d81f924.is_valid() and not _o7d81f924.call()):
		return

	_oe24da7b2 += delta

	if _oe24da7b2 >= _obdff0255 and _o1cc93d28 < Rung.PULSE:
		set_rung(Rung.PULSE)
	elif _oe24da7b2 >= _od28f6c78 and _o1cc93d28 < Rung.CAP:
		set_rung(Rung.CAP)




func set_rung(new_rung: Rung) -> void :
	if new_rung == _o1cc93d28:
		return

	_o1cc93d28 = new_rung

	rung_changed.emit(_o1cc93d28, _o85a26e9e() if _o1cc93d28 != Rung.NONE else "")


func _input(event: InputEvent) -> void :
	for key in keys.duplicate():
		if InputGlyphs._o0d9ba4f9(key, event):
			mark_used(key)


func _process(delta: float) -> void :
	advance(delta)
