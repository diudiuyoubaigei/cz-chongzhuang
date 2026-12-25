extends Node
## Compatibility shim for the APIs that Kaetram's patched "Omnia" Godot engine
## adds on top of stock Godot 4.6.1.
##
## The shipped client (`Kaetram.x86_64`) is a modified Godot 4.6.1 export
## template that adds, among others:
## [codeblock]
##   ProjectSettings.try_acquire_patches_lock() / release_patches_lock()
##   ProjectSettings.runtime_patch_refreshed           (signal)
##   ProjectSettings.mount_runtime_patch(path)
##   Node.set_process_unhandled_picking_input(bool)
##   Node._unhandled_picking_input(event)               (virtual)
##   CanvasItem.override_snap_2d_transforms             (property)
##   RichTextLabel.IMAGE_UNIT_PIXEL / IMAGE_UNIT_EM     (constants)
##   Input.ignore_joypad_on_unfocused_application       (property)
## [/codeblock]
## None of these exist in stock Godot 4.6.1, so every call site in this fork
## is routed through this singleton instead.  Each helper is a no-op when the
## running engine already provides the native behaviour, which keeps the fork
## forward compatible.

## Emitted instead of `ProjectSettings.runtime_patch_refreshed`.
signal runtime_patch_refreshed

## Mirrors `RichTextLabel.IMAGE_UNIT_*` of the patched engine.
const IMAGE_UNIT_PIXEL: int = 0
const IMAGE_UNIT_EM: int = 1
const IMAGE_UNIT_PERCENT: int = 2

var _patches_lock: Mutex = Mutex.new()
var _patches_lock_held: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


## True when `p_object` exposes a property called `p_name`.
func has_property(p_object: Object, p_name: String) -> bool:
	if p_object == null:
		return false
	for p_property in p_object.get_property_list():
		if p_property.get("name", "") == p_name:
			return true
	return false


## Replaces `ProjectSettings.try_acquire_patches_lock()`.
## Guards concurrent content-patch staging inside this process.
func try_acquire_patches_lock() -> bool:
	if _patches_lock_held:
		return true
	if _patches_lock.try_lock():
		_patches_lock_held = true
		return true
	return false


## Replaces `ProjectSettings.release_patches_lock()`.
func release_patches_lock() -> void:
	if not _patches_lock_held:
		return
	_patches_lock_held = false
	_patches_lock.unlock()


## Replaces `ProjectSettings.mount_runtime_patch(path)`.
## Stock Godot cannot mount a pack at runtime, so patches are staged and
## applied on the next launch instead.
func mount_runtime_patch(_path: String) -> bool:
	return false


## Replaces `Node.set_process_unhandled_picking_input(true)`.
func set_process_unhandled_picking_input(p_node: Node) -> void:
	if p_node == null:
		return
	if p_node.has_method("set_process_unhandled_picking_input"):
		p_node.call("set_process_unhandled_picking_input", true)
		return
	# Stock Godot only knows the combined `_unhandled_input` channel.
	p_node.set_process_unhandled_input(true)


## Replaces the `CanvasItem.override_snap_2d_transforms` property.
## Stock Godot 4.6 snaps 2D transforms per viewport only
## (`Viewport.snap_2d_transforms_to_pixel`, off by default), so the per-item
## override is already the effective behaviour.
func set_override_snap_2d_transforms(p_item: CanvasItem) -> void:
	if p_item == null:
		return
	if has_property(p_item, "override_snap_2d_transforms"):
		p_item.set("override_snap_2d_transforms", true)


## Replaces `Input.ignore_joypad_on_unfocused_application`.
func set_ignore_joypad_on_unfocused_application(p_enabled: bool) -> void:
	if has_property(Input, "ignore_joypad_on_unfocused_application"):
		Input.set("ignore_joypad_on_unfocused_application", p_enabled)


## Replaces `RichTextLabel.add_image()` with explicit size units.
## Stock Godot 4.6 takes booleans (`width_in_percent` / `height_in_percent`)
## instead of the patched engine's size-unit enum, so the `em` unit is
## resolved against the label's normal font size here.
func add_image(p_label: RichTextLabel, p_texture: Texture2D, p_width: float, p_height: float,
		p_modulate: Color, p_alignment: int, p_region: Rect2, p_key: Variant, p_pad: bool,
		p_tooltip: String, p_width_unit: int, p_height_unit: int) -> void:
	if p_label == null:
		return
	var font_size: float = 16.0
	if p_label.has_theme_font_size("normal_font_size"):
		font_size = float(p_label.get_theme_font_size("normal_font_size"))
	var width: int = int(_resolve_size(p_width, p_width_unit, font_size))
	var height: int = int(_resolve_size(p_height, p_height_unit, font_size))
	var width_percent: bool = p_width_unit == IMAGE_UNIT_PERCENT
	var height_percent: bool = p_height_unit == IMAGE_UNIT_PERCENT
	p_label.add_image(p_texture, width, height, p_modulate, p_alignment, p_region, p_key,
			p_pad, p_tooltip, width_percent, height_percent)


## Replaces `RenderingServer.shader_warm_up(rid)`.
##
## The patched engine adds a synchronous shader compilation warm-up call so
## the first frames of the game do not stutter.  Stock Godot 4.6.1 does not
## expose it, in which case the shaders are simply compiled lazily.
func shader_warm_up(p_shader: Resource) -> void:
	if p_shader == null:
		return

	if RenderingServer.has_method("shader_warm_up"):
		RenderingServer.call("shader_warm_up", p_shader.get_rid())


func _resolve_size(p_value: float, p_unit: int, p_font_size: float) -> float:
	match p_unit:
		IMAGE_UNIT_EM:
			return p_value * p_font_size
		IMAGE_UNIT_PERCENT:
			return p_value
		_:
			return p_value
