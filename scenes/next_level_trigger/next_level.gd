extends Area3D

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		GameTimer.running = false
		LevelManager.call_deferred("next_level")
	pass # Replace with function body.
