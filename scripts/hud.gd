extends CanvasLayer

@onready var scorelabel: Label = $Scorelabel
@onready var startmsg: TextureRect = $Startmsg
@onready var gameoverscreen: Control = $Gameoverscreen

func _ready() -> void:
	startmsg.visible=true
	gameoverscreen.visible=false

func setscore(newscore: int)->void:
	scorelabel.text=str(newscore)
	
func hide_startmsg()->void:
	var tween:Tween=get_tree().create_tween()
	tween.tween_property(startmsg,"modulate:a",0.0,1.0)

func show_gmovrscr(score:int, high_score:int)->void:
	gameoverscreen.init_screen(score,high_score)
	gameoverscreen.modulate.a=0.0
	gameoverscreen.visible=true
	var tween:Tween=get_tree().create_tween()
	tween.tween_property(gameoverscreen,"modulate:a",1.0,0.5)
