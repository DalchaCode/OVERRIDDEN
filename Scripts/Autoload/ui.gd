extends CanvasLayer
@onready var over_ride_lbl: Label = $OverRide
@onready var level_lbl: Label = $Level

func _ready() -> void:
	update_txt()

func update_txt():
	over_ride_lbl.text = "Overrides used " + str(OverCharge.current_usage) + " / " + str(OverCharge.max_usages)
	level_lbl.text = "Level: " + str(LevelManager.current_level)
