extends Control


var _foreground_canvas: CanvasLayer
var _transition_effect: ColorRect
var _transition_tween: Tween


func _ready() -> void:
	get_tree().scene_changed.connect(_scene_changed_callback)

	_foreground_canvas = CanvasLayer.new()
	_foreground_canvas.layer = 1000
	add_child(_foreground_canvas)
	
	_transition_effect = ColorRect.new()
	_transition_effect.name = "TransitionEffect"
	_transition_effect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_transition_effect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	var shader_mat = ShaderMaterial.new()
	shader_mat.shader = preload("res://transition.gdshader")
	_transition_effect.material = shader_mat
	
	_transition_effect.hide()
	_foreground_canvas.add_child(_transition_effect)


var _transition_effect_parameter_call = func(value: float) -> void:
	_transition_effect.material.set_shader_parameter(
		"progress",
		value
	)
	_transition_effect.material.set_shader_parameter(
		"background_threshold",
		abs(1.0 - value * 2.0) - 0.5
	)
	_transition_effect.material.set_shader_parameter(
		"color_threshold",
		min(1.0, abs(-4.0 + value * 8.0)) * 0.48
	)


func change_scene(scene_path: String) -> void:
	if _transition_tween and _transition_tween.is_running():
		_transition_tween.kill()
	
	_transition_effect.material.set_shader_parameter("seed", randf())
	_transition_effect.show()
	
	_transition_tween = create_tween()
	_transition_tween.tween_method(
		_transition_effect_parameter_call,
		0.0,
		0.5,
		0.5
	)
	
	_transition_tween.tween_callback(
		get_tree().change_scene_to_file.bind(scene_path)
	)


func _scene_changed_callback() -> void:
	await RenderingServer.frame_post_draw
	
	if _transition_tween and _transition_tween.is_running():
		_transition_tween.kill()
	
	_transition_tween = create_tween()
	_transition_tween.tween_method(
		_transition_effect_parameter_call,
		0.5,
		1.0,
		0.5
	)
	
	_transition_tween.tween_callback(_transition_effect.hide)
