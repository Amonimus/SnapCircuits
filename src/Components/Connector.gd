class_name Connector
extends Object3D
#region Vars

var from: Vector2

var to: Vector2

var z: int

var data: Dictionary:
	get:
		return {
			"z": z,
			"from": {"x": from.x, "y": from.y},
			"to": {"x": to.x, "y": to.y},
		}

#endregion
#region Overrides

func _init(_from: Vector2, _to: Vector2, _z: int) -> void:
	z = _z
	from = _from
	to = _to

	position = Vector3((to.x + from.x)/2, z * 0.2, (to.y + from.y)/2)
	rotation.y = (to - from).angle()
	convert_blender("res://obj/Connector.glb", false)

#endregion
#region Funcs

func chance_wire_color(color: Color):
	var wire = find_child("Wire", true, false)
	if wire:
		var material: StandardMaterial3D = StandardMaterial3D.new()
		material.albedo_color = color
		override_mesh_material(wire, material)

func set_power(is_powered):
	if is_powered:
		chance_wire_color(Color.YELLOW)
	else:
		chance_wire_color(Color.DIM_GRAY)

#endregion
