extends Control

func _ready() -> void:
	GameTimer.running = false
	GameTimer.reset()
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("start"):
		LevelManager.start_game()
