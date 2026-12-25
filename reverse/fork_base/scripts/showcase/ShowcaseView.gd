class_name ShowcaseView

extends Control


























@onready var world_layer: CanvasLayer = $"World Layer"


@onready var world: Node2D = $"World Layer/World"


@onready var camera: ShowcaseCamera = $"World Layer/World/Camera"


@onready var _oee01abd8: CanvasModulate = $"World Layer/World/Daylight"






var picture: TextureRect = null


var map: Map = null


var entities: EntityController = null



var definition: Dictionary = {}


var pack: Dictionary = {}


var stage: Stage = Stage.TILESET


var _o52bc0aff: int = 0


var link: ShowcaseLink = ShowcaseLink.new()


var playback: ShowcasePlayback = ShowcasePlayback.new()


var crowd: ShowcaseCrowd = null


var stream_alpha: float = 0.0


var last_input: int = 0


var _o2f555721: int = 0


var _o715a392d: int = -1


var sky_tween: Tween = null


var picture_tween: Tween = null


var covering: bool = false


var source: Dictionary = {}



var chunks_received: int = 0
var snapshots_received: int = 0
var decode_errors: int = 0


var _o1594890c: int = 0






const _ob4db2ec1: String = "res://scenes/showcase/showcase_entities.tscn"


const _oaa6ee312: float = 1.0


const _o41afe4eb: float = 0.6



const _o256c79c0: int = 5000



const _of4b9c115: int = 600000



const _of4d5615f: int = 4000


const _o2c451850: float = 3.0


const _oabfe8371: float = 0.13


enum Stage{TILESET, CACHE, ENTITIES, FILL, LIVE, NONE}







func _ready() -> void :

	if not ShowcasePack._o9cc6b257(ShowcasePack.stored) and not ShowcasePack._o77deb10e():
		Log.warning("No login showcase stored or shipped; keeping the login picture.", "Showcase")
		stage = Stage.NONE
		set_process(false)
		return

	picture = get_parent() as TextureRect
	_oee01abd8.color = get_light(Modules.DiurnalCycles.Day)
	last_input = Time.get_ticks_msec()

	get_viewport().size_changed.connect(_o2205c8d3)

	link.packet_received.connect(_ofcbbea09)
	link.lost.connect(playback.reset_stream)

	_o2205c8d3()

	MapParser._o6e46b133()


	if ResourceLoader.load_threaded_request(_ob4db2ec1) != OK:
		Log.warning("Could not begin loading the showcase entities in the background.", "Showcase")



func _o2205c8d3() -> void :
	camera._o3793af81(get_viewport().get_visible_rect().size)


func update_layer() -> void :
	world_layer.transform = camera._o25ad642b(get_viewport().get_visible_rect().size)


func _o318b5b83() -> void :
	map = Map.new()
	map.name = "Map"
	map.read_only = true
	map.y_sort_enabled = true
	map._oad748301 = ShowcasePack._oc8800961(ShowcasePack._oa8559d32(definition))
	map._oe772ecb8 = camera

	world.add_child(map)
	world.move_child(map, 0)

	camera.region_changed.connect(map._oc9fb0d76)





func _ofcc114dd() -> bool:

	MapParser.ensure_tile_set()

	var chosen: Dictionary = ShowcasePack.choose(ShowcasePack.stored, MapParser._o48ac90f8)


	if chosen.is_empty():
		return false

	definition = chosen.definition
	pack = chosen.pack

	return true





func _o2cbc07f9() -> bool:
	ShowcasePack.fill(map, pack, MapParser._o48ac90f8)


	if map._o0abb2599.is_empty():
		Log.warning("No showcase regions to draw; keeping the login picture.", "Showcase")
		return false

	camera.start(ShowcasePack._oa8559d32(definition), definition.waypoints, randi())
	_o52bc0aff = Time.get_ticks_msec()

	return true



func _oaa3c8fd8() -> void :
	var loaded: bool = ResourceLoader.load_threaded_get_status(_ob4db2ec1) == ResourceLoader.THREAD_LOAD_LOADED


	var scene: PackedScene = (ResourceLoader.load_threaded_get(_ob4db2ec1) if loaded else load(_ob4db2ec1)) as PackedScene

	entities = scene.instantiate() as EntityController
	entities.map = map

	world.add_child(entities)
	world.move_child(entities, map.get_index() + 1)

	crowd = ShowcaseCrowd.new(entities)

	var started_at: int = Time.get_ticks_usec()

	crowd._ob4f52c02()
	Log.debug("Built the first showcase player in %.1f ms." % ((Time.get_ticks_usec() - started_at) / 1000.0), "Showcase")

	crowd._of9e25785(ShowcasePack._o252d0905(pack))
	crowd._odb5d4f12(true)

	_o2f555721 = Time.get_ticks_msec() + _of4d5615f

	link.open(Time.get_ticks_msec())


func fade_in() -> void :

	if picture == null:
		return

	_ob8c13c21(0.0, _oaa6ee312)






func _ob8c13c21(alpha: float, seconds: float) -> Tween:

	if picture_tween != null and picture_tween.is_valid():
		picture_tween.kill()

	picture_tween = create_tween()
	picture_tween.tween_property(picture, "self_modulate:a", alpha, seconds)

	return picture_tween



func _ofcbbea09(opcode: int, packet: IncomingPacket) -> void :
	var now: int = Time.get_ticks_msec()

	match opcode:
		Opcodes.Showcase.Snapshot:
			var snapshot: Dictionary = ShowcaseParser._o83784717(packet)


			if snapshot.is_empty():
				decode_errors += 1
				return

			snapshots_received += 1
			playback._o64c5e30a(snapshot, now)
		Opcodes.Showcase.Chunk:
			var chunk: Dictionary = ShowcaseParser._o83784717(packet)


			if chunk.is_empty():
				decode_errors += 1
				return

			chunks_received += 1
			_o1594890c = now
			playback._o413cde4b(chunk, now)
		Opcodes.Showcase.Source:
			var body: Dictionary = ShowcaseParser._o7e5e6f0f(packet)


			if body.is_empty():
				decode_errors += 1
				return

			source = body
			playback._o082f991b(body)


			if _ofcae59dd(body):
				link._oec827ae9()
		_:

			Log.warning("Dropped showcase opcode %d." % opcode, "Showcase")


static func _ofcae59dd(body: Dictionary) -> bool:
	return body.state == Enums.ShowcaseSourceState.Ended and body.reason in [Enums.ShowcaseEndReason.Full, Enums.ShowcaseEndReason.Outdated]



func _o0224003d(now: int) -> void :
	var watching: bool = now - last_input < _of4b9c115


	if watching == link.watching:
		return

	link._od27aa3ee(watching, now)


	if not watching:
		playback.reset_stream()




func _o7864fc1f(live: bool) -> void :
	var target: Variant = _o21ed2ac7()


	if not live or target == null:
		camera.release()
		return


	if camera.following or camera._of1813671(target):
		camera.follow(target)
		return


	if picture == null or stage != Stage.LIVE:
		camera._o675f8abe(target)
		return

	_o2b9741b6()





func _of9c0e02f(now: int) -> bool:

	if (playback._o15a18d35(now) and _o21ed2ac7() != null) or playback.ended:
		return false

	return link.state != ShowcaseLink.State.HALTED and now < _o2f555721


func _o21ed2ac7() -> Variant:
	var leg: Variant = playback.get_camera()


	if leg == null:
		return null

	return (leg as Vector2) * MapParser.tile_size + Vector2(MapParser._o529613d4)



func _o2b9741b6() -> void :

	if covering:
		return

	covering = true
	_ob8c13c21(1.0, _o41afe4eb).tween_callback(_oc5024639)



func _oc5024639() -> void :
	var target: Variant = _o21ed2ac7()

	covering = false


	if target != null and playback._o15a18d35(Time.get_ticks_msec()):
		camera._o675f8abe(target)

	_ob8c13c21(0.0, _oaa6ee312)



func _oc82302fd(live: bool) -> void :
	var revision: int = playback._o9ea6c205 if live and playback.sky >= 0.0 and Modules.GameSettings.day_night else -1


	if revision == _o715a392d:
		return

	_o715a392d = revision

	var cycle: Modules.DiurnalCycles = Utils._o7a69e673(playback.sky) if revision >= 0 else Modules.DiurnalCycles.Day


	if sky_tween != null and sky_tween.is_valid():
		sky_tween.kill()

	sky_tween = create_tween()
	sky_tween.tween_property(_oee01abd8, "color", get_light(cycle), _o2c451850)


func get_light(cycle: Modules.DiurnalCycles) -> Color:
	return Modules._o1fcdefa2[cycle].darkened(_oabfe8371)



func _of53a2a0b(live: bool, delta: float) -> void :
	stream_alpha = move_toward(stream_alpha, 1.0 if live else 0.0, delta / _oaa6ee312)



func update_live(delta: float) -> void :
	var now: int = Time.get_ticks_msec()

	_o0224003d(now)
	link.update(now)
	playback.update(now, delta)

	var live: bool = playback._o15a18d35(now)

	_of53a2a0b(live, delta)
	crowd.sync(playback, now, stream_alpha)
	crowd._odb5d4f12( not live)
	_o7864fc1f(live)
	_oc82302fd(live)


func process_bring_up() -> void :
	match stage:
		Stage.TILESET:

			if not MapParser._o4f52d528():
				return


			if not _ofcc114dd():
				stage = Stage.NONE
				return

			_o318b5b83()
			stage = Stage.CACHE
		Stage.CACHE:

			if not map._o4d0eeb1d:
				return

			stage = Stage.ENTITIES if _o2cbc07f9() else Stage.NONE
		Stage.ENTITIES:

			if ResourceLoader.load_threaded_get_status(_ob4db2ec1) == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
				return

			_oaa3c8fd8()
			stage = Stage.FILL
		Stage.FILL:
			var now: int = Time.get_ticks_msec()
			var timed_out: bool = now - _o52bc0aff >= _o256c79c0


			if not map._o6bc34744() and not timed_out:
				return


			if _of9c0e02f(now):
				return


			if timed_out:
				Log.warning("The showcase took over %d ms to draw; fading in regardless." % _o256c79c0, "Showcase")

			fade_in()
			stage = Stage.LIVE
		Stage.NONE:
			set_process(false)


func _input(event: InputEvent) -> void :

	if event is InputEventMouse or event is InputEventKey or event is InputEventJoypadButton or event is InputEventScreenTouch:
		last_input = Time.get_ticks_msec()



func _notification(what: int) -> void :

	if what == NOTIFICATION_APPLICATION_FOCUS_IN:
		last_input = Time.get_ticks_msec()


func _exit_tree() -> void :
	link.close()


func _process(delta: float) -> void :
	process_bring_up()


	if crowd != null:
		update_live(delta)

	update_layer()
