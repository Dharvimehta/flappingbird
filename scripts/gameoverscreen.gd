extends Control

@onready var scorelabel: Label = $Panel/Scorelabel
@onready var high_scorelabel: Label = $Panel/highScorelabel


func init_screen(score:int, high_score:int)->void:
	scorelabel.text="Score:"+str(score)
	high_scorelabel.text="Best:"+str(high_score)
	


func _on_retry_button_pressed() -> void:
	get_tree().reload_current_scene()
