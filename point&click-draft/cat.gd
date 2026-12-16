extends Area2D

func _input_event(_viewport, event, _shape_idx) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		$AnimatedSprite2D.play("yawn")
		await get_tree().create_timer(0.5).timeout
		$AnimatedSprite2D.play("cat")
