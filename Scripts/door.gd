extends Area2D

@onready var door: AnimatedSprite2D = $Door_sprite
var unlocked = false
var opend = false

@export var end: CanvasLayer
@export var player: CharacterBody2D

func lock_mngr(complete :bool):
	unlocked = complete

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and unlocked:
		door.play("open")
		opend = true
		end.pop_up()
		player.move_mngr(false)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player") and opend:
		door.play_backwards("open")
		opend = false

func anim_play():
	door.play("open")
	opend = true

func anim_play_back():
	door.play_backwards("open")
	opend = false
