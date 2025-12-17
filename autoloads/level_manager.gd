extends Node

var current_level = 0

var level_list = [
	"res://levels/test area/test_area.tscn",
	"res://levels/test area/test_area.tscn",
	"res://levels/test area/test_area.tscn",
	"res://levels/test area/test_area.tscn"
]

func next_level():
	get_tree().call_group("instance", "queue_free")
	get_tree().change_scene_to_file(level_list[current_level])
	current_level += 1

func start_game():
	current_level = 0
	next_level()
