extends Node2D

var t: Tween

@onready var wind: GPUParticles2D = $Wind

@export var tile_size = 32
@export var move_time = 0.36
@export var charge_cost = 3

@export_enum("Right","Left","Up","Down") var facing = 0
@onready var fan_sprite: AnimatedSprite2D = $Fan_Sprite
@onready var hover: Polygon2D = $hover
@onready var wind_sfx: AudioStreamPlayer2D = $Wind_Sfx


signal override_used(value: int)

var push_dir: Vector2:
	get:
		match facing:
			0: return Vector2.RIGHT
			1: return Vector2.LEFT
			2: return Vector2.UP
			3: return Vector2.DOWN
		return Vector2.RIGHT


var objects_in_range: Array[Node2D] = []
var pushing_objects: Array[Node2D] = []

var can_overcharge = false
var entered = false

func _ready() -> void:
	hover.visible = false
	add_to_group("Fans")
	call_deferred("connect_to_level")
	update_particles()

func connect_to_level():
	var level = get_tree().get_first_node_in_group("Level")
	
	if level:
		override_used.connect(level._on_override_used)



func _on_detect_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		hover.visible = true
		entered = true



func _on_detect_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		hover.visible = false
		entered = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and entered:
		if can_overcharge:
			
			can_overcharge = false
			fan_sprite.stop()
			update_particles()
			wind_sfx.stop()
			return
		
		var value = OverCharge.use_overcharge()
		
		
		if value == 0:
			if OverCharge.max_usages == OverCharge.current_usage:
				Restart.warning()
			return
		
		can_overcharge = true
		fan_sprite.play("default")
		override_used.emit(value)
		update_particles()
		wind_sfx.play()



func update_particles():
	if can_overcharge:
		wind.emitting = true
	else:
		wind.emitting = false


func _on_push_body_entered(body: Node2D) -> void:
	add_object(body)
func _on_push_body_exited(body: Node2D) -> void:
	remove_object(body)

func _on_push_area_entered(area: Area2D) -> void:
	add_object(area.get_parent())
	print(area)

func _on_push_area_exited(area: Area2D) -> void:
	remove_object(area.get_parent())

func add_object(body: Node2D):
	if not body.is_in_group("Player") and not body.is_in_group("Box"):
		return
	
	if objects_in_range.has(body):
		return
	
	objects_in_range.append(body)
	push_object(body)

func remove_object(body: Node2D):
	objects_in_range.erase(body)

func push_object(body: Node2D):
	if pushing_objects.has(body):
		return
	
	pushing_objects.append(body)
	
	
	while is_instance_valid(body) and objects_in_range.has(body):
		if not can_overcharge:
			await get_tree().process_frame
			continue
		
		if body.is_moving:
			await get_tree().process_frame
			continue
		
		var moved = await body.move_tile(push_dir)
		
		if not moved:
			await get_tree().create_timer(0.05).timeout
			continue
		
		await get_tree().create_timer(move_time).timeout
	pushing_objects.erase(body)
