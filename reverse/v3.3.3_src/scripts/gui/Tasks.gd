class_name Tasks

extends Menu








@onready var info_label: Label = $"Frame/Container/Sub Frame/Container/Info"


@onready var progress_bar: TextureProgressBar = $"Frame/Container/Sub Frame/Container/Bar/Progress"


@onready var _o01025fb3: Label = $"Frame/Container/Sub Frame/Container/Remaining"


@onready var _of34f95a8: Button = $"Frame/Container/Sub Frame/Container/Claim Rewards"


@onready var receive_tasks: CheckBox = $"Frame/Container/Sub Frame/Container/Receive Tasks"






func _o6501f302(_0: Dictionary) -> void :
	var _1: Dictionary = Utils._o70ed786d(_0.key)

	if _0.completed:
		info_label.text = tr("DAILY_TASK_COMPLETED")
	else:
		info_label.text = tr("DAILY_TASK_DESCRIPTION") % [_0.difficulty, "kill", str(_0.amount), _1.name, _0.current_amount, _0.amount]

	progress_bar.max_value = _0.amount
	progress_bar.value = _0.current_amount

	_of34f95a8.disabled = not _0.completed or _0.reward_claimed

	_oec91322d(_0.task_notifications)

	_o01025fb3.text = tr("DAILY_TASK_NEXT_TASK") % [str(_0.remaining_time)]

	if not visible:
		show()


func _oec91322d(_2: bool) -> void :
	receive_tasks.set_pressed_no_signal(_2)


func handle_toggle_receive_tasks() -> void :

	receive_tasks.set_pressed_no_signal(false)

	Network.send(Packets.Settings, Opcodes.Settings.TaskNotifications)


func handle_claim_reward() -> void :
	Network.send(Packets.Tasks, Opcodes.Tasks.Claim)
