class_name RankRow

extends Button



















@onready var rank_label: Label = $"Elements/Rank/Number"


@onready var medal: TextureRect = $"Elements/Rank/Medal"


@onready var crown: TextureRect = $"Elements/Crown"


@onready var name_label: Label = $"Elements/Name"


@onready var value_label: Label = $"Elements/Value"






var key: String = ""


var _o5faf3713: String = ""


var rank: int = 0






const _obc8b5ae5: Color = Color(1, 1, 0, 1)


const _od4081249: Color = Color(0.85, 0.35, 0.35, 1)


const _o4fb527d4: Color = Color(1, 1, 1, 1)


const _of47bb435: Color = Color(0.7, 0.7, 0.7, 1)



const _od1484347: Array[Texture2D] = [
	preload("res://images/sprites/crowns/medal_gold.png"), 
	preload("res://images/sprites/crowns/medal_silver.png"), 
	preload("res://images/sprites/crowns/medal_bronze.png")
]










func populate(data: Dictionary) -> void :
	key = data.key
	_o5faf3713 = data.name

	rank = int(data.rank)


	var podium: bool = rank >= 1 and rank <= _od1484347.size()

	medal.visible = podium
	rank_label.visible = not podium

	if podium:
		medal.texture = _od1484347[rank - 1]
	else:
		rank_label.text = Utils._obad342f3(rank)
		rank_label.add_theme_color_override("font_color", _of47bb435)


	var account_type: int = LeaderboardApi._oebbdabc7(String(data.get("account_type", "")))
	var badge: Texture2D = Resources._oecb7688d.get(account_type, null)

	crown.texture = badge
	crown.visible = badge != null

	name_label.text = data.get("display", data.name)
	value_label.text = data.get("value_text", Utils._obad342f3(int(data.value)))

	if data.get("own", false):
		name_label.add_theme_color_override("font_color", _obc8b5ae5)
	elif data.get("memorial", false):
		name_label.add_theme_color_override("font_color", _od4081249)
	else:
		name_label.add_theme_color_override("font_color", _o4fb527d4)
