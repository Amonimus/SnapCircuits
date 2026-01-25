## A component with a variable size
class_name CompositePlatform
extends Electric
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)

	# top right
	convert_blender(model_path)
	_build_corders()

static func _get_path() -> String:
	return "res://obj/PlatformCorner.glb"

func _get_size() -> Vector2i:
	return Vector2i(3, 3)

#endregion
#region Funcs

## Duplicates the piece 3 more times and rotates them.
func _build_corders() -> void:
	for top_left in get_children():
		if top_left is StaticBody3D:
			var bottom_left: StaticBody3D = top_left.duplicate()
			bottom_left.rotate_y(deg_to_rad(90))
			bottom_left.position.z = size.y - 1
			add_child(bottom_left)

			var bottom_right: StaticBody3D = top_left.duplicate()
			bottom_right.rotate_y(deg_to_rad(180))
			bottom_right.position.x = size.x - 1
			bottom_right.position.z = size.y - 1
			add_child(bottom_right)

			var top_right: StaticBody3D = top_left.duplicate()
			top_right.rotate_y(deg_to_rad(270))
			top_right.position.x = size.x - 1
			add_child(top_right)

#endregion
