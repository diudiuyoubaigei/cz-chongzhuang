class_name SheetPlayback

extends RefCounted











var columns: int = 1


var steps: Array[Dictionary] = []


var step: int = 0


var column: int = 0


var elapsed: float = 0.0


var finished: bool = false






func _init(_0: int = 1) -> void :
	columns = maxi(_0, 1)







func _o931bb30c(_1: int, _2: int, _3: float, _4: bool = false) -> void :
	steps.append({
		"row": _1, 
		"frames": maxi(_2, 1), 
		"seconds": maxf(_3, 0.001), 
		"loop": _4
	})





func advance(_5: float) -> void :
	if finished or steps.is_empty():
		return

	elapsed += _5


	while not finished and elapsed >= steps[step].seconds:
		elapsed -= steps[step].seconds

		_o7795c0be()


func _o7795c0be() -> void :
	if column + 1 < steps[step].frames:
		column += 1
		return


	if steps[step].loop:
		column = 0
		return


	if step + 1 >= steps.size():
		finished = true
		return

	step += 1
	column = 0





func _o7d2c6850(_6: int) -> bool:
	if finished or _6 >= steps.size() or _6 <= step:
		return false

	step = _6
	column = 0
	elapsed = 0.0

	return true


func get_frame() -> int:
	if steps.is_empty():
		return 0

	return int(steps[step].row) * columns + column
