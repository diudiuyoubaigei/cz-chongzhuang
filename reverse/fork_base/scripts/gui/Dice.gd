class_name Dice

extends Menu




@onready var input: LineEdit = $"Frame/Container/Content/Input"


func handle_accept() -> void :
	var _0 = -1

	if input.text.is_valid_int():
		_0 = int(input.text)


	if _0 < 1 or _0 > 100:
		_0 = -1

	Network.send(Packets.Dice, -1, {
		"value_short" = int(_0)
	})

	close()
