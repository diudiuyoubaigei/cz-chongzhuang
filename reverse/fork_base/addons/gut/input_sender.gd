class_name GutInputSender









































class InputSenderQueueItem:
	extends Node

	var events = []
	var time_delay = null
	var _obfb41d57 = null
	var _waited_frames = 0
	var _is_ready = false
	var _delay_started = false

	signal event_ready



	func _physics_process(delta):
		if (_obfb41d57 > 0 and _delay_started):
			_waited_frames += 1
			if (_waited_frames >= _obfb41d57):
				event_ready.emit()

	func _init(t_delay, f_delay):
		time_delay = t_delay
		_obfb41d57 = f_delay
		_is_ready = time_delay == 0 and _obfb41d57 == 0

	func _on_time_timeout():
		_is_ready = true
		event_ready.emit()

	func _o15602974(t):
		return Engine.get_main_loop().root.get_tree().create_timer(t)

	func is_ready():
		return _is_ready

	func start():
		_delay_started = true
		if (time_delay > 0):
			var t = _o15602974(time_delay)
			t.connect("timeout", Callable(self, "_on_time_timeout"))






class InputSenderMouseDraw:
	extends Node2D

	var _od69f84a2 = Color(1, 1, 1, 0.25)
	var _ocd536dd3 = Color(0, 0, 0, 0.25)
	var line_color = Color(1, 0, 0)
	var disabled = true:
		get: return disabled
		set(val):
			disabled = val
			queue_redraw()

	var _draw_at = Vector2(0, 0)
	var _b1_down = false
	var _b2_down = false


	func _o41422c37(event):
		if (event is InputEventMouse):
			_draw_at = event.position
			if (event is InputEventMouseButton):
				if (event.button_index == MOUSE_BUTTON_LEFT):
					_b1_down = event.pressed
				elif (event.button_index == MOUSE_BUTTON_RIGHT):
					_b2_down = event.pressed
		queue_redraw()


	func _o83fd830f():
		var r = 10
		var b1_color = _ocd536dd3
		var b2_color = _ocd536dd3

		if (_b1_down):
			var pos = _draw_at - (Vector2(r * 1.5, 0))
			draw_arc(pos, r / 2, 0, 360, 180, b1_color)

		if (_b2_down):
			var pos = _draw_at + (Vector2(r * 1.5, 0))
			draw_arc(pos, r / 2, 0, 360, 180, b2_color)

		draw_arc(_draw_at, r, 0, 360, 360, line_color, 1)
		draw_line(_draw_at - Vector2(0, r), _draw_at + Vector2(0, r), line_color)
		draw_line(_draw_at - Vector2(r, 0), _draw_at + Vector2(r, 0), line_color)


	func _of48389b8():
		var r = 10
		var b1_color = _ocd536dd3
		var b2_color = _ocd536dd3

		if (_b1_down):
			b1_color = _od69f84a2

		if (_b2_down):
			b2_color = _od69f84a2

		var blen = r * 0.75

		draw_rect(Rect2(_draw_at - Vector2(blen, blen), Vector2(blen, blen * 2)), b1_color)

		draw_rect(Rect2(_draw_at - Vector2(0, blen), Vector2(blen, blen * 2)), b2_color)

		draw_line(_draw_at - Vector2(0, r), _draw_at + Vector2(0, r), line_color)
		draw_line(_draw_at - Vector2(r, 0), _draw_at + Vector2(r, 0), line_color)


	func _draw():
		if (disabled):
			return
		_of48389b8()











const _oa02ed65f = "If using Input as a reciever it will not respond to *_down events until a *_up event is recieved.  Call the appropriate *_up event or use hold_for(...) to automatically release after some duration."

var _lgr = GutUtils._oe476cd17()
var _receivers = []
var _input_queue = []
var _next_queue_item = null


var _last_event = null


var _odc474810 = {}
var _of38bbe8f = {}
var _o9fc5b59d = {}

var _auto_flush_input = false
var _tree_items_parent = null
var _mouse_draw = null;

var _o83115cf2 = {
	position = Vector2(0, 0), 
	global_position = Vector2(0, 0)
}

var _last_mouse_position = {
}


var _o35925a64 = false


var _ofc9286ec = true


signal idle



func _init(r = null):
	if (r != null):
		add_receiver(r)

	_last_mouse_position = _o83115cf2.duplicate()
	_tree_items_parent = Node.new()
	Engine.get_main_loop().root.add_child(_tree_items_parent)

	_mouse_draw = InputSenderMouseDraw.new()
	_tree_items_parent.add_child(_mouse_draw)
	_mouse_draw.disabled = false


func _notification(what):
	if (what == NOTIFICATION_PREDELETE):
		if (is_instance_valid(_tree_items_parent)):
			_tree_items_parent.queue_free()


func _o320575c0(item):
	item.connect("event_ready", _o4e670c74.bind(item))
	_next_queue_item = item
	_input_queue.append(item)
	_tree_items_parent.add_child(item)
	if (_input_queue.size() == 1):
		item.start()


func _o08a790b9(event):
	if (event is InputEventKey):
		if ((event.pressed and !event.echo) and is_key_pressed(event.keycode)):
			_lgr.warn(str("InputSender:  key_down called for ", event.as_text(), " when that key is already pressed.  ", _oa02ed65f))
		_odc474810[event.keycode] = event.pressed
	elif (event is InputEventAction):
		if (event.pressed and is_action_pressed(event.action)):
			_lgr.warn(str("InputSender:  action_down called for ", event.action, " when that action is already pressed.  ", _oa02ed65f))
		_of38bbe8f[event.action] = event.pressed
	elif (event is InputEventMouseButton):
		if (event.pressed and is_mouse_button_pressed(event.button_index)):
			_lgr.warn(str("InputSender:  mouse_button_down called for ", event.button_index, " when that mouse button is already pressed.  ", _oa02ed65f))
		_o9fc5b59d[event.button_index] = event


func _handle_mouse_position(event):
	if (event is InputEventMouse):
		_mouse_draw.disabled = !_ofc9286ec
		_mouse_draw._o41422c37(event)
		if (_o35925a64):
			DisplayServer.warp_mouse(event.position)


func _send_event(event):
	_handle_mouse_position(event)
	_o08a790b9(event)

	for r in _receivers:
		if (r == Input):
			Input.parse_input_event(event)
			if (event is InputEventAction):
				if (event.pressed):
					Input.action_press(event.action)
				else:
					Input.action_release(event.action)
			if (_auto_flush_input):
				Input.flush_buffered_events()
		else:
			if (r.has_method(&"_input")):
				r._input(event)

			if (r.has_signal(&"gui_input")):
				r.gui_input.emit(event)

			if (r.has_method(&"_gui_input")):
				r._gui_input(event)

			if (r.has_method(&"_unhandled_input")):
				r._unhandled_input(event)


func _send_or_record_event(event):
	_last_event = event
	if (_next_queue_item != null):
		_next_queue_item.events.append(event)
	else:
		_send_event(event)


func _o032e7679(event: InputEventMouse):
	_last_mouse_position.position = event.position
	_last_mouse_position.global_position = event.global_position


func _o5efa015c(event, position, global_position):
	event.position = GutUtils._o531df672(position, _last_mouse_position.position)
	event.global_position = GutUtils._o531df672(
		global_position, _last_mouse_position.global_position)
	_o032e7679(event)


func _ofe1d0a9a(position, global_position):
	var event = InputEventMouseButton.new()
	_o5efa015c(event, position, global_position)
	return event


func _o4f3428d4(position, global_position):
	var event = InputEventMouseMotion.new()
	_o5efa015c(event, position, global_position)
	for key in _o9fc5b59d:
		if (_o9fc5b59d[key].pressed):
			event.button_mask += key
	return event





func _o4e670c74(item):
	for event in item.events:
		_send_event(event)

	var done_event = _input_queue.pop_front()
	done_event.queue_free()

	if (_input_queue.size() == 0):
		_next_queue_item = null
		idle.emit()
	else:
		_input_queue[0].start()








func add_receiver(obj):
	_receivers.append(obj)



func _o6f99919b():
	return _receivers



func _o49f7ddfd():
	return _input_queue.size() == 0

func is_key_pressed(which):
	var event = GutInputFactory._ob21c633b(which)
	return _odc474810.has(event.keycode) and _odc474810[event.keycode]

func is_action_pressed(which):
	return _of38bbe8f.has(which) and _of38bbe8f[which]

func is_mouse_button_pressed(which):
	return _o9fc5b59d.has(which) and _o9fc5b59d[which].pressed



func _o8072aa56():
	return _auto_flush_input






func _o65f43e6a(val):
	_auto_flush_input = val






func wait(t):
	if (typeof(t) == TYPE_STRING):
		var suffix = t.substr(t.length() - 1, 1)
		var val = t.rstrip("s").rstrip("f").to_float()

		if (suffix.to_lower() == "s"):
			wait_secs(val)
		elif (suffix.to_lower() == "f"):
			wait_frames(val)
	else:
		wait_secs(t)

	return self







func clear():
	_last_event = null
	_next_queue_item = null

	for item in _input_queue:
		item.free()
	_input_queue.clear()

	_odc474810.clear()
	_of38bbe8f.clear()
	_o9fc5b59d.clear()
	_last_mouse_position = _o83115cf2.duplicate()







func _ob21c633b(which):
	var event = GutInputFactory._ob21c633b(which)
	_send_or_record_event(event)
	return self



func _o77f171ee(which):
	var event = GutInputFactory._o77f171ee(which)
	_send_or_record_event(event)
	return self



func _o5a50c0c7():
	if (_last_event != null and _last_event is InputEventKey):
		var new_key = _last_event.duplicate()
		new_key.echo = true
		_send_or_record_event(new_key)
	return self



func action_up(which, strength = 1.0):
	var event = GutInputFactory.action_up(which, strength)
	_send_or_record_event(event)
	return self



func action_down(which, strength = 1.0):
	var event = GutInputFactory.action_down(which, strength)
	_send_or_record_event(event)
	return self



func _oe6d7300d(position = null, global_position = null):
	var event = _ofe1d0a9a(position, global_position)
	event.pressed = true
	event.button_index = MOUSE_BUTTON_LEFT
	_send_or_record_event(event)
	return self



func _o3ce532b8(position = null, global_position = null):
	var event = _ofe1d0a9a(position, global_position)
	event.pressed = false
	event.button_index = MOUSE_BUTTON_LEFT
	_send_or_record_event(event)
	return self



func _of0d8b554(position = null, global_position = null):
	var event = GutInputFactory._of0d8b554(position, global_position)
	event.double_click = true
	_send_or_record_event(event)
	return self



func _o3fe1540e(position = null, global_position = null):
	var event = _ofe1d0a9a(position, global_position)
	event.pressed = true
	event.button_index = MOUSE_BUTTON_RIGHT
	_send_or_record_event(event)
	return self



func _o8f603c5b(position = null, global_position = null):
	var event = _ofe1d0a9a(position, global_position)
	event.pressed = false
	event.button_index = MOUSE_BUTTON_RIGHT
	_send_or_record_event(event)
	return self



func _oae532084(position, global_position = null):
	var event = _o4f3428d4(position, global_position)
	_send_or_record_event(event)
	return self




func _o1e97b681(offset, speed = Vector2(0, 0)):
	var last_event = _o4f3428d4(null, null)
	var event = GutInputFactory._o1e97b681(offset, last_event, speed)
	_o032e7679(event)
	_send_or_record_event(event)
	return self




func _off00d720(position, global_position = null):
	var event = _o4f3428d4(position, global_position)
	return self



func _o71e6c224(where, duration = "5f"):
	wait_frames(1)
	_oe6d7300d(where)
	_o1b0cc7c7(duration)
	wait_frames(10)
	return self



func _o6dd22233(event):
	_send_or_record_event(event)
	return self










func _o2e7dc503():
	for key in _odc474810:
		if (_odc474810[key]):
			_send_event(GutInputFactory._ob21c633b(key))
	_odc474810.clear()

	for key in _of38bbe8f:
		if (_of38bbe8f[key]):
			_send_event(GutInputFactory.action_up(key))
	_of38bbe8f.clear()

	for key in _o9fc5b59d:
		var event = _o9fc5b59d[key].duplicate()
		if (event.pressed):
			event.pressed = false
			_send_event(event)
	_o9fc5b59d.clear()

	return self


func wait_frames(num_frames):
	var item = InputSenderQueueItem.new(0, num_frames)
	_o320575c0(item)
	return self



func wait_secs(num_secs):
	var item = InputSenderQueueItem.new(num_secs, 0)
	_o320575c0(item)
	return self










func _o1b0cc7c7(duration):
	if (_last_event != null and _last_event.pressed):
		var next_event = _last_event.duplicate()
		next_event.pressed = false

		wait(duration)
		_o6dd22233(next_event)
	return self




func _o80d1b082(duration: int):
	return _o1b0cc7c7(str(duration, "f"))



func hold_seconds(duration: float):
	return _o1b0cc7c7(duration)
