extends Line2D

@export var bezier_scene: PackedScene
@export var dots_scene: PackedScene

var draggable: Draggable
var curve: Curve2D = Curve2D.new()

var closest_line: Line2D = Line2D.new()

func _ready() -> void:
	for i in range(4):
		create_bezier()
	update_line_from_curve()
	
	closest_line.self_modulate = Color(255, 255, 0)
	closest_line.width = 3
	self.add_child(closest_line)
	
	var dots = dots_scene.instantiate()
	dots.position = _rand_vect()
	dots.connect("dragged", move_draggable)
	add_child(dots)
	
	


func _physics_process(delta: float) -> void:
	if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		draggable = null
	if draggable:
		draggable.global_position = get_viewport().get_mouse_position()
		draggable.update_drag()
		edit_bezier_curve()
		
	draw_closest_line()

func draw_closest_line():
	closest_line.clear_points()
	closest_line.add_point(get_local_mouse_position())
	closest_line.add_point(curve.get_closest_point(get_local_mouse_position()))


func edit_bezier_curve():
	if not draggable is BezierHandle: 
		return
	if draggable.is_main_point:
		curve.set_point_position(draggable.point_index, draggable.position)
	elif draggable.is_out_point:
		curve.set_point_out(draggable.point_index, draggable.position)
	else:
		curve.set_point_in(draggable.point_index, draggable.position)
	
	update_line_from_curve()


func update_line_from_curve():
	self.clear_points()
	for point in curve.get_baked_points():
		self.add_point(point)


func create_bezier():
	var drags: Array[BezierHandle] = []
	for i in range(3):
		drags.append(bezier_scene.instantiate())
		drags[i].point_index = curve.point_count
		drags[i].position = _rand_vect()
		drags[i].connect("dragged", move_draggable)
		if i == 0:
			add_child(drags[i])
		else:
			drags[0].add_child(drags[i])
	
	drags[1].create_connection_line()
	drags[2].create_connection_line()
	
	drags[1].set_in_point()
	drags[2].set_out_point()
	
	curve.add_point(drags[0].position, drags[1].position, drags[2].position)


func move_draggable(new_draggable: Draggable):
	draggable = new_draggable


func _rand_vect(is_positive: bool = true) -> Vector2:
	if is_positive:
		return Vector2(randi_range(0, 300), randi_range(0, 300))
	else:
		return Vector2(randi_range(-300, 300), randi_range(-300, 300))
