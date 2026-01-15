class_name Port
extends Object3D
#region Vars

## This port's parent component
var parent: Component

#endregion
#region Overrides
func _init(_parent) -> void:
	parent = _parent
	convert_blender("res://obj/Port.glb")
	position.y = 0.2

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
