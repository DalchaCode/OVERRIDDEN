extends CanvasLayer

@onready var timer_lbl: Label = $timer_lbl

var time: float = 0.0
var saved_time: float = 0.0
var running = true

func _ready() -> void:
	running = false

func _process(delta: float) -> void:
	if running:
		time += delta
		update_lbl()

func update_lbl():
	var minutes = int(time) / 60
	var seconds = int(time) % 60
	var milliseconds = int((time - int(time))* 100)
	
	timer_lbl.text = "%02d:%02d.%02d" % [minutes, seconds, milliseconds]

func get_time() -> String:
	var minutes = int(saved_time) / 60
	var seconds = int(saved_time) % 60
	var milliseconds = int((saved_time - int(saved_time)) * 100)
	
	return "%02d:%02d.%02d" % [minutes, seconds, milliseconds]

func start_timer():
	running = true

func stop_timer():
	running = false
	saved_time = time
	time = 0.0
