## Base 1x2 grounding component. It always provides grounding voltage.
class_name Ground
extends Electric
#region Overrides

func _ready() -> void:
	super()
	apply_blender(get_model_path("Ground"))
	add_port(0, 0)
	var decal: MeshInstance3D = MeshUtils.create_decal("res://obj/Ground.png", Vector3(0, 0.21, -1))
	add_child(decal)

func _get_size() -> Vector2i:
	return Vector2i(1, 2)

static func get_offset() -> Vector2i:
	return Vector2i(0, -1)

static func get_anchor() -> Vector2i:
	return Vector2i(0, 1)

func on_step() -> void:
	power_propagate(null, 3.0)

#endregion
