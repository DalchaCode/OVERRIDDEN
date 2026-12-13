extends CanvasLayer

@onready var nxt_lvl_lbl: RichTextLabel = $End/Nxt_lvl_lbl
@onready var lvl_time: RichTextLabel = $End/Lvl_time
@onready var end: CanvasLayer = $End
@onready var hover_sfx: AudioStreamPlayer2D = $Hover_Sfx
@onready var click_sfx: AudioStreamPlayer2D = $Click_Sfx
@export var game: Node2D
var pressed = false
var end_pressed = true

var t: Tween
var i = 0
var buttons = []

func _ready() -> void:
	end.visible = false
	end_pressed = false
	nxt_lvl_lbl.text = "[rainbow][wave] Level Complete [/wave][/rainbow]"
	buttons = [$Start, $Menu]
	update_button()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_left"):
		i -= 1
		i = wrapi(i, 0, buttons.size())
		update_button()
	elif Input.is_action_just_pressed("ui_right"):
		i += 1
		i = wrapi(i, 0, buttons.size())
		update_button()

func update_button():
	buttons[i].grab_focus()
	hover_sfx.play()
	

func pop_up():
	SpeedRunTimer.stop_timer()
	end.visible = true
	
	if not buttons.has($End/Nxt_lvl):
		buttons.append($End/Nxt_lvl)
	
	lvl_time.text = "Completed in: " + SpeedRunTimer.get_time()
	
	i = 0
	update_button()

func _on_start_pressed() -> void:
	if !pressed:
		click_sfx.play()
		game.start_game()
		SpeedRunTimer.start_timer()
		pressed = true


func _on_menu_pressed() -> void:
	click_sfx.play()
	TransitionManager.change_scene("res://Scenes/main_menu.tscn")


func _on_nxt_lvl_pressed() -> void:
	if !end_pressed:
		click_sfx.play()
		LevelManager.next_level()
		SpeedRunTimer.update_lbl()
		end_pressed = true
