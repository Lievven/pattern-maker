extends MeshInstance3D

@export var rotation_period_y: float = 10
@export var rotation_period_x: float = 50


func _physics_process(delta: float) -> void:
	rotate_y(deg_to_rad(360) / rotation_period_y * delta)
	rotate_x(deg_to_rad(360) / rotation_period_x * delta)
