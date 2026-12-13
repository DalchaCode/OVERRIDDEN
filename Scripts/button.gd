extends Area2D

@onready var button_sprite: AnimatedSprite2D = $Button_sprite
@onready var click_sfx: AudioStreamPlayer2D = $Click_sfx
@onready var hold_click_sfx: AudioStreamPlayer2D = $Hold_click_sfx
@export var type: String

var pressed = false
var box_pressed = false

func _ready() -> void:
	button_sprite.animation = "press"
	button_sprite.frame = 0

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and not pressed and type == "Player":
		print("press")
		pressed = true
		button_sprite.play("press")
		click_sfx.play()
		OverCharge.current_buttons_pressed += 1
	


func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Box") and not pressed and type == "Player":
		print("press")
		pressed = true
		button_sprite.play("press")
		click_sfx.play()
		OverCharge.current_buttons_pressed += 1
		
	if area.get_parent().is_in_group("Box") and not pressed and type == "Box":
		print("press")
		button_sprite.play("press")
		OverCharge.current_buttons_pressed += 1
		await button_sprite.animation_finished
		hold_click_sfx.pitch_scale = 1.0
		hold_click_sfx.play()
		box_pressed = true
		button_sprite.frame += 1



func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("Box") and not pressed and type == "Box":
		print("un_press")
		button_sprite.play("un_press")
		OverCharge.current_buttons_pressed -= 1
		await button_sprite.animation_finished
		hold_click_sfx.pitch_scale = 3.0
		hold_click_sfx.play()
		box_pressed = false
