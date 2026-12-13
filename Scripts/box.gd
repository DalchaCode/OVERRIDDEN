extends Node2D

@onready var box_sprite: AnimatedSprite2D = $Box_sprite
@onready var detect: RayCast2D = $Detect
@onready var highlight: Polygon2D = $Highlight

var t: Tween

@export var tile_size =  32
@export var move_time = 0.12
@export var type: String

var is_moving = false
var hover = false

var side = Vector2()

signal override_used(value: int)

func _ready() -> void:
	add_to_group("Box")
	if type == "Stop":
		box_sprite.play("Stop")
	highlight.visible = false
	call_deferred("connect_to_level")

func can_move(direction: Vector2) -> bool:
	detect.target_position = direction * tile_size
	detect.force_raycast_update()
	
	if type == "Stop":
		return false
	
	return not detect.is_colliding()




func move_tile(direction):
	if is_moving or not can_move(direction):
		return false
	
	is_moving = true
	
	var target_pos = global_position + direction * tile_size
	
	var t = create_tween()
	t.tween_property(self,"global_position",target_pos,move_time)
	
	side = direction
	animate()
	
	await t.finished
	is_moving = false
	
	return true


func animate():
	if side == Vector2(1,0):
		box_sprite.play("Right")
	elif side == Vector2(0,1):
		box_sprite.play("Down")
	elif side == Vector2(-1,0):
		box_sprite.play("Left")
	elif side == Vector2(0,-1):
		box_sprite.play("Up")
	
	if box_sprite.animation == "Stop":
		box_sprite.play("Right")


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and highlight.visible and type == "Stop":
		var value = OverCharge.use_overcharge()
	
		if value == 0:
			if OverCharge.max_usages == OverCharge.current_usage:
				Restart.warning()
			return
		
		type = "Normal"
		hover = true
		highlight.visible = false
		animate()
		
		override_used.emit(value)

func connect_to_level():
	var level = get_tree().get_first_node_in_group("Level")
	
	if level:
		override_used.connect(level._on_override_used)

func _on_detect_player_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and not hover:
		highlight.visible = true



func _on_detect_player_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player") and not hover:
		highlight.visible = false
