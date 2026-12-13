extends CanvasLayer

var progress = 0.0
@export var progress_speed: float = 80.0
@onready var color_rect: ColorRect = $ColorRect
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var warn: Label = $Warn

var t: Tween

func _ready() -> void:
	color_rect.visible = false
	progress_bar.visible = false
	progress_bar.value = progress

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("Restart"):
		color_rect.visible = true
		progress_bar.visible = true
		progress += progress_speed * delta
		progress = min(progress,progress_bar.max_value)
		progress_bar.value = progress
		print(progress)
	if Input.is_action_just_released("Restart"):
		color_rect.visible = false
		progress_bar.visible = false
		progress = 0.0
		progress_bar.value = progress
	if progress == 100.0:
		Input.action_release("Restart")
		get_tree().reload_current_scene()
		SpeedRunTimer.stop_timer()
		SpeedRunTimer.update_lbl()

func warning():
	if t and t.is_running():
		t.kill()
	
	t = create_tween()
	t.tween_property(warn,"self_modulate:a",1,0.2)
	t.tween_property(warn,"self_modulate:a",0,0.5)
