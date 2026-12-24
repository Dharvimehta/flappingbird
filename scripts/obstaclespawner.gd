extends Node2D
@onready var spawntimer: Timer = $spawntimer


func _on_spawntimer_timeout() -> void:
	print("Spawn")

func start()->void:
	spawntimer.start()
	
func stop()->void:
	spawntimer.stop()
