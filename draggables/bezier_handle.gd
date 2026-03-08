extends Draggable
class_name BezierHandle

var point_index = 0
var is_main_point: bool = true
var is_out_point: bool = false

var connection_line: Line2D = null


func create_connection_line():
		connection_line = Line2D.new()
		connection_line.self_modulate = Color(255, 0, 255)
		connection_line.width = 3
		connection_line.add_point(Vector2(0, 0))
		connection_line.add_point(Vector2(0, 0))
		self.add_child(connection_line)
		update_drag()

func update_drag():
	if connection_line:
		connection_line.set_point_position(1, -position)
		return
	for child in self.get_children():
		if child is Draggable:
			child.update_drag()


func set_in_point():
	is_main_point = false
	is_out_point = false
	modulate = Color(0, 255, 255)

func set_out_point():
	is_main_point = false
	is_out_point = true
	modulate = Color(0, 255, 255)
