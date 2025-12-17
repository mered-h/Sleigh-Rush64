extends Node

var time_elapsed: float = 0.0
var running: bool = true

func _ready() -> void:
	running = false
	reset()

func _process(delta: float) -> void:
	if running:
		time_elapsed += delta

func reset():
	time_elapsed = 0.0

func get_time() -> float:
	return time_elapsed
