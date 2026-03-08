extends Draggable
class_name DotsHandle

var guide_line = Line2D.new()

func _ready() -> void:
	$AnimatedSprite2D.play()
	call_deferred("create")

func create():
	self.modulate = Color(255, 0, 0)
	guide_line.width = 3
	guide_line.add_point(Vector2(0, 0))
	print(get_viewport_rect())
	print(get_viewport().get_visible_rect())
	guide_line.add_point(Vector2(0, 0))
	add_child(guide_line)
	update_drag()

func update_drag():
	guide_line.set_point_position(0, Vector2(0, -global_position.y))
	guide_line.set_point_position(1, Vector2(0, get_viewport().size.y - global_position.y))
	
