extends Camera3D

var mouse_position: Vector2
@onready var ray_cast_3d = $RayCast3D
@export var ray_length: int = 100
@export var op: CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_click"):
		mouse_position = get_viewport().get_mouse_position()
		# 100 is the ray length
		ray_cast_3d.target_position = project_local_ray_normal(mouse_position) * ray_length
		ray_cast_3d.force_raycast_update()

		if ray_cast_3d.is_colliding() and "floor" in ray_cast_3d.get_collider().get_groups():
			var position = ray_cast_3d.get_collision_point()
			
			op.move_character_click(position)
