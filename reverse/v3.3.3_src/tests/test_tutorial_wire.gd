extends GutTest










var camera_paths: Array[String] = []






func _o7594f807() -> void :
	StateHub.lessons.clear()
	camera_paths.clear()


func _o8d502f94() -> void :
	StateHub.lessons.clear()


func _o15148ccc(_0: String) -> void :
	camera_paths.append(_0)


func _oa1eed864() -> void :
	assert_eq(Packets.Lesson, Packets.Showcase + 1, "Lesson comes straight after Showcase")
	assert_eq(Packets.Camera, Packets.Lesson + 1, "Camera comes straight after Lesson")
	assert_eq(Opcodes.Lesson.Play, 0, "Lesson Play is the first opcode")
	assert_eq(Opcodes.Lesson.Seen, 1, "Lesson Seen is the second")
	assert_eq(Opcodes.Lesson.List, 2, "Lesson List is the third")
	assert_eq(Opcodes.Camera.Path, Opcodes.Camera.Player + 1, "Camera Path is appended after Player")
	assert_eq(Opcodes.Ability.Add, 1, "Ability Add keeps its declared ordinal")
	assert_eq(Enums.QuestStageTask.Eat, Enums.QuestStageTask.Interface + 1, "EAT is appended after INTERFACE")
	assert_eq(Enums.Effects.Mired, Enums.Effects.Sweethearts + 1, "MIRED is appended at the end of the effects")


func _o8076af45() -> void :
	var _1: OutgoingPacket = OutgoingPacket.new(Packets.Lesson, Opcodes.Lesson.Play)

	_1.write_string("house_draw")

	var _2: Dictionary = LessonHandler.read(_o62db38db(_1))

	assert_eq(_2, {"opcode": Opcodes.Lesson.Play, "id": "house_draw"}, "Play decodes to its id")

	var _3: OutgoingPacket = OutgoingPacket.new(Packets.Lesson, Opcodes.Lesson.List)

	_3.write_short(2)
	_3.write_string("dash")
	_3.write_string("boat_sail")

	var _4: Dictionary = LessonHandler.read(_o62db38db(_3))

	assert_eq(_4.ids, ["dash", "boat_sail"], "List decodes every seen id")

	watch_signals(StateHub.lessons)

	StateHub._ob67201f9(_4)
	StateHub._ob67201f9(_2)

	assert_true(StateHub.lessons._obc2be6f8("dash"), "a listed lesson reads as seen")
	assert_false(StateHub.lessons._obc2be6f8("house_draw"), "a played lesson is not seen until it ends")
	assert_signal_emitted_with_parameters(StateHub.lessons, "lesson_requested", ["house_draw"])
	assert_eq(StateHub.lessons._oea025579(), "house_draw", "the played lesson waits for the runner")
	assert_eq(StateHub.lessons._oea025579(), "", "and only once")


func _oc791bfed() -> void :
	StateHub.lessons._o6a65d5af("dash")
	StateHub.lessons._o6a65d5af("dash")

	assert_true(StateHub.lessons._obc2be6f8("dash"), "the lesson reads as seen")
	assert_eq(StateHub.lessons.seen.size(), 1, "a second mark adds nothing")


func _ob3da571d() -> void :
	var _5: OutgoingPacket = OutgoingPacket.new(Packets.Camera, Opcodes.Camera.Path)

	_5.write_string("gullhaven_arrival")

	var _6: Dictionary = CameraHandler.read(_o62db38db(_5))

	assert_eq(_6, {"opcode": Opcodes.Camera.Path, "key": "gullhaven_arrival", "bounds": Rect2i()}, "Path decodes to its key, unbounded")

	StateHub.camera_path_requested.connect(_o15148ccc)
	StateHub._o3705f2e4(_6)
	StateHub.camera_path_requested.disconnect(_o15148ccc)

	assert_eq(camera_paths, ["gullhaven_arrival"], "the path key is re-emitted once")
	assert_false(StateHub.camera_path_bounds.has("gullhaven_arrival"), "a path without bounds is not limited")


func _o9c310888() -> void :
	var _7: OutgoingPacket = OutgoingPacket.new(Packets.Camera, Opcodes.Camera.Path)

	_7.write_string("gullhaven_departure")

	for _8 in [1462, 72, 122, 61]:
		_7.write_short(_8)

	var _9: Dictionary = CameraHandler.read(_o62db38db(_7))

	assert_eq(_9.bounds, Rect2i(1462, 72, 122, 61), "left, top, width and height decode in order")

	StateHub._o3705f2e4(_9)

	assert_eq(StateHub.camera_path_bounds.get("gullhaven_departure"), Rect2i(1462, 72, 122, 61), "kept under the path key")


	_9.bounds = Rect2i()
	StateHub._o3705f2e4(_9)

	assert_false(StateHub.camera_path_bounds.has("gullhaven_departure"), "cleared by a path sent unbounded")


func _o21c37ebe() -> void :
	for _10 in [0, -1]:
		var _11: OutgoingPacket = OutgoingPacket.new(Packets.Ability, Opcodes.Ability.Add)

		_11.write_string("dash")
		_11.write_byte(_10)

		var _12: Dictionary = AbilityHandler.read(_o62db38db(_11))

		assert_eq(_12.key, "dash", "the ability key decodes")
		assert_eq(_12.slot, _10, "the slot decodes, signed")


func _o9d49b270() -> void :
	var _13: OutgoingPacket = OutgoingPacket.new(Packets.Lesson, Opcodes.Lesson.Seen)

	_13.write_data({"id_string": "dash"})

	var _14: IncomingPacket = IncomingPacket.new(_13.buffer)

	assert_eq(_14.id, Packets.Lesson, "the packet id is Lesson")
	assert_eq(_14.read_byte(), Opcodes.Lesson.Seen, "the opcode is Seen")
	assert_eq(_14.read_string(), "dash", "the id follows")


func _oe9b27d69() -> void :
	var _15: PacketRegistry = PacketRegistry.new()

	_15._o49b9d163()

	assert_true(_15._o7419956e.has(Packets.Lesson), "Lesson is registered")
	assert_true(_15._o7419956e.has(Packets.Camera), "Camera is registered")




func _o62db38db(_16: OutgoingPacket) -> IncomingPacket:
	return IncomingPacket.new(_16.buffer)
