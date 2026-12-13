extends Node2D

var t: Tween
@export var player: CharacterBody2D
@export var entry_door: Area2D
@export var exit_door: Area2D
@export var override_ui: CanvasLayer
@export var max_overrides: int = 4
var move_pos = Vector2(223.0,287.0)

@export var buttons_required = 0

func _ready() -> void:
	add_to_group("Level")
	OverCharge.current_buttons_pressed = 0
	OverCharge.max_usages = max_overrides
	OverCharge.reset_usages()
	player.move_mngr(false)
	Ui.update_txt()
	

func _on_override_used(value: int):
	print("UI recieved: ", value)
	override_ui.update_override(value)

func _physics_process(delta: float) -> void:
	lvl_clear()

func start_game():
	player.move_mngr(false)
	entry_door.anim_play()
	$AnimationPlayer.play("Start")
	await $AnimationPlayer.animation_finished
	player.move_mngr(true)

func lvl_clear():
	if buttons_required == OverCharge.current_buttons_pressed:
		exit_door.lock_mngr(true)
	else:
		exit_door.lock_mngr(false)
