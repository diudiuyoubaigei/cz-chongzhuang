class_name PromptStrip

extends Control






















@onready var entries: HFlowContainer = $"Entries"






var signature: String = _o4fb9c994


var shown: bool = false


var fade_tween: Tween


var chords: HotbarChords = null






const _oa8dc7855: float = 0.1


const _o4fb9c994: String = ""


const _of4db8a4f: Dictionary = {
	"heal": "HEAL", 
	"loot_all": "LOOT_ALL", 
	"mount": "MOUNT", 
	"quick_divinity": "QUICK_DIVINITY", 
	"zoom_in": "ZOOM_IN", 
	"zoom_out": "ZOOM_OUT", 
	"cycle_target": "NEXT_TARGET", 
	"cycle_target_previous": "PREVIOUS_TARGET", 
	"build_undo": "BUILD_TOOL_UNDO", 
	"build_redo": "BUILD_TOOL_REDO", 
	"build_grid": "BUILD_TOOL_GRID", 
	"build_eyedropper": "BUILD_TOOL_EYEDROPPER"
}






func _ready() -> void :
	modulate.a = 0.0

	hide()


func refresh() -> void :

	if not is_node_ready():
		return

	signature = _o04002637()

	rebuild()







func _o04002637() -> String:
	var focus_owner: Control = get_focus_owner()
	var panel: Control = _o8d47ffb8()

	return "|".join([
		str(InputDeviceManager._ode4fd6e0()), 
		UIManager.focus_session_key, 
		str(focus_owner.get_instance_id()) if is_instance_valid(focus_owner) else "", 
		focus_owner.get_class() if is_instance_valid(focus_owner) else "", 
		str(ItemCarry.is_active()), 
		Cursor.armed_ability, 
		str(_o7d82b935()), 
		str(_oe5576ed6("interface_ring")), 
		str(_oe5576ed6("on_screen_keyboard")), 
		str(_o44095567(focus_owner)), 
		str(_o66b9bc98(panel)), 
		str(Input.is_action_pressed("target_mode")), 
		str(Modules.GameSettings.interface_ring_toggle), 
		str(Modules._o5e6ea8bc), 
		_o1b27938b()
	])






func _o0aaa32f8() -> Array[Dictionary]:
	if not InputDeviceManager._ode4fd6e0():
		return []

	if _oe5576ed6("on_screen_keyboard"):
		return _ob8aee1a3()

	if _oe5576ed6("interface_ring"):
		return _o48aa0c5c()

	if UIManager._o7e35155a():
		return _o45aaeeb2()


	if _o50b23f65(get_focus_owner()):
		return _o054951fb()

	return _ob5709522()



func _o054951fb() -> Array[Dictionary]:
	var prompts: Array[Dictionary] = []


	if get_focus_owner() is BaseButton:
		prompts.append(_o5b4d2337("ui_accept", "SELECT"))

	prompts.append(_o5b4d2337("ui_context", "ACTIONS"))
	prompts.append(_o5b4d2337("ui_cancel", "CLOSE"))

	return prompts


func _o45aaeeb2() -> Array[Dictionary]:
	var panel: Control = _o8d47ffb8()
	var focus_owner: Control = get_focus_owner()
	var prompts: Array[Dictionary] = []



	if _o66b9bc98(panel):
		prompts.append(_o5b4d2337("ui_accept", "CONFIRM"))
		prompts.append(_o5b4d2337("ui_cancel", "CLOSE"))

		return prompts


	if ItemCarry.is_active():
		prompts.append(_oc068c9c4(["ui_accept", "ui_pick_up"], "PLACE"))
		prompts.append(_o5b4d2337("ui_cancel", "CANCEL"))

		if _o8d9d15c7(panel):
			prompts.append(_oc068c9c4(["ui_tab_prev", "ui_tab_next"], "SECTIONS"))

		return prompts


	if _o44095567(focus_owner):
		prompts.append(_o5b4d2337("ui_accept", "TYPE"))
		prompts.append(_o5b4d2337("ui_cancel", "BACK"))

		return prompts

	if _of26f2a63(focus_owner):
		prompts.append(_o5b4d2337("ui_accept", "SELECT"))
		prompts.append(_o5b4d2337("ui_context", "ACTIONS"))
		prompts.append(_o5b4d2337("ui_pick_up", "PICK_UP"))


		if _oa355fb0e(focus_owner):
			prompts.append(_o5b4d2337("ui_tooltip", "DETAILS"))

		if _o83cad499(panel, focus_owner):
			prompts.append(_o18729851("SCROLL"))

		prompts.append(_o5b4d2337("ui_cancel", "BACK"))

		return prompts

	prompts.append(_o5b4d2337("ui_accept", "SELECT"))
	prompts.append(_o5b4d2337("ui_cancel", "BACK"))

	if _o8d9d15c7(panel):
		prompts.append(_oc068c9c4(["ui_tab_prev", "ui_tab_next"], "SECTIONS"))

	if _o83cad499(panel, focus_owner):
		prompts.append(_oc068c9c4(["ui_page_up", "ui_page_down"], "PAGE"))
		prompts.append(_o18729851("SCROLL"))

	return prompts


func _ob5709522() -> Array[Dictionary]:
	var prompts: Array[Dictionary] = []
	var layer: int = _o7d82b935()


	if layer == HotbarChords.Layer.HOTBAR:
		prompts.append(_o5b4d2337("hotbar_page_1", "HOTBAR"))

		return prompts

	if layer == HotbarChords.Layer.UTILITY:
		return _obf53f22a()


	if not Cursor.armed_ability.is_empty():
		prompts.append(_o5b4d2337("ui_accept", "CAST"))
		prompts.append(_o5b4d2337("ui_cancel", "CANCEL"))

		return prompts


	if Modules._o5e6ea8bc and Input.is_action_pressed("target_mode"):
		prompts.append(_o18729851("BUILD_PAN"))

		return prompts



	match _o1b27938b():
		"placing":
			prompts.append(_o5b4d2337("ui_accept", "PLACE"))
			prompts.append(_o5b4d2337("ui_cancel", "CANCEL"))
			prompts.append(_o5b4d2337("flip", "FLIP"))
			prompts.append(_o5b4d2337("pivot", "PIVOT"))
			prompts.append(_o5b4d2337("layer_cycle", "LAYER"))

			return prompts
		"removing":
			prompts.append(_o5b4d2337("ui_cancel", "CANCEL"))
			prompts.append(_o5b4d2337("layer_cycle", "LAYER"))

			return prompts


	if Input.is_action_pressed("target_mode"):
		prompts.append(_o5b4d2337("attack_hold", "FIRE"))
		prompts.append(_o5b4d2337("cycle_target", "NEXT_TARGET"))

	return prompts


func _obf53f22a() -> Array[Dictionary]:
	var prompts: Array[Dictionary] = []

	for index in HotbarChords._o3579f04e.size():
		var action: String = HotbarChords._o5f08be8a()[index]


		if action.is_empty() or not action in _of4db8a4f:
			continue

		prompts.append(_o42e99779(HotbarChords._o3579f04e[index], _of4db8a4f[action]))

	return prompts


func _o48aa0c5c() -> Array[Dictionary]:
	var verb: String = "OPEN" if Modules.GameSettings.interface_ring_toggle else "RELEASE_TO_OPEN"
	var prompts: Array[Dictionary] = []

	prompts.append(_o5b4d2337("interface_ring", verb))
	prompts.append(_o5b4d2337("ui_cancel", "CANCEL"))

	return prompts


func _ob8aee1a3() -> Array[Dictionary]:
	var prompts: Array[Dictionary] = []

	prompts.append(_o5b4d2337("ui_accept", "SELECT"))
	prompts.append(_o5b4d2337("ui_context", "BACKSPACE"))
	prompts.append(_o5b4d2337("ui_pick_up", "SPACE"))
	prompts.append(_o5b4d2337("interface_ring", "DONE"))
	prompts.append(_o5b4d2337("ui_cancel", "CANCEL"))

	return prompts







func _o5b4d2337(action: String, verb: String) -> Dictionary:
	return {
		"label": InputDeviceManager._oc11e5cab(action), 
		"glyph": InputDeviceManager._oc3146ab3(action), 
		"verb": tr(verb)
	}



func _oc068c9c4(actions: Array[String], verb: String) -> Dictionary:
	var labels: PackedStringArray = []

	for action in actions:
		labels.append(InputDeviceManager._oc11e5cab(action))

	return {
		"label": "/".join(labels), 
		"glyph": null, 
		"verb": tr(verb)
	}


func _o18729851(verb: String) -> Dictionary:
	return {
		"label": InputDeviceManager._o92c0c4db(true), 
		"glyph": null, 
		"verb": tr(verb)
	}



func _o42e99779(button_index: int, verb: String) -> Dictionary:
	var event: InputEventJoypadButton = InputEventJoypadButton.new()
	event.button_index = button_index as JoyButton

	return {
		"label": InputDeviceManager._of47ba2ae(button_index), 
		"glyph": InputDeviceManager._o1237dedb(event), 
		"verb": tr(verb)
	}




func rebuild() -> void :
	var prompts: Array[Dictionary] = _o0aaa32f8()
	var count: int = mini(prompts.size(), entries.get_child_count())

	for index in entries.get_child_count():
		var entry: HBoxContainer = entries.get_child(index) as HBoxContainer

		if index >= count:
			entry.hide()

			continue

		_oc55bdb30(entry, prompts[index])
		entry.show()

	set_shown(count > 0)


func _oc55bdb30(entry: HBoxContainer, prompt: Dictionary) -> void :
	var glyph: TextureRect = entry.get_node(^"Glyph") as TextureRect
	var key: Label = entry.get_node(^"Key") as Label
	var verb: Label = entry.get_node(^"Verb") as Label
	var texture: Texture2D = prompt.glyph

	glyph.texture = texture
	glyph.visible = texture != null
	key.text = prompt.label
	key.visible = texture == null
	verb.text = prompt.verb


func set_shown(value: bool) -> void :
	if shown == value:
		return

	shown = value

	if fade_tween:
		fade_tween.kill()

	if shown:
		show()

	fade_tween = create_tween()
	fade_tween.tween_property(self, "modulate:a", 1.0 if shown else 0.0, _oa8dc7855)


	if not shown:
		fade_tween.tween_callback(hide)




func get_focus_owner() -> Control:
	return get_viewport().gui_get_focus_owner()


func _o8d47ffb8() -> Control:
	if not UIManager._o7e35155a():
		return null

	return UIManager._ocbc7a7da(UIManager.focus_session_key)


func _oe5576ed6(key: String) -> bool:
	var screen: Control = UIManager._ocbc7a7da(key)

	return is_instance_valid(screen) and screen.visible


func _o44095567(control: Control) -> bool:
	return is_instance_valid(control) and (control is LineEdit or control is TextEdit)




func _of26f2a63(control: Control) -> bool:
	return is_instance_valid(control) and control.has_method("is_slot_element")




func _o50b23f65(control: Control) -> bool:
	return is_instance_valid(control) and control.has_method("names_person") and control.names_person()


func _oa355fb0e(slot: Control) -> bool:
	var tooltip: Variant = slot.get("slot_container")

	if not tooltip is Node:
		return false

	var secondary: Variant = tooltip.get("secondary_text")

	return secondary is String and not secondary.is_empty()


func _o8d9d15c7(panel: Control) -> bool:
	if not is_instance_valid(panel) or not panel.has_method("get_tab_buttons"):
		return false

	var rail: Variant = panel.get("tab_rail")

	if not is_instance_valid(rail):
		return false

	return panel.get_tab_buttons().size() >= 2


func _o83cad499(panel: Control, focus_owner: Control) -> bool:
	if not is_instance_valid(panel) or not panel.get("pad_pages_scroll"):
		return false

	return UIManager._oe21e8b6b(focus_owner, panel) != null


func _o66b9bc98(panel: Control) -> bool:
	if not is_instance_valid(panel):
		return false

	var overlays: Variant = panel.get("back_overlays")

	if not overlays is Array:
		return false

	for overlay in overlays:
		if is_instance_valid(overlay) and overlay.is_visible_in_tree():
			return true

	return false



func _o1b27938b() -> String:
	if not Modules._o5e6ea8bc or not _oe5576ed6("housing_hud"):
		return ""

	var state: Variant = UIManager._ocbc7a7da("housing_hud").get("mode_state")

	return state if state is String and state in ["placing", "removing"] else ""


func _o7d82b935() -> int:
	var resolver: HotbarChords = _oe9127b8a()

	if resolver == null:
		return HotbarChords.Layer.NONE

	return resolver._o76784a49





func _oe9127b8a() -> HotbarChords:
	if chords != null:
		return chords

	var node: Node = get_parent()

	while is_instance_valid(node):
		var candidate: Variant = node.get("hotbar_chords")

		if candidate is HotbarChords:
			chords = candidate

			return chords

		node = node.get_parent()

	return null




func _process(_delta: float) -> void :
	var current: String = _o04002637()

	if current == signature:
		return

	signature = current

	rebuild()
