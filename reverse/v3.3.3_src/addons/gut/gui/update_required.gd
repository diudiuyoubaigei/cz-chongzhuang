@tool
extends AcceptDialog

var should_continue = false
var _check_for_update_ctrl = null

signal closed

func _ready():
	add_cancel_button("Cancel Loading GUT")


func _on_confirmed() -> void :
	should_continue = true
	closed.emit.call_deferred()


func _on_canceled() -> void :
	should_continue = false
	closed.emit.call_deferred()


func _on_close_requested() -> void :
	should_continue = false
	closed.emit.call_deferred()


func _o6b4f00dd(_0):
	_check_for_update_ctrl = _0
	add_child(_0)
