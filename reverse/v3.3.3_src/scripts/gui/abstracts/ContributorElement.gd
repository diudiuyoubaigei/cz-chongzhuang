class_name ContributorElement

extends NinePatchRect








@onready var slot: TextureRect = $"Container/Slot"


@onready var icon: TextureRect = $"Container/Slot/Icon"


@onready var name_label: Label = $"Container/Name"


@onready var count_label: Label = $"Container/Count"






const _o4a87606c: Texture2D = preload("res://images/interface/achievements/medal.png")
const _o5939f0fb: Texture2D = preload("res://images/interface/achievements/medal_silver.png")
const _o215f7ac2: Texture2D = preload("res://images/interface/achievements/medal_bronze.png")


const _oc2cd2efd: int = 8






func update(_0: String, _1: int, _2: int) -> void :
	if _0.length() > _oc2cd2efd:
		_0 = _0.substr(0, _oc2cd2efd) + "..."

	name_label.text = _0
	count_label.text = "x" + Utils._o1d4231fd(_1)

	match _2:
		1:
			slot.visible = true
			icon.texture = _o4a87606c
		2:
			slot.visible = true
			icon.texture = _o5939f0fb
		3:
			slot.visible = true
			icon.texture = _o215f7ac2
		_:
			slot.visible = false
