extends StaticBody2D



func _on_killzone_body_entered(_body: Node2D) -> void:
	if _body is Player:
		print("bruh youre dead")
