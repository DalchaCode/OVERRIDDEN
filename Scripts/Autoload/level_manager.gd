extends Node

var current_level: int= 1
var max_unlck_lvl: int= 1

var levels = [
	"res://Levels/level_1.tscn",
	"res://Levels/level_2.tscn",
	"res://Levels/level_3.tscn",
	"res://Levels/level_4.tscn",
	"res://Levels/level_5.tscn",
	"res://Levels/level_6.tscn",
	"res://Levels/Level_7.tscn",
	"res://Levels/level_8.tscn",
	"res://Levels/level_9.tscn",
	"res://Levels/level_10.tscn",
	"res://Levels/level_11.tscn",
	"res://Levels/level_12.tscn",
	"res://Levels/level_13.tscn",
	"res://Scenes/end_screen.tscn"
]

func load_level(level: int):
	if level < 1 or level > levels.size():
		return
	
	if level > max_unlck_lvl:
		return
	
	current_level = level
	TransitionManager.change_scene(levels[level - 1])

func next_level():
	if current_level < levels.size():
		max_unlck_lvl = max(max_unlck_lvl, current_level + 1)
		load_level(current_level + 1)

func restart_level():
	load_level(current_level)
