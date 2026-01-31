## Horizontal connector piece between platform nodes.
class_name Connector
extends Wire
#region Overrides

func _init(_from: Electric, _to: Electric) -> void:
	from = _from
	to = _to
	from.connectors.append(self)
	to.connectors.append(self)

	# Place between the two
	position = Vector3(
		float(to.x + from.x)/2,
		float(from.z) * 0.2,
		float(to.y + from.y)/2
	)

	rotation.y = (
		Vector2(to.x, to.y) - Vector2(from.x, from.y)
	).angle()

func _ready() -> void:
	super()
	apply_blender(scene.settings.models["Connector"], false)

func _get_data() -> Dictionary:
	return {
		"z": from.z,
		"from": {"x": from.x, "y": from.y},
		"to": {"x": to.x, "y": to.y},
	}

func delete():
	for mesh in meshes:
		MeshUtils.override_mesh_material(mesh, null)
		mesh.queue_free()
	queue_free()

#endregion
