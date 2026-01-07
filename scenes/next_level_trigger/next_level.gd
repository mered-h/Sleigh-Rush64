extends Area3D

func _ready() -> void:
	$AnimationPlayer.play("fade_in")

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		$AnimationPlayer.play("fade_out")
		$AudioStreamPlayer.play()
		await $AnimationPlayer.animation_finished
		GameTimer.running = false
		LevelManager.call_deferred("next_level")
	pass # Replace with function body.
