extends Area2D

var is_on = false

func _ready() -> void:
	$PointLight2D.visible = is_on

func _input_event (_viewport, event, _shape_idx) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		is_on = not is_on
		update_lamp()

func update_lamp() -> void:
	$PointLight2D.visible = is_on
