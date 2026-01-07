extends Node

var current_level = 0
var reset_santa
var reset_camera

var level_list = [
	"res://levels/level_scenes/level_1.tscn",
	"res://levels/level_scenes/level_2.tscn",
	"res://levels/level_scenes/level_3.tscn",
	"res://levels/level_scenes/level_4.tscn",
	"res://levels/level_scenes/level_5.tscn",
	"res://levels/level_scenes/level_6.tscn",
	"res://levels/level_scenes/level_7.tscn",
	"res://levels/level_scenes/level_8.tscn"
]

func next_level():
	get_tree().call_group("instance", "queue_free")
	
	if current_level < level_list.size():
		get_tree().change_scene_to_file(level_list[current_level])
	else:
		get_tree().change_scene_to_file("res://scenes/end_screen/end_screen.tscn")
	current_level += 1

func start_game():
	current_level = 0
	GameTimer.running = false
	GameTimer.reset()
	next_level()
