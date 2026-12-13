extends CanvasLayer


@onready var arrow: AnimatedSprite2D = $Area2D/Arrow
var hover = false

func appear(apparent: bool):
	self.visible = apparent

func _ready() -> void:
	arrow.frame = 0

func _physics_process(delta: float) -> void:
	if self.visible == true:
		get_tree().paused = true
	else:
		get_tree().paused = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		appear(false)

func _on_area_2d_mouse_entered() -> void:
	arrow.frame += 1
	hover = true

func _on_area_2d_mouse_exited() -> void:
	arrow.frame -= 1
	hover = false
