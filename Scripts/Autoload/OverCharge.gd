extends Node

var current_overcharge = 0
var current_buttons_pressed = 0

var max_usages: int = 0
var current_usage: int = 0

var value: int = 1


func use_overcharge() -> int:
	if current_usage >= max_usages:
		return 0
	
	current_usage += 1
	
	value = roundi(float(current_usage) * 11.0 / max_usages)
	
	Ui.update_txt()
	
	return value
	

func reset_usages():
	current_usage = 0
