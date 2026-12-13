extends CanvasLayer

@onready var click_sfx: AudioStreamPlayer2D = $Click_Sfx
@onready var hover_sfx: AudioStreamPlayer2D = $Hover_Sfx

func _ready() -> void:
	$AnimationPlayer.play("Credits")


func _on_menu_pressed() -> void:
	click_sfx.play()
	TransitionManager.change_scene("res://Scenes/main_menu.tscn")


func _on_menu_mouse_entered() -> void:
	hover_sfx.play()
