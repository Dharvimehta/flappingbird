extends Node2D

@onready var obstaclespawner: Node2D = $obstaclespawner
@onready var ground: StaticBody2D = $ground
@onready var hud: CanvasLayer = $HUD



var score:=0

func _ready()->void:
	hud.setscore(score)
	

func _on_player_game_started() -> void:
	obstaclespawner.start()
	hud.hide_startmsg()

func _on_player_died() -> void:
	obstaclespawner.stop()
	ground.get_node("AnimationPlayer").pause()
	get_tree().call_group("obstacles","stop")
	await get_tree().create_timer(0.5).timeout
	hud.show_gmovrscr(score,123)


func _on_player_scored() -> void:
	score+=1
	hud.setscore(score)
