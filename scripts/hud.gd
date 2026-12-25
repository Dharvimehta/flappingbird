extends CanvasLayer

@onready var scorelabel: Label = $Scorelabel
@onready var startmsg: TextureRect = $Startmsg

func setscore(newscore: int)->void:
	scorelabel.text=str(newscore)
	
func hide_startmsg()->void:
	var tween:Tween=get_tree().create_tween()
	tween.tween_property(startmsg,"modulate:a",0.0,1.0)
