class_name RankShareRow

extends RankRow
















@onready var _off550ad8: Label = $"Elements/Former Tag"


@onready var _o0f8283df: Label = $"Elements/Ironman Tag"


@onready var _o9367535c: Label = $"Elements/Share"









func populate(_0: Dictionary) -> void :
	super.populate(_0)


	if rank < 1:
		rank_label.text = "-"

	_off550ad8.visible = bool(_0.get("left", false))
	_o0f8283df.visible = bool(_0.get("ironman", false))

	var _1: String = String(_0.get("share_text", ""))


	_o9367535c.visible = not _1.is_empty()
	_o9367535c.text = _1
