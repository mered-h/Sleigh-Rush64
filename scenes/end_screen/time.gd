extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var t = GameTimer.get_time()
	text = format_time(t)
	pass # Replace with function body.

func format_time(time: float) -> String:
	var minutes = int(time) / 60
	var seconds = int(time) % 60
	var milliseconds = int((time - int(time)) * 100)
	return "%02d:%02d.%02d" % [minutes, seconds, milliseconds]
