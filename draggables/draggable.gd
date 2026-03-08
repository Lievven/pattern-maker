extends Area2D
class_name Draggable


signal dragged


func _ready() -> void:
	$AnimatedSprite2D.play()


func update_drag():
	pass


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			dragged.emit(self)
