extends CharacterBody2D

@export var tile_size = 32
@export var move_time = 0.12

var is_moving = false

@onready var detect: RayCast2D = $detect
@onready var move_particle: GPUParticles2D = $Move_Particle
@onready var player_sprite: AnimatedSprite2D = $Player_Sprite
@onready var timer: Timer = $Timer
@onready var move_sfx: AudioStreamPlayer2D = $Move_Sfx

var can_move = true
var move_fast = false
var current_direction = Vector2.ZERO
var step_pending = false

func _ready() -> void:
	add_to_group("Player")

func move_mngr(can: bool):
	can_move = can


func get_input_direction() -> Vector2:
	if Input.is_action_pressed("up"):
		return Vector2.UP
	elif Input.is_action_pressed("down"):
		return Vector2.DOWN
	elif Input.is_action_pressed("left"):
		return Vector2.LEFT
	elif Input.is_action_pressed("right"):
		return Vector2.RIGHT
	return Vector2.ZERO

func _physics_process(delta: float) -> void:
	var direction = get_input_direction()
	
	if direction != current_direction:
		current_direction = direction
		move_fast = false
		timer.stop()
		
		if direction != Vector2.ZERO:
			timer.start()
			step_pending = true  
		else:
			step_pending = false
	
	if is_moving or not can_move or direction == Vector2.ZERO:
		return
	
	if move_fast or step_pending:
		step_pending = false
		move_tile(direction)

func move_tile(direction):
	if is_moving:
		return
	
	detect.target_position = direction * tile_size
	detect.force_raycast_update()
	
	var box = null
	
	if detect.is_colliding():
		var hit = detect.get_collider()
		
		if hit.is_in_group("Box"):
			box = hit
			
			if box.is_moving or not box.can_move(direction):
				return
		else:
			return
	
	is_moving = true
	
	
	if box:
		box.move_tile(direction)
	
	play_anim(direction)
	var target_pos = global_position + direction * tile_size
	
	var t = create_tween()
	t.set_parallel(true)
	t.tween_property(self,"global_position",target_pos,move_time)
	move_sfx.play()
	
	await t.finished
	is_moving = false
	return true

func play_anim(direction: Vector2):
	if direction == Vector2.UP:
		player_sprite.play("up")
		update_particles()
	elif direction == Vector2.LEFT:
		player_sprite.flip_h = true
		update_particles()
		player_sprite.play("right")
	elif direction == Vector2.RIGHT:
		player_sprite.flip_h = false
		player_sprite.play("right")
		update_particles()
	elif direction == Vector2.DOWN:
		player_sprite.play("down")
		update_particles()



func update_particles():
	if can_move:
		var particles = move_particle.duplicate()
		get_parent().add_child(particles)
	
		particles.global_position = move_particle.global_position
		move_particle.restart()
		move_particle.emitting = true
		particles.finished.connect(particles.queue_free)


func _on_timer_timeout() -> void:
	move_fast = true
