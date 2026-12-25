extends CharacterBody2D

var speed=-215


func _physics_process(delta: float) -> void:
	
	velocity.x=speed
	move_and_slide()

	if global_position.x<-200:
		queue_free()
		


func on_pipe_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()
		
func _on_scorearea_body_entered(body: Node2D) -> void:
	if body is Player:
		body.scorepoint()
		
func stop()->void:
	speed=0.0
