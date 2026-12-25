class_name GuildWarElement

extends PanelContainer










@onready var opponent_label: Label = $"Container/Info/Opponent"


@onready var detail_label: Label = $"Container/Info/Detail"


@onready var result_label: Label = $"Container/Result"









func update(_0: Dictionary, _1: String) -> void :
	var _2: String = _0.get("opponent", "")
	var _3: String = _0.get("winner", "")

	opponent_label.text = Utils._o8a5fe642(_2)


	var _4: int = _0.get("score_low", 0) if _1 < _2 else _0.get("score_high", 0)
	var _5: int = _0.get("score_high", 0) if _1 < _2 else _0.get("score_low", 0)

	var _6: String = tr("GUILD_WAR_RATED") if _0.get("rated", false) else ""


	detail_label.text = (tr("GUILD_WAR_HISTORY_DETAIL") % [
		StateHub.guild._ob0c6a710(_0.get("mode", -1)), 
		_4, 
		_5, 
		Utils._o62585026(_0.get("fought_at", 0)), 
		_6
	]).strip_edges()

	if _3 == "":
		result_label.text = tr("GUILD_WAR_RESULT_DRAW")
		return

	result_label.text = tr("GUILD_WAR_RESULT_WIN") if _3 == _1 else tr("GUILD_WAR_RESULT_LOSS")
