## Base 1x2 grounding component. It always provides grounding voltage.
class_name Ground
extends Electric
#region Overrides

func _init(_x: int, _y: int, _z: int) -> void:
	super(_x, _y, _z)
	convert_blender(model_path)
	make_decal("res://obj/Ground.png", Vector3(0, 0.21, -1))

func _get_size() -> Vector2i:
	return Vector2i(1, 2)

func _get_anchor() -> Vector2i:
	return Vector2i(0, 1)

static func _get_path() -> String:
	return "res://obj/Platform1x2.glb"

#endregion
#region Funcs

## Action to take on each time step.
func on_step() -> void:
	set_ground(3.0)

#endregion
