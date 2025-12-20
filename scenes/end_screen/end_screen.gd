extends Control

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("start"):
		LevelManager.start_game()
