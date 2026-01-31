## Base 1x2 powering component. It always provides powering voltage.
class_name Power
extends Electric
#region Overrides

func _ready() -> void:
	super()
	apply_blender(get_model_path("Power"))
	add_port(0, 0)
	var decal: MeshInstance3D = MeshUtils.create_decal("res://obj/Power.png", Vector3(0, 0.21, -1))
	add_child(decal)

func _get_size() -> Vector2i:
	return Vector2i(1, 2)

static func get_offset() -> Vector2i:
	return Vector2i(0, -1)

static func get_anchor() -> Vector2i:
	return Vector2i(0, 1)

func on_step() -> void:
	power_propagate(3.0, null)

#endregion
