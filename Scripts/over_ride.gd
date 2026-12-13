extends CanvasLayer

@onready var over_ride_sprite: AnimatedSprite2D = $OverRide_sprite
var time: float = 0.0
var running = true


func _ready() -> void:
	over_ride_sprite.frame = 0

func update_override(target_frame: int):
	print("UI recieved: ", target_frame)
	over_ride_sprite.play("Turn")
	while over_ride_sprite.frame < target_frame:
		await over_ride_sprite.frame_changed
	over_ride_sprite.pause()
