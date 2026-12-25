extends RigidBody2D

class_name Player

signal game_started
signal died
signal scored

@onready var flapsound: AudioStreamPlayer = $Flapsound
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hitsound: AudioStreamPlayer = $Hitsound
@onready var scoresound: AudioStreamPlayer = $Scoresound

var started:= false
var is_alive =true

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("flap") && is_alive:
		if !started:
			start_game()
		flap()
	if rotation_degrees<=-30.0:
		rotation_degrees=-30.0
		angular_velocity=0.0
		
	if linear_velocity.y>0.0:
		if rotation_degrees<=90.0:
			angular_velocity=3.0
		else:
			angular_velocity=0.0
		
func start_game():
	started= true
	gravity_scale=0.7
	game_started.emit()
		
func flap():
	linear_velocity.y= -340.0
	angular_velocity=-5.0
	animation_player.play("flap")
	flapsound.play()
	
func die()->void:
	if is_alive:
		is_alive=false 
		died.emit()
		hitsound.play()
		
func scorepoint()-> void:
	if is_alive:
		scored.emit()
		scoresound.play()
