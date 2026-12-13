extends CanvasLayer

@export var tut: CanvasLayer

@onready var node_2d: Node2D = $Node2D
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var indicator: AnimatedSprite2D = $Indicator
@onready var settings: CanvasLayer = $Settings
@onready var hover_sfx: AudioStreamPlayer2D = $Hover_Sfx
@onready var click_sfx: AudioStreamPlayer2D = $Click_Sfx
var pressed = false
var s_pressed = false

var pos = []
var buttons = []
var i = 0

var t: Tween


func _ready() -> void:
	$AnimationPlayer.play("name")
	indicator.play("default")
	
	for marker in node_2d.get_children():
		pos.append(marker)
	
	for button in v_box_container.get_children():
		buttons.append(button)
	
	indicator.global_position = pos[i].global_position
	update_focus()
	
	tut.appear(false)
	settings.visible = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("down"):
		i = posmod(i + 1,buttons.size())
		move_thingy()
		update_focus()

	if Input.is_action_just_pressed("up"):
		i = posmod(i - 1,buttons.size())
		move_thingy()
		update_focus()


func _on_button_pressed() -> void:
	if !pressed:
		click_sfx.play()
		LevelManager.load_level(LevelManager.current_level)
		pressed = true

func update_focus():
	buttons[i].grab_focus()
	indicator.stop()
	indicator.play("default")
	hover_sfx.play()

func move_thingy():
	if t and t.is_running():
		t.kill()
	
	t = create_tween()
	t.tween_property(indicator,"global_position",pos[i].global_position,0.1).set_ease(Tween.EASE_IN_OUT)


func _on_quit_pressed() -> void:
	click_sfx.play()
	get_tree().quit()


func _on_tutorial_pressed() -> void:
	click_sfx.play()
	tut.appear(true)
	print(tut.visible)


func _on_settings_pressed() -> void:
	if !s_pressed:
		click_sfx.play()
		settings.visible = true
		s_pressed = true
	else:
		click_sfx.play()
		settings.visible = false
		s_pressed = false
